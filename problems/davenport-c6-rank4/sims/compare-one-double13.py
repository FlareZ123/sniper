#!/usr/bin/env python3
"""Regenerate the A103 canonical candidate/domain byte stream from fixed-mean keys."""
import argparse
from collections import defaultdict, Counter
from hashlib import sha256
from itertools import product
from pathlib import Path

P = (1, 5, 25, 125)
INV = (0, 1, 3, 2, 4)
D = [tuple(x // p % 5 for p in P) for x in range(625)]
def enc(v):
    return sum(a*p for a,p in zip(v,P))
M = [[enc(tuple(k*a % 5 for a in v)) for v in D] for k in range(5)]
A = [[enc(tuple((a+b)%5 for a,b in zip(u,v))) for v in D] for u in D]

def normalize(y, omit=None):
    piv, co, basis, out = [0]*4, [0]*4, [], []
    for i, orig in enumerate(y):
        if i == omit:
            out.append(0)
            continue
        z,c = orig,0
        for j in range(4):
            f=D[z][j]
            if f and piv[j]:
                z=A[z][M[-f%5][piv[j]]]
                c=A[c][M[f][co[j]]]
        if z:
            n=len(basis)
            assert n<4
            j=next(j for j in range(4) if D[z][j])
            f=INV[D[z][j]]
            piv[j]=M[f][z]
            co[j]=M[f][A[P[n]][M[4][c]]]
            basis.append(orig)
            out.append(P[n])
        else:
            out.append(c)
    assert len(basis)==4
    return tuple(out),basis,piv,co

def coords(z,piv,co):
    c=0
    for j in range(4):
        f=D[z][j]
        if f and piv[j]:
            z=A[z][M[-f%5][piv[j]]]
            c=A[c][M[f][co[j]]]
    assert z==0
    return c

def back(c,basis):
    z=0
    for f,b in zip(D[c],basis):
        z=A[z][M[f][b]]
    return z

def orbit(y):
    for sw,shear,sa,sb in product(range(2),range(2),range(4),range(4)):
        t=[]
        for r in range(3):
            rr=3-r if sw and r else r
            shift=(sa,sb,sa^sb)[r]
            for i in range(4):
                j=i^(1 if shear and (i&2) else 0)
                t.append(y[4*rr+(j^shift)])
        yield tuple(t)

def main():
    parser=argparse.ArgumentParser(description=__doc__)
    parser.add_argument("keys",type=Path)
    parser.add_argument("output",type=Path)
    args=parser.parse_args()
    raw=args.keys.read_bytes()
    keys=[tuple(map(int,l.split())) for l in raw.decode().splitlines()]
    assert len(keys)==256 and keys==sorted(set(keys))
    assert all(len(k)==12 and all(0<=a<625 for a in k) for k in keys)
    assert sha256(raw).hexdigest()=="0a9c916b4c6ce33c6f7e1ac88565f3356946adcfe32f1d5c9977bf12d78cc503"
    domains=[defaultdict(set) for _ in range(12)]
    for y in keys:
        for t in orbit(y):
            for g in range(4,12):
                key,_,piv,co=normalize(t,g)
                domains[g][key].add(coords(t[g],piv,co))
    sizes=Counter()
    lines=[]
    for y in keys:
        out=list(y)
        for g in range(4,12):
            key,basis,_,_=normalize(y,g)
            actual=sorted(back(c,basis) for c in domains[g][key])
            assert y[g] in actual
            out.append(len(actual))
            out.extend(actual)
            sizes[len(actual)]+=1
        lines.append(" ".join(map(str,out))+" \n")
    data="".join(lines).encode()
    args.output.write_bytes(data)
    digest=sha256(data).hexdigest()
    assert sizes=={1:1024,4:1024}
    assert digest=="2d371d65b1da11ceeeaa6ec61fb9dc12d63a2c7ea12a6e0527aaa1a08375dd55"
    print("keys",len(keys),"domain sizes",dict(sorted(sizes.items())),"SHA256",digest)

if __name__=="__main__":
    main()
