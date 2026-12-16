#!/usr/bin/env python3
"""Independent exact checks of level-7 fiber moments and CM sector sums."""
from collections import Counter
from functools import lru_cache
from math import gcd,isqrt

def mul(a,b,pol,q):
    z=0
    while b:
        if b&1:z^=a
        b>>=1; a<<=1
        if a&q:a^=pol
    return z

def field(t):
    q=1<<t
    for pol in range(q+1,2*q,2):
        x=1; logs=[-1]*q; exps=[]
        for k in range(q-1):
            if logs[x]!=-1:break
            logs[x]=k;exps.append(x);x=mul(x,2 if t>1 else 1,pol,q)
        if len(exps)==q-1 and x==1:
            return logs,exps
    raise AssertionError(t)

def traces(n):
    A=[2,1]
    for _ in range(2,n+1):A.append(A[-1]-2*A[-2])
    return A

def fiber(t,A):
    q=1<<t; logs,exps=field(t); M=q-1
    count=Counter()
    for a in range(1,q):
        k=logs[a]
        j=a^exps[(-3*k)%M]^exps[(-7*k)%M]
        if j:count[j]+=1
    hist=Counter(count.values())
    assert set(hist)<={1,2,8},(t,hist)
    L=sum(count.values());P=sum(v*(v-1) for v in count.values())
    U,I=hist[1],hist[8]
    e,f=int(t%2==0),int(t%3==0)
    assert L==q-1-2*e,(t,L)
    assert P==q-2-A[t]-(-1)**t-4*e-6*f,(t,P)
    assert U==A[t]+4*e+6*f+48*I,(t,U,I,A[t])
    return U,I

def mobius(n):
    p=2; z=1
    while p*p<=n:
        if n%p==0:
            n//=p;z=-z
            if n%p==0:return 0
        p+=1
    return -z if n>1 else z

def ds(n):return [d for d in range(1,n+1) if n%d==0]

def fac(n):
    p=2; z={}
    while p*p<=n:
        while n%p==0:z[p]=z.get(p,0)+1;n//=p
        p+=1
    if n>1:z[n]=1
    return z

@lru_cache(None)
def classno(m):
    H=0
    for a in range(1,isqrt(m//3)+1):
        for b in range(1,a+1,2):
            D=b*b+m
            if D%(4*a):continue
            c=D//(4*a)
            if c<a or gcd(gcd(a,b),c)!=1:continue
            H+=1 if b==a or a==c else 2
    return H

def cm_sector(t):
    N=1<<(t+2); z={}
    for u in range(1,isqrt(N-1)+1,2):
        M=N-u*u
        # All positive square divisors v^2; for unipotent 7 require v7(v)=0.
        if M%7:continue
        f=fac(M);vs=[1]
        for p,a in f.items():
            if p==7:continue
            vs=[v*p**e for v in vs for e in range(a//2+1)]
        for v in vs:
            m=M//(v*v)
            assert m%8==7 and m%7==0 and v%7!=0
            assert m not in z,(m,t)
            z[m]=(u,v,classno(m))
    return z

def field7_rankone(m):
    f=fac(m)
    return len(f)==2 and f.get(7,0)%2==1 and all(e%2==0 for p,e in f.items() if p!=7)

def main(N=16):
    A=traces(max(512,N));U=[0];I=[0];Z=[{}]
    for t in range(1,N+1):
        u,i=fiber(t,A);U.append(u);I.append(i)
        z=cm_sector(t);Z.append(z)
        assert sum(h for _,_,h in z.values())==u,(t,u,z)
        ex={m:v for m,v in z.items() if not any(m in Z[d] for d in ds(t) if d<t)}
        # Minimal h can have vanished at t if 7 divides t/h, but if present at t,
        # it is present at every divisor d divisible by h. Hence this is exact.
        E=sum(h for _,_,h in ex.values())
        M=sum(mobius(t//d)*U[d] for d in ds(t) if (t//d)%7)
        assert E==M,(t,E,M)
        s=(t&-t).bit_length()-1
        W=sum(mobius(t//d)*(A[d]+4*(d%2==0)+6*(d%3==0)) for d in ds(t) if (t//d)%7)
        assert (E-W)%(1<<(s+2))==0
        F=sum(h for m,(_,_,h) in ex.items() if field7_rankone(m))
        assert E%t==0 and F%t==0
        if s>=4:
            b=t>>s
            while b%7==0:b//=7
            target=2 if b==1 else 0
            assert (E//t)%4==target and (F//t)%4==target and (E-F)//t%4==0
        print(t,'U,I=',u,i,'CM',len(z),'exact',len(ex),'quotient mod4',E//t%4,'field7 rank1 quotient mod4',F//t%4,flush=True)
    # High-exponent Lucas congruence and restricted divisor-Mobius formula
    # independent of finite-field and CM enumeration.
    for t in range(16,513,16):
        s=(t&-t).bit_length()-1;b=t>>s
        W=sum(mobius(t//d)*(A[d]+4*(d%2==0)+6*(d%3==0)) for d in ds(t) if (t//d)%7)
        while b%7==0:b//=7
        assert W%(1<<(s+2))==(1<<(s+1) if b==1 else 0)
        assert A[t//2]%(1<<(s+2))==1+(1<<(s+1))
    print('PASS: all finite-field fiber moments, exact CM sectors and high-dyadic Lucas congruences')
if __name__=='__main__':
    import sys
    main(int(sys.argv[1]) if len(sys.argv)>1 else 16)
