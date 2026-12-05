"""Exact labeled-grid check for Agent38's shared external repair theorem.
Run Python 3.8+. No dependencies. Compares every grouped local coefficient
with the direct integer formal-series recurrence; the theorem is analytic.
"""
from itertools import product, combinations
from math import gcd, lcm, prod
from collections import Counter

def primepowers(n):
    p=2
    while p*p<=n:
        z=1
        while n%p==0: z*=p;n//=p
        if z>1:yield z
        p+=1
    if n>1:yield n

def data(C,d,a,repair):
    T=C-d;n=T//d;x=[T//w for w in a]
    assert C%d==0 and all(T%w==0 and C%w and 0<2*w<C for w in a)
    assert C%gcd(*a)==0
    pp=list(primepowers(n));options=[[i for i in range(3) if x[i]%p==0] for p in pp]
    def split(choice):return [prod(p for p,i in zip(pp,choice) if i==j) for j in range(3)]
    N=max((split(ch) for ch in product(*options)),key=lambda N:sum(v>1 for v in N))
    r=[n//gcd(n,lcm(*(x[j] for j in range(3) if j!=i))) for i in range(3)]
    assert all(N[i]%r[i]==0 for i in range(3))
    groups={}
    for i in range(3):
        if r[i]>1:
            v=repair[i];assert C%v==0 and (C-v)%gcd(*(a[j] for j in range(3) if j!=i))==0
            groups.setdefault(v,[]).append(i)
    digits=[];ops={}
    for v,I in groups.items():
        R=prod(r[i] for i in I);assert (C//v-1)%R==0
        if len(I)==1:
            ops[I[0]]=len(digits);digits.append((R,v,1))
        else:
            J=I[:1];K=I[1:];A=prod(r[i] for i in J);B=prod(r[i] for i in K)
            if 2*A*pow(A,-1,B)>A*B+1:A,B,J,K=B,A,K,J
            k=pow(A,-1,B)
            assert 2*A*k<=A*B+1
            for i in J:ops[i]=len(digits)
            digits.append((A,v,1))
            for i in K:ops[i]=len(digits)
            digits.append((B,A*v,k))
    active=[i for i in range(3) if N[i]>1];assert len(active)>=2
    if len(active)==2:I,J=active
    else:I,J=next((i,j) for i,j in combinations(range(3),2) if ops.get(i,-1)!=ops.get(j,-2) or i not in ops or j not in ops)
    assert I not in ops or J not in ops or ops[I]!=ops[J]
    K=3-I-J
    B2=sum((s-1)*w for s,w,k in digits)
    M2=4*T+2*d-2*sum(a)+B2
    return T,n,x,N,r,digits,ops,I,J,K,M2

def check(C,d,a,repair):
    T,n,x,N,r,digits,ops,I,J,K,M2=data(C,d,a,repair)
    M=M2//2
    Z=Counter()
    for rho in product(*(range(0,T,T//z) for z in N)):
        for b in product(*(range(w,T,w) for w in a)):
            u=tuple((p+q)%T for p,q in zip(rho,b))
            lev=sum(p<q for p,q in zip(u,rho))-sum(rho)//T
            Z[(u,lev)]+=1
    out=[0]*(M+1);groups=0
    def repr_pair(p,i):
        j,k=[j for j in range(3) if j!=i];g=gcd(a[j],a[k]);assert p%g==0
        mod=a[k]//g
        v=(p//g*pow(a[j]//g,-1,mod))%mod if mod>1 else 0
        w=((p-v*a[j])//a[k])%x[k]
        al=[0]*3;al[j]=v*a[j];al[k]=w*a[k]
        if N[i]==1 and sum(z>1 for z in N)==2:
            al=list(next(rho for rho in product(*(range(0,T,T//z) for z in N)) if sum(rho)%T==p%T))
            assert al[i]==0
        H=(sum(al)-p)//T;assert sum(al)-H*T==p
        return al,H
    for e in product(*(range(s) for s,w,k in digits)):
        E=sum(ei*w for ei,(s,w,k) in zip(e,digits))
        P=[]
        for i in range(3):
            p=d
            if i in ops:
                z=ops[i];s,w,k=digits[z];p=d-k*w+(s*w if e[z]<k else 0)
            assert -T<2*p and p<=T and E+p>=d
            P.append(repr_pair(p,i))
        al01=[(P[I][0][i]+P[J][0][i])%T for i in range(3)]
        H01=P[I][1]+P[J][1]-sum((P[I][0][i]+P[J][0][i])//T for i in range(3))
        for u in product(*(range(0,T,w) for w in a)):
            h=[H-sum(ui<ai for ui,ai in zip(u,al)) for al,H in P]
            h01=H01-sum(ui<ai for ui,ai in zip(u,al01));assert h01>=h[I]+h[J]-1
            for lev in range(-2,4):
                D=E-sum(a)+T*lev+sum(u)
                if not 0<=D<=M:continue
                A=sum((ui>0)*((lev>=2)-(lev-2+hi>=0)) for ui,hi in zip(u,h))
                Kval=max(lev-2,0)-max(lev-2+h[I],0)-max(lev-2+h[J],0)+max(lev-2+h01,0)
                S=(sum(all(u[j]>0 for j in range(3) if i!=j) for i in range(3)) if lev==1 else 0)
                z=Z[(u,lev)]+S+A+Kval
                assert z>=0,(C,d,a,repair,e,u,lev,z,P,h,h01,Z[(u,lev)])
                groups+=1;out[D]+=z
    direct=[0]*(M+1);direct[0]=1
    for w in [d,*a,*[w for s,w,k in digits]]:
        for j in range(w,M+1):direct[j]+=direct[j-w]
    for w in [T,*[C-w for w in a],*[s*w for s,w,k in digits]]:
        for j in range(M,w-1,-1):direct[j]-=direct[j-w]
    assert direct==out,(C,d,a,repair,next((i for i in range(M+1) if direct[i]!=out[i]),None))
    print('PASS',C,d,a,repair,'grid',N,'orders',r,'digits',digits,'groups',groups,'midpoint',M,'max',max(out),flush=True)
    return groups,M+1

if __name__=='__main__':
    cases=[(49,1,(3,12,2),{0:7,2:7}),(272,2,(10,6,45),{0:17,1:17}),(1860,60,(75,200,72),{0:620,2:10}),(602,2,(24,15,20),{0:7,1:14,2:14})]
    for args in cases:check(*args)
