#!/usr/bin/env python3
"""Independent exact support-polynomial moment certificates, Agent 18.
LP proposes a certificate; verification uses Python integers only.
Default: degree 5, extra square inequalities, all six S faces.
"""
import argparse,json,math,itertools as it
from collections import defaultdict
from fractions import Fraction

def polynomial(supports, target):
    # Enumerate inclusion-minimal covers by expanding the first uncovered vertex.
    # Each leaf is independently checked for a private vertex for every support.
    seen=set()
    def walk(chosen, covered):
        if target & ~covered == 0:
            if all((s & target) & ~math_or(c for c in chosen if c!=s) for s in chosen):
                seen.add(tuple(sorted(chosen)))
            return
        bit=(target&~covered)&-(target&~covered)
        for s in supports:
            if s&bit:
                walk(chosen+(s,),covered|s)
    walk((),0)
    return {m:1 for m in sorted(seen)}

def math_or(xs):
    r=0
    for x in xs:r|=x
    return r

def add(*terms):
    z=defaultdict(int)
    for coeff,p in terms:
        for m,v in p.items():z[m]+=coeff*v
    return {m:v for m,v in sorted(z.items()) if v}

def mult(p,q):
    z=defaultdict(int)
    for m,c in p.items():
        for n,d in q.items():z[tuple(sorted(m+n))]+=c*d
    return {m:v for m,v in sorted(z.items()) if v}

def setup(edges,degree=5,extra=True):
    S=tuple(s for s in range(1,32) if s.bit_count()==1 or (s.bit_count()==2 and s not in edges) or (s.bit_count()==3 and 31^s in edges))
    group=[]
    for pi in it.permutations(range(5)):
        mp={s:math_or(1<<pi[i] for i in range(5) if s>>i&1) for s in S}
        if set(mp.values())==set(S):group.append(mp)
    orbit={};reps=[]
    for d in range(degree+1):
        for m in it.combinations_with_replacement(S,d):
            if m not in orbit:
                i=len(reps);reps.append(m)
                for g in group:orbit[tuple(sorted(g[s] for s in m))]=i
    assert len(orbit)==math.comb(len(S)+degree,degree)
    def row(p,m=()):
        z=defaultdict(int)
        for u,v in p.items():z[orbit[tuple(sorted(m+u))]]+=v
        return tuple(sorted((i,v) for i,v in z.items() if v))
    one={():1}
    eqs=[add((1,{(s,):1 for s in S if s>>i&1}),(-1,one)) for i in range(5)]
    ineqs=[]
    for J in range(1,32):
        if J.bit_count()==2:ineqs.append(add((4,polynomial(S,J)),(-3,one)))
        if J.bit_count()==3 and not any(s&J==J for s in S):ineqs.append(add((16,polynomial(S,J)),(-11,one)))
    if extra:
        for s in S:
            ineqs.append({(s,s):4,(s,):-4,():1})
        for s,u in it.combinations(S,2):
            ineqs.append({(s,s):1,(u,u):1,(s,u):-2})
    def lift(polys):
        rows={}
        for p in polys:
            d=max(map(len,p))
            for m in reps:
                if len(m)+d>degree:break
                a=row(p,m)
                if a:rows[a]=None
        return list(rows)
    E=[((0,1),)]+lift(eqs); I=lift(ineqs)
    obj=[0]*len(reps)
    for i,c in row(polynomial(S,31)):obj[i]=c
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
    obj,E,I=data;den,q,h=cert[:3]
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
    p=argparse.ArgumentParser()
    p.add_argument('--case',default='all');p.add_argument('--save');p.add_argument('--verify')
    args=p.parse_args()
    cases=[(),(3,),(3,5),(3,5,9),(3,5,9,17),(3,5,6)]
    if args.case!='all':cases=[cases[int(args.case)]]
    certs=json.load(open(args.verify)) if args.verify else {}
    for edges in cases:
        name='S:'+','.join(map(str,edges));data=setup(edges)
        print('built',name,'degree',5,'variables',len(data[0]),'eq',len(data[1]),'ineq',len(data[2]),flush=True)
        if not args.verify:certs[name]=propose(data)
        low=verify(data,certs[name])
        print('EXACT',name,low,'nonzero',len(certs[name][1]),len(certs[name][2]),flush=True)
        assert low>=Fraction(451,1000),(name,low)
        if args.save:json.dump(certs,open(args.save,'w'),separators=(',',':'),sort_keys=True)
    print('PASS requested S certificates at 451/1000')
