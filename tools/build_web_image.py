"""Build the E1 MINI 20261115 application image with a replacement embedded Web RC page."""
import argparse
import hashlib
import struct
from pathlib import Path
from functools import reduce
from operator import xor

STOCK_SHA256 = "516c2c938d4e42942c9377bb6611e20c1a65295a3defe413d28986c4d62ec763"
APP_OFFSET = 0x10000
APP_SIZE = 0x140000


def build(stock: bytes, page: bytes) -> bytes:
    if hashlib.sha256(stock).hexdigest() != STOCK_SHA256:
        raise ValueError("Expected the original Cherglow E1 MINI 20261115 merged image")
    app = bytearray(stock[APP_OFFSET:APP_OFFSET + APP_SIZE])
    pointer = 24
    segments = []
    for _ in range(app[1]):
        _, length = struct.unpack_from("<II", app, pointer)
        start = pointer + 8
        segments.append((start, start + length))
        pointer = start + length
    checksum_offset = pointer | 15
    digest_offset = checksum_offset + 1
    if app[23] != 1 or hashlib.sha256(app[:digest_offset]).digest() != app[digest_offset:digest_offset+32]:
        raise ValueError("Unexpected ESP application integrity trailer")

    start = app.index(b"\n<!DOCTYPE html>")
    end = app.index(0, start)
    if not any(a <= start < end < b for a, b in segments):
        raise ValueError("Web resource crosses a segment boundary")
    if len(page) > end - start or b"\0" in page:
        raise ValueError("HTML does not fit in the Web RC resource")
    app[start:end] = page.ljust(end - start, b" ")
    checksum = 0xEF
    for a, b in segments:
        checksum = reduce(xor, app[a:b], checksum)
    app[checksum_offset] = checksum
    app[digest_offset:digest_offset+32] = hashlib.sha256(app[:digest_offset]).digest()
    return bytes(app)


if __name__ == "__main__":
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("stock", type=Path)
    parser.add_argument("output", type=Path)
    args = parser.parse_args()
    page = Path(__file__).resolve().parents[1] / "web" / "index.html"
    args.output.write_bytes(build(args.stock.read_bytes(), page.read_bytes()))
