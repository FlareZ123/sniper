#!/usr/bin/env python3
"""Exact local rank-two modular circuits and parity witnesses (A137).

The main classification uses the proved log-coordinate equivalence in
inactive-correction-circuits-agent137.md, independently checked against
the literal group algebra of F_p^2 for p=3,5. No dependencies.
"""
from itertools import product
from collections import Counter

def compositions(n, k, cap):
    if k == 1:
        if 0 <= n <= cap:
            yield (n,)
        return
    for a in range(max(0,n-(k-1)*cap),min(n,cap)+1):
        for rest in compositions(n-a,k-1,cap):
            yield (a,)+rest

def homogeneous(p,mult):
    # Coefficients indexed by exponent of x; y exponent implicit.
    co=[1]
    for t,n in enumerate(mult[:-1]):
        for _ in range(n):
            new=[0]*(len(co)+1)
            for i,c in enumerate(co):
                new[i]=(new[i]+t*c)%p
                new[i+1]=(new[i+1]+c)%p
            co=new
    return co

def vanishes(p,mult):
    n=sum(mult)
    if n>=2*p-1 or max(mult)>=p:
        return True
    co=homogeneous(p,mult)
    return all(not co[i] for i in range(max(0,n-p+1),min(len(co)-1,p-1)+1))

def actual_vanishes(p,mult):
    co={(0,0):1}
    for v,n in zip([(1,t) for t in range(p)]+[(0,1)],mult):
        for _ in range(n):
            new=dict(co)
            for (x,y),c in co.items():
                z=((x+v[0])%p,(y+v[1])%p)
                new[z]=(new.get(z,0)-c)%p
            co={z:c for z,c in new.items() if c}
            if not co:
                return True
    return False

def circuits(p,verify=True):
    stats=Counter(); pats=Counter(); checked=0; found=[]
    for n in range(1,2*p):
        for mult in compositions(n,p+1,p):
            v=vanishes(p,mult)
            if verify:
                assert v==actual_vanishes(p,mult),(p,mult)
            checked+=1
            if not v:
                continue
            if any(vanishes(p,mult[:i]+(m-1,)+mult[i+1:]) for i,m in enumerate(mult) if m):
                continue
            stats[n]+=1
            pats[tuple(sorted((m for m in mult if m),reverse=True))]+=1
            found.append(mult)
    return checked,stats,pats,found

def relation_rank(p,dirs):
    # F2 rank of all supports of signed zero relations of distinct indices.
    basis={}
    for signs in product((-1,0,1),repeat=len(dirs)):
        if all(sum(s*v[j] for s,v in zip(signs,dirs))%p==0 for j in (0,1)):
            x=sum((1<<i) for i,s in enumerate(signs) if s)
            while x:
                i=x.bit_length()-1
                if i not in basis:
                    basis[i]=x
                    break
                x^=basis[i]
    return len(basis)

def main():
    expected={3:{3:4,4:1,5:12},5:{5:6,6:1,8:90,9:650},7:{7:8,8:1,11:224,12:3038,13:30632}}
    for p in (3,5,7):
        checked,stats,pats,found=circuits(p,verify=p<=5)
        assert dict(stats)==expected[p]
        print(f'p={p}: checked {checked}; minimal circuits by size {sorted(stats.items())}')
        if p<=5:
            print('  patterns:',sorted(pats.items()))
            for mult in found:
                dirs=[v for v,n in zip([(1,t) for t in range(p)]+[(0,1)],mult) for _ in range(n)]
                assert relation_rank(p,dirs)==len(dirs),(p,mult)
            print('  literal signed-relation rank full for every circuit')
    for p in (3,5):
        dirs=[(1,t) for t in range(p)]+[(0,1)]
        count=0
        for scalars in product(range(1,(p+1)//2),repeat=p+1):
            vv=[(a*x%p,a*y%p) for a,(x,y) in zip(scalars,dirs)]
            assert relation_rank(p,vv)==p+1
            count+=1
        print(f'p={p}: all {count} sign-inequivalent complete-line scalar choices full rank')

if __name__=='__main__':
    main()
