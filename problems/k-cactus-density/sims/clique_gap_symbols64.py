#!/usr/bin/env python3
"""Finite lexicographic asymptotic signatures for bounded remainder m.

For fixed m, normalized anchored counts equal
1 + (-2m+k)/A + (h*H+K)/A^2 + o(A^-2).
The first two entries k,H and final K are exact integers from single and
pair forced features.  The analytic expansion is in the manuscript.
"""
from clique_gap64 import Template, shapes, edge
from clique_gap_fast64 import signature, describe
from itertools import combinations


def anchor_signature(T,s,t):
    assert s<T.q<=t<T.b
    labels=[(e,-1) for e in T.J]
    if T.p and edge(s,t)!=edge(*T.p):
        labels.append((T.p,+1))
    # p=e positive contributes only the triangle, negligible; using the
    # actual singleton incidence formula would also give zero.
    k0=H=K=0
    for f,sign in labels:
        i=len(set(f)&{s,t}); cross=f[0]<T.q or f[1]<T.q
        assert i<=1
        k0+=sign*(2-i)
        H-=sign*(2-i)*int(not cross)
        if i==0: K-=sign*(3 if cross else 2)
    for (f,fs),(g,gs) in combinations(labels,2):
        sig=signature(T,s,t,[f,g])
        if sig is None or sig is True: continue
        K+=fs*gs*2**sum(sig[2:5])
    m=len(T.J)-bool(T.p)
    return k0+2*m,H,K


def cap_signature(T):
    return max(anchor_signature(T,s,t) for s,t in T.anchor_reps() if s<T.q<=t<T.b)


def solve_signatures(m,h=9):
    C=h*(h+1)//2+m; n=200
    best=None; winners=[]; counts={}
    for kind,T in shapes(n,C,all_ordinary=True):
        sig=cap_signature(T)
        counts[sig]=counts.get(sig,0)+1
        if best is None or sig<best:
            best=sig; winners=[]
        if sig==best: winners.append(describe(T))
    return best,sorted(set(winners),key=repr),counts

if __name__=='__main__':
    for m in range(1,9):
        best,w,ct=solve_signatures(m)
        print(m,best,w,'next',sorted(ct.items())[:5])
