#!/usr/bin/env python3
"""Exact diagnostics for A107's root-pair orbit theorem."""
from block_activation107 import carries, hook, hist
from collections import Counter
from itertools import product
from math import factorial
import sys


def root_pairs(c):
    q=carries(c)
    return tuple((j,j+1) for j in range(len(c)-1)
                 if c[j:j+2]==(2,2) and (j==0 or q[j-1]==0))


def orbit(seq,pairs):
    m={j:i for i,j in enumerate(seq)}
    x=list(seq)
    for a,b in pairs:
        i,j=sorted((m[a],m[b]));x[i]=a;x[j]=b
    return tuple(x)


def run(nmax=7):
    states=histories=fibers=orbits=odd_projections=even_orbits=pure_words=0
    for n in range(1,nmax+1):
        for c in product((0,1,2),repeat=n):
            P=root_pairs(c);q=carries(c);e=q[-1];t=c.count(2)
            N=Counter();seen=[{},{}]
            for w,l in hist(c):
                N[w]+=1;histories+=1
                for pi in (0,1):
                    seq=tuple(j for j,d in zip(l,w) if d%2==pi)
                    # Odd theorem is stronger: only odd displacement projection
                    # fixed, not complete numerical word.
                    ww=tuple(d for d in w if d%2) if pi else w
                    key=ww,orbit(seq,P)
                    if key in seen[pi]:
                        assert seen[pi][key]==seq,(c,w,pi,P,seq,seen[pi][key])
                    else:seen[pi][key]=seq
                orbits+=2
            states+=1;odd_projections+=len(seen[1]);even_orbits+=len(seen[0])
            H=min(hook(c,0),hook(c,1))
            for w,num in N.items():
                fibers+=1
                assert num*2**len(P)<=H,(c,w,num,H,P)
                if 1 not in c and P:
                    assert num<=factorial(t-1),(c,w,num,t)
                    pure_words+=1
                if 1 not in c and e<=3:
                    assert num<=factorial(t-e//2),(c,w,num,t,e)
        print(n,states,histories,fibers,orbits,odd_projections,even_orbits,pure_words,flush=True)
    print('PASS: full orbit uniqueness (odd projections / even common words), hook quotient, pure carry<=3')

if __name__=='__main__':run(int(sys.argv[1]) if len(sys.argv)>1 else 7)
