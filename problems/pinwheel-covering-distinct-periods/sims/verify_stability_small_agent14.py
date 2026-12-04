#!/usr/bin/env python3
"""Exact no-period-two stability checks at sigma_k for k=5,6,7.
Reuses the original pinned Python verifier, with only the target threshold
at arity k and the minimum first period changed. All smaller arities retain
the sharp t_j upper bound. Assertions must remain enabled.
"""
from pathlib import Path
from fractions import Fraction as Q
import hashlib

assert __debug__
path = Path(__file__).with_name("verify_through_k7_agent14.py")
data = path.read_bytes()
assert hashlib.sha1(b"blob " + str(len(data)).encode() + b"\0" + data).hexdigest() == "ecd9ea5d6e38dd020cd619bbb0d0f8e6ed47fbd6"
s = data.decode()
old = "for a in range(2,bmax):"
assert s.count(old) == 1
s = s.replace(old, "for a in range(3,bmax):")
ns = {"__name__": "pinned_base"}
exec(compile(s, str(path), "exec"), ns)
t = ns["threshold"]

def G(s, a):
    return sum((Q(1,2**j+a) for j in range(s-1)), Q(0)) + Q(1,2**(s-1))

for k in (5,6,7):
    N = 2**(k-2)
    d = Q(1,(N+1)*(N+2))
    target = t(k)-d
    assert target > t(k-1)
    for r in range(1,k-1):
        a = Q(1,2**r)
        s = k-r
        upper = Q(4,3+a) if s==2 else 3*t(s)/(2+a)
        assert a*(G(s,a)-upper)>d
    ns["threshold"] = lambda j: target if j==k else t(j)
    ns["solved"].cache_clear()
    ns["verify"](k)
print("PASS SHARP SECOND THRESHOLDS k=5,6,7")
