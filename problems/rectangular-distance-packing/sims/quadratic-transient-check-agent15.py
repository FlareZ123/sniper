#!/usr/bin/env python3
"""Exact finite identity regression for the cyclic-word proof, not a proof by extrapolation."""
from functools import lru_cache


def verify(w):
    a=w//2; L=w+1; D=a*(a+1)//2
    full=(1<<w)-1; even=sum(1<<i for i in range(0,w,2)); odd=full^even
    def refl(x): return int(f'{x:0{w}b}'[::-1],2)
    def U(x): return sum((a-i//2 if i%2==0 else i//2+1) for i in range(w) if x>>i&1)
    @lru_cache(None)
    def rows(i=0):
        if i>=w: return (0,)
        return rows(i+1)+tuple((1<<i)|x for x in rows(i+3))
    S=[(x&even,x&odd) for x in rows()]
    gamma=[0]+[k for j in range(a) for k in (w-2*j,2*j+1)]
    def word(A,B):
        x=A|B; p=x|(x<<1)
        return tuple(((p>>i)&1)^(i%2) for i in gamma)
    def bad(y): return {k for k in range(L) if y[k] and y[(k+2)%L]}
    W={s:word(*s) for s in S}
    assert len(set(W.values()))==len(S)
    critical={s for s,y in W.items() if not bad(y)}
    assert len(critical)==L
    edges=0
    for A,B in S:
        y=W[A,B]; assert sum(y)==a and not ({0,L-1}&bad(y))
        c0=even&~(A|(B<<1)|(B>>1))
        C=c0
        while True:
            if not (C & C<<2):
                dest=(refl(B),refl(C)); assert dest in W
                h=c0^C
                cost=U(h)
                z=list(y[1:]+y[:1]); birthbound={}
                for i in range(0,w,2):
                    if h>>i&1:
                        t=a-i//2
                        assert (z[2*t],z[L-2*t])==(0,1)
                        z[2*t],z[L-2*t]=1,0
                        for k in (2*t,2*t-2):
                            birthbound[k]=max(birthbound.get(k,0),2*t)
                assert tuple(z)==W[dest]
                new=bad(z)-{(k-1)%L for k in bad(y)}
                assert all(k in birthbound and k<=birthbound[k] for k in new)
                assert sum(new)<=4*cost
                phi=U(B)-U(A); phi2=U(dest[1])-U(dest[0])
                assert cost==D-L*B.bit_count()+phi-phi2
                if (A,B) in critical and not h:
                    assert dest in critical
                edges+=1
            if not C:break
            C=(C-1)&c0
    print(w,len(S),edges,len(critical),flush=True)

if __name__=='__main__':
    for w in range(2,22,2):verify(w)
