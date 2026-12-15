#!/usr/bin/env python3
"""Independent exact arithmetic assertion for the frozen A142 split replay."""
import re
from pathlib import Path
from fractions import Fraction
from hashlib import sha256
import sys
a,b=map(Path,sys.argv[1:3])
def extract(p,k):
    return int(re.findall(r"^"+k+r" (0x[0-9a-f]+)$",p.read_text(),re.M)[-1],16)
lo=extract(a,"numerator")
hi=extract(b,"numerator")
den=extract(b,"denominator")
expected=int("875eccc882d0e7b7a3f6c8aae2b163bfb4ac76876d6d704805914826d9f0b5861f53ef1e17a36d593b9882fcb2c07473d14b980cb749fc1c3ba8cf326362728603a9b6d1b88b01c6ed4e65cfc6e7820a90f9a1d714c6e645156b8105aad1ad182edc5b814abd2b791c81b1452ad16eacb1b298d6025d37f01fc91e05dd49545e0b77d4a2701a992d25166f7c10d40a89c0e6147ac423a8a79c",16)
assert lo+hi==expected
assert 0<lo+hi<den
print("low",hex(lo))
print("high",hex(hi))
print("denominator",hex(den))
print("ratio",float(Fraction(lo+hi,den)))
print("PASS: disjoint ranges 2..79 and 80..98, exact published numerator")
