#!/usr/bin/env python3
"""Exact fractional partial-tangent profile constraints and discovery."""
from itertools import product, permutations, combinations_with_replacement
from fractions import Fraction
from tangent_projection_agent138 import types,row_patterns,legal
import sys

def row_ineq(q,row):
    e,me=row[0];s=q-sum(t[1]*m for t,m in row)
    assert s>=0
    if s>=2:return []
    if len(row)==1:return [([(e,1 if s==0 else 0)],0)]
    if len(row)==2:
        a,ma=row[1]
        if s==1:return [([(e,0),(a,0)],1)]
        if me==2:return [([(e,0)],0), ([(e,1),(a,1)],1)]
        assert ma==2
        return [([(a,0),(e,2)],1), ([(a,1),(e,1)],1)]
    a,b=row[1][0],row[2][0]
    if s==1:return [([(e,0),(a,0),(b,0)],2)]
    return [([(e,0),(a,0)],1), ([(e,0),(b,0)],1), ([(e,0),(a,0),(b,0),(e,2)],2), ([(e,1),(a,1),(b,1)],2)]

def constraints(k,q):
    for row in row_patterns(k,q):yield from row_ineq(q,row)

def verify(k,q,D,P):
    assert D>0 and set(P)==set(types(k,q))
    for t,(a,b,g) in P.items():
        assert all(isinstance(v,int) for v in (a,b,g)) and 0<=a<=b<=g<=D and (not t[0] or g==D)
    n=0
    for co,rhs in constraints(k,q):
        assert sum(P[t][i] for t,i in co)<=D*rhs,(k,q,co,rhs,P)
        n+=1
    return n

def score(P,sc,D):
    ret=0
    for t,(a,b,g) in P.items():
        for j,w in enumerate((a,b-a,g-b)):ret+=w*sc.get((t,j),0)
    return Fraction(ret,D)

def optimize(k,q,sc,D=4096):
    import numpy as np
    from scipy.optimize import linprog
    from scipy.sparse import coo_matrix
    ts=types(k,q);keys=[(t,i) for t in ts for i in range(3)];ids={x:i for i,x in enumerate(keys)}
    ri=[];ci=[];va=[];rhs=[];cost=np.zeros(len(keys))
    def add(inds,vals,h):
        ri.extend([len(rhs)]*len(inds));ci.extend(inds);va.extend(vals);rhs.append(h)
    for t in ts:
        add([ids[t,0],ids[t,1]],[1,-1],0);add([ids[t,1],ids[t,2]],[1,-1],0)
        w=[sc.get((t,j),0) for j in range(3)]
        for i,v in enumerate((w[0]-w[1],w[1]-w[2],w[2])):cost[ids[t,i]]=v
    for co,h in constraints(k,q):add([ids[x] for x in co],[1]*len(co),h)
    mat=coo_matrix((va,(ri,ci)),shape=(len(rhs),len(keys))).tocsc()
    fit=linprog(-cost,A_ub=mat,b_ub=rhs,bounds=[(1,1) if t[0] and i==2 else (0,1) for t,i in keys],method='highs')
    assert fit.success,fit.message
    def round_down(x):return min(D,max(0,int(np.floor(D*x+1e-8))))
    P={t:tuple(D if t[0] and i==2 else round_down(fit.x[ids[t,i]]) for i in range(3)) for t in ts}
    verify(k,q,D,P)
    return P,score(P,sc,D)

def all_dist(D,star):
    return [(a,b,g) for a,b,g in combinations_with_replacement(range(D+1),3) if not star or g==D]

def expand(D,v):
    a,b,g=v;return [0]*a+[1]*(b-a)+[2]*(g-b)+[3]*(D-g)

def exhaustive_coupling(D=3):
    out=all_dist(D,False);star=all_dist(D,True);ct=0
    e=(0,0);a=(1,0);b=(2,0)
    for row,domains in [(((e,3),),(out,)),(((e,2),(a,1)),(out,star)),(((e,1),(b,2)),(out,star)),(((e,1),(a,1),(b,1)),(out,star,star))]:
        for s in range(3):
            ineq=row_ineq(s,row)
            for ds in product(*domains):
                P=dict(zip([t for t,m in row],ds))
                pred=all(sum(P[t][i] for t,i in co)<=D*h for co,h in ineq)
                seq=[expand(D,v) for v in ds]
                good=False
                for suffix in product(*(set(permutations(x)) for x in seq[1:])):
                    if all(legal(s,row,sl) for sl in zip(seq[0],*suffix)):
                        good=True;break
                assert pred==good,(D,s,row,ds,pred,good)
                ct+=1
    return ct

def run(scorefile,outfile,k=8,D=4096):
    rows={}
    for line in open(scorefile):
        a,c,p,*w=map(int,line.split())
        for j,v in enumerate(w):rows.setdefault(a,{})[((c,p),j)]=v
    with open(outfile,'w') as f:
        for a,sc in sorted(rows.items()):
            P,val=optimize(k,a-1,sc,D)
            n=verify(k,a-1,D,P);fract=sum(any(x not in (0,D) for x in v) for v in P.values())
            print(a,val,float(val),n,'fractional types',fract,flush=True)
            f.write(f'{a} {D} {val.numerator} {val.denominator} '+' '.join(str(x) for t in types(k,a-1) for x in P[t])+'\n')

if __name__=='__main__':
    if sys.argv[1]=='--check':
        n=sum(exhaustive_coupling(d) for d in (1,2,3))
        assert n==8922
        print('EXACT coupling controls',n)
    else:run(*sys.argv[1:])
