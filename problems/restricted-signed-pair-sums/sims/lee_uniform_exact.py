#!/usr/bin/env python3
"""Exact certificate for the index-five first-boundary profile inequality.

Generate: python lee_uniform_exact.py --generate certificate.json
Verify (stdlib only): python lee_uniform_exact.py --verify certificate.json
The optional numerical LP solver proposes certificates; integer arithmetic
checks every leaf and every branch. A failed proposal is not a proof.
"""
import argparse
import json
import math
from fractions import Fraction
from functools import reduce


def beta(i,j):
    return min(25,i+j-1,5*((i+4)//5+(j+4)//5-1))


def delta(a):
    return min(5,2*a-1) if a<=5 else min(25,5*(2*((a+4)//5)-1))


def add(A,b,terms,rhs):
    row=[0]*len(A[0])
    for i,v in terms: row[i]+=v
    return A+[row],b+[rhs]


def constraints(a,k0,c):
    d=delta(a); nv=1+a+d-k0
    A=[]; b=[]
    def put(terms,rhs):
        row=[0]*nv
        for i,v in terms: row[i]+=v
        A.append(row); b.append(rhs)
    def s(k): return a+k-k0
    put([(0,-1)],-int(c==0))
    put([(1,1),(0,-10)],2*c+1)
    put([(a,-1)],-1)
    for i in range(1,a): put([(i+1,1),(i,-1)],0)
    put([(0,-50)]+[(i,1) for i in range(1,a+1)],10*c+6)
    put([(0,50)]+[(i,-1) for i in range(1,a+1)],-10*c-6)
    put([(s(k0+1),1),(0,-5)],c)
    put([(s(d),-1)],-1)
    for k in range(k0+1,d): put([(s(k+1),1),(s(k),-1)],0)
    for k in range(k0+1,d+1):
        for i in range(1,a+1):
            for j in range(1,i+1):
                if beta(i,j)<k: continue
                if i>1 and beta(i-1,j)>=k: continue
                if j>1 and beta(i,j-1)>=k: continue
                put([(i,1),(j,1),(s(k),-2)],0)
    put([(0,10*k0-100)]+[(s(k),2) for k in range(k0+1,d+1)],
        (20-2*k0)*c+13+d-2*k0)
    return A,b


def cases():
    for a in range(6,26):
        for k0 in range(10):
            for c in (0,3):
                A,b=constraints(a,k0,c)
                X,y=add(A,b,[(0,-1)],-8)
                if a<25:
                    yield [a,k0,c,'large'],X,y
                else:
                    for name,terms,rhs in (
                        ('ra',[(a,1)],2),
                        ('r1',[(1,-1),(0,10)],6-2*c),
                        ('s',[(a+1,-1),(0,5)],2-c)):
                        U,v=add(X,y,terms,rhs)
                        yield [a,k0,c,'large_'+name],U,v
                U,v=add(A,b,[(0,1)],7)
                yield [a,k0,c,'small'],U,v


def check_leaf(A,b,weights):
    if not weights: raise ValueError('empty Farkas certificate')
    z=[0]*len(A[0]); total=0
    for i,w in weights:
        if type(i) is not int or type(w) is not int or not 0<=i<len(A) or w<0:
            raise ValueError('invalid Farkas weight')
        total+=w*b[i]
        for j,v in enumerate(A[i]): z[j]+=w*v
    if any(z) or total>=0: raise ValueError('invalid Farkas identity')


def check_tree(A,b,tree,depth=0):
    if tree[0]=='F' and len(tree)==2:
        check_leaf(A,b,tree[1]); return 1,1,depth
    if tree[0]!='B' or len(tree)!=5: raise ValueError('invalid node')
    _,i,q,left,right=tree
    if type(i) is not int or type(q) is not int or not 0<=i<len(A[0]):
        raise ValueError('invalid integer split')
    X,y=add(A,b,[(i,1)],q); p=check_tree(X,y,left,depth+1)
    X,y=add(A,b,[(i,-1)],-q-1); r=check_tree(X,y,right,depth+1)
    return 1+p[0]+r[0],p[1]+r[1],max(p[2],r[2])


def verify(cert):
    roots=list(cases())
    if len(cert)!=len(roots): raise ValueError('incomplete root coverage')
    nodes=leaves=depth=0
    for (spec,tree),(expected,A,b) in zip(cert,roots):
        if spec!=expected: raise ValueError('root mismatch')
        n,l,d=check_tree(A,b,tree)
        nodes+=n; leaves+=l; depth=max(depth,d)
    print(f'PASS roots={len(roots)} nodes={nodes} Farkas_leaves={leaves} max_depth={depth}')


def generate():
    import numpy as np
    from scipy.optimize import linprog
    def farkas(A,b):
        M=np.vstack([np.asarray(A,dtype=np.int64).T,b])
        target=np.r_[np.zeros(len(A[0])),-1]
        res=linprog(np.ones(len(b)),A_eq=M,b_eq=target,bounds=(0,None),method='highs')
        if res.status!=0: raise RuntimeError(('dual failure',res.status))
        idx=[i for i,y in enumerate(res.x) if y>1e-10]
        def exact(rat):
            den=math.lcm(*(x.denominator for x in rat))
            weights=[int(x*den) for x in rat]
            g=reduce(math.gcd,weights,0)
            if not g: return None
            out=[[i,w//g] for i,w in zip(idx,weights) if w]
            try: check_leaf(A,b,out)
            except ValueError: return None
            return out
        out=exact([Fraction(float(res.x[i])).limit_denominator(10**7) for i in idx])
        if out is not None: return out
        import sympy as sp
        sol=sp.Matrix(M[:,idx]).gauss_jordan_solve(sp.Matrix(target.astype(int)))[0]
        out=exact([Fraction(int(x.p),int(x.q)) for x in sol])
        if out is None: raise RuntimeError('exact dual failure')
        return out
    def solve(A,b):
        n=len(A[0]);res=linprog(np.zeros(n),A_ub=A,b_ub=b,bounds=[(None,None)]*n,method='highs')
        if res.status==2: return ['F',farkas(A,b)]
        if res.status!=0: raise RuntimeError(('primal status',res.status))
        fr=[(min(v-math.floor(v),math.ceil(v)-v),i) for i,v in enumerate(res.x)]
        if max(fr)[0]<1e-6:
            raise RuntimeError(('possible integer witness (not certified)',res.x.tolist()))
        i=0 if fr[0][0]>1e-6 else max(fr,key=lambda z:(z[0],-z[1]))[1]
        q=math.floor(res.x[i]);X,y=add(A,b,[(i,1)],q); U,v=add(A,b,[(i,-1)],-q-1)
        return ['B',i,q,solve(X,y),solve(U,v)]
    cert=[]
    for spec,A,b in cases():
        tree=solve(A,b); check_tree(A,b,tree); cert.append([spec,tree])
    verify(cert); return cert


if __name__=='__main__':
    p=argparse.ArgumentParser();g=p.add_mutually_exclusive_group(required=True)
    g.add_argument('--generate');g.add_argument('--verify');args=p.parse_args()
    if args.generate:
        cert=generate()
        with open(args.generate,'w',encoding='utf-8') as f: json.dump(cert,f,separators=(',',':'))
    else:
        with open(args.verify,encoding='utf-8') as f: verify(json.load(f))
