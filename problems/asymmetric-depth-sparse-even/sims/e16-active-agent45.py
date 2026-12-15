#!/usr/bin/env python3
"""E=16 residual: exact projected active-block square feasibility."""
import importlib.util
from pathlib import Path
from collections import defaultdict, Counter
from itertools import product
import sys
import sympy as sp
spec=importlib.util.spec_from_file_location('odd',Path(__file__).with_name('odd-core-agent45.py'))
O=importlib.util.module_from_spec(spec);spec.loader.exec_module(O);P=O.P;Q=O.Q

def canonical(A):
    n=len(A)
    def rec(labels):
        while True:
            sig=[(labels[i],tuple(sorted((labels[j],A[i][j]) for j in range(n) if A[i][j]))) for i in range(n)]
            rank={s:k for k,s in enumerate(sorted(set(sig)))}
            nl=[rank[s] for s in sig]
            if len(set(nl))==len(set(labels)):
                labels=nl;break
            labels=nl
        groups=[[i for i in range(n) if labels[i]==k] for k in sorted(set(labels))]
        # A twin cell can be ordered arbitrarily; otherwise individualize.
        for g in groups:
            if len(g)>1 and not all(all(A[i][k]==A[j][k] for k in range(n) if k!=i and k!=j) for i in g for j in g):
                out=[]
                for i in g:
                    nl=[(labels[j],int(j==i)) for j in range(n)]
                    ranks={s:k for k,s in enumerate(sorted(set(nl)))}
                    out.append(rec([ranks[s] for s in nl]))
                return min(out)
        p=sum(groups,[])
        return ((0,)*n,tuple(A[i][j] for k,i in enumerate(p) for j in p[k+1:]))
    return rec([0]*n)

def residuals(log):
    seen=defaultdict(set)
    for line in open(log):
        if not line.startswith('SURVIVOR '):continue
        import ast
        gs=ast.literal_eval(line[len('SURVIVOR '):]);n=sum(len(g[0]) for g in gs)
        active=tuple(sorted(canonical(P.matrix(g)) for g in gs if len(g[0])>1))
        seen[n].add(active)
    return seen

def linear_system(A,B,internal):
    l,m=len(A),len(B)
    es=[(i,j) for i in range(l) for j in range(m) if not internal or i<j];ix={e:k for k,e in enumerate(es)}
    def index(i,j):
        if internal:
            if i==j:return None
            return ix[tuple(sorted((i,j)))]
        return ix[i,j]
    M=[]
    for i in range(l):
        for j in range(m):
            if internal and i>=j:continue
            row=[0]*len(es)
            for z in range(l):
                k=index(z,j)
                if k is not None:row[k]+=A[i][z]
            for z in range(m):
                k=index(i,z)
                if k is not None:row[k]-=B[z][j]
            if any(row):M.append(row)
    if M:R,piv=sp.Matrix(M).rref()
    else:R,piv=sp.zeros(0,len(es)),()
    free=[j for j in range(len(es)) if j not in piv]
    return es,ix,R,piv,free

def block_actions(g,h,internal,maxfree=22):
    A,B=P.matrix(g),P.matrix(h);l,m=len(A),len(B)
    es,ix,R,piv,free=linear_system(A,B,internal)
    if len(free)>maxfree:return None,len(free)
    rows=[tuple(-R[i,j] for j in free) for i in range(len(piv))]
    from math import lcm
    scaled=[]
    for row in rows:
        d=lcm(*(int(x.q) for x in row));scaled.append((d,tuple(int(x*d) for x in row)))
    # Represent X restricted to im B by its product XB. Enumerate witnesses
    # exactly but retain only projected actions (kernel signs immaterial).
    vals=[0]*len(es);actions=set();count=0
    for bits in product((-1,1),repeat=len(free)):
        pv=[sum(x*y for x,y in zip(row,bits)) for d,row in scaled]
        if any(abs(x)!=d for x,(d,row) in zip(pv,scaled)):continue
        for k,x in zip(free,bits):vals[k]=x
        for k,x,(d,row) in zip(piv,pv,scaled):vals[k]=x//d
        X=[[0]*m for _ in range(l)]
        for (i,j),v in zip(es,vals):
            X[i][j]=v
            if internal:X[j][i]=v
        T=tuple(sum(X[i][k]*B[k][j] for k in range(m)) for i in range(l) for j in range(m))
        actions.add(T);count+=1
    return actions,len(free)

def mat(t,l,m):return sp.Matrix(l,m,t)
def check_two(n,gs):
    g,h=gs;l,m=len(g[0]),len(h[0]);A=sp.Matrix(P.matrix(g));B=sp.Matrix(P.matrix(h));c=n-1
    U,du=block_actions(g,g,True);V,dv=block_actions(h,h,True);X,dx=block_actions(g,h,False)
    if None in (U,V,X):return 'SKIP', (du,dv,dx)
    U=[mat(t,l,l) for t in U];V=[mat(t,m,m) for t in V];X=[mat(t,l,m) for t in X]
    R=(c*sp.eye(l)-4*A)*A*A;Qm=(c*sp.eye(m)-4*B)*B*B
    a=defaultdict(list);b=defaultdict(list)
    for u in U:a[tuple(R-u*u)].append(u)
    for v in V:b[tuple(Qm-v*v)].append(v)
    found=0
    for x in X:
        for u in a.get(tuple(x*x.T),[]):
            for v in b.get(tuple(x.T*x),[]):
                if u*x+x*v==sp.zeros(l,m):found+=1
    return found,(len(U),len(V),len(X))

if __name__=='__main__':
    R=residuals(sys.argv[1])
    assert {n:len(g) for n,g in R.items()}=={18:6,22:4,26:2}
    for n,gs0 in sorted(R.items()):
        print('n',n,'canonical residuals',len(gs0),flush=True)
        for gs in sorted(gs0):
            sizes=[len(g[0]) for g in gs]
            if sum(sizes)==16 and all(all(sum(r)==2 for r in P.matrix(g)) for g in gs):
                assert any(k%2==0 for k in sizes) and 16>=n//2+2
                print('cycle partial symmetry',n,sizes,flush=True);continue
            assert len(gs)==2
            res=check_two(n,gs)
            print('active_square',n,sizes,res,flush=True)
            assert res[0]==0
    print('PASS all E=16 residuals')
