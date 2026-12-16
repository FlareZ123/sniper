#!/usr/bin/env python3
"""Exact partial tangent profiles for arbitrary deleted tail triples.
All type-pattern deadline caps are exact, not conservative. LP proposes rational
profiles; integer checking is the acceptance test. 1-based upper holes.
"""
from itertools import product, combinations, combinations_with_replacement, permutations
from fractions import Fraction
from collections import defaultdict
from functools import lru_cache
import argparse, sys

def blocks(k,T):
    a,b,c=T; N=3*k+1
    assert 3<=a<b<c<=N+3
    q=(2,a-1,b-2,c-3,N)
    return q,tuple(v-u for u,v in zip(q,q[1:]))

def types(k,T):
    _,L=blocks(k,T)
    ts=[]
    for c in range(4):
        rem=k-c.bit_count()
        for p in product(*(range(min(l,max(0,rem))+1) for l in L[:3])):
            h=rem-sum(p)
            if 0<=h<=L[3]:ts.append((c,*p,h))
    return ts

def counts(ty):return ty[0].bit_count(),ty[1:]

def minslack(s,L,row):
    # row: (multiplicity, count in this block). Sum multiplicities is 3.
    # Right-justified positions show feasibility of all endpoint-admissible
    # choices at an intermediate cut. Compute exact maximum admissible count.
    assert s>=0 and s+L>=sum(m*c for m,c in row)
    best=min(s,s+L-sum(m*c for m,c in row))
    for t in range(1,L):
        target=s+t
        lo=[max(0,c-(L-t)) for m,c in row]
        hi=[min(c,t) for m,c in row]
        assert sum(m*x for (m,c),x in zip(row,lo))<=target
        if len(row)==1:
            m=row[0][0]; high=m*min(hi[0],target//m)
        elif len(row)==3:
            assert all(m==1 for m,c in row)
            high=min(target,sum(hi))
        else:
            # one repeated and one singleton; choose maximal repeated count
            # that leaves enough capacity for the singleton's lower endpoint.
            i=0 if row[0][0]==2 else 1;j=1-i
            assert row[i][0]==2 and row[j][0]==1
            u=min(hi[i],(target-lo[j])//2);assert u>=lo[i]
            high=2*u+min(hi[j],target-2*u)
        best=min(best,target-high)
        if best==0:break
    return best

def caps(k,T,row):
    q,L=blocks(k,T)
    s=2-sum(m*t[0].bit_count() for t,m in row)
    if s<0 or sum(m*bool(t[0]&1) for t,m in row)>1:return None
    slack=[s]
    for j in range(4):
        s+=L[j]-sum(m*t[j+1] for t,m in row)
        if s<0:return None
        slack.append(s)
    u=minslack(slack[1],L[1],tuple((m,t[2]) for t,m in row))
    v=minslack(slack[2],L[2],tuple((m,t[3]) for t,m in row))
    c1=min(3,2+v);c0=min(c1,1+u)
    return c0,c1

def patterns(k,T):
    ts=types(k,T);outs=[t for t in ts if t[0]==0];stars=[t for t in ts if t[0]!=0]
    A=[t for t in stars if t[0]==1];B=[t for t in stars if t[0]==2]
    for e in outs:
        yield ((e,3),)
        for s in stars:yield ((e,2),(s,1))
        for s in B:yield ((e,1),(s,2))
        for a in A:
            for b in B:yield ((e,1),(a,1),(b,1))

def inequalities(row,cap):
    c0,c1=cap;e,me=row[0];assert 1<=c0<=c1<=3 and c1>=2
    if len(row)==1:
        if c1<3:return [(((e,1),),0)]
        if c0<3:return [(((e,0),),0)]
        return []
    if len(row)==2:
        a,ma=row[1];assert me+ma==3;out=[]
        if c0==1:out.append((((e,0),),0) if me==2 else (((a,0),(e,2)),1))
        elif c0==2 and c1==3:out.append((((e,0),(a,0)),1))
        if c1==2:out.append((((e,1),(a,1)),1))
        return out
    a,b=row[1][0],row[2][0];out=[]
    if c0==1:out.extend([(((e,0),(a,0)),1),(((e,0),(b,0)),1),(((e,0),(a,0),(b,0),(e,2)),2)])
    elif c0==2 and c1==3:out.append((((e,0),(a,0),(b,0)),2))
    if c1==2:out.append((((e,1),(a,1),(b,1)),2))
    return out

def constraints(k,T):
    for row in patterns(k,T):
        cap=caps(k,T,row)
        if cap is not None:yield from inequalities(row,cap)

def verify(k,T,D,P):
    assert D>0 and set(P)==set(types(k,T))
    for t,(a,b,g) in P.items():
        assert all(isinstance(v,int) for v in (a,b,g)) and 0<=a<=b<=g<=D and (not t[0] or g==D)
    ct=0
    for co,h in constraints(k,T):
        assert sum(P[t][i] for t,i in co)<=D*h,(T,co,h)
        ct+=1
    return ct

def legal(row,slots,cap):
    if slots[0]==3:return True
    return all(sum(m for (_,m),j in zip(row,slots) if j<=i)<=v for i,v in enumerate(cap))

def literal_controls(k):
    N=3*k+1;sets=[sum(1<<j for j in s) for s in combinations(range(N),k)]
    pfx={m:[(m&((1<<q)-1)).bit_count() for q in range(N+1)] for m in sets}
    outs=[m for m in sets if not m&3];stars=[m for m in sets if m&3]
    rows=[]
    for e in outs:
        rows.append(((e,3),))
        rows.extend(((e,2),(s,1)) for s in stars)
        rows.extend(((e,1),(s,2)) for s in stars if s&3==2)
        rows.extend(((e,1),(a,1),(b,1)) for a in stars if a&3==1 for b in stars if b&3==2)
    validrows=[]
    for row in rows:
        slack=[q-sum(m*pfx[t][q] for t,m in row) for q in range(N+1)]
        if min(slack)>=0:validrows.append((row,slack))
    ntypes=nlifts=0
    for T in combinations(range(3,N+4),3):
        q,L=blocks(k,T);ty={m:(m&3,*(pfx[m][v]-pfx[m][u] for u,v in zip(q,q[1:]))) for m in sets}
        expect={}
        U=[i for i in range(1,N+4) if i not in T]
        lift={m:sum(1<<(U[j]-1) for j in range(N) if m>>j&1) for m in sets}
        for row,slack in validrows:
            rr=tuple((ty[t],m) for t,m in row)
            v0=min(slack[q[1]:q[2]+1]);v1=min(slack[q[2]:q[3]+1]);old=expect.get(rr,(99,99));expect[rr]=(min(old[0],v0),min(old[1],v1))
            c1=min(3,2+v1);cap=(min(c1,1+v0),c1)
            for sl in product(range(3),repeat=len(row)):
                R=[(lift[t]|(1<<(T[j]-1)),m) for (t,m),j in zip(row,sl)]
                good=all(sum(m*(t&((1<<u)-1)).bit_count() for t,m in R)<=u for u in range(N+4))
                assert good==legal(rr,sl,cap),(k,T,row,sl,cap)
                nlifts+=1
        for row in patterns(k,T):
            cap=caps(k,T,row)
            if row not in expect:assert cap is None,(k,T,row,cap)
            else:
                v0,v1=expect[row];c1=min(3,2+v1);assert cap==(min(c1,1+v0),c1),(k,T,row,cap,expect[row])
            ntypes+=1
    return ntypes,nlifts

def slack_controls():
    ct=0
    for ms in ((3,),(2,1),(1,2),(1,1,1)):
        for L in range(7):
            for cs in product(range(L+1),repeat=len(ms)):
                row=tuple(zip(ms,cs))
                for s in range(max(0,sum(m*c for m,c in row)-L),12):
                    brute=100
                    for t in range(L+1):
                        for xs in product(*(range(max(0,c-L+t),min(c,t)+1) for c in cs)):
                            z=s+t-sum(m*x for m,x in zip(ms,xs))
                            if z>=0:brute=min(brute,z)
                    assert minslack(s,L,row)==brute,(s,L,row,brute)
                    ct+=1
    return ct

def optimize(k,T,sc,D=4096):
    import numpy as np
    from scipy.optimize import linprog
    from scipy.sparse import coo_matrix
    ts=types(k,T);keys=[(t,i) for t in ts for i in range(3)];ids={x:i for i,x in enumerate(keys)}
    ri=[];ci=[];va=[];rhs=[];cost=np.zeros(len(keys))
    def add(inds,vals,h):ri.extend([len(rhs)]*len(inds));ci.extend(inds);va.extend(vals);rhs.append(h)
    for t in ts:
        add([ids[t,0],ids[t,1]],[1,-1],0);add([ids[t,1],ids[t,2]],[1,-1],0)
        w=[sc.get((t,j),0) for j in range(3)]
        for i,v in enumerate((w[0]-w[1],w[1]-w[2],w[2])):cost[ids[t,i]]=v
    # Deduplicate constraints across multiple rows and caps.
    cs=set(constraints(k,T))
    for co,h in cs:add([ids[x] for x in co],[1]*len(co),h)
    mat=coo_matrix((va,(ri,ci)),shape=(len(rhs),len(keys))).tocsc()
    fit=linprog(-cost,A_ub=mat,b_ub=rhs,bounds=[(1,1) if t[0] and i==2 else (0,1) for t,i in keys],method='highs')
    assert fit.success,fit.message
    P={t:tuple(D if t[0] and i==2 else min(D,max(0,int(np.floor(D*fit.x[ids[t,i]]+1e-8)))) for i in range(3)) for t in ts}
    nc=verify(k,T,D,P)
    val=Fraction(sum(w*sc.get((t,j),0) for t,(a,b,g) in P.items() for j,w in enumerate((a,b-a,g-b))),D)
    return P,val,nc,len(cs)

def run(scorefile,outfile,k=8,D=4096):
    k,D=int(k),int(D)
    rows={}
    for line in open(scorefile):
        a,b,c,cat,p0,p1,p2,p3,*w=map(int,line.split())
        for j,v in enumerate(w):rows.setdefault((a,b,c),{})[((cat,p0,p1,p2,p3),j)]=v
    with open(outfile,'w') as f:
        for T,sc in sorted(rows.items()):
            P,val,nc,nd=optimize(k,T,sc,D);base=sum(sc.get((t,0 if t[0]&1 else 1 if t[0]&2 else 2),0) for t in P)
            print(T,'score',val,float(val),'baseline',base,'constraints',nc,'unique',nd,'types',len(P),'fractional',sum(any(x not in(0,D) for x in v) for v in P.values()),flush=True)
            f.write(' '.join(map(str,(*T,D,val.numerator,val.denominator,*[x for t in types(k,T) for x in P[t]])))+'\n');f.flush()

if __name__=='__main__':
    if sys.argv[1]=='--check':
        print('EXACT minslack',slack_controls(),flush=True)
        for k in (1,2):print('EXACT arbitrary literal',k,literal_controls(k),flush=True)
    else:run(*sys.argv[1:])
