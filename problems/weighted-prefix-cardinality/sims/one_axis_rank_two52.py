#!/usr/bin/env python3
"""Finite diagnostics for the one-axis first-deficit rank-two theorem."""
from itertools import product
from collections import Counter
from random import Random
from math import comb
from tight_chain52 import compatible,max_clique

def check_strips():
    cases=0
    for d in range(2,6):
        configs=[]
        for a in range(2,d+1):
            configs.append((a,[(i,0) for i in range(d)],[(0,d+1)]+[(i,d) for i in range(1,a)],{d,d+1}))
        for m in range(1,d):
            for a in range(1,m+1):
                configs.append((a,[(i,int(i==m)) for i in range(d)],[(i,d) for i in range(a)],{d}))
        for a,low,high,must in configs:
            H=low+high;t=d+a
            for upper in range(t,t+d):
                free=[i for i in range(d,upper+1) if i not in must]
                for bits in product((False,True),repeat=len(free)):
                    S=must|{i for i,b in zip(free,bits) if b}
                    assert all(compatible(v,w,S) for i,v in enumerate(H) for w in H[:i])
                    V=[(i,s-i) for s in range(t+1,upper+1) for i in range(s+1)
                       if all(compatible((i,s-i),w,S) for w in H)]
                    assert max_clique(V,S)<=upper-t+1,(d,a,t,upper,S,V)
                    cases+=1
    return cases

def check_zero_reserve():
    states={(0,0,0)};visits=0
    for k in range(1,13):
        nxt=set()
        for x,y,C in states:
            cap=0 if k==1 else min(1,k-C) if k==2 else k-C
            for c in range(cap+1):
                A,B=x+1,y+x
                s=max(0,c-B//2);assert s<=A
                a,b=A-s,B-2*(c-s);D=C+c
                assert min(a,b)>=0 and a>=max(1,k-3)
                if k>=5:assert a+b+2*D>=9+(k-3)*(k-2)//2
                nxt.add((a,b,D));visits+=1
        states=nxt
    for k in range(16,10001):
        assert 2*(9+comb(k-2,2))>=11*(k+1)
    return visits,len(states)

def construct(D):
    c=Counter(i+j+1 for i,j in D);f=[{''},set(),set()];out=[]
    for k in range(1,max(c,default=0)+1):
        f=[{w+'a' for w in f[0]}, {w+'a' for w in f[1]}|{w+'b' for w in f[0]}, {w+'a' for w in f[2]}|{w+'b' for w in f[1]}]
        n=c[k];s=max(0,n-len(f[2])//2)
        assert s<=len(f[1]),(k,c)
        for j,count in [(1,s),(2,2*(n-s))]:
            v=sorted(f[j])[:count];assert len(v)==count
            f[j].difference_update(v);out.extend(v)
    assert len(out)<=2*len(D) and len(set(out))==len(out)
    assert all(not w.startswith(v) for i,v in enumerate(out) for j,w in enumerate(out) if i!=j)
    assert Counter({k:sum(2**w.count('a') for w in out if len(w)==k) for k in c})==Counter({k:c[k]*2**(k-1) for k in c})
    return out

def check_construct():
    rng=Random(520021);n=0
    for m in (21,22,30):
        for mode in ('small','nonflip','flip','mixed','yonly'):
            for _ in range(8):
                H=[(i,0) for i in range(m)]
                if mode=='small':
                    d=m;a=0;t=m;S=set();extra=H[:];maxsum=m+25
                elif mode=='yonly':
                    d=m;a=rng.randint(2,m);t=d+a;S={d,d+1}
                    extra=H+[(0,d+1)]+[(i,d) for i in range(1,a)];maxsum=t+25
                else:
                    d=m+1 if mode=='mixed' else m+rng.randint(2,10)
                    extra=[(i,int(i==m)) for i in range(d)]
                    if mode=='nonflip':
                        t=d;S=set()
                    else:
                        a=rng.randint(1,m);t=d+a;S={d}
                        extra += [(i,d) for i in range(a)]
                    maxsum=t+25
                assert all(compatible(v,w,S) for i,v in enumerate(extra) for w in extra[:i])
                V=[(i,s-i) for s in range(t+1,maxsum+1) for i in range(s+1)]
                rng.shuffle(V)
                for v in V[:500]:
                    if v not in extra and all(compatible(v,w,S) for w in extra):extra.append(v)
                D=set(extra);profile=Counter(i+j for i,j in D)
                assert all(profile[k]==1 for k in range(m)) and profile[m]==0
                if mode=='small' and profile[m+1]>1:continue
                construct(D);n+=1
    return n

if __name__=='__main__':
    assert check_strips()==3192
    assert check_zero_reserve()==(2033,91)
    assert check_construct()==120
    print('PASS: 3192 double-strip cut/clique cases, 2033 stock transitions, 120 literal constructions')
