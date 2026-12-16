#!/usr/bin/env python3
"""Rank-free paired BGGH reduction: pinned A112 engines, exact local changes."""
from pathlib import Path
from hashlib import sha1
from math import isqrt
from tempfile import TemporaryDirectory
import subprocess

HERE=Path(__file__).resolve().parent
def F(m):
    return 1+(m+1)**2//4
def Q(c,h):
    l,r=divmod(c,h)
    return 1+(h-r)*(F(l)-1)+r*(F(l+1)-1)

def small_lift():
    rows=[]; checks=0
    for M in range(4,100,2):
        for m in range(2,2*isqrt(M)+3):
            if F(m)<=M//2+1 or F(m-1)>=M:
                continue
            for h in range(2,M,2):
                if M%h:
                    continue
                q=M//h
                for a in range(min(m,h-2)+1):
                    if F(a)>=h or q*F(a)>=F(m):
                        continue
                    checks+=1
                    z=Q(max(0,m-a-2),h)
                    B=max(F(a),h//2)
                    if z<q and B*q+(h-B)*z<F(m):
                        rows.append((M,m,h,a))
    assert checks==3108 and len(rows)==74
    assert {(h,a) for M,m,h,a in rows}=={(2,0),(4,2)}
    assert min(m for M,m,h,a in rows if h==4)==11
    print("unified lift:", checks, len(rows), "PASS", flush=True)

def pinned(name,digest):
    raw=(HERE/name).read_bytes()
    assert sha1(b"blob "+str(len(raw)).encode()+b"\0"+raw).hexdigest()==digest,name
    return raw.decode("utf-8")
def change(s,a,b):
    assert s.count(a)==1,a
    return s.replace(a,b)
def run(s,expected):
    with TemporaryDirectory() as d:
        src=Path(d)/"check.cpp"; exe=Path(d)/"check"
        src.write_text(s)
        subprocess.run(["g++","-O3","-std=c++17",str(src),"-o",str(exe)],check=True)
        p=subprocess.run([str(exe)],check=True,text=True,capture_output=True)
        assert not p.stdout,p.stdout[:2000]
        assert p.stderr.splitlines()[-1]==expected,p.stderr[-1000:]
        print(expected,"PASS",flush=True)
if __name__=="__main__":
    small_lift()
    s=pinned("PairedFiniteSieve112.cpp","d5bec8b852c954725611cbe4e79144318313f579")
    s=change(s,"for(I R:{2,4,8})","for(I R=2;R<=M;R*=2)")
    run(s,"profiles 95601 residual 0 0")
    s=pinned("PairedSmallCensus112.cpp","2e9016300b605b5c7b121782f494175b5b9b1979")
    s=change(s,"std::array<std::array<U,256>,6>","std::array<std::array<U,256>,7>")
    s=change(s,"for(int M=4;M<100;M+=4)","for(int M=4;M<100;M+=2)")
    run(s,"TOTAL profiles=320 nodes=6858324 leaves=1288948 fail=0")
