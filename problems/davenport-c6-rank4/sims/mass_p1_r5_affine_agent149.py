"""Exact multivariate affine-hyperplane count-grid exclusion for #5778 (A149).

Uses A44's inherited necessary stock templates and arbitrary-Q Fourier lemma.
A rational branching tree is specialized away from an explicitly collected
set of bad primes, which are then replayed over their actual prime fields.
Every accepted branch uses an exact integer or modular forbidden-row dual.
A residual is reported, not silently counted as an exclusion.
"""
import argparse
import json
from collections import Counter
from math import gcd
import numpy as np
from mass_p1_three_exceptions_agent44 import ES, modbad, primes
from mass_p1_multi_value44 import comps
from mass_p1_general_R5_templates44 import gen
from mass_p1_any_profile44 import grid_any as grid
from mass_p1_three_values44 import cert_dual


def specs(E, ds, g, cap, sole, cmax=2):
    q = sum(d[3] for d in ds)
    ms = tuple(m for d in ds for m in d[6])
    ts = E + tuple(E[i] for i,d in enumerate(ds) for m in d[6])
    if sole:
        h = 2*q-2-ds[g][0]
        if h >= 1:
            ns = tuple(0 if i==g else d[0] for i,d in enumerate(ds))+ms
            assert sum(ns)==h+6
            yield ns,ts,(1+h)%2,E[g],tuple(range(1,h))
    for C in range(max(1,q-1),cmax+1):
        for s in comps(C+1-q,4):
            if any(x>y for x,y in zip(s,cap)):
                continue
            ns=tuple(d[0]+2*s[i] for i,d in enumerate(ds))+ms
            assert sum(ns)==2*C+6
            yield ns,ts,1,None,tuple(2*h for h in range(1,C))


def primitive(v):
    v=tuple(map(int,v))
    g=gcd(*v)
    if not g:
        return v
    s=1 if next(x for x in v if x)>0 else -1
    return tuple(s*x//g for x in v)


def pf(n):
    return {p for p in primes(abs(int(n))) if p>=11} if n else set()


def vmax(V):
    return max(abs(int(x)) for x in V.flat)


def initspace(ms,p):
    k=len(ms)
    V=np.zeros((k,k),dtype=np.int64)
    V[:-1,:-1]=np.eye(k-1,dtype=np.int64)*ms[-1]
    V[-1,:-1]=-np.array(ms[:-1])
    V[-1,-1]=-1
    if p:
        return V*pow(ms[-1],-1,p)%p,1
    return V,ms[-1]


def child(V,D,h,p):
    k=next(i for i,x in enumerate(h[:-1]) if x)
    h=np.array(h,dtype=np.int64)
    a=int(h[k])
    keep=[i for i in range(len(h)) if i!=k]
    assert 2*vmax(V)*vmax(h)<2**62
    W=V[:,keep]*a-V[:,k,None]*h[keep]
    if p:
        W%=p
        inv=pow(a,-1,p)
        assert vmax(W)*inv<2**62
        return W*inv%p,1
    DD=D*a
    if DD<0:
        W=-W
        DD=-DD
    z=gcd(DD,*W.ravel().tolist())
    return W//z,DD//z


def forbidden(ds,cap,V,D,p):
    k=0
    bad=[]
    one=np.zeros(V.shape[1],dtype=np.int64)
    one[-1]=D
    for i,d in enumerate(ds):
        groups=d[6]
        vs=V[k:k+len(groups)]
        k+=len(groups)
        for j,m in enumerate(groups):
            bad.append(vs[j]-one)  # exceptions differ from common 1
            if m>=2:
                bad.append(vs[j])  # repeated zero gives zero pair
            if d[0] or cap[i]:
                bad.append(vs[j]+one)
            for l in range(j):
                bad.append(vs[j]+vs[l])
    if p:
        bad=[x%p for x in bad]
    return any(not np.any(x) for x in bad) or len({tuple(x) for x in V})<3


def best_dual(E,ds,g,cap,sole,V,D,p=0,cmax=2):
    best=None
    for spec in specs(E,ds,g,cap,sole,cmax):
        ns,ts,par,hit,targets=spec
        X,As=grid(E,ns,ts,par,hit)
        assert 32*(vmax(V)+D)<2**62
        L=X[:,4:]@V
        L[:,-1]+=X[:,:4].sum(axis=1)*D
        eqs=np.repeat(L[:,None,:],len(targets),axis=1)
        eqs[:,:,-1]-=np.array(targets,dtype=np.int64)*D
        if p:
            eqs%=p
        ids=np.flatnonzero(np.all(eqs==0,axis=2).any(axis=1))
        assert 0 not in ids
        hypers=[]
        for rs in eqs:
            hs=set()
            for v in rs:
                if not np.any(v[:-1]):
                    continue
                if p:
                    a=next(int(x) for x in v if x)
                    inv=pow(a,-1,p)
                    assert vmax(v)*inv<2**62
                    hs.add(tuple((v*inv%p).tolist()))
                else:
                    hs.add(primitive(v))
            hypers.append(hs)
        wt=np.array([len(h) for h in hypers],dtype=np.int64)
        for Q,A in As:
            M=A[:,ids]
            if p:
                M=M%p
            direct=np.flatnonzero(np.all(M==0,axis=1))
            candidates=[]
            if len(direct):
                S=A[direct]
                if p:
                    S=S%p
                rank=(S!=0)@wt
                candidates=[(S[j],1) for j in np.argsort(rank,kind='stable')[:5]]
            elif len(ids)<100 and ((p>=2**31) or modbad(M,p or 65537)):
                ans=cert_dual(M,p)
                if ans:
                    rhs,c=ans
                    row=sum((int(v)*A[j].astype(object) for j,v in c.items()),
                            np.zeros(A.shape[1],dtype=object))
                    if p:
                        row=row%p
                    candidates=[(row,rhs)]
            for row,rhs in candidates:
                assert rhs and row[0]==rhs and all(row[i]==0 for i in ids)
                ix=np.flatnonzero(row)
                hs=set().union(*(hypers[i] for i in ix if i))
                if best is None or len(hs)<len(best[0]):
                    best=(hs,eqs,ix,rhs,spec,Q)
            if best is not None and not best[0]:
                return best
        if best is not None and len(best[0])<=1:
            return best
    return best


def solve(E,ds,g,cap,sole,p=0,cmax=2,limit=10000):
    ms=tuple(m for d in ds for m in d[6])
    V,D=initspace(ms,p)
    ex=set()
    stats=Counter()
    bad=[]
    cache=set()
    def visit(V,D):
        key=(D,tuple(V.ravel().tolist()))
        if key in cache:
            return
        cache.add(key)
        stats['nodes']+=1
        if stats['nodes']>limit:
            raise RuntimeError('node limit')
        assert vmax(V)+D<2**60
        if forbidden(ds,cap,V,D,p):
            stats['forbidden']+=1
            return
        if not p:
            ex.update(pf(D))
        ans=best_dual(E,ds,g,cap,sole,V,D,p,cmax)
        if ans is None:
            bad.append((V.tolist(),D))
            stats['unresolved']+=1
            return
        hs,eqs,ix,rhs,spec,Q=ans
        if not p:
            ex.update(pf(rhs))
            for i in ix:
                if i:
                    for v in eqs[i]:
                        z=gcd(*v.tolist())
                        if z:
                            ex.update(pf(z))
            for h in hs:
                ex.update(pf(next(x for x in h[:-1] if x)))
        stats['certificates']+=1
        if not hs:
            stats['terminal']+=1
        for h in sorted(hs):
            W,DD=child(V,D,h,p)
            visit(W,DD)
    visit(V,D)
    return bad,stats,ex


def all_cases(shape,groups):
    E=ES[shape]
    cases=[c for c in gen(E) if sum(len(d[6]) for d in c[0])>=3]
    assert len(cases)==(54,40,158,80)[shape]
    assert sum(sum(len(d[6]) for d in c[0])==3 for c in cases)==(34,25,98,50)[shape]
    assert not any(c[3] for c in cases)
    return [(i,c) for i,c in enumerate(cases) if sum(len(d[6]) for d in c[0])==groups]


def run_case(shape,i,case,cmax,limit):
    E=ES[shape]
    bad,stats,ex=solve(E,*case,cmax=cmax,limit=limit)
    field_bad=[]
    field_stats={}
    if not bad:
        for p in sorted(ex):
            b,s,_=solve(E,*case,p=p,cmax=cmax,limit=limit)
            field_stats[p]=dict(s)
            if b:
                field_bad.append((p,b))
    return dict(shape=shape,case=i,description=case,rational=bad,
                exceptional=sorted(ex),fields=field_bad,
                stats=dict(stats),field_stats=field_stats)


def main():
    parser=argparse.ArgumentParser()
    parser.add_argument('--shape',type=int,required=True,choices=range(4))
    parser.add_argument('--groups',type=int,default=3,choices=(3,5))
    parser.add_argument('--case',type=int,action='append')
    parser.add_argument('--cmax',type=int,default=2,choices=(2,3,4))
    parser.add_argument('--limit',type=int,default=10000)
    parser.add_argument('--require-closed',action='store_true')
    a=parser.parse_args()
    cases=all_cases(a.shape,a.groups)
    if a.case is not None:
        assert set(a.case)<={i for i,c in cases}
        cases=[(i,c) for i,c in cases if i in a.case]
    closed=0
    for i,c in cases:
        r=run_case(a.shape,i,c,a.cmax,a.limit)
        closed+=int(not r['rational'] and not r['fields'])
        print(json.dumps(r,sort_keys=True),flush=True)
    print('SUMMARY',a.shape,a.groups,closed,len(cases),flush=True)
    if a.require_closed:
        assert closed==len(cases)


if __name__=='__main__':
    main()
