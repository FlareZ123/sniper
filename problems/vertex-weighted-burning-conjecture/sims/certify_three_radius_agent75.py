#!/usr/bin/env python3
"""Exact rational certificate for the sharp asymptotic three-radius tree cover.
No external packages. The proof of completeness and rounding is in the manuscript.
"""
from functools import lru_cache
from fractions import Fraction as F

@lru_cache(None)
def size(t): return 1+sum(map(size,t))
@lru_cache(None)
def shapes(s):
    if s==1: return ((),)
    opts=sorted(t for k in range(1,s) for t in shapes(k))
    def go(start,left):
        if left==0: yield ()
        for i in range(start,len(opts)):
            t=opts[i];d=size(t)
            if d<=left:
                for z in go(i,left-d): yield (t,)+z
    return tuple(go(0,s-1))
def arm(k): return () if k==1 else (arm(k-1),)
P7=tuple(tuple(sorted(arm(j) for j in (i,6-i) if j)) for i in range(4))
TYPES=tuple(t for s in range(1,5) for t in shapes(s))+P7
SIZES=tuple(map(size,TYPES));ZERO=(0,)*len(TYPES)
assert SIZES==(1,2,3,3,4,4,4,4,7,7,7,7)

def graph(t):
    parent=[];dep=[]
    def go(t,p,d):
        v=len(parent);parent.append(p);dep.append(d)
        for c in t:go(c,v,d+1)
    go(t,-1,1);n=len(parent)
    d=[[0 if u==v else 99 for v in range(n)] for u in range(n)]
    for i,p in enumerate(parent):
        if p>=0:d[i][p]=d[p][i]=1
    for k in range(n):
      for i in range(n):
       for j in range(n):d[i][j]=min(d[i][j],d[i][k]+d[k][j])
    return d,dep

def pareto(ps):
    out=[]
    for p in sorted(set(ps),key=lambda p:(sum(p),p)):
        if not any(all(a<=b for a,b in zip(q,p)) for q in out):out.append(p)
    return tuple(out)

def add(a,b):return tuple(x+y for x,y in zip(a,b))
@lru_cache(None)
def mink(a,b):return pareto(add(p,q) for p in a for q in b)

@lru_cache(None)
def local(t,p,emit=-3):
    d,dep=graph(t);n=len(d);full=(1<<n)-1
    ext=sum(1<<i for i in range(n) if dep[i]<=p)
    st={(ext,-3):((0,0,0),)}
    for i in range(n):
      for r in range(3):
        ball=sum(1<<j for j in range(n) if d[i][j]<=r)
        e=max(-3,r-dep[i]); unit=tuple(int(j==r) for j in range(3))
        new={k:list(v) for k,v in st.items()}
        for (m,f),pp in st.items():
            key=m|ball,max(e,f)
            new.setdefault(key,[]).extend(add(c,unit) for c in pp)
        st={k:pareto(v) for k,v in new.items()}
    return pareto(c for (m,f),pp in st.items() if m==full and f>=emit for c in pp)

@lru_cache(None)
def profile(c,p):
    if c==ZERO:return ((0,0,0),)
    i=next(i for i,v in enumerate(c) if v)
    d=list(c);d[i]-=1
    return mink(profile(tuple(d),p),local(TYPES[i],p))

@lru_cache(None)
def whole(c):
    res=[]
    for p in range(3):
        unit=tuple(int(i==p) for i in range(3))
        res.extend(add(q,unit) for q in profile(c,p))
    for i,t in enumerate(TYPES):
        if not c[i]:continue
        d=list(c);d[i]-=1;d=tuple(d)
        for p in (0,1):res.extend(mink(profile(d,p),local(t,0,p)))
        for j in range(i,len(TYPES)):
            if d[j]:
                e=list(d);e[j]-=1
                res.extend(mink(mink(profile(tuple(e),1),local(t,1,1)),local(TYPES[j],1,1)))
    return pareto(res)

def evaluate(c,p):
    x,y=c;return p[2]+(p[0]-p[2])*x+(p[1]-p[2])*y

def cert(pp,target):
    assert pp
    poly=[(F(0),F(0)),(F(1),F(0)),(F(0),F(1))]
    for p in pp:
        if not poly:return True
        val=[evaluate(c,p)-target for c in poly]
        if max(val)<0:return True
        new=[]
        for i,a in enumerate(poly):
            j=(i+1)%len(poly);b=poly[j];v,w=val[i],val[j]
            if v>=0:new.append(a)
            if v*w<0:
                t=v/(v-w);new.append(tuple(x+t*(y-x) for x,y in zip(a,b)))
        poly=list(dict.fromkeys(new))
    if not poly:return True
    mid=tuple(sum(c[i] for c in poly)/len(poly) for i in range(2))
    return min(evaluate(mid,p) for p in pp)<=target

def mass(c):return sum(x*y for x,y in zip(c,SIZES))
def ge(a,b):return all(x>=y for x,y in zip(a,b))
def inc(c,i):return c[:i]+(c[i]+1,)+c[i+1:]
def test(c,m):return cert(whole(c),F(4*m,35))
def is_P7(c):
    # The hub has one child of path order 6 (not a permitted type),
    # or two path children with orders summing to 6. Only 2+4 or 3+3
    # are possible under our permitted types. A path child is rooted at an end.
    return c in ((0,0,0,2,0,0,0,0,0,0,0,0),
                 (0,1,0,0,0,0,0,1,0,0,0,0))

def generate():
    groups=[]; irreducible=[ZERO]; layer={ZERO}; tested=0
    for k in range(1,13):
        nxt={inc(c,i) for c in layer for i in range(len(c))
             if not any(ge(inc(c,i),g) for g in groups)}
        layer=set()
        for c in sorted(nxt):
            if any(ge(c,g) for g in groups):continue
            tested+=1
            if test(c,mass(c)):groups.append(c)
            else:layer.add(c);irreducible.append(c)
        if not layer:break
    assert not layer, 'finite exhaustion failed'
    assert (len(groups),len(irreducible),tested)==(96,75,170)
    special=[]
    for c in irreducible:
        if mass(c)<4 or is_P7(c):special.append(c)
        else: assert test(c,mass(c)+1),c
    assert len(special)==10
    merged=[]
    for r in special:
        for g in groups:
            c=add(r,g);assert test(c,mass(c)+1),(r,g,c)
            merged.append(c)
    assert len(merged)==960
    # A radius-three ball at hub and one per branch with depth >3 suffice.
    # All permitted branches either have <=4 vertices, or are a path on 7.
    # In a long path branch, a single radius-three ball covers the entire path.
    for c in groups+irreducible+merged:
        assert sum(x for x,t in zip(c,TYPES) if max(graph(t)[1])>3)<=5
        assert mass(c)<=42
    return groups,irreducible,special

if __name__=='__main__':
    generate()
    print('PASS: 96 removable groups, 75 irreducibles, 10 exceptional remainders, 960 absorption cases; max 43 vertices/job, <=6 radius-three balls/job')
