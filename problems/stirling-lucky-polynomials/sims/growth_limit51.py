#!/usr/bin/env python3
"""Exact diagnostics for the multicut Stirling displacement growth theorem.
Uses only the Python standard library. The all-order result is analytic.
"""
from fractions import Fraction as F
from collections import Counter, defaultdict
from itertools import combinations, combinations_with_replacement, product, permutations
from bisect import bisect_right
from math import comb, factorial, prod
import argparse


def stirling(n):
    if n==0:yield ();return
    for w in stirling(n-1):
        for p in range(len(w)+1):yield w[:p]+(n,n)+w[p:]


def df(n):
    return prod(range(1,2*n,2))


def multinomial(ns):
    return factorial(sum(ns))//prod(map(factorial,ns))


def types(w,cuts):
    at=defaultdict(list)
    for i,x in enumerate(w):at[x].append(bisect_right(cuts,i))
    return tuple(tuple(at[j]) for j in range(1,len(w)//2+1))


def reverse_pattern_count(pattern,lengths):
    """Product of exact numbers of allowed reverse deletion positions."""
    b=list(lengths);ans=1
    for l,r in reversed(pattern):
        if l==r:
            if b[l]<2:return 0
            ans*=b[l]-1;b[l]-=2
        else:
            if b[l]<1 or b[r]<1 or any(b[l+1:r]):return 0
            b[l]-=1;b[r]-=1
    assert not any(b)
    return ans


def carries(old,typ):
    l,r=typ
    return tuple(max(0,c+(l<=i)+(r<=i)-1) for i,c in enumerate(old))


def phase(v):
    assert tuple(sorted(v))==v
    return v.count(0)


def parameters(d,u):
    v=1/u;lam=1/(1+v*(1-v**d))
    ps=[lam*(1-v)*v**r for r in range(d,0,-1)]+[lam]
    assert all(p>0 for p in ps) and sum(ps)==1
    for k in range(d+1):
        assert sum(ps[j]*u**(d+k-2*j) for j in range(k,d+1))==lam
    return ps,lam


def phase_diagnostics():
    rows=steps=profiles=0
    for d in range(1,9):
        for u in (F(11,10),F(3,2),F(2),F(5,2)):
            ps,lam=parameters(d,u);U=u**d
            for c in combinations_with_replacement(range(4),d):
                k=phase(c);row=F(0);V=u**sum(c)
                for j,p in enumerate(ps):
                    cc=carries(c,(j,j));kk=phase(cc)
                    ratio=u**(sum(cc)-sum(c));assert ratio<=U
                    if k==kk:
                        assert j>=k and ratio==u**(d+k-2*j)
                        row+=p*ratio
                    steps+=1
                assert row<=lam;rows+=1
                for l,r in combinations(range(d+1),2):
                    cc=carries(c,(l,r));assert u**(sum(cc)-sum(c))<=U;phase(cc);steps+=1
    # Independently sum iid paths with exceptional steps and compare the
    # finite switch-event probability bound, using no entropy approximation.
    for d,n in ((1,7),(2,6),(3,5)):
        u=F(3,2);ps,lam=parameters(d,u);U=u**d
        for exceptions in ({},{1:(0,d)},{0:(0,1),n-1:(d-1,d)}):
            if any(l==r for l,r in exceptions.values()):raise AssertionError
            ordinary=[i for i in range(n) if i not in exceptions]
            hist=Counter()
            for seq in product(range(d+1),repeat=len(ordinary)):
                c=(0,)*d;p=F(1);sw=0;k=phase(c);it=iter(seq)
                for i in range(n):
                    if i in exceptions:typ=exceptions[i]
                    else:j=next(it);typ=(j,j);p*=ps[j]
                    c=carries(c,typ);kk=phase(c);sw+=kk!=k;k=kk
                hist[sw]+=p
            assert sum(hist.values())==1
            for s in range(n+1):
                lhs=sum(v for k,v in hist.items() if k<=s)
                m=min(n,s+len(exceptions))
                rhs=sum(comb(n,j) for j in range(s+1))*lam**(n-m)*U**m
                assert lhs<=rhs;profiles+=1
    print('exact balanced phase rows',rows,'transition checks',steps,'exceptional iid switch bounds',profiles,'PASS')


def intervals(pattern,i,L):
    """Short ordinary closed excursions at cut after block i (0-based)."""
    c=0;start=None;exc=False;out=[];total=sw=0
    for k,(l,r) in enumerate(pattern):
        cc=max(0,c+(l<=i)+(r<=i)-1)
        sw+=(c==0)!=(cc==0)
        if c==0 and cc>0:start=k;exc=False
        if start is not None:exc|=l!=r
        if c>0 and cc==0:
            total+=1
            if not exc and k-start+1<=2*L:
                selected=tuple(j+1 for j in range(start,k+1) if pattern[j][0]<=i)
                assert 2*len(selected)==k-start+1
                out.append((start+1,k+1,selected))
            start=None
        c=cc
    assert sw<=2*total+1
    return out,sw


def switch_diagnostic(pattern,d,L):
    q=sum(l!=r for l,r in pattern);n=len(pattern)
    c=(0,)*d;k=phase(c);sw=0
    for t in pattern:
        c=carries(c,t);kk=phase(c);sw+=kk!=k;k=kk
    K=ss=0
    for i in range(d):
        out,s=intervals(pattern,i,L);K+=len(out);ss+=s
        assert s<=2*(len(out)+q+n//(2*L+2))+1
    assert sw<=ss<=2*K+2*d*q+d*(n//(L+1))+d


def literal_parking(w):
    used=set();ds=[]
    for x in w:
        s=x
        while s in used:s+=1
        used.add(s);ds.append(s-x)
    return tuple(ds)


def stirling_ok(w):
    for x in set(w):
        i=w.index(x);j=w.index(x,i+1)
        if any(v<=x for v in w[i+1:j]):return False
    return True


def good(w,band):
    at=defaultdict(list)
    for i,x in enumerate(w):at[x].append(i)
    bad=set()
    for x,y in combinations(at,2):
        if (x-1)//band!=(y-1)//band:continue
        l,r=at[x];p,q=at[y]
        if l<p<q<r or p<l<r<q:bad|={x,y}
    return set(at)-bad


def groups(w,pattern,i,L,band):
    gs=defaultdict(list);g=good(w,band)
    for a,b,vs in intervals(pattern,i,L)[0]:
        if (a-1)//band!=(b-1)//band or not all(v in g for v in vs):continue
        gs[((a-1)//band,b-a+1,tuple(v-a for v in vs))].append(vs)
    return gs


def apply_swap(w,vs,order):
    relabel={x:y for a,b in zip(vs,order) for x,y in zip(a,b)}
    z=tuple(relabel.get(x,x) for x in w)
    assert stirling_ok(z) and literal_parking(z)==literal_parking(w)
    return z


def literal_diagnostics(maxn):
    cases=patterns=swchecks=orbits=swaps=0
    for n in range(2,maxn+1):
        ws=list(stirling(n));assert len(ws)==df(n)
        for d in range(1,min(3,n-1)+1):
            for cuts in combinations(range(2,2*n,2),d):
                ends=(0,)+cuts+(2*n,);lengths=[b-a for a,b in zip(ends,ends[1:])]
                hist=Counter(types(w,cuts) for w in ws);cases+=len(ws)
                for pattern,count in hist.items():
                    assert reverse_pattern_count(pattern,lengths)==count
                    q=sum(l!=r for l,r in pattern)
                    ns=[sum(l==r==j for l,r in pattern) for j in range(d+1)]
                    assert count*multinomial(ns)<=df(n)*comb(n,q)**(d+1)
                    patterns+=1
                    for L in (1,2):switch_diagnostic(pattern,d,L);swchecks+=1
                # All words at the smallest and largest one-cut configuration,
                # and all words for n<=5, independently test literal swaps.
                if n>5 and (d!=1 or cuts not in ((2,),(2*n-2,),(4,))):continue
                for w in ws:
                    p=types(w,cuts)
                    for i in range(d):
                        for band in {n,max(1,(n+1)//2)}:
                            gs=groups(w,p,i,2,band)
                            for vs in gs.values():
                                if len(vs)<2:continue
                                orbits+=1
                                for order in permutations(vs):apply_swap(w,vs,order);swaps+=1
    # Construct explicit multi-label and nonleaf cases using full-prefix cuts.
    for w,cut,band,size in [((2,2,3,3,6,6,7,7,1,1,4,4,5,5,8,8,9,9),8,9,2),
                            ((2,6,6,2,4,4,1,1,3,3,5,5,7,7),6,5,1)]:
        p=types(w,(cut,));cand=[vs for vs in groups(w,p,0,3,band).values() if len(vs)==2 and len(vs[0])==size]
        assert cand
        vs=cand[0];assert apply_swap(w,vs,list(reversed(vs)))!=w
    print('literal multicut cases',cases,'distinct patterns',patterns,'switch checks',swchecks,'orbit groups',orbits,'permutations',swaps,'PASS')
    print('explicit multi-label and nonleaf full-prefix swaps PASS')

if __name__=='__main__':
    ap=argparse.ArgumentParser();ap.add_argument('--max-n',type=int,default=5)
    args=ap.parse_args();phase_diagnostics();literal_diagnostics(args.max_n)
