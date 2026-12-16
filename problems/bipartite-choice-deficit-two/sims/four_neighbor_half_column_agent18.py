#!/usr/bin/env python3
"""Exact 50-case replay of half-weight two-column positivity at lambda=1024/343.
Prior domain builders are reused, but the target and fixed supports are new.
No numerical optimization or third-party dependency is needed for replay.
"""
import base64,zlib,itertools as it
import three_neighbor_two_column_agent18 as old
from three_neighbor_one_column_agent18 import mul,add,solve
SUPPORT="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"

def domain(case,mode):
    kind,r,j=case
    if kind=="full":
        assert mode==0
        F,P,A,U,V,d=old.full_poly(r,j,1)
        F2,S,P2=old.full_build(r,j)
        assert F2==F and P2==P
        T=[add(u,v) for u,v in zip(U,V)]
    else:
        F,P,A,U,V,T=old.endpoint_poly(r,4 if kind=="cend" else j,j if kind=="cend" else None)
        S=old.squares(F,A,U,V,T,mode)
    # P = 6*H_old (ordinary) or 96*H_old (doubled).
    # Multiply by 686, halve diagonal, add (5/343)*a_k*s_k*C_ij.
    Q=add({},P,686)
    for i,j in it.combinations(range(3),2):
        k=3-i-j
        coef=6 if (0 in [i,j] or (r==2 and 1 in [i,j])) else 5
        Q=add(Q,mul(mul(U[k],V[k]),mul(A[i],A[j])),-343*coef)
        Q=add(Q,mul(mul(A[k],T[k]),add(mul(U[i],V[j]),mul(U[j],V[i]))),60)
    return F,S,Q

def check():
    raw=zlib.decompress(base64.b64decode(SUPPORT));off=0;counts=[]
    for case in old.cases():
        mode=raw[off];off+=1;assert mode in (0,1)
        n=int.from_bytes(raw[off:off+2],"little");off+=2;counts.append(n)
        F,S,Q=domain(case,mode)
        if n==0:
            assert not Q,case
            print("ZERO",case,flush=True);continue
        seq4=[s for k in range(5) for s in it.combinations_with_replacement(range(len(F)),k)]
        seq2=[s for k in range(3) for s in it.combinations_with_replacement(range(len(F)),k)]
        cols=[];prev=-1
        for _ in range(n):
            delta=0;shift=0
            while True:
                b=raw[off];off+=1;delta|=(b&127)<<shift
                if b<128:break
                shift+=7
            assert delta>0
            idx=prev+delta;prev=idx
            if idx<len(seq4):p={():1};seq=seq4[idx]
            else:
                q,k=divmod(idx-len(seq4),len(seq2));p=S[q];seq=seq2[k]
            for i in seq:p=mul(p,F[i])
            cols.append(p)
        weights=solve(cols,Q);out={}
        for w,p in zip(weights,cols):
            assert w>=0,(case,w)
            out=add(out,p,w)
        assert out==Q,case
        print("PASS",case,n,flush=True)
    assert off==len(raw) and len(counts)==50 and counts.count(0)==3 and sum(counts)==4145
    print("ALL PASS: 50 cases; 4145 terms")
if __name__=="__main__":check()
