#!/usr/bin/env python3
"""Exact diagnostics for the odd-r single-pendant-path hard family.

Usage: python3 odd_prime_pendant_query_agent79.py
No third-party packages. The all-order results are analytic, not inferred
from these finite checks.
"""
from collections import Counter, defaultdict
from itertools import combinations


def intervals(word):
    p = Counter()
    for i in range(len(word)):
        y = 0
        for j in range(i, len(word)):
            y += word[j]
            p[j-i+1, y] += 1
    return p


def add(a, b, factor=1, shift=(0,0)):
    for (s,y),v in b.items():
        a[s+shift[0],y+shift[1]] += factor*v
    return a


def mul(a,b):
    c=Counter()
    for (s,y),v in a.items():
        for (t,z),w in b.items(): c[s+t,y+z] += v*w
    return c


def nz(p): return {k:v for k,v in p.items() if v}


def word(r,d=None):
    bits=[j%2 for j in range(r)]
    if d is not None:
        bits[d]^=1; bits[d+1]^=1
    return [v for a in bits for v in (a,1-a)]


def transfer(w, root=0, inner=1, leaf=0):
    """Direct connected-set enumeration via omitted intervals and arm prefixes."""
    m=len(w); total=sum(w); I=intervals(w); D=I.copy()
    D[1,inner]+=1; D[1,leaf]+=1; D[2,inner+leaf]+=1
    for a,b in [(1,root),(2,root+inner),(3,root+inner+leaf)]:
        D[a+m,b+total]+=1
        for (s,y),v in I.items(): D[a+m-s,b+total-y]+=v
    return D


def homogeneous(p,s): return tuple(p[s,y] for y in range(s+1))

# Degree, y-count coordinates. Variables x=(1,0), y=(1,1).
one=Counter({(0,0):1}); x=Counter({(1,0):1}); y=Counter({(1,1):1}); Z=Counter({(2,1):1})
g=add(y.copy(),x,-1)
S=add(add(add(one.copy(),x),Z),mul(Z,y))
M=mul(add(add(add(x.copy(),Z),mul(Z,y)),mul(Z,Z)),g)
M=Counter({k:-v for k,v in M.items()})
N=mul(add(add(add(y.copy(),Z),mul(Z,x)),mul(Z,Z)),g)
N=Counter({k:-v for k,v in N.items()})
A=mul(x,add(add(one.copy(),y),Z))
KM=mul(mul(Z,g),mul(add(one.copy(),x),add(one.copy(),x)))
KN=mul(mul(add(one.copy(),x),g),add(add(add(mul(Z,y),Z),x),y,-1))


def star_shift(p, s, y): return Counter({(s-u,y-v):w for (u,v),w in p.items()})


def algebra():
    den=add(one.copy(),Z)
    assert nz(mul(den,KM))==nz(add(M.copy(),mul(A,star_shift(N,6,3))))
    assert nz(mul(den,KN))==nz(add(N.copy(),mul(A,star_shift(M,6,3))))
    assert sorted({s for (s,y),v in KM.items() if v})==[3,4,5]
    assert sorted({s for (s,y),v in KN.items() if v})==[2,3,4,5]


def check_family(r, exhaustive_fixed=False):
    assert r>=3 and r%2==1
    D=[]; base=transfer(word(r)); C=None
    # Verify the path identity before transfer, independently of the full deck identity.
    I0=intervals(word(r)); const=mul(mul(g,g),add(Z.copy(),one,-1)); den=add(one.copy(),Z)
    for d in range(r-1):
        w=word(r,d); e=r-d-2; sign=(-1)**d
        delta=add(intervals(w),I0,-1)
        rhs=add(add(const.copy(),M,sign,(2*d,d)),N,sign,(2*e,e))
        assert nz(mul(den,delta))==nz(rhs),('interval',r,d)
        deck=transfer(w)
        cd=add(add(deck.copy(),KM,-sign,(2*d,d)),KN,-sign,(2*e,e))
        if C is None:C=cd
        else: assert nz(C)==nz(cd),('full identity',r,d)
        D.append(deck)
    k=(r-1)//2; n=2*r+3; H=2*k
    cols=[tuple(homogeneous(p,s) for p in D) for s in range(1,n+1)]
    odd_supports=[]
    for s,col in enumerate(cols,1):
        common=homogeneous(C,s)
        supp=[d for d,v in enumerate(col) if v!=common]
        assert len(supp)<=4, (r,s,supp)
        if len(supp)==4:
            assert s%2==1
            classes=defaultdict(list)
            for d in supp:classes[col[d]].append(d)
            assert sorted(map(len,classes.values()))==[2,2]
            odd_supports.append(s)
        else:
            assert len(supp)<=3
    L=lambda i:i
    R=lambda i:2*k-1-i
    for i in range(k-1):
        O=cols[2*i+4] # size 2i+5
        assert O[L(i)]==O[R(i+1)]!=O[R(i)]==O[L(i+1)]
        assert O[L(i)]!=homogeneous(C,2*i+5) and O[R(i)]!=homogeneous(C,2*i+5)
        E=cols[2*i+3] # size 2i+4
        vals=[E[L(i)],E[R(i)],E[R(i+1)],E[L(i+1)]]
        assert len(set(vals))==4
        assert E[L(i+1)]==homogeneous(C,2*i+4)
    # Explicit nonadaptive optimum: two adjacent odd queries per block of 3 cells.
    selected=[]; t=k//3
    for j in range(t): selected += [6*j+5,6*j+7]
    if k%3==1: selected += [2*(k-1)+5] # central odd query
    if k%3==2: selected += [2*(3*t)+4] # left even query on last pair
    assert len(selected)==(H+1)//3
    assert len(set(tuple(cols[s-1][d] for s in selected) for d in range(H)))==H
    # Exact adaptive upper: disjoint odd pair tests then a final even or central odd.
    partitions=[]
    for col in cols:
        masks=defaultdict(int)
        for d,v in enumerate(col):masks[v]|=1<<d
        part=tuple(sorted(masks.values()))
        if part not in partitions:partitions.append(part)
    if exhaustive_fixed:
        from functools import lru_cache
        @lru_cache(None)
        def optimum(mask):
            if mask.bit_count()<=1:return 0
            best=H
            for part in partitions:
                sub=[mask&p for p in part if mask&p]
                if len(sub)>1:best=min(best,1+max(optimum(u) for u in sub))
            return best
        assert optimum((1<<H)-1)==(k+1)//2
        # All distinct query partitions, every budget through optimum.
        for q in range((H+1)//3+1):
            best=0
            for choices in combinations(range(len(partitions)),q):
                cells=[(1<<H)-1]
                for i in choices:
                    cells=[c&p for c in cells for p in partitions[i] if c&p]
                best=max(best,len(cells))
            assert best==min(H,3*q+1),(r,q,best)
    return len(odd_supports),len(partitions)


def graph_masks(p):
    n=p+2; adj=[0]*n
    edges=[(i,(i+1)%p) for i in range(p)]+[(0,p),(p,p+1)]
    for a,b in edges:adj[a]|=1<<b;adj[b]|=1<<a
    ans=[]
    for mask in range(1,1<<n):
        seen=mask&-mask; front=seen
        while front:
            u=front&-front;front-=u
            more=adj[u.bit_length()-1]&mask&~seen
            seen|=more;front|=more
        if seen==mask:ans.append((mask,mask.bit_count()))
    return ans


def reflect(mask,p):
    a=mask&((1<<0)|(1<<p)|(1<<(p+1)))
    for i in range(1,p):a|=((mask>>i)&1)<<(p-i)
    return a


def check_universal(p):
    n=p+2; masks=graph_masks(p); moment_seen={}; seen={}; cnt=0
    for b in range(1<<n):
        if b>reflect(b,p):continue
        cnt+=1; w=[b>>i&1 for i in range(1,p)]
        root=b&1; inner=b>>p&1; leaf=b>>(p+1)&1
        direct=Counter((s,(mask&b).bit_count()) for mask,s in masks)
        assert nz(direct)==nz(transfer(w,root,inner,leaf))
        key=tuple(direct[s,y] for s in range(1,n+1) for y in range(s+1))
        assert key not in seen,(p,b,seen.get(key));seen[key]=b
        F=tuple(sum(y*direct[s,y] for y in range(s+1)) for s in range(1,n+1))
        marginal=(root,inner,leaf,tuple(w[i]+w[-i-1] for i in range(len(w)//2)))
        assert F not in moment_seen or moment_seen[F]==marginal
        moment_seen[F]=marginal
    return cnt,len(masks),len(moment_seen)


def main():
    algebra()
    for r in range(3,18,2):
        print('family',r,check_family(r,exhaustive_fixed=r<=13),flush=True)
    for r in [21,31,51,101]:
        print('family',r,check_family(r),flush=True)
    for p in [5,7,11,13]:
        print('universal',p,check_universal(p),flush=True)
    print('PASS: algebra, exact interval/graph deck identities, response partitions, finite optimum and direct masks')

if __name__=='__main__':main()
