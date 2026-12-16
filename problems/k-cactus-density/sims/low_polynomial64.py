#!/usr/bin/env python3
"""Finite signed low-degree anchor polynomials; common matching factored out."""
from itertools import combinations
from math import comb
from clique_gap64 import Template, edge
from clique_gap_fast64 import signature


def add(a,b):
    n=max(len(a),len(b));out=[0]*n
    for p in (a,b):
        for i,c in enumerate(p):out[i]+=c
    return tuple(out)


def mul(a,b):
    out=[0]*(len(a)+len(b)-1)
    for i,c in enumerate(a):
        for j,d in enumerate(b):
            out[i+j]+=c*d
    return tuple(out)


def power(a,k):
    out=(1,)
    for _ in range(k):out=mul(out,a)
    return out

R=(1,-2,2)


def representative(d1,d2,C=10):
    # Full template with two fresh ordinary isolates even for the largest
    # support. Only maximal signed degree anchors (all positive endpoints)
    # are used, so isolate count does not affect the certificate.
    b=2*C+6
    if d1 is None:
        return Template(b,0,tuple((2*i,2*i+1) for i in range(C)))
    k=C+1-d1-d2
    J=tuple((0,2+i) for i in range(d1))+tuple((1,2+d1+i) for i in range(d2))
    a=2+d1+d2
    J+=tuple((a+2*i,a+2*i+1) for i in range(k))
    return Template(b,0,J,(0,1))


def local(T,s,t):
    p=T.p if T.p and edge(s,t)!=edge(*T.p) else None
    mark=set(T.p)|{s,t}
    F=[f for f in T.J if mark.intersection(f)]
    k=len(T.J)-len(F)
    out=(0,);ct=0 if T.p and edge(s,t)==edge(*T.p) else -1
    for mask in range(1<<len(F)):
        chosen=[f for i,f in enumerate(F) if (mask>>i)&1]
        sign=(-1)**len(chosen)
        for b in range(1+bool(p)):
            fs=chosen+([p] if b else [])
            sig=signature(T,s,t,fs)
            if sig is None:continue
            if sig is True:ct+=sign;continue
            a=sig[3];j=len(fs)
            out=add(out,(0,)*j+tuple(sign*(1<<a)*(-1)**v*comb(a,v) for v in range(a+1)))
    return out,k,ct


def norm(poly):
    return tuple(poly)+(0,)*(20-len(poly))


def compare(d1,d2,C=10):
    T=representative(d1,d2,C)
    d=[0]*T.b
    for s,t in T.J:d[s]+=1;d[t]+=1
    for v in T.p:d[v]-=1
    out=[]
    for s,t in T.anchor_reps():
        if s==T.b or t==T.b or d[s]+d[t]!=2:continue
        P,k,ct=local(T,s,t)
        p=mul(P,power(R,k-(C-5)))
        out.append((norm(p),ct,(s,t),T.roles()[s],T.roles()[t]))
    return max(out),out

if __name__=='__main__':
    for d1,d2 in ((None,None),(0,0),(0,1),(0,2),(1,1),(1,2),(2,2)):
        v,allv=compare(d1,d2)
        print((d1,d2),'MAX',v[0][:12],v[1:]);
        for row in sorted(allv,reverse=True):print(' ',row[0][:9],row[1:])
