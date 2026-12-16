#!/usr/bin/env python3
"""Symmetric exact moment certificate for normalized weighted star covers.
Generate with SciPy; replay with standard library integer arithmetic.
"""
from collections import Counter
from itertools import combinations, combinations_with_replacement, permutations
from functools import lru_cache
import argparse, json, gzip


def inds(mask):
    while mask:
        q = mask & -mask
        yield q.bit_length()-1
        mask ^= q


def build(n, degree):
    types = [(i,i) for i in range(n)] + list(combinations(range(n),2))
    d = len(types); ti = {x:i for i,x in enumerate(types)}
    group = [tuple(ti[tuple(sorted((p[i],p[j])))] for i,j in types) for p in permutations(range(n))]
    # Each sorted monomial is encoded by a base-(d+1) positive-digit integer.
    base=d+1
    def enc(k):
        x=0
        for i in k: x=x*base+i+1
        return x
    def canonical(k): return index[enc(k)]
    index={}; reps=[]
    for klen in range(degree+1):
        for k in combinations_with_replacement(range(d),klen):
            v=enc(k)
            if v in index: continue
            num=len(reps);reps.append(k)
            for p in group:
                index[enc(sorted(p[j] for j in k))]=num
        print('degree',klen,'orbits',len(reps),'index',len(index),flush=True)
    @lru_cache(None)
    def star(mask):
        if not mask: return ((),)
        v=(mask&-mask).bit_length()-1;r=mask^(1<<v);out=[]
        for tail in star(r):out.append(tuple(sorted((ti[v,v],*tail))))
        s=r
        while s:
            h=tuple(ti[tuple(sorted((v,j)))] for j in inds(s))
            for tail in star(r^s):out.append(tuple(sorted((*h,*tail))))
            s=(s-1)&r
        for u in inds(r):
            rr=r^(1<<u);s=rr
            while s:
                h=(ti[tuple(sorted((u,v)))],*(ti[tuple(sorted((u,j)))] for j in inds(s)))
                for tail in star(rr^s):out.append(tuple(sorted((*h,*tail))))
                s=(s-1)&rr
        return tuple(out)
    c=[0]*len(reps)
    for k in star((1<<n)-1):c[canonical(k)]+=1
    rows=[{0:1}]
    idxs=[[j for j,t in enumerate(types) if i in t] for i in range(n)]
    for k in reps:
        if len(k)>=degree:break
        ki=canonical(k);seen=set()
        for js in idxs:
            cols=tuple(sorted(canonical(tuple(sorted((*k,j)))) for j in js))
            if cols in seen:continue
            seen.add(cols);row=Counter(cols);row[ki]-=1;rows.append(dict(row))
    # Pair restrictions: normalized two-vertex cover weight is >=3/4.
    # Expand the restored singleton portions in original incidence types.
    from itertools import product
    inequalities=[];seen=set()
    for vertices in combinations(range(n),2):
        mask=sum(1<<i for i in vertices)
        def choices(j):
            u,v=types[j]
            if u!=v:return (j,)
            return (j,)+tuple(ti[tuple(sorted((u,k)))] for k in range(n) if k not in vertices)
        poly=Counter()
        for k in star(mask):
            for h in product(*(choices(j) for j in k)):
                poly[tuple(sorted(h))]+=1
        for k in reps:
            if len(k)>degree-2:break
            row=Counter({canonical(k):3})
            for h,val in poly.items():row[canonical(tuple(sorted((*k,*h))))]-=4*val
            sig=tuple(sorted((j,v) for j,v in row.items() if v))
            if sig and sig not in seen:seen.add(sig);inequalities.append(dict(sig))
    print('model',n,degree,'cols',len(c),'rows',len(rows),'ineq',len(inequalities),'covers',sum(c),flush=True)
    return c,rows,inequalities


def exact(c,rows,ineq,data):
    scale=data['scale']; assert type(scale) is int and scale>0
    resid=[-scale*x for x in c];seen=set();z0=0
    for i,v in data['dual']:
        assert type(i) is int and type(v) is int and 0<=i<len(rows) and i not in seen
        seen.add(i)
        if i==0:z0=v
        for j,a in rows[i].items():resid[j]+=a*v
    seen=set()
    for i,v in data.get('duali',[]):
        assert type(i) is int and type(v) is int and v<=0 and 0<=i<len(ineq) and i not in seen
        seen.add(i)
        for j,a in ineq[i].items():resid[j]+=a*v
    bound=z0-sum(max(0,x) for x in resid)
    assert bound==data['bound']
    return bound


def main():
    p=argparse.ArgumentParser();p.add_argument('n',type=int);p.add_argument('degree',type=int);p.add_argument('path');p.add_argument('--verify',action='store_true');p.add_argument('--target',type=float);args=p.parse_args()
    c,rows,ineq=build(args.n,args.degree)
    if args.verify:
        op=gzip.open if args.path.endswith('.gz') else open
        with op(args.path,'rt') as f:data=json.load(f)
    else:
        import numpy as np
        from scipy.optimize import linprog
        from scipy.sparse import coo_matrix
        def sparse(rr):
            ii=[];jj=[];vv=[]
            for i,row in enumerate(rr):
                for j,a in row.items():
                    if a:ii.append(i);jj.append(j);vv.append(a)
            return coo_matrix((vv,(ii,jj)),shape=(len(rr),len(c))).tocsr()
        M=sparse(rows);rhs=np.zeros(len(rows));rhs[0]=1
        N=sparse(ineq) if ineq else None
        if args.target is None:
            res=linprog(np.array(c),A_eq=M,b_eq=rhs,A_ub=N,b_ub=np.zeros(len(ineq)) if ineq else None,bounds=(0,1),method='highs',options={'time_limit':300})
            print('LP',res.success,res.message,res.fun,flush=True)
            if not res.success:raise RuntimeError('optimizer failed')
            z=res.eqlin.marginals;u=res.ineqlin.marginals if ineq else []
        else:
            from scipy.sparse import hstack
            m=len(rows);b=len(ineq)
            T=hstack([M.T,-M.T]+([-N.T] if b else []),format='csr')
            bounds=[(0,None)]*(2*m+b);bounds[0]=(args.target,args.target);bounds[m]=(0,0)
            costs=np.ones(2*m+b);costs[2*m:]=4
            res=linprog(costs,A_ub=T,b_ub=np.array(c),bounds=bounds,method='highs',options={'time_limit':300})
            print('DUAL',res.success,res.message,res.fun,flush=True)
            if not res.success:raise RuntimeError('optimizer failed')
            z=res.x[:m]-res.x[m:2*m];u=-res.x[2*m:]
        scale=10**8;dual=[(i,int(round(v*scale))) for i,v in enumerate(z) if round(v*scale)]
        resid=[-scale*x for x in c]
        for i,v in dual:
            for j,a in rows[i].items():resid[j]+=a*v
        duali=[(i,min(0,int(round(v*scale)))) for i,v in enumerate(u) if round(v*scale)<0] if ineq else []
        for i,v in duali:
            for j,a in ineq[i].items():resid[j]+=a*v
        bound=dict(dual).get(0,0)-sum(max(0,x) for x in resid)
        data=dict(n=args.n,degree=args.degree,restrictions=True,max_restriction=2,scale=scale,dual=dual,duali=duali,bound=bound)
        with open(args.path,'w') as f:json.dump(data,f,separators=(',',':'))
    assert (data['n'],data['degree'])==(args.n,args.degree)
    assert data.get('restrictions',False) and data.get('max_restriction',2)==2
    bound=exact(c,rows,ineq,data)
    threshold=(3999,10000) if args.n in (4,5) else (253,1000)
    assert threshold[1]*bound>=threshold[0]*data['scale']
    print('EXACT PASS',bound,data['scale'], 'ratio',bound/data['scale'],flush=True)

if __name__=='__main__':main()
