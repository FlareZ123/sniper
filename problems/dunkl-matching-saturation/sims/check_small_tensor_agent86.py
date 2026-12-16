#!/usr/bin/env python3
"""All-field local tensor ranks in all minimal surplus graphs, r=2,h=1.
Run Python 3; no dependencies. Enumeration under row/column permutations.
All recorded ranks are certified by integral unit pivots, not modular ranks.
"""
import itertools as I
import functools as F
import collections as C
import math,time

@F.lru_cache(None)
def perms(m):
    return tuple(tuple(sum(1<<p[i] for i in range(m) if x>>i&1) for x in range(1<<m)) for p in I.permutations(range(m)))

def canon(a,m):
    return min(tuple(sorted(p[x] for x in a)) for p in perms(m))

def choices(counts,k,i=0):
    if i==len(counts):
        if k==0:yield ()
        return
    for z in range(max(0,k-sum(counts[i+1:])),min(k,counts[i])+1):
        for rest in choices(counts,k-z,i+1):yield (z,)+rest

def expand(a,m,d):
    return all(sum(bool(x&mask) for x in a)>=mask.bit_count()+d for mask in range(1,1<<m))

def enumerate_cases(d):
    n=2*(2+d)+1
    S={(0,)*n}
    for m in range(1,6):
        new=set();visited=set()
        for a in S:
            vals,c=zip(*sorted(C.Counter(a).items()))
            for k in choices(c,d+1):
                b=tuple(sorted(x for x0,c0,k0 in zip(vals,c,k) for x in [x0]*(c0-k0)+[x0|(1<<(m-1))]*k0))
                if b in visited:continue
                visited.add(b)
                if expand(b,m,d):new.add(canon(b,m))
        S=new
        print('d',d,'rows',m,'canonical',len(S),'extensions',len(visited),flush=True)
    return sorted(S)

@F.lru_cache(None)
def nc(v):
    if not v:return ((),)
    return tuple(((v[0],v[i]),)+a+b for i in range(1,len(v),2) for a in nc(v[1:i]) for b in nc(v[i+1:]))

@F.lru_cache(None)
def monomial_coords(n):
    # One dummy vertex -1, paired with an old unused vertex.
    mons=sorted({tuple(sorted(a for a,b in m if a>=0)) for m in nc(tuple(range(-1,n)))})
    r=(n-1)//2
    assert len(mons)==math.comb(n,r)-math.comb(n,r-1)
    return {s:i for i,s in enumerate(mons)}

@F.lru_cache(None)
def avoid_basis(n,a):
    r=(n-1)//2;ix=monomial_coords(n)
    ans=[]
    for m in nc(tuple(i for i in range(n) if i!=a)):
        row={}
        for bits in I.product((0,1),repeat=r):
            s=tuple(sorted(e[j] for e,j in zip(m,bits)))
            if s in ix:row[ix[s]]=(-1)**sum(bits)
        ans.append(row)
    return tuple(ans)

@F.lru_cache(None)
def block(n,a,b):
    z=len(monomial_coords(n))
    return tuple({i*z+j:u*v for i,u in x.items() for j,v in y.items()} for x in avoid_basis(5,a) for y in avoid_basis(n,b))

def subtract(row,pivot,c):
    for i,v in pivot.items():
        w=row.get(i,0)-c*v
        if w:row[i]=w
        elif i in row:del row[i]

def integral_rank(rows,dim):
    pivots={};peak=1
    for src in rows:
        x=dict(src)
        while x:
            i=min(x)
            if i in pivots:subtract(x,pivots[i],x[i]);continue
            if abs(x[i])==1:
                if x[i]==-1:x={k:-v for k,v in x.items()}
                peak=max(peak,max(map(abs,x.values())))
                pivots[i]=x
            break
        if len(pivots)==dim:return dim,peak
    return len(pivots),peak

def check(d):
    n=2*(2+d)+1;dim=len(monomial_coords(5))*len(monomial_coords(n));maxpeak=1
    cases=enumerate_cases(d)
    assert len(cases)=={1:11,2:268}[d]
    for j,a in enumerate(cases):
        assert expand(a,5,d)
        assert all(sum(x>>i&1 for x in a)==d+1 for i in range(5))
        rows=I.chain.from_iterable(block(n,i,b) for b,x in enumerate(a) for i in range(5) if x>>i&1)
        rk,peak=integral_rank(rows,dim);maxpeak=max(maxpeak,peak)
        if rk!=dim:raise AssertionError((d,j,a,rk,dim))
    print('PASS d',d,'cases',len(cases),'rank',dim,'max_peak',maxpeak,flush=True)

if __name__=='__main__':
    start=time.monotonic()
    for d in (1,2):check(d)
    print('seconds',round(time.monotonic()-start,3))
