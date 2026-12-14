#!/usr/bin/env python3
"""Literal proof replay, independent of discovery algorithms."""
from pathlib import Path
A = "0123456789ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz-_"
def check(line):
    k,H,O,h,s = line.split()
    k,H,O,h = map(int,(k,H,O,h))
    assert len(s)==20*k and set(s)<=set(A)
    e = [64*A.index(s[i])+A.index(s[i+1]) for i in range(0,len(s),2)]
    labels=[h]+e
    assert H!=O and h+sum(e[::10])==H
    for i in range(k):
        row=e[10*i:10*i+10]
        for j in range(10):
            w=O if j%2==0 else H
            v=w-row[j]-(row[j+1] if j<9 else 0)
            labels.append(v)
            assert v+row[j]+(row[j+1] if j<9 else 0)==w
    assert sorted(labels)==list(range(1,20*k+2))
    return k
if __name__=="__main__":
    ks=[check(l) for l in Path(__file__).with_name("edges.txt").read_text().splitlines() if l.strip()]
    assert len(set(ks))==len(ks)
    print("PASS",ks,"legs",sum(ks))
