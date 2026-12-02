#!/usr/bin/env python3
"""Exact regression of all-even-distance support rigidity and interval words."""
from fractions import Fraction as Q
from random import Random
from itertools import product

def params(K,w):
    a=(w-1)//K+1;r=(w-1)%K
    if r==0:
        S=[K*j for j in range(a)];p=2*K
        pts=[(K*j,K*(j%2)) for j in range(a)]
        beta=Q(a,2*K)
    else:
        S=[K*j+d for j in range(a) for d in (0,r)]
        p=2*(K*(a+1)-r)
        pts=[(K*j,(K*j+2*K*s)%p) for j in range(a) for s in range(a-j)]
        pts += [(K*j+r,(2*K*a-K*j-r+2*K*s)%p) for j in range(a) for s in range(j+1)]
        beta=Q(a*(a+1),p)
    return a,r,S,p,pts,beta

def kernel(K,x,y):return 2*max(K-abs(x-y),0)

def check_interpolation(K,w,m):
    a,r,S,p,pts,beta=params(K,w)
    get=lambda y:m[y] if 0<=y<w else 0
    F=[sum(kernel(K,x,y)*m[y] for y in range(w)) for x in range(w)]
    for s,t in zip(S,S[1:]):
        g=t-s
        for d in range(1,g):
            v=g*F[s+d]-(g-d)*F[s]-d*F[t]
            z=2*sum((g*min(d,e)-d*e)*(2*get(s+e)-get(s+e-K)-get(s+e+K)) for e in range(1,g))
            assert v==z,(K,w,s,d,v,z)
    return F

def advance(word):
    idx=[i for i,c in enumerate(word) if c!='P']
    if not idx:return ''
    ans='P' if word[idx[0]]=='O' else 'O'
    for i,j in zip(idx,idx[1:]):
        assert j-i in (1,2)
        x,y=word[i],word[j]
        if j==i+1:
            if x==y=='N':raise ValueError('NN')
            gap=int(x==y=='O')
        else:
            gap=int(x=='O')+int(y=='O')
            if gap==2:raise ValueError('OPO')
        ans+='N'*gap+('P' if y=='O' else 'O')
    return ans

def check_words(a):
    x='O'*(a+1)
    for i in range(2*a-1):x=advance(x)
    assert 'N' in x
    for l in range(1,a):
        x='N'+'O'*l+'N'
        for i in range(2*l-1):x=advance(x)
        assert x=='OPO',(a,l,x)
        try:advance(x)
        except ValueError:pass
        else:raise AssertionError((a,l))
    x='N'+'O'*a+'N'
    for i in range(2*a-1):x=advance(x)
    assert x=='OPO'

def periodic_check(K,w):
    a,r,S,p,pts,beta=params(K,w)
    assert len(pts)==p*beta and len(set(pts))==len(pts)
    for i,(y,x) in enumerate(pts):
        for z,t in pts[i+1:]:
            d=(x-t)%p;assert abs(y-z)+min(d,p-d)>=2*K,(K,w,y,x,z,t)
    assert p>=2*K
    m=[sum(y==z for z,x in pts) for y in range(w)]
    F=check_interpolation(K,w,m)
    assert all(v<=p for v in F) and all(F[s]==p for s in S)
    for i,s in enumerate(S):
        tiles=[]
        for y,x in pts:
            rad=K-abs(y-s)
            if rad<=0:continue
            j=S.index(y);label='O' if j==i else 'P' if j<i else 'N'
            tiles.append((x,rad,label))
        tiles.sort();assert tiles
        for j,(x,rad,label) in enumerate(tiles):
            y,rr,lab=tiles[(j+1)%len(tiles)];d=(y-x)%p or p
            assert d==rad+rr,(K,w,s,x,y)
            assert not (label==lab and label!='O')
        if r and i==0:
            word=''.join(t[2] for t in tiles)
            assert len(word)==a+1 and word.count('N')==1
    return len(pts)

def finite_check(K,w,n,pts):
    a,r,S,p,base,beta=params(K,w);N=n+2*K-1
    for i,(y,x) in enumerate(pts):
        assert 0<=y<w and 0<=x<n
        for z,t in pts[i+1:]:assert abs(y-z)+abs(x-t)>=2*K
    m=[sum(y==z for z,x in pts) for y in range(w)]
    F=check_interpolation(K,w,m);assert max(F)<=N
    H=sum(N-F[s] for s in S)
    off=sum(m[y] for y in range(w) if y not in S)
    assert 8*off<=(a+1)**2*H,(K,w,n,off,H)
    for s in S:
        covered=set()
        for y,x in pts:
            R=K-abs(y-s)
            if R<=0:continue
            for c in range(x-R,x+R):
                assert c not in covered;covered.add(c)
        assert len(covered)==F[s]
    return off

if __name__=='__main__':
    rng=Random(1502026);count=centers=checks=off=0
    for a in range(1,51):check_words(a)
    for K in range(1,13):
        for w in range(1,61):
            centers+=periodic_check(K,w);count+=1
            for _ in range(3):check_interpolation(K,w,[rng.randrange(100) for _ in range(w)]);checks+=1
    print('periodic cases',count,'centers',centers,'interpolation cases',checks,'word widths',50)
    for _ in range(500):
        K=rng.randrange(1,8);w=rng.randrange(1,19);n=rng.randrange(1,35)
        sites=list(product(range(w),range(n)));rng.shuffle(sites);pts=[]
        for y,x in sites:
            if all(abs(y-z)+abs(x-t)>=2*K for z,t in pts):pts.append((y,x))
        off+=finite_check(K,w,n,pts)
    print('finite random packings',500,'off-support centers',off)
