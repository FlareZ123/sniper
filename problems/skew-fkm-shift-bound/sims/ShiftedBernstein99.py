#!/usr/bin/env python3
"""Exact shifted-binomial rank-profile transport and three-run compression."""
from collections import Counter
from itertools import product
import argparse
from TwoUpperSlot99 import C,rf,term,mul,E,poly,check_words,transfer

def scaled(P,n):
    return Counter({w:k*n for w,k in P.items() if k*n})
def add(a,b):
    return [x+y for x,y in zip(a,b)]
def advance(g,w):
    for sign in w:
        if sign=='-':g=g[::-1]
        h=[[0]*(len(g[0])+1)];p=[0]*len(g[0])
        for i,old in enumerate(g):
            p=add(p,old)
            h.append(add([(i+1)*v for v in old]+[0],[0]+p))
        g=h[::-1] if sign=='-' else h
    return g
def coeff(L,d,c,j,h):
    if h==0:
        return term(rf(d+1,j)+rf(L+d+j,c-j),C(c,j))
    out=Counter()
    for ell in range(1,min(c,h)+1):
        for u in range(max(0,ell-(c-j)),min(ell,j)+1):
            m=C(c,j)*C(h-1,ell-1)*C(j,u)*C(c-j,ell-u)
            w=rf(0,ell)+rf(d+1+ell,j-u)+rf(L+d+j+ell-u,c-j-ell+u)
            out.update(term(w,m))
    return out
def profile(L,d,e,K,v):
    if v<L or v>K:return 0
    return C(v-L,d)*C(K-v,e)
def lift(L,d,e,K,c):
    out=[Counter() for _ in range(K+c)]
    for j in range(c+1):
        for h in range(e+1):
            P=coeff(L,d,c,j,h)
            check_words(P,c,L+d+c-1)
            for v in range(L+c,K+c+1):
                n=profile(L+c,d+j+h,e-h,K+c,v)
                if n:out[v-1].update(scaled(P,n))
    return out
def three_run(r,s,a,b,c):
    R=r+a;K=R+s+b-1
    A=max(R+c-1+min(a,s-1),s+b-1)
    out=[Counter() for _ in range(K+c)]
    for h in range(s):
        for g in range(R+h):
            v=R+h-g
            if v>R:continue
            pref=mul(E(r,a,h),E(s-h,b,g))
            for k in range(K+1-v):
                out[v+c+k-1].update(mul(pref,E(v,c,k)))
    for ell in range(1,min(a,s-1)+1):
        W=term(rf(0,ell)+rf(r+ell,a-ell),C(a,ell))
        for z in range(ell):
            pref=mul(W,E(1,b,z))
            d,e=ell-1-z,b+z
            Q=lift(R+1,d,e,K,c)
            for v,X in enumerate(Q):
                out[v].update(mul(pref,X))
    return A,out
def main():
    ap=argparse.ArgumentParser();ap.add_argument('--max',type=int,default=3)
    args=ap.parse_args();M=args.max
    moments=profiles=triples=ranks=words=0
    for S,b in product(range(1,2*M+1),repeat=2):
        for z in range(S+1):
            lhs=[0]*(b+1)
            for i in range(S):lhs=add(lhs,poly(scaled(E(S-i,b,i),C(i,z)),b))
            rhs=poly(scaled(E(1,b,z),C(S+b-1,b+z)),b)
            assert lhs==rhs,(S,b,z,lhs,rhs)
            moments+=1
    for L in range(1,M+1):
        for d,e,slack,c in product(range(M+1),repeat=4):
            K=L+d+e+slack
            Q=lift(L,d,e,K,c)
            expect=advance([[profile(L,d,e,K,v)] for v in range(1,K+1)],'+'*c)
            for P,Y in zip(Q,expect):
                check_words(P,c,L+d+c-1)
                assert poly(P,c)==Y,(L,d,e,K,c,P,Y)
            profiles+=1
    for r,s,a,b,c in product(range(1,M+1),repeat=5):
        A,W=three_run(r,s,a,b,c)
        expect=transfer(r,s,'+'*a+'-'*b+'+'*c)
        assert len(W)==len(expect)
        for P,Y in zip(W,expect):
            check_words(P,a+b+c,A)
            assert poly(P,a+b+c)==Y,(r,s,a,b,c,A,P,Y)
            ranks+=1;words+=len(P)
        triples+=1
    print(f'PASS {moments} marking identities; {profiles} shifted profiles; {triples} three-run parameters; {ranks} final ranks; {words} compressed word types')
if __name__=='__main__':main()
