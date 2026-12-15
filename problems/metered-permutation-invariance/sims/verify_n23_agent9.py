"""Strict replay gate for the n=23, adjacent 10->11 signed count bounds."""
import hashlib
import pathlib
import subprocess
import sys
import importlib.util
root = pathlib.Path(sys.argv[1])
p = root / "problems/metered-permutation-invariance/sims"
for name, expected in {
    "rate_ferrers118.cpp": "2bd19687cb5d8ad7064e112e588a4dd3842d2a32",
    "verify_count_pair118.py": "04d1be06053f78d3e7def98137373cda0d429c27",
}.items():
    raw = (p/name).read_bytes()
    actual = hashlib.sha1(b"blob "+str(len(raw)).encode()+b"\x00"+raw).hexdigest()
    assert actual == expected, (name,actual)
spec = importlib.util.spec_from_file_location("gate",p/"verify_count_pair118.py")
gate = importlib.util.module_from_spec(spec)
spec.loader.exec_module(gate)
for path in sys.argv[2:4]:
    lines = pathlib.Path(path).read_text().splitlines()
    rows = [line for line in lines[1:] if line and line[0].isdigit()]
    assert len(rows)==71 and rows[-1].split()[0]=="70", path
gate.check(23,sys.argv[2],sys.argv[3])
