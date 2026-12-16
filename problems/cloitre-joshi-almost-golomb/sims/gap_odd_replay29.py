#!/usr/bin/env python3
"""Replay 24 odd-gap reciprocal-interface rows and exact free-site witnesses.
The all-scale proof is gap-scale-choice-agent29.md (A103 gluing theorem).
"""
import base64,zlib,json
from pathlib import Path
from gap_glue103 import decode,verify

def check(row,t,delta):
    s,p,q,R,C=row[:5]
    A,B,f,g,a,P,F,G=decode(row)
    assert -R<t<R and delta in (-1,1)
    assert f(t)+delta-f(t-1) in (0,1)
    assert f(t+1)-f(t)-delta in (0,1)
    assert g(f(t)+delta+f(t-s))==t
    assert g(f(t+s)+f(t)+delta)==t+s
    # A monotone proper reverse anchor map; test entire finite range
    # with tails bracketing the changed site.
    lo=-R-s-10;hi=R+s+10
    while g(lo)+g(lo-s)>=t:lo-=s+q+2*p
    while g(hi)+g(hi-s)<=t:hi+=s+q+2*p
    assert all(g(j)+g(j-s)!=t for j in range(lo,hi+1))
    print("PASS",verify(row),"free f site",t,delta)

rows=[]
for name in ('gap_cert_odd_agent29.b64','gap_cert_odd_extra_agent29.b64'):
    raw=Path(__file__).with_name(name).read_bytes()
    rows+=json.loads(zlib.decompress(base64.b64decode(raw)))
expected={27,29}|set(range(33,76,2))
assert {row[0] for row,t,delta in rows}==expected and len(rows)==len(expected)==24
for row,t,delta in rows:check(row,t,delta)
print("PASS all",len(rows),"odd gaps")
