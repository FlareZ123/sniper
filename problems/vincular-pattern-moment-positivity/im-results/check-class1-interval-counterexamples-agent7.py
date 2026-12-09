#!/usr/bin/env python3
"""Exact rational sign certificates; no third-party dependencies."""
from fractions import Fraction as F


def forward(n,u,p,r):
    pp=[p**j for j in range(n+1)]; rr=[r**j for j in range(n+1)]
    B={}; C={u:1}
    if u==n: return B,C
    vec=[1]*(u+1)
    for v in range(u+1,n+1):
        c=sum(vec); C[v]=c
        B[v]=sum(x*pp[h]*rr[v-1-h] for h,x in enumerate(vec))
        if v==n: break
        total=c*rr[v-1]; nxt=[total]
        for h,x in enumerate(vec):
            total+=(pp[h]*rr[v-1-h]-rr[v-1])*x
            nxt.append(total)
        vec=nxt
    return B,C


def backward(v,p,r,marked):
    pp=[p**j for j in range(v+1)]; rr=[r**j for j in range(v+1)]
    out={v:1}
    vec=[pp[h]*rr[v-1-h] if marked else 1 for h in range(v)]
    for j in range(v-1,-1,-1):
        out[j]=sum(vec)
        if j==0: break
        total=out[j]*rr[j-1]; suffix=vec[-1]; nxt=[]
        for h in range(j-1,-1,-1):
            nxt.append(total+(pp[h]*rr[j-1-h]-rr[j-1])*suffix)
            suffix+=vec[h]
        vec=nxt[::-1]
    return out


def setup(n,p,r):
    B0,C0=forward(n,0,p,r); Cend=backward(n,p,r,False)
    assert C0[n]==Cend[0]
    D=C0[n]*r**(n-1)
    q={i:F(B0[i]*Cend[i]*r**(n-1 if i<n else 0),D)
       for i in range(2,n+1)}
    return Cend,q


def marked_cost(u,v,p,r):
    B,_=forward(v,u,p,r); Bb=backward(v,p,r,True)
    assert B[v]==Bb[u]
    return F(p**v,r**v)+F(sum(B[i]*Bb[i] for i in range(max(2,u+1),v)),B[v])


def tail_cost(v,n,p,r,Cend):
    if v==n: return F(0)
    B,C=forward(n,v,p,r); assert C[n]==Cend[v]
    return F(sum(B[i]*Cend[i]*r**(n-1 if i<n else 0) for i in range(max(2,v+1),n+1)),C[n]*r**(n-1))


def intervals(n,u,v,p,r):
    Cend,q=setup(n,p,r)
    I=marked_cost(u,v,p,r)-sum(q[i] for i in range(max(2,u+1),v+1))
    II=I+tail_cost(v,n,p,r,Cend)-sum(q[i] for i in range(v+1,n+1))
    return I,II


def masks(n,T,p,r):
    Cend,q=setup(n,p,r)
    cost=F(0); u=0
    for v in T:
        cost+=marked_cost(u,v,p,r); u=v
    return cost+tail_cost(u,n,p,r,Cend)-sum(q.values())


def direct_q(n,T,p,r):
    # Independent rational recurrence, using explicit sum over prior rank.
    q=F(p,r); vec=[F(1)]
    for j in range(1,n):
        vec=[sum(x*(q**h if j in T or h<k else 1)
                 for h,x in enumerate(vec)) for k in range(j+1)]
    return sum(x*(q**h if n in T else 1) for h,x in enumerate(vec))


def small_checks():
    from itertools import combinations
    checks=0
    for n in range(2,8):
        for p,r in [(3,2),(5,4)]:
            P=direct_q(n,(),p,r); q=F(p,r)
            U0=sum(direct_q(n,(i,),p,r)/P for i in range(2,n+1))
            for k in range(1,min(3,n)):
                for T in combinations(range(2,n+1),k):
                    QT=direct_q(n,T,p,r)
                    value=sum(q**i if i in T else direct_q(n,T+(i,),p,r)/QT for i in range(2,n+1))-U0
                    assert masks(n,T,p,r)==value
                    checks+=1
    return checks


if __name__=='__main__':
    print('independent direct-rank identity checks:',small_checks(),flush=True)
    I,II=intervals(100,87,100,11,10)
    assert I==II and -33<I<-32
    print('n=100,u=87,v=100,q=11/10: -33 < I/(PB)=II/(PBC) < -32',flush=True)
    I,II=intervals(100,86,99,11,10)
    assert 9953<I<9954 and -281<II<-280
    print('n=100,u=86,v=99,q=11/10: 9953 < I/(PB) < 9954; -281 < II/(PBC) < -280',flush=True)
    I,II=intervals(200,187,200,21,20)
    assert I==II and -2627<I<-2626
    print('n=200,u=187,v=200,q=21/20: -2627 < I/(PB)=II/(PBC) < -2626',flush=True)
    M=masks(200,(156,176),27,25)
    assert -31883<M<-31882 and M+2<0
    print('n=200,T={156,176},q=27/25: -31883 < (P U(T)-Q(T) U(empty))/(P Q(T)) < -31882',flush=True)
    print('PASS all exact counterexample certificates')
