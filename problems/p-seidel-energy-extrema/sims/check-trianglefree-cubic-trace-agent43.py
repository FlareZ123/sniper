#!/usr/bin/env python3
"""Exact local spectral certificate for the triangle-free cubic trace bound.
Standard library only. Run with assertions enabled; no graph order cutoff.
"""
from fractions import Fraction as F
from itertools import permutations, combinations
from functools import lru_cache
from collections import Counter
from math import comb
import json
from pathlib import Path
D=3; SCALE=10**9; TAU=F(8,3)+F(1,100000)
DONOR={(1,0,3,0,21,2,153):F(278,100),
       (1,0,3,0,17,0,121):F(280,100),
       (1,0,3,0,21,2,155):F(275,100),
       (1,0,3,0,19,2,149):F(278,100)}
BANK=[]
COUNTS=Counter()

@lru_cache(None)
def partitions(stubs, edges=()):
    if not stubs:return ((),)
    i=stubs[0];rest=stubs[1:];res=set();E=set(edges)
    for p in partitions(rest,edges):
        res.add(tuple(sorted(((i,),)+p)))
        for k,b in enumerate(p):
            if i not in b and len(b)<D and all(tuple(sorted((i,j))) not in E for j in b):
                res.add(tuple(sorted(p[:k]+(tuple(sorted((i,)+b)),)+p[k+1:])))
    return tuple(sorted(res))

def edge_sets(n,allowed,cap):
    E=[];deg=[0]*n;adj=[set() for _ in range(n)]
    def rec(k):
        if k==len(allowed):yield tuple(E);return
        i,j=allowed[k]
        yield from rec(k+1)
        if deg[i]<cap[i] and deg[j]<cap[j] and not(adj[i]&adj[j]):
            deg[i]+=1;deg[j]+=1;adj[i].add(j);adj[j].add(i);E.append((i,j))
            yield from rec(k+1)
            E.pop();adj[i].remove(j);adj[j].remove(i);deg[i]-=1;deg[j]-=1
    yield from rec(0)

def skeletons():
    stubs=tuple(i for i in range(D) for _ in range(D-1));seen=set()
    for blocks in partitions(stubs):
        can=min(tuple(sorted(tuple(sorted(p[i] for i in b)) for b in blocks)) for p in permutations(range(D)))
        if can not in seen:seen.add(can);yield can

def adjlist(edges,n):
    A=[[] for _ in range(n)]
    for i,j in edges:A[i].append(j);A[j].append(i)
    return A

def dot(x,y):return sum(a*b for a,b in zip(x,y))
def mul(A,x):return [sum(x[j] for j in a) for a in A]
def vectors(A,v,k):
    out=[[int(i==v) for i in range(len(A))]]
    for _ in range(k):out.append(mul(A,out[-1]))
    return out

def moments(A,v,k):
    W=vectors(A,v,(k+1)//2)
    return tuple(dot(W[j//2],W[(j+1)//2]) for j in range(k+1))
def closed_bipartite(A):
    if not all(len(a)==D for a in A):return False
    color={0:0};stack=[0]
    while stack:
        i=stack.pop()
        for j in A[i]:
            if j in color:
                if color[j]==color[i]:return False
            else:color[j]=1-color[i];stack.append(j)
    return len(color)==len(A)

def bern(coeff,a,b):
    """Bernstein coefficients of polynomial on [a,b]."""
    d=len(coeff)-1;h=b-a
    q=[h**j*sum(coeff[k]*comb(k,j)*a**(k-j) for k in range(j,d+1)) for j in range(d+1)]
    return [sum(q[j]*F(comb(i,j),comb(d,j)) for j in range(i+1)) for i in range(d+1)]

def bern_ok(B,depth=0):
    if min(B)>=0:return True
    if max(B)<0 or depth>=20:return False
    T=[B]
    for _ in range(len(B)-1):T.append([(a+b)/2 for a,b in zip(T[-1],T[-1][1:])])
    return bern_ok([r[0] for r in T],depth+1) and bern_ok([r[-1] for r in reversed(T)],depth+1)

def minorant(P):
    assert len(P)>=2
    for a,b,s in ((F(-1),F(-1,6),-1),(F(-1,6),F(1),1)):
        c=[-F(x) for x in P];c[0]+=s*SCALE;c[1]+=6*s*SCALE
        if not bern_ok(bern(c,a,b)):return False
    return True

def covers(P,group,tau):
    if any(len(P)>len(m) for m in group):return False
    k=len(P)-1; den=SCALE*D**k
    coeff=[x*D**(k-j) for j,x in enumerate(P)]
    return all(dot(coeff,m)*tau.denominator>=den*tau.numerator for m in group)

def certify(group,tau=TAU):
    return any(covers(P,group,tau) for P in BANK)

def hull8(A,C,n,W,Z):
    U=[n+j for j,b in enumerate(C) if len(b)<D];R={n+j:D-len(b) for j,b in enumerate(C)}
    allowed=[(i,j) for i,j in combinations(U,2) if not set(C[i-n])&set(C[j-n])]
    weights={i:sorted([W[j] for j in U if tuple(sorted((i,j))) in allowed],reverse=True)[:R[i]] for i in U}
    xmax=sum(W[i]*sum(weights[i]) for i in U)
    m7=dot(W,Z);m8=dot(Z,Z);c=sum(R[i]*W[i]**2 for i in U);L=m8+c;H=m8+D*c
    if allowed:
        rlo=min(F(Z[i],W[i])+F(Z[j],W[j]) for i,j in allowed)
        rhi=max(F(Z[i],W[i])+F(Z[j],W[j])-F((D-R[i])*W[j],2*W[i])-F((D-R[j])*W[i],2*W[j]) for i,j in allowed)
    else:rlo=rhi=F(0)
    return ((m7,L),(m7,H),(m7+xmax,(L+xmax*rlo).__floor__()),(m7+xmax,(H+xmax*rhi).__ceil__()))

def verify():
    for P in BANK:assert minorant(P),('scalar',P)
    for p,L in DONOR.items():assert certify((p,),L),('donor',p,L)
    for B in skeletons():
        h=len(B);cap=[D-len(b) for b in B];E2=[(i,j) for i,j in combinations(range(h),2) if not set(B[i])&set(B[j])]
        m4=D*D+sum(len(b)**2 for b in B)
        if m4==27:COUNTS['K33']+=1;continue
        p=(1,0,D,0,m4)
        if certify((p,)):COUNTS['degree4']+=1;continue
        base=[(0,i+1) for i in range(D)]+[(i+1,1+D+j) for j,b in enumerate(B) for i in b]
        for E in edge_sets(h,E2,cap):
            R=cap.copy()
            for i,j in E:R[i]-=1;R[j]-=1
            E1=base+[(1+D+i,1+D+j) for i,j in E];n=1+D+h
            A=adjlist(E1,n);v=vectors(A,0,3);m5=dot(v[2],v[3]);m6=dot(v[3],v[3]);W=[len(b) for b in B]
            lo=sum(r*w*w for r,w in zip(R,W));hi=D*lo
            if certify((p+(m5,m6+lo),p+(m5,m6+hi))):COUNTS['degree6coarse']+=1;continue
            for C in partitions(tuple(i for i in range(h) for _ in range(R[i])),E):
                m6exact=m6+sum(sum(W[i] for i in c)**2 for c in C);q=p+(m5,m6exact)
                if certify((q,)):COUNTS['degree6exact']+=1;continue
                n2=n+len(C);es=E1+[(1+D+i,n+j) for j,b in enumerate(C) for i in b];A2=adjlist(es,n2)
                if closed_bipartite(A2):COUNTS['closed_bipartite']+=1;continue
                v=vectors(A2,0,4);W3=v[3];Z=v[4]
                hull=tuple(q+x for x in hull8(A2,C,n,W3,Z))
                if certify(hull):COUNTS['degree8hull']+=1;continue
                U=list(range(len(C)));R2=[D-len(b) for b in C]
                allowed=[(i,j) for i,j in combinations(U,2) if R2[i] and R2[j] and not set(C[i])&set(C[j])]
                for E3 in edge_sets(len(C),allowed,R2):
                    Q=R2.copy();v4=Z.copy()
                    for i,j in E3:Q[i]-=1;Q[j]-=1;v4[n+i]+=W3[n+j];v4[n+j]+=W3[n+i]
                    m7=dot(W3,v4);m8=dot(v4,v4)
                    for C4 in partitions(tuple(i for i in U for _ in range(Q[i])),E3):
                        p8=q+(m7,m8+sum(sum(W3[n+i] for i in b)**2 for b in C4))
                        if certify((p8,)):COUNTS['degree8exact']+=1;continue
                        # Donor rule: give (L-TAU)/3 to each neighbor.
                        E4=es+[(n+i,n+j) for i,j in E3]+[(n+i,n2+j) for j,b in enumerate(C4) for i in b]
                        A4=adjlist(E4,n2+len(C4));incoming=sum((DONOR.get(moments(A4,i,6),TAU)-TAU)/D for i in range(1,D+1))
                        assert certify((p8,),TAU-incoming),('unresolved',B,E,C,E3,C4,p8,incoming)
                        COUNTS['discharged']+=1
    print('minorants',len(BANK),'local coverage',dict(COUNTS))

if __name__=='__main__':
    BANK.extend(json.loads(Path(__file__).with_name('trianglefree-cubic-trace-polys-agent43.json').read_text()))
    verify()
