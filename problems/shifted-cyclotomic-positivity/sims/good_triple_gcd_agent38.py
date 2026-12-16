"""Exact local coefficient comparison for the general good-triple-gcd theorem.
Python 3.9+, no dependencies; six diagnostic cases, not a proof premise."""
from itertools import product
from math import gcd,lcm,prod
from collections import Counter
from labeled_shared_repairs_agent38 import primepowers

def data(C,d,a,repair):
    T=C-d;n=T//d;x=[T//w for w in a]
    assert C%d==0 and all(T%w==0 and C%w and 0<2*w<C for w in a)
    assert C%gcd(*a)==0
    pp=list(primepowers(n));options=[[i for i in range(3) if x[i]%p==0] for p in pp]
    def split(choice):return [prod(p for p,i in zip(pp,choice) if i==j) for j in range(3)]
    N=max((split(ch) for ch in product(*options)),key=lambda N:sum(v>1 for v in N))
    r=[n//gcd(n,lcm(*(x[j] for j in range(3) if j!=i))) for i in range(3)]
    assert all(N[i]%r[i]==0 for i in range(3))
    I=[i for i in range(3) if r[i]>1 and i not in repair]
    assert I and all((C-a[i])%gcd(*(a[j] for j in range(3) if j!=i))==0 for i in I)
    assert all((C-w)%b for w in a for b in a)
    groups={}
    for i in range(3):
        if r[i]>1 and i not in I:
            v=repair[i];assert C%v==0 and (C-v)%gcd(*(a[j] for j in range(3) if j!=i))==0
            assert all((C-v)%w for w in a)
            groups.setdefault(v,[]).append(i)
    digits=[];ops={}
    for v,J in groups.items():
        R=prod(r[i] for i in J);assert (C//v-1)%R==0
        for i in J:ops[i]=len(digits)
        digits.append((R,v,1))
    B2=sum((s-1)*w for s,w,k in digits)
    M2=4*T+2*d-2*sum(a)+B2
    assert 2*d+B2<2*T
    return T,n,x,N,r,I,digits,ops,M2

def check(C,d,a,repair):
    T,n,x,N,r,I,digits,ops,M2=data(C,d,a,repair)
    M=M2//2
    Z=Counter()
    for rho in product(*(range(0,T,T//z) for z in N)):
        for b in product(*(range(w,T,w) for w in a)):
            u=tuple((p+q)%T for p,q in zip(rho,b))
            lev=sum(p<q for p,q in zip(u,rho))-sum(rho)//T
            Z[(u,lev)]+=1
    out=[0]*(M+1);groups=0
    def repr_pair(p,i,internal=False):
        j,k=[j for j in range(3) if j!=i];g=gcd(a[j],a[k]);assert p%g==0
        opts=[]
        for u in range(0,T,a[j]):
            v=(p-u)%T
            if v%a[k]==0:opts.append((u,v))
        u,v=min(opts,key=sum)
        al=[0]*3;al[j]=u;al[k]=v
        if internal:al[i]=a[i];p+=a[i]
        if N[i]==1 and sum(z>1 for z in N)==2 and not internal:
            al=list(next(rho for rho in product(*(range(0,T,T//z) for z in N)) if sum(rho)%T==p%T))
            assert al[i]==0
        H=(sum(al)-p)//T;assert sum(al)-H*T==p
        return al,H
    for e in product(*(range(s) for s,w,k in digits)):
        E=sum(ei*w for ei,(s,w,k) in zip(e,digits))
        P=[]
        for i in range(3):
            if i in I:
                P.append(repr_pair(d-a[i],i,True));continue
            p=d
            if i in ops:
                z=ops[i];s,w,k=digits[z];p=d-k*w+(s*w if e[z]<k else 0)
            assert -T<2*p and p<=T and E+p>=d
            P.append(repr_pair(p,i))
        big=[i for i in I if P[i][1]==2]
        assert len(big)<=1
        if big:assert all(z>1 for z in r)
        for u in product(*(range(0,T,w) for w in a)):
            h=[H-sum(ui<ai for ui,ai in zip(u,al)) for al,H in P]
            for lev in range(-2,3):
                D=E-sum(a)+T*lev+sum(u)
                if not 0<=D<=M:continue
                A=sum((u[i]>0)*(lev>=2)-(u[i]!=(a[i] if i in I else 0))*(lev-2+h[i]>=0) for i in range(3))
                S=(sum(all(u[j]>0 for j in range(3) if i!=j) for i in range(3)) if lev==1 else 0)
                z=Z[(u,lev)]+S+A
                assert z>=0,(C,d,a,repair,e,u,lev,z,P,h,Z[(u,lev)])
                groups+=1;out[D]+=z
    direct=[0]*(M+1);direct[0]=1
    for w in [d,*a,*[w for s,w,k in digits]]:
        for j in range(w,M+1):direct[j]+=direct[j-w]
    for w in [T,*[C-w for w in a],*[s*w for s,w,k in digits]]:
        for j in range(M,w-1,-1):direct[j]-=direct[j-w]
    assert direct==out,(C,d,a,repair,next((i for i in range(M+1) if direct[i]!=out[i]),None))
    print('PASS',C,d,a,repair,'grid',N,'internal',I,'large',big,'groups',groups,'midpoint',M,'max',max(out),flush=True)
    return groups,M+1

if __name__=='__main__':
    cases=[(636,6,(35,63,90),{0:159,1:1}),(3248,14,(33,294,539),{0:112,1:58}),
           (31,1,(6,10,15),{}),(61,1,(4,6,15),{}),(63,3,(4,5,6),{}),(91,7,(4,6,21),{})]
    counts=[check(*args) for args in cases]
    assert tuple(map(sum,zip(*counts)))==(1004923,7865)
