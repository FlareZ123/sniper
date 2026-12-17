#!/usr/bin/env python3
"""Exact-rational continuous cover for d>=4 at h>=28."""
from fractions import Fraction as F
import sys
from pathlib import Path
ROOT = Path(__file__).resolve().parents[2]
sys.path.insert(0, str(ROOT / "agent142" / "research"))
import b2scalar142 as b

def cert_dmin4(box):
    (tl,tu),(rl,ru),(yl,yu)=box
    ru=min(ru,1/(1-yu*tu/3))
    if rl>ru:return True
    xl,xu=rl*yl,ru*yu
    E=(ru-1)*(yu*yu if ru>=1 else yl*yl)/2+ru/4-1/(4*ru)+ru*yu*tu/2
    E+=max(F(0),2*ru-1)/(4*ru)*(2*ru*yu*tu/4)
    E+=2*ru*yu*yu*tu+ru*b.pos(1-yl+3*yu*tu)**2
    E+=(2*ru*yu/3)**2*(3*tu+tu*tu)/6
    C=(yu*yu-1)/2
    def lead(x):return x/(tu if x>=0 else tl)
    G4=lead(rl*(F(2,3)-b.J(yl)/2)-F(1,2))+F(4,3)-F(5,6)*xu-C
    if G4>E:return True
    if yl>=F(3,5):
        Gi=lead(F(1,6)-ru*b.J(yl)/2)+F(7,6)*xl-F(4,3)-C
        if Gi>E:return True
    if xu<=1:
        if yu<=1:
            w=(1-yu-yu*yu)/6
            gl=F(1,6)+(rl if w>=0 else ru)*w
        else:
            gl=(4-ru)/(6*yu)-F(1,2)
        GL=lead(gl)+F(23,6)*xl-F(10,3)-C
        if GL>E:return True
    return False

original=b.cert
b.cert=cert_dmin4
assert b.run(F(28),F(256),F(3,5),F(7,5))
b.cert=original
assert b.run(F(30),F(256),F(3,5),F(7,5))
print("PASS: d>=4 continuous scalar cover on h=28..256; original d>=3 cover on h=30..256.")
