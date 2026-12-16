#!/usr/bin/env python3
"""Exact rounded-tail witnesses at small even gaps and four supplemental full certificates."""
from fractions import Fraction as Q
from pathlib import Path
import base64,zlib,json
from gap_glue103 import verify

def good(s,a):
    b=1/(2*a);t=a*s%1;u=b*s%1
    return 1-a<t<a and 1-b<u<b

def choose(s):
    if s in (2,4,6,8):
        a={2:Q(5,7),4:Q(9,11),6:Q(13,15),8:Q(12,17)}[s]
        assert good(s,a);return a
    if s>=80:
        ks=[k for k in range(s//2,s) if Q(3,5)<=Q(2*k+1,2*s)<=Q(13,20)]
        assert len(ks)>=4
        ks=ks[:4]
    else:
        ks=range(s//2,s)
    return next(Q(2*k+1,2*s) for k in ks if good(s,Q(2*k+1,2*s)))

def check_pair(s,a):
    assert good(s,a)
    b=1/(2*a)
    def A(t):return (a*(t+s)-Q(s,2)+Q(1,2))//1
    def B(t):return (b*(t+s)-Q(s,2)+Q(1,2))//1
    assert all(B(A(t)+A(t-s))==t and 0<=A(t+1)-A(t)<=1 for t in range(a.denominator))
    assert all(A(B(t)+B(t-s))==t and 0<=B(t+1)-B(t)<=1 for t in range(2*a.numerator))

if __name__=='__main__':
    for s in range(2,80,2):check_pair(s,choose(s))
    print('PASS 39 small even rounded pairs')
    rows=json.loads(zlib.decompress(base64.b64decode(Path(__file__).with_name('gap_cert_extra103.b64').read_text())))
    assert [r[0] for r in rows]==[48,50,52,56]
    for r in rows:print('PASS',*verify(r))
