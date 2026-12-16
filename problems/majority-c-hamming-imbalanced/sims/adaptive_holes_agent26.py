#!/usr/bin/env python3
"""Direct constructions for the r=2 adaptive-hole correction (single long axis)."""
from collections import defaultdict, Counter
from itertools import product
from math import prod
def points(ds): return product(*(range(d) for d in ds))
def capacity_triangles(ds,a):
    if not ds or a==0: return []
    n,*tail=ds
    b,r=divmod(n*a,3)
    lifts=capacity_triangles(tail,r)
    used=defaultdict(set)
    out=[]
    for c,label in lifts:
        out.append(([(label,)+x for x in c],b))
        for x in c: used[x].add(label)
    for y in points(tail):
        sel=set(used[y])
        assert len(sel) in (r,r-1) or r==0
        if len(sel)<r:
            assert n-1 not in sel
            sel.add(n-1)
        seq=[x for x in range(n) if x not in sel]+sorted(sel)
        visits=[seq[i%n] for i in range(3*b)]
        for i in range(b): out.append(([(v,)+y for v in visits[3*i:3*i+3]],i))
    count=Counter(x for c,l in out for x in c)
    assert len(out)==a*prod(ds)//3
    assert all(a-1<=count[x]<=a for x in points(ds))
    assert all(len(c)==3 and len(set(c))==3 for c,l in out)
    pl=defaultdict(set)
    for c,l in out:
        assert l<n-1
        for x in c:
            assert l not in pl[x];pl[x].add(l)
    return out
def construct(ell,tail,t,p=1,A=1):
    h=ell+2;r=2;long=p*h+r;M=prod(tail)
    assert M%3==2 and all(3<=n<=ell for n in tail)
    cs=capacity_triangles(list(sorted(tail,reverse=True)),2)
    tail=tuple(sorted(tail,reverse=True))
    counts=Counter(x for c,l in cs for x in c)
    deficiency=[x for x in points(tail) if counts[x]==1]
    assert len(deficiency)==1
    w=deficiency[0]; spare=max(l for c,l in cs)+1
    assert spare<long
    colors={}; cid=0
    def add(vertices):
        nonlocal cid
        for v in vertices:
            assert v not in colors,(v,colors.get(v),cid)
            colors[v]=cid
        cid+=1
    for z in points([2]*t):
        for c,l in cs:
            add((l,i,*x,*z) for i in range(ell) for x in c)
    if t>=2:
        for z0 in points([2]*(t-2)):
            add((spare,i,*w,*z,*z0) for i in range(ell) for z in points([2,2]))
    cross=cid
    for y in points([ell,*tail,*([2]*t)]):
        occupied=[v for v in range(long) if (v,*y) in colors]
        assert len(occupied)<=2
        unused=[v for v in range(long) if v not in occupied]
        assert len(unused)>=p*h
        for i in range(p):
            block=unused[i*h:(i+1)*h]+(unused[p*h:] if i==0 else [])
            add((v,*y) for v in block)
    N=ell*M*2**t
    assert cross==(2*M//3)*2**t+2**t//4
    assert cid==p*N+cross
    dims=(long,ell,*tail,*([2]*t))
    assert len(colors)==prod(dims)
    min_deg=min(sum(colors[(v[:i]+(a,)+v[i+1:])]==c
                    for i,d in enumerate(dims) for a in range(d) if a!=v[i])
                for v,c in colors.items())+(A-1)
    assert min_deg>=A-1+h-1
    Delta=A-1+sum(d-1 for d in dims)
    majority=(Delta+1)//2==A-1+h-1
    return dict(dims=((A,)+dims if A>1 else dims),vertices=A*prod(dims),classes=cid,degree=min_deg,
                residual_upper=p*N+(2*M//3)*2**t,majority=majority)
if __name__=='__main__':
    print(construct(5,[5],2))
    print(construct(5,[5],4,A=9))
    cases=0
    for ell in range(5,9):
        for tail in ([n] for n in range(3,ell+1) if n%3==2):
            for t in range(5):
                for p in (1,2):
                    construct(ell,tail,t,p);cases+=1
        for a,b in product(range(3,ell+1),repeat=2):
            if a*b%3==2:
                for t in range(3):
                    construct(ell,[a,b],t);cases+=1
    print('PASS parameter constructions:',cases)
