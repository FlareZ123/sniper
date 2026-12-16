#!/usr/bin/env python3
"""Exhaustive exact coefficient system for the four exceptional (a,p) pairs.
Center A, normalize sum(B) to 0 or 1. No random or subset sampling.
"""
from itertools import product
from functools import lru_cache
from math import prod

def solve_affine(M,r,p):
    n=len(M[0]);R=[[(x%p) for x in row]+[y%p] for row,y in zip(M,r)];piv=[];k=0
    for col in range(n):
        t=next((i for i in range(k,len(R)) if R[i][col]),None)
        if t is None:continue
        R[k],R[t]=R[t],R[k];q=pow(R[k][col],-1,p);R[k]=[q*x%p for x in R[k]]
        for i in range(len(R)):
            if i==k:continue
            q=R[i][col];R[i]=[(x-q*y)%p for x,y in zip(R[i],R[k])]
        piv.append(col);k+=1
    if any(row[-1] for row in R[k:]):return
    free=[j for j in range(n) if j not in piv]
    for vals in product(range(p),repeat=len(free)):
        x=[0]*n
        for j,z in zip(free,vals):x[j]=z
        for i,j in enumerate(piv):x[j]=(R[i][-1]-sum(R[i][h]*x[h] for h in free))%p
        yield x

def classify(a,b,p,verbose=True):
    @lru_cache(None)
    def W(j,s,l,side):
        N=a+b-1-j;i=a-1-s;y=b-j+s
        num=prod(range(N,N+l))*(i-y+(l if side==0 else -l));z=i if side==0 else y
        return num*pow(prod(range(z+1,z+1+l))%p,-1,p)%p
    def equations(C,j,rows):
        @lru_cache(None)
        def red(side,l,h):
            if l==0:return 1
            if l<h:return 0
            return sum(C[side][k]*red(side,l-k,h) for k in range(1,min(l,len(C[side])-1)+1))%p
        out=[]
        for s in rows:
            z=(a-b+j-1-2*s)*C[2][j]
            for l in range(1,j+1):
                for side,h in enumerate((s+1,j-s)):
                    if l>=h:z+=C[2][j-l]*W(j,s,l,side)*red(side,l,h)
            out.append(z%p)
        return out
    def step(C,j):
        N=[x[:] for x in C];sides=[]
        for side,degree in enumerate((a,b,a+b-2)):
            if len(N[side])<=j and j<=degree:N[side].append(0);sides.append(side)
        rows=list(range(max(0,j-b),min(j,a)))
        M=[[W(j,s,j,z) if z<2 else a-b+j-1-2*s for z in sides] for s in rows]
        rhs=[-x for x in equations(N,j,rows)]
        for vals in solve_affine(M,rhs,p):
            Q=[x[:] for x in N]
            for z,c in zip(sides,vals):Q[z][j]=c
            yield Q
    def roots(C):
        n=len(C)-1
        return tuple(x for x in range(p) if (pow(x,n,p)-sum(C[j]*pow(x,n-j,p) for j in range(1,n+1)))%p==0)
    actual=[];history=[]
    for v in (0,1):
        states=[[[0,0],[0,v],[1]]]
        for j in range(1,a+1):
            states=[R for C in states for R in step(C,j)]
            history.append((v,j,len(states)))
            if not states:break
        for C in states:
            A,B=roots(C[0]),roots(C[1])
            if len(A)!=a or len(B)!=b:continue
            S={(x+y)%p for x in A for y in B if x!=y}
            if len(S)!=a+b-2:continue
            t=v*pow((b*(a-b))%p,-1,p)%p
            modelA={((2*i-a+1)*t)%p for i in range(a)}
            modelB={((2*i-a+1)*t)%p for i in range(a-b,a)}
            actual.append((v,A,B,A==tuple(sorted(modelA)) and B==tuple(sorted(modelB))))
    if verbose:print(a,b,p,'history',history,'actual',actual,flush=True)
    return actual,history

def run():
    A=(0,4,7,8,10,11,12);B=(0,7,8,11)
    orbit={(tuple(sorted(x*t%13 for x in A)),tuple(sorted(x*t%13 for x in B))) for t in range(1,13)}
    assert len(orbit)==4
    for a,p in ((7,13),(14,29),(10,31),(26,31)):
        actual,history=classify(a,4,p)
        assert sum(ap for v,X,Y,ap in actual)==1
        assert {(X,Y) for v,X,Y,ap in actual if not ap}==(orbit if (a,p)==(7,13) else set())
        assert all(v==0 for v,X,Y,ap in actual if not ap)
        assert all(v==1 for v,X,Y,ap in actual if ap)
    print("PASS complete finite coefficient classification")
if __name__=='__main__':run()
