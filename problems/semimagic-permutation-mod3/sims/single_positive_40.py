#!/usr/bin/env python3
"""Exact-output diagnostic for the 2n >= 5h+10 single-positive theorem.
Solver is only a witness finder, never a proof of feasibility/infeasibility.
"""
import argparse
import random
from fractions import Fraction
import numpy as np
import networkx as nx
from scipy.optimize import milp, Bounds, LinearConstraint
from scipy.sparse import lil_matrix


def residue(x):
    return (int(x) + 1) % 3 - 1


def instance(n, h, exceptional, rng, probs):
    g = n-h
    # Prescribe exceptional rows. Reserve final row to fix column sums.
    a = np.zeros((h,n), dtype=np.int64)
    for i in range(exceptional):
        a[i,:] = 1
        a[i,0 if i%2 == 0 else rng.randrange(n)] = 0
    for i in range(exceptional,h-1):
        a[i,:-1] = rng.choices([-1,0,1], weights=probs, k=n-1)
        a[i,-1] = residue(2-a[i,:-1].sum())
    a[-1,0] = residue(2-g-a[:-1,0].sum())
    for j in range(1,n):
        a[-1,j] = residue(2+g-a[:-1,j].sum())
    assert np.all(a.sum(axis=1)%3==2)
    return a


def solve(a):
    h,n=a.shape; k=n//3; g=n-h
    assert n%3==0 and h>=3 and 2*n>=5*h+10
    p=(a==1).sum(axis=1); q=(a==-1).sum(axis=1); z=(a==0).sum(axis=1)
    pc=(a==1).sum(axis=0); qc=(a==-1).sum(axis=0); zc=(a==0).sum(axis=0)
    d=(p-q+4)//3; L=(q+2*z-2)//3
    assert np.all(3*d==p-q+4) and np.all(3*L==q+2*z-2)
    # Column availability, one binary coordinate per positive or C-zero.
    entries=[(i,j) for i in range(h) for j in range(n)
             if a[i,j]==1 or (j!=0 and a[i,j]==0)]
    ids={ij:t for t,ij in enumerate(entries)}
    col=[{} for _ in range(n)]
    for t,(i,j) in enumerate(entries): col[j][t]=1 if a[i,j]==1 else 2
    H=[min(pc[0],(pc[0]-qc[0]+g+4)//3)]
    H += [(pc[j]+2*zc[j]+2)//3 for j in range(1,n)]
    constraints=[(col[j],int(H[j]),int(H[j])) for j in range(n)]
    exc=[i for i in range(h) if q[i]==0 and z[i]==1]
    designated={}
    for i in range(h):
        if d[i]<=0: continue
        pos=[ids[(i,j)] for j in range(n) if a[i,j]==1]
        zer=[ids[(i,j)] for j in range(1,n) if a[i,j]==0][:int(L[i])]
        designated[i]=pos+zer
        if i not in exc:
            constraints.append(({t:1 for t in pos+zer},int(d[i]),np.inf))
    if exc:
        constraints.append(({t:1 for i in exc for t in designated[i]},
                            sum(int(d[i]) for i in exc),np.inf))
    mat=lil_matrix((len(constraints),len(entries)))
    lo=[];hi=[]
    for r,(co,l,u) in enumerate(constraints):
        for t,c in co.items(): mat[r,t]=c
        lo.append(l);hi.append(u)
    if entries:
        out=milp(np.zeros(len(entries)), integrality=np.ones(len(entries)),
                 bounds=Bounds(0,1), constraints=LinearConstraint(mat.tocsr(),lo,hi),
                 options={'time_limit':30})
        assert out.success, out.message
        selected=[set() for _ in range(h)]
        bits=[int(round(x)) for x in out.x]
        for t,(i,j) in enumerate(entries):
            if bits[t]: selected[i].add(j)
        for co,l,u in constraints: assert l<=sum(c*bits[t] for t,c in co.items())<=u
    else:
        selected=[set() for _ in range(h)]
        assert all(l<=0<=u for _,l,u in constraints)
    # Rebalance exceptional positives with exactly the same column quotas.
    for i in exc:
        selected[i]={j for j in selected[i] if a[i,j]==1}
    if len(exc)>=2:
        while True:
            i=max(exc,key=lambda i:len(selected[i])); j=min(exc,key=lambda i:len(selected[i]))
            if len(selected[i])-len(selected[j])<=1: break
            cand=[c for c in selected[i]-selected[j] if a[j,c]==1]
            assert cand
            c=cand[0]; selected[i].remove(c);selected[j].add(c)
    x=a.copy()
    for i in range(h):
        if d[i]<=0: continue
        cols=[j for j in sorted(selected[i]) if ids[(i,j)] in designated[i]]
        assert len(cols)>=d[i]
        for j in cols[:d[i]]: x[i,j]-=3
    # Independently allocate negative up-flips by integral maxflow.
    G=nx.DiGraph();src=('s',);sink=('t',);G.add_nodes_from([src,sink])
    need=0
    for i in range(h):
        if d[i]>=0: continue
        b=int(-d[i]);need+=b;G.add_edge(src,('r',i),capacity=b)
        for j in range(1,n):
            if a[i,j]==-1:G.add_edge(('r',i),('c',j),capacity=1)
    for j in range(1,n):
        cap=int((g-4-pc[j]+qc[j])//3)
        assert 3*cap==g-4-pc[j]+qc[j] and 3*cap>=qc[j]
        G.add_edge(('c',j),sink,capacity=cap)
    f,flow=nx.maximum_flow(G,src,sink)
    assert f==need
    for i in range(h):
        if d[i]<0:
            for (_,j),v in flow[('r',i)].items():
                if v:x[i,j]+=3
    assert np.all(x.sum(axis=1)==-4)
    assert np.all(np.maximum(x,0).sum(axis=1)<=2*k-2)
    # Cyclic completion of template block.
    sums=x.sum(axis=0)
    aB=int((g+sums[0]+4)//3)
    fC=[int((g-4-sums[j])//3) for j in range(1,n)]
    assert 3*aB==g+sums[0]+4 and 0<=aB<=g
    assert all(3*f==g-4-sums[j] and 0<=f<=g for j,f in enumerate(fC,1))
    assert sum(fC)-aB==g*(k-2)
    t=np.full((g,n),-1,dtype=np.int64);t[:,0]=1
    at=0
    for j,f in enumerate(fC,1):
        for _ in range(f):t[at%g,j]=2;at+=1
    t[:aB,0]=-2
    # Since at starts at zero, extra degree belongs to first aB rows.
    v=np.vstack((t,x));orig=np.vstack((np.tile([1]+[-1]*(n-1),(g,1)),a))
    assert np.all((v-orig)%3==0)
    assert np.all(v.sum(axis=0)==-4) and np.all(v.sum(axis=1)==-4)
    assert np.all(np.maximum(v,0).sum(axis=0)<=2*k-2)
    assert np.all(np.maximum(v,0).sum(axis=1)<=2*k-2)
    return len(exc)


def scalar_checks():
    cnt=0
    for h in range(3,501):
        for n in range(3*((5*h+15)//6),3*((5*h+15)//6)+18,3):
            if 2*n<5*h+10:continue
            m=Fraction(h+2,3*h); sigma=Fraction(2*(n-4)-5*h,3*h)
            for t in (1,2):
                target=Fraction(n+3,3)+Fraction(1,t)
                delta=max(Fraction(0), target/(n-1)-m)
                assert n*t*delta/(h-t)<=sigma
                assert target/(n-1)<=Fraction(2,3)
                cnt+=1
            assert 3*(Fraction(2*(n-1),h)-4)/3>=1
    return cnt


def main():
    ap=argparse.ArgumentParser();ap.add_argument('--cases',type=int,default=80);ap.add_argument('--max-k',type=int,default=35);ap.add_argument('--seed',type=int,default=121240)
    args=ap.parse_args();rng=random.Random(args.seed)
    hist={};beyond=0;boundary=0
    for t in range(args.cases):
        k=rng.randrange(10,args.max_k+1);n=3*k
        maxh=(2*n-10)//5
        h=maxh if t%2==0 else rng.randrange(k,maxh+1)
        exceptional=[0,1,2,3,h-1][t%5]
        probs=rng.choice([(1,1,1),(8,1,1),(1,8,1),(1,1,8),(1,0,12),(12,0,1)])
        a=instance(n,h,exceptional,rng,probs)
        actual=solve(a);hist[min(3,actual)]=hist.get(min(3,actual),0)+1
        beyond+=h>=k;boundary+=h==maxh
    print('PASS',args.cases,'exact lifts; beyond h<=k-1:',beyond,'boundary:',boundary,'exceptional groups:',hist,'scalar checks:',scalar_checks())

if __name__=='__main__':main()
