#!/usr/bin/env python3
"""Exact polynomial regression for the marked stage adjacent-gap theorem.
Only standard library. Coefficients in (r,B_1,...,B_p), truncate in r.
Tests sample finite grids; the theorem is proved analytically in the note.
"""
from itertools import combinations, permutations, product
from math import comb, prod
from fractions import Fraction


def check(c, p, m, lim, maxcol, D):
    zero = (0,) * (p + 1)
    one = {zero: 1}
    def add(a, b, scale=1):
        a = a.copy()
        for k,v in b.items():
            a[k] = a.get(k, 0) + scale*v
            if not a[k]: del a[k]
        return a
    def mul(a,b):
        z={}
        for k,v in a.items():
            for h,w in b.items():
                if k[0]+h[0]>D: continue
                j=tuple(x+y for x,y in zip(k,h))
                z[j]=z.get(j,0)+v*w
        return {k:v for k,v in z.items() if v}
    def next_factor(row,a,b):
        return [add(mul(row[k],a),mul(row[k-1],b) if k else {})
                for k in range(maxcol+1)]
    N=m*lim+m-1
    rows=[[one]+[{} for _ in range(maxcol)]]
    for h in range(N):
        row=rows[-1]
        for _ in range(c): row=next_factor(row,one,one)
        for j in range(p):
            b={}
            for d in range(min(D,h)+1):
                k=[0]*(p+1);k[0]=d;k[j+1]=1
                b[tuple(k)]=comb(h,d)
            a=add(one,{k:v for k,v in b.items() if k[0]})
            row=next_factor(row,a,b)
        rows.append(row)
    ps=[(pi,(-1)**sum(pi[i]>pi[j] for i in range(m) for j in range(i+1,m)))
        for pi in permutations(range(m))]
    grid=list(product(range(lim+1),repeat=m))
    count=0
    for K in combinations(range(maxcol+1),m):
        vals={}
        for w in grid:
            J=[sum(w[:i+1])+i for i in range(m)]
            den=prod(w[i]+1 for i in range(1,m))
            a={}
            for pi,sign in ps:
                z=one
                for i in range(m): z=mul(z,rows[J[i]][K[pi[i]]])
                a=add(a,z,sign)
            vals[w]={k:Fraction(v,den) for k,v in a.items()}
        for ax in range(m):
            for rest in product(range(lim+1),repeat=m-1):
                inds=[rest[:ax]+(j,)+rest[ax:] for j in range(lim+1)]
                v=[vals[i] for i in inds]; dif=[]
                while v:
                    dif.append(v[0]);v=[add(b,a,-1) for a,b in zip(v,v[1:])]
                for i,x in zip(inds,dif):vals[i]=x
        for w,v in vals.items():
            assert all(x>=0 for x in v.values()), (c,p,m,K,w,v)
            for k,x in v.items():
                if x: assert sum(w)+m-1<=sum(K)+2*k[0]
            count+=len(v)
    print(f'c={c}, p={p}, m={m}, D={D}: {count} nonzero exact Newton coefficients PASS')
    return count

if __name__=='__main__':
    total=sum(check(*a) for a in [(1,1,2,4,5,4),(1,1,3,3,5,3),
                                  (0,2,3,2,4,3),(2,0,4,2,5,2),
                                  (0,1,3,3,5,3),(0,0,3,2,4,2)])
    print('Total:',total)
