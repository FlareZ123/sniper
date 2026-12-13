#!/usr/bin/env python3
"""Exact necessary incidence identities for the 3-primary third-band frontier.

The main theorem reduces nonzero active targets to these finite profiles.
The script also independently checks the mixed-character identity against
literal forced-point subset-sum dynamic programming for selected cases.
"""
from math import comb
from itertools import product


def elements(moduli):
    return list(product(*(range(d) for d in moduli)))


def add(x, y, moduli):
    return tuple((a+b)%d for a,b,d in zip(x,y,moduli))


def mul(i, x, moduli):
    return tuple(i*a%d for a,d in zip(x,moduli))


def tri(a,p,k):
    return sum(k-i+1 for i in range(a,k+1,p))


def raw(a,p,k,w,b,t,H):
    return sum(add(mul(i,w,H),mul(j,b,H),H)==t
               for i in range(a,k+1,p) for j in range(k-i+1))


def mixed(a,r,w,b,t,H):
    q=prod3(H)
    return sum(q*all((a*x+j*y-z)%3==0 for x,y,z in zip(w,b,t))-1
               for j in range(max(0,r-a+1)))


def prod3(H):
    return 3**len(H)  # all cyclic factors in these finite cases are 3-primary


def finite():
    tested=0
    for p,r,(H,b) in product((5,7,11), (0,1), (((9,),(1,)),((9,),(3,)),((3,3),(1,0)))):
        k=4*p-r
        rr=k-3*p
        h=9
        m=9
        W=[w for w in elements(H) if w not in (tuple(0 for _ in H),b)]
        for t in elements(H):
            tested+=1
            witness=None
            for a in range(1,p):
                Mnum=sum((-1)**(s+1)*comb(m,s)*tri(a,p,k-s*p) for s in (1,2,3))
                for w in W:
                    S=raw(a,p,k,w,b,t,H)
                    E=mixed(a,rr,w,b,t,H)
                    if h*S!=Mnum+3*E:
                        witness=(a,w,h*S,Mnum+3*E)
                        break
                if witness:break
            assert witness is not None, (p,k,H,b,t)
    print(f"PASS {tested} finite profiles, no constant-incidence survivor")


def count_forced(p,H,b,t,k,y):
    G=(p,)+H
    zero=(0,)*len(G)
    deleted=(0,)+b
    target=t
    es=elements(G)
    idx={x:i for i,x in enumerate(es)}
    neg_y=mul(-1,y,G)
    shifted=add(target,neg_y,G)
    d=[[0]*len(es) for _ in range(k)]
    d[0][idx[zero]]=1
    jmax=0
    for z in es:
        if z in (zero,deleted,y):continue
        jmax=min(jmax+1,k-1)
        trans=[idx[add(x,z,G)] for x in es]
        for j in range(jmax,0,-1):
            prev=d[j-1]; cur=d[j]
            for i,v in enumerate(prev):
                cur[trans[i]]+=v
    return d[k-1][idx[shifted]]


def direct():
    p=5;k=20;r=k-3*p;m=9;h=9
    count=0
    for H,b,th in (((9,),(1,),(2,)),((9,),(3,),(0,)),((3,3),(1,0),(0,1))):
        for a,w in ((1,elements(H)[-1]),(2,elements(H)[-1]),(4,elements(H)[-2])):
            y=(pow(a,-1,p),)+w;z=(0,)+w;t=(1,)+th
            if w in ((0,)*len(H),b):continue
            Mnum=sum((-1)**(s+1)*comb(m,s)*tri(a,p,k-s*p) for s in (1,2,3))
            S=raw(a,p,k,w,b,th,H)
            E=mixed(a,r,w,b,th,H)
            diff=(-1)**(k-1)*(count_forced(p,H,b,t,k,y)-count_forced(p,H,b,t,k,z))
            assert h*diff==h*S-Mnum-3*E,(H,b,th,a,w,diff,S,Mnum,E)
            count+=1
    print(f"PASS {count} literal DP mixed-layer comparisons")

if __name__=='__main__':
    finite();direct()
