#!/usr/bin/env python3
"""Independent exact lifted-polynomial certificate on six five-list faces.
SciPy is used only to propose multipliers; verify() is integer arithmetic.
New constraints: monotonicity and two-sided single-list extension for all
proper target sets, and squares of aggregate intersection/exclusive masses.
"""
from itertools import combinations, combinations_with_replacement, permutations
from collections import defaultdict
from fractions import Fraction
from math import comb
import json,sys

CASES=[(),(3,),(3,5),(3,5,9),(3,5,9,17),(3,5,6)]

def poly_sum(*terms):
    z=defaultdict(int)
    for c,P in terms:
        for m,a in P.items():z[m]+=c*a
    return {m:a for m,a in z.items() if a}

def square(P):
    z=defaultdict(int)
    for m,a in P.items():
        for n,b in P.items():z[tuple(sorted(m+n))]+=a*b
    return {m:a for m,a in z.items() if a}

def setup(edges,degree=5):
    S=tuple(j for j in range(1,32) if j.bit_count()==1 or (j.bit_count()==2 and j not in edges) or (j.bit_count()==3 and 31^j in edges))
    # Independent exhaustive enumeration of all minimal covers. Each support
    # has a private bit iff its intersection with the remaining supports' union
    # fails to exhaust its target projection.
    polys={0:{():1}}
    for J in range(1,32):
        T=[j for j in S if j&J];p={}
        for d in range(1,J.bit_count()+1):
            for C in combinations(T,d):
                union=0;twice=0
                for c in C:twice|=union&c;union|=c
                if union&J==J and all(c&J&~twice for c in C):p[C]=1
        polys[J]=p
    group=[]
    for pi in permutations(range(5)):
        mp={j:sum(1<<pi[k] for k in range(5) if j>>k&1) for j in S}
        if set(mp.values())==set(S):group.append(mp)
    orbit={};reps=[]
    for d in range(degree+1):
        for m in combinations_with_replacement(S,d):
            if m not in orbit:
                i=len(reps);reps.append(m)
                for g in group:orbit[tuple(sorted(g[s] for s in m))]=i
    assert len(orbit)==comb(len(S)+degree,degree)
    def row(P,m=()):
        z=defaultdict(int)
        for u,v in P.items():z[orbit[tuple(sorted(m+u))]]+=v
        return tuple(sorted((i,v) for i,v in z.items() if v))
    one={():1}
    eq=[poly_sum((1,{(s,):1 for s in S if s>>i&1}),(-1,one)) for i in range(5)]
    ineq=[]
    for J in range(1,32):
        if J.bit_count()==2:ineq.append(poly_sum((4,polys[J]),(-3,one)))
        if J.bit_count()==3 and not any(s&J==J for s in S):ineq.append(poly_sum((16,polys[J]),(-11,one)))
    # W(J+i) <= W(J) <= 2 W(J+i); use all proper targets of degree <=5.
    for J in range(1,32):
        for i in range(5):
            if J>>i&1:continue
            K=J|1<<i
            ineq.append(poly_sum((1,polys[J]),(-1,polys[K])))
            ineq.append(poly_sum((2,polys[K]),(-1,polys[J])))
    for s in S:ineq.append(square({(s,):2,():-1}))
    for s,t in combinations(S,2):ineq.append(square({(s,):1,(t,):-1}))
    # Aggregate masses of intersections and of exclusive incidence within a pair;
    # sums always between zero and one. Their squares are valid without a cap.
    aggs=[]
    for i,j in combinations(range(5),2):
        aggs.append({(s,):1 for s in S if s>>i&1 and s>>j&1})
        aggs.append({(s,):1 for s in S if s>>i&1 and not s>>j&1})
        aggs.append({(s,):1 for s in S if s>>j&1 and not s>>i&1})
    for a in aggs:
        if a:ineq.append(square(poly_sum((2,a),(-1,one))))
    # Squares of differences of pair-intersection aggregate masses.
    inter=aggs[::3]
    for a,b in combinations(inter,2):
        p=poly_sum((1,a),(-1,b))
        if p:ineq.append(square(p))
    def lift(Ps):
        result={}
        for P in Ps:
            if not P:continue
            d=max(map(len,P))
            for m in reps:
                if len(m)+d>degree:break
                a=row(P,m)
                if a:result[a]=None
        return list(result)
    E=[((0,1),)]+lift(eq);I=lift(ineq)
    obj=[0]*len(reps)
    for i,c in row(polys[31]):obj[i]=c
    return obj,E,I

def propose(data):
    import numpy as np
    from scipy.optimize import linprog
    from scipy.sparse import coo_matrix
    obj,E,I=data
    def sparse(A):
        rr=[];cc=[];vv=[]
        for j,R in enumerate(A):
            for i,v in R:rr.append(j);cc.append(i);vv.append(v)
        return coo_matrix((np.array(vv,dtype=float),(rr,cc)),shape=(len(A),len(obj))).tocsc()
    b=np.zeros(len(E));b[0]=1
    r=linprog(np.array(obj,dtype=float),A_eq=sparse(E),b_eq=b,A_ub=-sparse(I),b_ub=np.zeros(len(I)),bounds=(0,None),method='highs-ipm',options={'dual_feasibility_tolerance':1e-8,'primal_feasibility_tolerance':1e-8})
    if not r.success:raise RuntimeError(r.message)
    den=10**10
    q=[(i,round(v*den)) for i,v in enumerate(r.eqlin.marginals) if round(v*den)]
    h=[(i,round(-v*den)) for i,v in enumerate(r.ineqlin.marginals) if round(-v*den)>0]
    return den,q,h

def verify(data,cert):
    obj,E,I=data;den,q,h=cert
    assert type(den)==int and den>0
    residual=[den*v for v in obj];constant=0
    for rows,p,nonnegative in [(E,q,False),(I,h,True)]:
        assert len({i for i,v in p})==len(p)
        for i,v in p:
            assert type(i)==type(v)==int and 0<=i<len(rows) and (not nonnegative or v>=0)
            if rows is E and i==0:constant=v
            for j,u in rows[i]:residual[j]-=u*v
    return Fraction(constant+sum(min(v,0) for v in residual),den)

if __name__=='__main__':
    import argparse
    p=argparse.ArgumentParser();p.add_argument('--case',type=int);p.add_argument('--save');p.add_argument('--verify');args=p.parse_args()
    cases=range(len(CASES)) if args.case is None else [args.case]
    certs=json.load(open(args.verify)) if args.verify else {}
    for k in cases:
        name='S:'+','.join(map(str,CASES[k]));data=setup(CASES[k]);print('built',name,len(data[0]),len(data[1]),len(data[2]),flush=True)
        if not args.verify:certs[name]=propose(data)
        low=verify(data,certs[name]);print('EXACT',name,low,float(low),'nonzero',len(certs[name][1]),len(certs[name][2]),flush=True)
        assert low>=Fraction(451,1000)
        if args.save:json.dump(certs,open(args.save,'w'),separators=(',',':'),sort_keys=True)
    print('PASS requested S faces')
