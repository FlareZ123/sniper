#!/usr/bin/env python3
"""Verify exact bound and strict margins for a literal rank-eight certificate.
Run in the sims directory, with compiled original mixed and ordinary separators.
"""
import argparse
import numpy as np
from pathlib import Path
from fractions import Fraction
from averaged_block_agent43 import model, add_triples, exact_bound
from conditional_block_agent43 import add_mixed

def main():
    p=argparse.ArgumentParser()
    p.add_argument("certificate",type=Path)
    p.add_argument("--separator",type=Path,required=True)
    p.add_argument("--ordinary",type=Path,required=True)
    a=p.parse_args()
    L,A,W,s,M,b=model(8,3,2,2)
    f=np.load(a.certificate,allow_pickle=False)
    for x in f["seeds"]:
        M,b=add_mixed(M,b,L,A,s,8,x,a.separator.resolve())
        M,b=add_triples(M,b,L,A,s,8,x,a.ordinary.resolve())
    D=int(f["D"]); y=f["y"]; cost,ok=exact_bound(M,b,W,y,D,s)
    assert ok
    C=[0]*len(W)
    for i,t in enumerate(y):
        t=int(t)
        if t:
            assert int(b[i])==sum(int(M.data[k]) for k in range(M.indptr[i],M.indptr[i+1]) if int(M.indices[k])<s)
            for k in range(M.indptr[i],M.indptr[i+1]):
                C[int(M.indices[k])]+=t*int(M.data[k])
    ms=min(Fraction(D*int(W[i])-C[i],D*int(W[i])) for i in range(s))
    mo=min(Fraction(C[i]-D*int(W[i]),D*int(W[i])) for i in range(s,len(W)))
    print("minimum star margin",ms,"outside margin",mo)
    assert min(ms,mo)>0
if __name__=="__main__":main()
