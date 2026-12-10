#!/usr/bin/env python3
"""Check every explicit lattice-basis witness using rational arithmetic only.
Run orbits.cpp separately for r=3,4,5 to reproduce complete orbit coverage.
The --orbits flag requires those output files in this directory and compares
all (r, mask, orbit_size) triples exactly. No third-party libraries needed.
"""
from fractions import Fraction
from pathlib import Path
import sys
root=Path(__file__).parent

def require(ok, msg):
    if not ok: raise ValueError(msg)

def check(r, mask, I):
    S=[a for a in range(1,1<<r) if mask>>a&1]
    n=len(S); N=1<<r
    require(3<=r<=5 and 0<mask<1<<N and mask&1==0, ('mask',r,mask))
    require(all((mask>>(1<<i))&1 for i in range(r)), ('not normalized',r,mask))
    require(n+1<=N//2 and len(I)==n and len(set(I))==n and all(0<x<N for x in I), ('witness size',r,mask,I))
    # Column j of A contains evaluations at a codeword parameter x=j+1.
    # Solve B X=A exactly, where B consists of n selected codewords.
    A=[[Fraction((a&x).bit_count()%2) for x in range(1,N)] for a in S]
    M=[[row[x-1] for x in I]+row[:] for row in A]
    for i in range(n):
        pivot=next((k for k in range(i,n) if M[k][i]),None)
        require(pivot is not None, ('singular',r,mask,I))
        M[i],M[pivot]=M[pivot],M[i]
        d=M[i][i]; M[i]=[x/d for x in M[i]]
        for k in range(n):
            if k!=i and M[k][i]:
                d=M[k][i]; M[k]=[x-d*y for x,y in zip(M[k],M[i])]
    require(all(x.denominator==1 for row in M for x in row[n:]), ('nonintegral',r,mask,I))
    return n

def main():
    records=[]; counts={}; sizes={}; max_n={}
    for line in (root/'basis_cert.txt').read_text().splitlines():
        if line.startswith('#') or not line.strip():continue
        r,mask,orbit_size,*I=map(int,line.split())
        n=check(r,mask,I)
        records.append((r,mask,orbit_size));counts[r]=counts.get(r,0)+1;sizes[r]=sizes.get(r,0)+orbit_size;max_n[r]=max(max_n.get(r,0),n)
    require(len({(r,m) for r,m,s in records})==len(records),'duplicate')
    require(counts=={3:1,4:13,5:640},counts)
    require(sizes=={3:1,4:232,5:10970272},sizes)
    if '--orbits' in sys.argv:
        generated=[]
        for r in (3,4,5):
            generated += [tuple(map(int,line.split())) for line in (root/f'orbits{r}.txt').read_text().splitlines()]
        require(records==generated,'orbit certificate mismatch')
    print('PASS: all',len(records),'lattice-basis witnesses have independent columns and integral coefficients for every codeword.')
    print('Orbit counts:',counts,'normalized set counts:',sizes,'max n:',max_n)
if __name__=='__main__':main()
