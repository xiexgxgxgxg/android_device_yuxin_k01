#!/usr/bin/env python3
"""Extract the matching K01 stock ARM64 kernel + FDT locally."""
import hashlib, pathlib, struct, sys
data = pathlib.Path(sys.argv[1]).read_bytes()
size, addr, _, rd, _, _, tags, page = struct.unpack_from('<8I', data, 8)
if data[:8] != b'ANDROID!' or (addr, rd, tags, page) != (0x40080000, 0x44000000, 0x4e000000, 2048):
    sys.exit('Unexpected boot image layout')
blob = data[page:page+size]
if hashlib.sha256(blob).hexdigest() != '0fecc5aa0e57d369c80b69bec4066f228430b692f7ffaba5cd39b7fe447187f2':
    sys.exit('Expected K01 1526524902 boot.img or recovery.img')
out = pathlib.Path(__file__).resolve().parent/'prebuilt'/'Image.gz-dtb'
out.parent.mkdir(exist_ok=True)
out.write_bytes(blob)
