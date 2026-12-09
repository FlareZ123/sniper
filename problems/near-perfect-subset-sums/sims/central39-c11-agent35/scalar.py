#!/usr/bin/env python3
"""Complete C11 scalar classification for (m,r)=(78,39), using exact moment and digit constraints."""
from math import comb
from itertools import product
P,M,R=11,78,39
N=comb(M,R); T=N//P
assert N%P==0 and T%P!=0

def canonical(v):
    return min(tuple(v[(a*x+b)%P] for x in range(P)) for a in range(1,P) for b in range(P))

def moment_reps():
    p=P
    fac=[1]*p
    for k in range(1,p): fac[k]=fac[k-1]*k%p
    L=[[0]*(R+1)]+[[0]+[(-1)**(a-1)*pow(a,h-1,p)%p for a in range(1,R+1)] for h in range(1,p)]
    F=[[comb(M,j)%p for j in range(R+1)]]+[[0]*(R+1) for h in range(1,p)]
    def conv(a,b):
        return [sum(a[i]*b[j-i] for i in range(1,j+1))%p for j in range(R+1)]
    lin=[None]+[conv(L[h],F[0]) for h in range(1,p)]
    E=[M%p]+[0]*(p-1)
    reps=set();nodes=leaves=0
    # Invert moments using the indicator polynomials 1-(X-x)^10.
    I=[[fac[k]*((int(k==0)-int(k==p-1)) if x==0 else (0 if k==0 else -pow(x,-k,p)))%p for k in range(p)] for x in range(p)]
    def rec(k):
        nonlocal nodes,leaves
        nodes+=1
        if k==p:
            leaves+=1
            a=tuple(sum(u*v for u,v in zip(row,E))%p for row in I)
            if sum(a)<=M and (M-sum(a))%p==0:reps.add(canonical(a))
            return
        K=[0]*(R+1)
        for h in range(1,k):
            if E[h]:
                c=h*E[h]*pow(k,-1,p)%p
                K=[(x+c*y)%p for x,y in zip(K,conv(L[h],F[k-h]))]
        rhs=((-T*pow(fac[-1],-1,p) if k==p-1 else 0)-K[R])%p
        a=lin[k][R]
        if a: opts=[rhs*pow(a,-1,p)%p]
        elif rhs:return
        else:opts=range(p)
        # Translate to make E_1=0, possible because M=1 mod11.
        if k==1:opts=[0] if 0 in opts else []
        for e in opts:
            E[k]=e;F[k]=[(x+e*y)%p for x,y in zip(K,lin[k])];rec(k+1)
    rec(1); print('moment nodes/leaves/reps',nodes,leaves,len(reps),flush=True)
    assert (nodes,leaves,len(reps))==(32211,14641,1466)
    return reps

def poly(a,mod):
    f=[[0]*P for _ in range(R+1)];f[0][0]=1
    t=0
    for x,n in enumerate(a):
        for _ in range(n):
            t+=1
            for j in range(min(t,R),0,-1):
                for y,v in enumerate(f[j-1]):f[j][(y+x)%P]=(f[j][(y+x)%P]+v)%mod
    return f

def central(f,b,mod):
    return [[sum(comb(b,k)*f[j-P*k][y] for k in range(min(j//P,b)+1))%mod for y in range(P)] for j in range(R+1)]

def solutions(rows,rhs,budget):
    a=[[x%P for x in row]+[y%P] for row,y in zip(rows,rhs)]; piv=[];k=0
    for j in range(P):
        i=next((i for i in range(k,len(a)) if a[i][j]),None)
        if i is None:continue
        a[i],a[k]=a[k],a[i];w=pow(a[k][j],-1,P);a[k]=[w*x%P for x in a[k]]
        for i in range(len(a)):
            if i!=k and a[i][j]:w=a[i][j];a[i]=[(x-w*y)%P for x,y in zip(a[i],a[k])]
        piv.append(j);k+=1
    if any(row[-1] for row in a[k:]):return
    free=[j for j in range(P) if j not in piv]
    def bounded(k,b):
        if not k:yield ();return
        for x in range(min(P-1,b)+1):
            for z in bounded(k-1,b-x):yield (x,)+z
    for values in bounded(len(free),budget):
        x=[0]*P
        for j,v in zip(free,values):x[j]=v
        for i,j in enumerate(piv):x[j]=(a[i][-1]-sum(a[i][l]*x[l] for l in free))%P
        if sum(x)==budget:yield x

def lift(reps):
    ans=set();surv=0
    for a in sorted(reps):
        b=(M-sum(a))//P;f=poly(a,P*P)
        C=central(f,b,P*P)[R]
        assert all((T-v)%P==0 for v in C)
        if b==0:
            if all(v==T%(P*P) for v in C):ans.add(a)
            continue
        Q=central(f,b-1,P)
        rows=[[sum((comb(P,j)//P)*Q[R-j][(y-x*j)%P] for j in range(1,P))%P for x in range(P)] for y in range(P)]
        rhs=[(T-v)//P%P for v in C]
        rows.append([1]*P);rhs.append(b)
        for x in solutions(rows,rhs,b):
            surv+=1;ans.add(canonical(tuple(u+P*v for u,v in zip(a,x))))
    print('mod121 solutions',surv,sorted(ans),flush=True)
    ans={a for a in ans if all(v==T for v in poly(a,N+1)[R])}
    assert ans=={(7,)*10+(8,)}
    # Sufficiency independently by exact count (also full-cycle factorization).
    assert all(v==T for v in poly((8,)+(7,)*10,N+1)[R])
    print('PASS: C11 marginal exactly seven full cycles plus one extra.')
if __name__=='__main__':lift(moment_reps())
