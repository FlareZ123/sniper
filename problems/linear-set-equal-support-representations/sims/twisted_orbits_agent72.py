#!/usr/bin/env python3
"""Exact twisted cubic parameter orbits, with independent literal finite-field tests."""
from itertools import combinations
from math import gcd
from collections import Counter


def parameters(q,n):
    Q=q**3; L=(q**n-1)//(Q-1); h=q*q+q+1; D=L*(q-1)
    # u=l+L*a, v=l+L*b, 1<=l<L, 0<=a<b<q-1
    M=(q**n-1)//(q**6-1) if n%6==0 else None
    for l in range(1,L):
        for a,b in combinations(range(q-1),2):
            u,v=l+L*a,l+L*b
            if M is not None and u%M==0:
                assert v%M==0
                if (u//M+(v-u)//L)%(q-1)==0: continue
            yield (u,v)


def pair_action(pair,P,D,L):
    u,v=pair; pu,pv=P*u,P*v
    a,b=pu%D,pv%D
    m,n=(pu-a)//D,(pv-b)//D
    return (a,b) if a<b else (b,a),m,n,a>b,(b-a)//L


def tag_action(state,P,q,D,L,h):
    u,v,k=state
    pair,m,n,swap,ratio=pair_action((u,v),P,D,L)
    return (*pair,(P*k-m-q*n-(ratio if swap else 0))%h)


def orbit_count(states,action,order):
    seen=set(); sizes=Counter()
    for x in states:
        if x in seen:continue
        y=x; z=set()
        while y not in z:
            z.add(y);y=action(y)
        assert y==x and order%len(z)==0 and not(z&seen)
        seen.update(z);sizes[len(z)]+=1
    assert seen==states
    return sizes


def congr(a,b,m):
    g=gcd(a,m)
    if b%g:return None
    a,b,m=a//g,b//g,m//g
    return ((b*pow(a,-1,m))%m,m) if m>1 else (0,1)


def crt(x,y):
    if x is None or y is None:return None
    a,m=x;b,n=y
    c=congr(m,b-a,n)
    if c is None:return None
    k,t=c
    return ((a+m*k)%(m*t),m*t)


def crt_count(q,n,P,epsilon,tag):
    """Ordered fixed states; epsilon=1 allows transposition of factor labels."""
    Q=q**3; M=q**n-1; h=q*q+q+1; L=M//(Q-1); m=q-1; D=L*m
    G=gcd(P-1,M); C=gcd(D,M//G) if tag else 1
    Z=G*C//D if tag else 1
    M2=M//(q**6-1) if n%6==0 else None
    total=0
    for a in range(1,m):
        if (P-(-1)**epsilon)*a%m:continue
        base=crt(congr(P-1,epsilon*L*a,D),congr(q+1,-q*L*a,C))
        def count(x):return 0 if x is None else D//x[1]
        excl0=(0,L); good=count(base)-count(crt(base,excl0))
        if M2 is not None:
            excl2=((-M2*a)%(M2*m),M2*m)
            good-=count(crt(base,excl2))-count(crt(crt(base,excl0),excl2))
        assert good>=0
        total+=good*Z
    return total

def param_check(p,f,n):
    q=p**f; Q=q**3; h=q*q+q+1; L=(q**n-1)//(Q-1); D=L*(q-1); N=f*n
    pairs=set(parameters(q,n))
    T=(L-1)*(q-1)*(q-2)//2
    if n%6==0:T-=(Q*(q-2)+(q%2))//2
    assert len(pairs)==T,(q,n,len(pairs),T)
    states={(u,v,k) for u,v in pairs for k in range(h)}
    hist=orbit_count(states,lambda x:tag_action(x,p,q,D,L,h),N)
    total=0; tests=0; oriented=0; zero_oriented=0
    for j in range(N):
        P=p**j; g=gcd(P-1,h); predicted=0; cnt=[0,0]; zcnt=[0,0]
        for pair in pairs:
            a,m,b,sw,ratio=pair_action(pair,P,D,L)
            if a==pair:
                zcnt[sw]+=2
                if (m+q*b+(ratio if sw else 0))%g==0:
                    predicted+=g;cnt[sw]+=2*g
        assert cnt==[crt_count(q,n,P,e,True) for e in (0,1)]
        assert zcnt==[crt_count(q,n,P,e,False) for e in (0,1)]
        oriented+=cnt[0];zero_oriented+=zcnt[0]
        actual=0
        for x in states:
            y=tag_action(x,P,q,D,L,h);actual+=x==y
            u,v,k=x; U,V,K=y
            assert (D*K-U-q*V-P*(D*k-u-q*v))%(D*h)==0
        assert predicted==actual,(q,n,j,predicted,actual)
        total+=actual;tests+=len(states)
    assert total==N*sum(hist.values())
    assert oriented%N==0
    tag_one=2*sum(hist.values())-oriented//N
    assert 0<=tag_one<=sum(hist.values())
    # Marked zero-tag cyclic Frobenius orbits.
    zh=orbit_count(pairs,lambda x:pair_action(x,p,D,L)[0],N)
    fix=0; unmarked=0
    if n==6:
        inv=lambda x:tuple(sorted((-Q*i)%D for i in x))
        assert all(inv(x) in pairs and inv(inv(x))==x for x in pairs)
        fix=sum(inv(x)==x for x in pairs)
        assert fix==((Q-1)//2 if q%2 else 0)
        assert all(not(inv(x)==x and (-Q*x[0])%D==x[1]) for x in pairs)
        unmarked=(T+fix)//2
        # Galois and unmarked exchange group of order 2N. Verify Burnside directly.
        zsum=0; zseen=set(); counts=Counter()
        for x in pairs:
            if x in zseen:continue
            orb={tuple(sorted(P*a%D for a in x)) for j in range(N) for P in [p**j,-Q*p**j]}
            assert orb<=pairs and not orb&zseen
            zseen|=orb;counts[len(orb)]+=1
        for j in range(N):
            for P in (p**j,-Q*p**j):
                cc=[0,0]
                for x in pairs:
                    z=tuple(P*a%D for a in x)
                    if tuple(sorted(z))==x:cc[z[0]>z[1]]+=2
                assert cc==[crt_count(q,n,P,e,False) for e in (0,1)]
                zsum+=sum(cc)//2
                if P<0:zero_oriented+=cc[1]
        assert zsum==2*N*sum(counts.values())
        assert zero_oriented%(2*N)==0
        zero_one=2*sum(counts.values())-zero_oriented//(2*N)
        assert 0<=zero_one<=sum(counts.values())
        print('  zero unmarked PGL',unmarked,'PΓL',sum(counts.values()),'one ΓL class',zero_one,'fixed swap',fix,'orbit sizes',dict(sorted(counts.items())),flush=True)
    print('q,n',q,n,'pairs',T,'nonzero PΓL',sum(hist.values()),'one ΓL class',tag_one,'marked zero PΓL',sum(zh.values()),'tests',tests,'tag orbit sizes',dict(sorted(hist.items())),flush=True)
    return tests


# Independent literal finite-field implementation: polynomial arithmetic by primitive generator.
class Field:
    def __init__(self,p,n):
        self.p=p;self.n=n;self.N=p**n;self.order=self.N-1;self.pows=[p**i for i in range(n)]
        for c in range(1,self.N):
            if c%p==0:continue
            self.coeff=[-(c//p**i%p)%p for i in range(n)]
            x=1; log={}; exp=[]
            while x not in log:
                log[x]=len(exp);exp.append(x);x=self.mul_x(x)
            if len(exp)==self.order and x==1:
                self.log=log;self.exp=exp;print('field',p,n,'modcoeff',c,flush=True);break
        else:raise ValueError('no primitive')
    def mul_x(self,x):
        p=self.p;n=self.n;d=x//self.pows[-1];x=(x%self.pows[-1])*p
        if d==0:return x
        if p==2:return x^sum(a*b for a,b in zip(self.coeff,self.pows))
        return sum(((x//b%p+d*a)%p)*b for a,b in zip(self.coeff,self.pows))
    def add(self,x,y):
        if self.p==2:return x^y
        return sum(((x//b+y//b)%self.p)*b for b in self.pows)
    def neg(self,x):return x if self.p==2 else sum((-(x//b%self.p)%self.p)*b for b in self.pows)
    def mul(self,x,y):return self.exp[(self.log[x]+self.log[y])%self.order] if x and y else 0
    def pow(self,x,e):return self.exp[self.log[x]*e%self.order] if x else int(e==0)
    def tr(self,x,q,n):
        z=0
        for i in range(n):z=self.add(z,self.pow(x,q**i))
        return z


def canon(S,N):
    # Booth minimal cyclic rotation of the cyclic gap word.
    S=sorted(S);k=len(S);v=[(S[(i+1)%k]-S[i])%N for i in range(k)];w=v+v
    i,j,m=0,1,0
    while i<k and j<k and m<k:
        if w[i+m]==w[j+m]:m+=1;continue
        if w[i+m]>w[j+m]:i=i+m+1;i+=i==j
        else:j=j+m+1;j+=i==j
        m=0
    z=min(i,j);return tuple(w[z:z+k])


def literal_check(p,f):
    q=p**f;Q=q**3;h=q*q+q+1;L=Q+1;D=L*(q-1);F=Field(p,6*f);N=F.order//(q-1)
    E=F.exp[::L]; H=F.exp[::D]; eta=F.exp[L]
    Y={};perp={};classid={};count=0
    for u in range(D):
        if u%L==0:continue
        s=F.exp[u]; vals={F.log[F.add(x,F.mul(s,F.pow(x,q)))]%N for x in E};assert len(vals)==h
        Y[u]=vals;classid[canon(vals,N)]=u
        # Independently solve the orthogonal complement by literal trace pairing.
        basis=[F.add(x,F.mul(s,F.pow(x,q))) for x in (1,eta,F.pow(eta,2))]
        # q-basis 1,eta,eta^2 is independent over F_q (eta is primitive of E).
        actual={i for i in range(N) if all(F.tr(F.mul(F.exp[i],y),q,6)==0 for y in basis)}
        assert len(actual)==h
        perp[u]=actual;count+=N*3
    assert len(classid)==len(Y)
    for u,Z in perp.items():assert classid[canon(Z,N)]==(-Q*u)%D
    classes={};fixed=0;pairset=set(parameters(q,6))
    for u,v in pairset:
        # Nonzero support ratios, viewed modulo F*: no repeated factors.
        S={(a-b)%N for a in perp[v] for b in Y[u]};assert len(S)==h*h
        T=canon(S,N);assert T not in classes;classes[T]=(u,v)
    for T,x in classes.items():
        u,v=x;S={(a-b)%N for a in perp[v] for b in Y[u]}; Ti=canon({-a%N for a in S},N)
        y=tuple(sorted((-Q*a)%D for a in x));assert classes[Ti]==y
        fixed+=Ti==T
    assert fixed==((Q-1)//2 if q%2 else 0)
    # Direct tensor-tag transport on sample pure tensors and their cyclic sums.
    # Construct actual kernel relation using split coordinates via 3x3 F-basis tensors.
    # Instead check every parameter pair and each absolute Frobenius on the
    # full E*-tag set, with field roots and swap map independent of exponent arithmetic.
    tests=0
    for u,v in pairset:
        for j in range(6*f):
            P=p**j; U,V=P*u%D,P*v%D
            # Solve normalization using actual field elements by root of power q-1.
            ru=F.pow(F.exp[u],P);rv=F.pow(F.exp[v],P)
            a=F.pow(eta,(P*u-U)//D);b=F.pow(eta,(P*v-V)//D)
            assert F.mul(F.exp[U],F.pow(a,q-1))==ru
            assert F.mul(F.exp[V],F.pow(b,q-1))==rv
            # Verify transferred subspaces directly on a basis.
            for x in (1,eta,F.pow(eta,2)):
                xx=F.pow(x,P); ax=F.mul(a,xx)
                original=F.pow(F.add(x,F.mul(F.exp[u],F.pow(x,q))),P)
                assert F.add(ax,F.mul(F.exp[U],F.pow(ax,q)))==F.mul(a,original)
            # Tag action: k' = Frobenius(k)/(a*b^q), then reciprocal of -lambda if swap.
            scale=F.mul(a,F.pow(b,q))
            if U>V:scale=F.mul(scale,F.neg(F.exp[(V-U)%F.order]))
            for k in range(h):
                value=F.mul(F.pow(eta,k*P),F.pow(scale,-1))
                out=tag_action((u,v,k),P,q,D,L,h)
                assert out==(*sorted((U,V)),(F.log[value]//L)%h)
                tests+=1
    print('literal q',q,'trace tests upper bound',count,'pairs',len(pairset),'fixed swap',fixed,'tag transfers',tests,'PASS',flush=True)
    return tests

if __name__=='__main__':
    total=sum(param_check(*c) for c in [(3,1,6),(2,2,6),(5,1,6),(7,1,6),(3,1,9),(2,2,9)])
    print('parameter total',total,flush=True)
    print('literal total',sum(literal_check(*c) for c in [(3,1),(2,2)]),flush=True)
    print('PASS')
