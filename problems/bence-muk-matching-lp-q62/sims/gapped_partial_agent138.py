#!/usr/bin/env python3
"""Exact fractional partial projection across one-hole tail triples.
mode 0 deletes offsets (0,1,3); mode 1 deletes (0,2,3).
Scipy only proposes profiles; acceptance is exact integer arithmetic.
"""
from itertools import product, permutations, combinations_with_replacement
from fractions import Fraction
import sys

def types(k,q):
    N=3*k+1
    assert 2<=q<N
    return [(c,p,h) for c in range(4) for h in range(2)
            for p in range(max(c.bit_count(),k-h-(N-q-1)),min(k-h,c.bit_count()+q-2)+1)]

def quotas(q,mode,row):
    s=q-sum(m*t[1] for t,m in row)
    t=s+1-sum(m*t[2] for t,m in row)
    if min(s,t)<0:return None
    if mode==0:return min(3,1+s,2+min(s,t)), min(3,2+min(s,t))
    assert mode==1
    return min(3,1+min(s,t)),min(3,2+t)

def row_patterns(k,q,mode):
    ts=types(k,q); outs=[t for t in ts if t[0]==0];stars=[t for t in ts if t[0]!=0]
    for e in outs:
        rows=[((e,3),)]
        rows += [((e,2),(s,1)) for s in stars]
        rows += [((e,1),(s,2)) for s in stars if s[0]==2]
        rows += [((e,1),(a,1),(b,1)) for a in stars if a[0]==1 for b in stars if b[0]==2]
        for row in rows:
            cap=quotas(q,mode,row)
            if cap is not None:yield row,cap

def legal(row,slots,cap):
    if slots[0]==3:return True
    return all(sum(m for (_,m),j in zip(row,slots) if j<=i)<=v for i,v in enumerate(cap))

def row_ineq(row,cap):
    c0,c1=cap;assert 1<=c0<=c1<=3 and c1>=2
    e,me=row[0];out=[]
    if len(row)==1:
        if c1<3:return [([(e,1)],0)]
        if c0<3:return [([(e,0)],0)]
        return []
    if len(row)==2:
        a,ma=row[1];assert me+ma==3
        if c0==1:
            out.append(([(e,0)],0) if me==2 else ([(a,0),(e,2)],1))
        elif c0==2 and c1==3:out.append(([(e,0),(a,0)],1))
        if c1==2:out.append(([(e,1),(a,1)],1))
        return out
    a,b=row[1][0],row[2][0]
    if c0==1:out.extend([([(e,0),(a,0)],1), ([(e,0),(b,0)],1), ([(e,0),(a,0),(b,0),(e,2)],2)])
    elif c0==2 and c1==3:out.append(([(e,0),(a,0),(b,0)],2))
    if c1==2:out.append(([(e,1),(a,1),(b,1)],2))
    return out

def constraints(k,q,mode):
    for row,cap in row_patterns(k,q,mode):yield from row_ineq(row,cap)

def verify(k,q,mode,D,P):
    assert D>0 and set(P)==set(types(k,q))
    for t,(a,b,g) in P.items():
        assert all(isinstance(v,int) for v in (a,b,g)) and 0<=a<=b<=g<=D and (not t[0] or g==D)
    n=0
    for co,rhs in constraints(k,q,mode):
        assert sum(P[t][i] for t,i in co)<=D*rhs,(k,q,mode,co,rhs)
        n+=1
    return n

def score(P,sc,D):
    return Fraction(sum(w*sc.get((t,j),0) for t,(a,b,g) in P.items() for j,w in enumerate((a,b-a,g-b))),D)

def optimize(k,q,mode,sc,D=4096):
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
    for co,h in constraints(k,q,mode):add([ids[x] for x in co],[1]*len(co),h)
    mat=coo_matrix((va,(ri,ci)),shape=(len(rhs),len(keys))).tocsc()
    fit=linprog(-cost,A_ub=mat,b_ub=rhs,bounds=[(1,1) if t[0] and i==2 else (0,1) for t,i in keys],method='highs')
    assert fit.success,fit.message
    P={t:tuple(D if t[0] and i==2 else min(D,max(0,int(np.floor(D*fit.x[ids[t,i]]+1e-8)))) for i in range(3)) for t in ts}
    verify(k,q,mode,D,P)
    return P,score(P,sc,D)

def all_dist(D,star):
    return [(a,b,g) for a,b,g in combinations_with_replacement(range(D+1),3) if not star or g==D]

def expand(D,v):
    a,b,g=v;return [0]*a+[1]*(b-a)+[2]*(g-b)+[3]*(D-g)

def exhaustive_coupling(D):
    out=all_dist(D,False);star=all_dist(D,True);ct=0
    e=(0,0,0);a=(1,0,0);b=(2,0,0)
    for row,domains in [(((e,3),),(out,)),(((e,2),(a,1)),(out,star)),(((e,1),(b,2)),(out,star)),(((e,1),(a,1),(b,1)),(out,star,star))]:
        for cap in ((1,2),(1,3),(2,2),(2,3),(3,3)):
            ineq=row_ineq(row,cap)
            for ds in product(*domains):
                P=dict(zip([t for t,m in row],ds));pred=all(sum(P[t][i] for t,i in co)<=D*h for co,h in ineq)
                seq=[expand(D,v) for v in ds]
                good=any(all(legal(row,sl,cap) for sl in zip(seq[0],*suffix)) for suffix in product(*(set(permutations(x)) for x in seq[1:])))
                assert pred==good,(D,cap,row,ds,pred,good)
                ct+=1
    return ct

def check_lift(k):
    from itertools import combinations
    N=3*k+1
    sets=[sum(1<<j for j in t) for t in combinations(range(N),k)]
    pfx={m:[(m&((1<<q)-1)).bit_count() for q in range(N+1)] for m in sets}
    outs=[m for m in sets if not m&3];stars=[m for m in sets if m&3];rows=[]
    def valid(row):return all(sum(m*pfx[t][q] for t,m in row)<=q for q in range(N+1))
    for e in outs:
        cand=[((e,3),)]+[((e,2),(s,1)) for s in stars]+[((e,1),(s,2)) for s in stars if s&3==2]+[((e,1),(a,1),(b,1)) for a in stars if a&3==1 for b in stars if b&3==2]
        rows.extend(row for row in cand if valid(row))
    count=0
    for q in range(2,N):
        for mode in range(2):
            holes=(q,q+1,q+3) if mode==0 else (q,q+2,q+3)
            universe=[i for i in range(N+3) if i not in holes]
            lift={m:sum(1<<universe[i] for i in range(N) if m>>i&1) for m in sets}
            for row in rows:
                ty=tuple(((t&3,pfx[t][q],(t>>q)&1),m) for t,m in row);cap=quotas(q,mode,ty);assert cap is not None
                for sl in product(range(3),repeat=len(row)):
                    rr=[(lift[t]|(1<<holes[j]),m) for (t,m),j in zip(row,sl)]
                    truth=all(sum(m*(t&((1<<u)-1)).bit_count() for t,m in rr)<=u for u in range(N+4))
                    assert truth==legal(ty,sl,cap),(k,q,mode,row,sl,cap)
                    count+=1
    return count

def run(scorefile,outfile,k=8,D=4096):
    rows={}
    for line in open(scorefile):
        mode,a,c,p,h,*w=map(int,line.split())
        for j,v in enumerate(w):rows.setdefault((mode,a),{})[((c,p,h),j)]=v
    with open(outfile,'w') as f:
        for (mode,a),sc in sorted(rows.items()):
            P,val=optimize(k,a-1,mode,sc,D);n=verify(k,a-1,mode,D,P)
            baseline=sum(sc.get((t,0 if t[0]&1 else 1 if t[0]&2 else 2),0) for t in P)
            fract=sum(any(x not in (0,D) for x in v) for v in P.values())
            print(mode,a,val,float(val),baseline,n,'fractional',fract,flush=True)
            f.write(f'{mode} {a} {D} {val.numerator} {val.denominator} '+' '.join(str(x) for t in types(k,a-1) for x in P[t])+'\n')

if __name__=='__main__':
    if sys.argv[1]=='--check':
        n=sum(exhaustive_coupling(d) for d in (1,2,3));assert n==14870
        print('EXACT coupling',n,flush=True)
        n=sum(check_lift(k) for k in (1,2));assert n==59076
        print('EXACT lifted rows',n,flush=True)
    else:run(*sys.argv[1:])
