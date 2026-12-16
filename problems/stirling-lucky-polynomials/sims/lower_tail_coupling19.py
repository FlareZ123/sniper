#!/usr/bin/env python3
"""Exact diagnostics for zero-coordinate B->A coupling and growing lower tail.
All word transitions use literal indexed insertion/deletion; the coupling is
independently represented by ranks of individual high/zero characters.
"""
from collections import defaultdict
from fractions import Fraction as Q
from itertools import product
import argparse


def dyck(m):
    def walk(w,z,h):
        if z==h==m: yield w; return
        if z<m: yield from walk(w+'0',z+1,h)
        if h<z: yield from walk(w+'1',z,h+1)
    yield from walk('',0,0)


def coords(w):
    zeros=0; a=[]
    for c in w:
        if c=='0': zeros+=1
        else: a.append(zeros)
    return tuple(a)


def relation(a,b):
    return len(a)==len(b) and all(x<=y<=2*x for x,y in zip(a,b))


def literal(w,g):
    v=w[:g]+'11'+w[g:]
    h=v.index('1')
    return v[:h]+'0'+v[h+1:], 'A' if h==g else 'B'


def Bmap(source,target,g):
    c=source[g-1]
    r=source[:g].count(c)
    return [i for i,x in enumerate(target,1) if x==c][r-1]


def coord_transition(w,g):
    z=coords(w)
    if not z or g<=z[0]: return (g+1,)+tuple(x+1 for x in z)
    s=w[:g].count('0')
    return tuple(sorted([x+1 for x in z[1:]]+[s+1,s+1]))


def check_local(N):
    literal_checks=flip_checks=pair_checks=0
    for m in range(1,N+1):
        words=list(dyck(m)); zs=[coords(w) for w in words]
        for w,z in zip(words,zs):
            for g in range(2*m+1):
                b,sgn=literal(w,g)
                assert coords(b)==coord_transition(w,g),(w,g,b)
                assert (sgn=='A')==(g<=z[0])
                literal_checks+=1
                if sgn=='B':
                    for y in range((m+2)//2,z[0]+2):
                        t,sgn2=literal(w,y-1)
                        assert sgn2=='A' and relation(coords(t),coords(b))
                        flip_checks+=1
        for source,b in zip(words,zs):
            for target,a in zip(words,zs):
                if not relation(a,b): continue
                used=set(); pre=defaultdict(int)
                for g in range(2*m+1):
                    s,sgn=literal(source,g)
                    if sgn=='A':
                        tgap=(g+2)//2-1 # ceil((g+1)/2)-1
                        pre[tgap]+=1; assert pre[tgap]<=2
                    else:
                        tgap=Bmap(source,target,g)
                        assert tgap not in used; used.add(tgap)
                    t,tsgn=literal(target,tgap)
                    assert sgn==tsgn and relation(coords(t),coords(s)),(source,target,g,tgap)
                    pair_checks+=1
    print('PASS literal coordinate updates',literal_checks)
    print('PASS initial B->A flips',flip_checks)
    print('PASS suffix coupling indexed gaps',pair_checks)


def runs(w):
    assert w[0]=='A'
    p=0; starts=[i for i,c in enumerate(w) if c=='A']+[len(w)]
    for i in range(len(starts)-1):
        end=starts[i+1]; assert starts[i]==p
        yield p,end-p-1,end
        p=end


def cap(p,j): return max(0,j+2-(p+j+2)//2)


def check_sign_words(N):
    scalar_checks=0
    for n in range(2,N+1):
        for s in product('AB',repeat=n-1):
            w='A'+''.join(s); k=w.count('A')
            if k==n or n<2**k: continue
            weight=Q(0)
            for i,(p,L,t) in enumerate(runs(w),1):
                d=max(0,t-2*p); C=sum(cap(p,j) for j in range(1,L+1))
                if p or L: assert 4*C>=d*d,(p,L,t,C,d)
                weight+=Q(C,2*t*2**(k-i))
            assert weight>=Q(3*n,32*(4**k-1)),(w,weight)
            scalar_checks+=1
    print('PASS all eligible sign-word scalar sums',scalar_checks)


def check_history_counts(N):
    dp={('', ''):1}; edges=0; rows=0
    for n in range(1,N+1):
        nxt=defaultdict(int)
        for (w,sgn),v in dp.items():
            for g in range(2*n-1):
                w2,s=literal(w,g); nxt[w2,sgn+s]+=v
        dp=nxt; H=defaultdict(int); A=defaultdict(int)
        for (w,sgn),v in dp.items(): H[sgn]+=v; A[sgn.count('A')]+=v
        for w,v in H.items():
            k=w.count('A')
            for i,(p,L,t) in enumerate(runs(w),1):
                for j in range(1,L+1):
                    pos=p+j # zero-based B index
                    target=w[:pos]+'A'+w[pos+1:]
                    assert H[target]*(2*t*2**(k-i))>=cap(p,j)*v,(w,target,p,j)
                    edges+=1
        for k in range(1,n):
            if n>=2**k:
                assert 32*k*(4**k-1)*A[k+1]>=3*n*A[k]
                rows+=1
    print('PASS exact literal sign-word edge inequalities',edges)
    print('PASS exact literal coefficient inequalities',rows)


if __name__=='__main__':
    p=argparse.ArgumentParser(); p.add_argument('--local',type=int,default=6);p.add_argument('--scalar',type=int,default=18);p.add_argument('--history',type=int,default=9)
    a=p.parse_args(); check_local(a.local);check_sign_words(a.scalar);check_history_counts(a.history)
