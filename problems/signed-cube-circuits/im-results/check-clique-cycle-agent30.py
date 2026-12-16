#!/usr/bin/env python3
"""Exact regression of clique-cycle port-transfer formula on explicit cubes."""
from collections import Counter
from itertools import product,combinations
from fractions import Fraction
from math import comb
# The previous independent integer null-ray implementation is shared.
import importlib.util
from pathlib import Path
_spec=importlib.util.spec_from_file_location('two_port',Path(__file__).with_name('check-two-port-clique-circuits-agent30.py'))
_module=importlib.util.module_from_spec(_spec);_spec.loader.exec_module(_module)
null_ray,addprod=_module.null_ray,_module.addprod


def clique(alpha,beta,w,t):
    m=len(w);out=Counter();lines=Counter()
    if t==1:
        lines[comb(m+2,2)-1]+=1
        for i in range(1,m):lines[comb(i+2,2)+comb(m-i,2)]+=comb(m,i)
        out.update(lines);out[1+comb(m,2)]+=1
        return out,lines
    for z in product(range(2),repeat=m):
        i=z.count(0);j=m-i
        A=alpha+sum(v for v,k in zip(w,z) if k==0)
        B=beta+sum(v for v,k in zip(w,z) if k==1)
        e=comb(i+1,2)+comb(j+1,2)
        bal=A+B*t==0
        out[e+int(bal)]+=1
        if bal:lines[e+1]+=1
    for z in product(range(3),repeat=m):
        k=z.count(2)
        if not k:continue
        i=z.count(0);j=z.count(1)
        A=alpha+sum(v for v,l in zip(w,z) if l==0)
        B=beta+sum(v for v,l in zip(w,z) if l==1)
        C=sum(v for v,l in zip(w,z) if l==2)
        u=-(A+B*t)/C
        if u not in (0,1,t):out[1+comb(i+1,2)+comb(j+1,2)+comb(k,2)]+=1
    return out,lines


def transfer(alpha,beta,w,ratios,normal):
    L=len(ratios);N=Counter()
    for rs in product(*ratios):
        t=normal
        for r in rs:t*=r
        N[t]+=1
    candidates={Fraction(1)}|set(N)
    for z in product(range(2),repeat=len(w)):
        A=alpha+sum(v for v,k in zip(w,z) if k==0)
        B=beta+sum(v for v,k in zip(w,z) if k==1)
        candidates.add(-Fraction(A,B))
    out=Counter()
    for t in candidates:
        C,R=clique(alpha,beta,w,t)
        P1=Counter({L+int(t==1):N[t]});bad=L*(2**(L-1)-N[t])
        if t==1:P1[L]+=bad
        addprod(out,C,P1)
        if t!=1:addprod(out,R,Counter({L-1:bad}))
    return +out


def test(ell,m,weights):
    # Cycle of two-sets: consecutive edges of a coordinate cycle.
    cycle=[(1<<i)|(1<<((i+1)%ell)) for i in range(ell)]
    x,y=cycle[0],cycle[1]; center=2
    private=[center|(1<<j) for j in range(ell,ell+m)]
    E=cycle+private; n=len(weights);row={}
    for j,u in enumerate(E):
        for i,w in enumerate(weights):
            v=u^(1<<i);r=row.setdefault(v,[0]*len(E));r[j]=(-1)**((u&((1<<i)-1)).bit_count())*w
    rs=[r for r in row.values() if sum(bool(x) for x in r)>1]
    path=[0]+list(range(ell-1,0,-1));ratios=[]
    for i,j in zip(path,path[1:]):
        r=[-Fraction(z[i],z[j]) for z in rs if z[i] and z[j]];assert len(r)==2;ratios.append(r)
    r=row[center];norm=Fraction(r[0],r[1]);w=[v*v for v in r[ell:]]
    P=transfer(r[0]**2,r[1]**2,w,ratios,norm)
    found=set();Y=Counter()
    for inds in combinations(range(len(rs)),len(E)-1):
        v=null_ray([rs[i] for i in inds],len(E))
        if v is None:continue
        miss=tuple(i for i,r in enumerate(rs) if sum(x*y for x,y in zip(v,r))==0)
        if miss not in found:found.add(miss);Y[len(miss)]+=1
    assert P==Y,(ell,m,weights,P,Y)
    print(ell,m,weights,sum(P.values()),dict(sorted(P.items())),flush=True)


if __name__=='__main__':
    for ell,m in [(4,1),(4,2),(4,3),(5,1),(5,2),(6,1)]:
        n=ell+m
        for w in [[1]*n,list(range(1,n+1))]:test(ell,m,w)
