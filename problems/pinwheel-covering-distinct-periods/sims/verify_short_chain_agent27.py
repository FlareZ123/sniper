#!/usr/bin/env python3
"""Exact finite bases and rational comparisons for short dyadic chains.
Run beside pinned Agent14 verify_through_k7_agent14.py (blob ecd9...).
The two altered instances restrict min p>=3; all lower-arity thresholds
and all positive-certificate validation remain unchanged.
"""
from pathlib import Path
from fractions import Fraction as Q
import hashlib, subprocess, sys, tempfile
PIN="ecd9ea5d6e38dd020cd619bbb0d0f8e6ed47fbd6"
T=Q(61,50)
def G(s,z):
    return sum((1/(2**j+z) for j in range(s-1)),Q())+Q(1,2**(s-1))
def J(s,z):
    return 2/(2+z)+sum((1/(3*2**j+z) for j in range(s-2)),Q())+Q(1,3*2**(s-2))
def H(k,q):
    r=k-q
    return sum((Q(1,2**j+1) for j in range(r)),Q())+Q(1,2**r)*J(q,Q(1,2**r))
def d(s,z): return G(s,z)-J(s,z)
def g(s,z): return G(s,z)-2/(2+z)-4*(min(G(s,Q(1)),T)-Q(2,3))/(3+z)
def comparisons():
    assert J(8,Q(1))+Q(1,192)<T<G(6,Q(1))
    assert H(5,2)==Q(811,680)
    assert min(H(6,2),H(7,3),H(7,4),H(8,4))>T
    assert min(2*d(3,Q(1,4)),4*d(4,Q(1,2)),8*g(5,Q(1,2)),16*g(6,Q(1,2)))>Q(1,6)
    assert min(2*d(4,Q(1,8)),4*g(5,Q(1,4)),8*g(6,Q(1,2)))>Q(1,4)
    assert min(2*g(5,Q(1,4)),4*g(6,Q(1,2)))>d(4,Q(1,8))
    assert min(2*g(5,Q(1,8)),4*g(6,Q(1,4)),8*g(6,Q(1,2)))>Q(7,24)
    assert H(4,2)==Q(41,36)<Q(8,7)
    assert 2*d(3,Q(1,2))>d(2,Q(1,4))
    print("PASS exact rational gap comparisons")
def main():
    source=Path(sys.argv[1]) if len(sys.argv)>1 else Path(__file__).with_name("verify_through_k7_agent14.py")
    raw=source.read_bytes()
    assert hashlib.sha1(b"blob "+str(len(raw)).encode()+b"\0"+raw).hexdigest()==PIN
    # The original verifier exposes threshold(k), verify(k), HOLES.
    # Restrict first period, execute definitions but not command-line entry.
    text=raw.decode()
    assert text.count("for a in range(2,bmax):")==1
    text=text.replace("for a in range(2,bmax):","for a in range(3,bmax):")
    ns={"__name__":"agent27_replay","__file__":str(source)}
    exec(compile(text,str(source),"exec"),ns)
    old=ns["threshold"]
    for k,target,extra in [
        (4,Q(8,7),[(((3,1),(4,2),(5,1)),"RABBCABBAC"),(((3,2),(4,1),(7,1)),"RAABAACAABAA")]),
        (5,H(5,2),[]),
    ]:
        ns["threshold"]=lambda n,k=k,target=target: target if n==k else old(n)
        saved=ns["HOLES"][:]
        ns["HOLES"].extend(extra)
        ns["verify"](k)
        ns["HOLES"][:]=saved
    comparisons()
if __name__=="__main__": main()
