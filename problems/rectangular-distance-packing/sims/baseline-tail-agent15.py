#!/usr/bin/env python3
"""Finite diagnostics for the all-width exact-tail theorem; no solver dependencies."""
from itertools import combinations

def periodic(a):
    L=2*a+1
    p=[set() for _ in range(2*L)]
    for i in range(a):
        for s in range(a-i):
            p[(2*i+4*s)%(2*L)].add(2*i)
        for s in range(i+1):
            p[(4*a-2*i-1+4*s)%(2*L)].add(2*i+1)
    return p

def boundary_checks(max_a=40):
    checks=0
    for a in range(2,max_a+1):
        p=periodic(a); T=len(p); L=T//2; w=2*a
        for k in range(T):
            assert p[(k+L)%T]=={w-1-i for i in p[k]}
            assert len({i%4 for i in p[k]})<=1
            for i in range(w):
                if (i+k)%2:
                    assert sum(r in p[c%T] for r,c in
                               [(i-1,k),(i+1,k),(i,k-1),(i,k+1)])==1
        for k in range(T):
            for ext,inside in [(-1,0),(0,-1)]:
                candidates=[q for q in range(T) if (q-k)%2 and
                            not p[(q+ext)%T]]
                assert len(candidates)==2
                a0,a1=[p[(q+inside)%T] for q in candidates]
                assert not a0&a1
                assert a0|a1==set(range((k+ext)%2,w,2))
                assert len({i%4 for i in a0})<=1 and len({i%4 for i in a1})<=1
                assert any(not p[(k+ext)%T]&p[(q+inside)%T] for q in candidates)
                checks+=1
    return checks

def maskset(w,parity):
    rows=list(range(parity,w,2))
    return [sum(1<<i for i in s) for k in range(len(rows)+1)
            for s in combinations(rows,k)
            if all(y-x>=4 for x,y in zip(s,s[1:]))]

def bitmask(s):
    return sum(1<<i for i in s)

def exact_dp(w,N):
    masks=[maskset(w,p) for p in (0,1)]
    compat={m:[x for x in masks[1-p] if not x&(m|(m<<1)|(m>>1)|(m<<2)|(m>>2))]
            for p in (0,1) for m in masks[p] if m}
    def next_masks(B,p):
        return compat[B] if B else masks[p]
    if w%2==0:
        a=w//2; pat=periodic(a); T=len(pat); L=T//2
        pp=[{(bitmask(pat[k]),bitmask(pat[(k+1)%T])) for k in range(p,T,2)}
            for p in (0,1)]
        c=[len(x) for x in pat[:L]]; D=sum(c); M=(a+1)**2//4
        base=[q*D+max(sum((c+c)[s:s+r]) for s in range(L))
              for n in range(1,N+1) for q,r in [divmod(n,L)]]
        def tight(A,B,j): return (A,B) in pp[(j-1)%2]
    else:
        a=(w+1)//2; alt={bitmask(range(0,w,4)),bitmask(range(2,w,4))}
        def tight(A,B,j): return j%2==0 and B in alt
    d={(0,0,False):0}; tested=0; improvements=0; critical_checks=0
    for j in range(N):
        e={}
        for (A,B,t),v in d.items():
            for C in next_masks(B,j%2):
                if A&C: continue
                k=(B,C,t or tight(B,C,j)); z=v+C.bit_count()
                if z>e.get(k,-1):e[k]=z
        d=e;n=j+1
        if w%2==0:
            b=base[j]; R=L*b-n*D
            v=max(d.values()); assert v>=b
            vc=max((v0 for (A,B,t),v0 in d.items() if t or tight(B,0,n)),default=-1)
            assert vc<=b
            critical_checks+=1
            if 2*M-L-R<0 or n>=a*a-4+(a%2)-2*R: assert v==b
        elif n%2==0:
            b0=n//2; b=(a*b0+1)//2; eps=(a*b0)%2
            v=max(d.values()); assert v>=b
            vc=max((v0 for (A,B,t),v0 in d.items() if t),default=-1)
            assert vc<=b
            critical_checks+=1
            if a//2-eps-2<0 or b0>=a*(a//2-eps-1)+1: assert v==b
        else:continue
        tested+=1; improvements+=v>b
    return tested,improvements,critical_checks

if __name__=='__main__':
    print('boundary phase checks',boundary_checks())
    total=[0,0,0]
    for w in range(2,15):
        r=exact_dp(w,100)
        print(w,*r)
        total=[x+y for x,y in zip(total,r)]
    print('total rectangles, genuine corrections, tight-state bounds:',*total)
