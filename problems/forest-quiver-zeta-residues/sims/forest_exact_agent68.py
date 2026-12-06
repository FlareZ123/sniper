"""Deterministic p-adic rank-one evaluator in Z/(p^B)[X]/(X^d-p^a)."""
from math import gcd
from functools import lru_cache
from random import Random
import time

class Ring:
    def __init__(self,p,a,d,B):
        self.p,self.a,self.d,self.B=p,a,d,B;self.P=p**B;self.Q=p**a%self.P
        self.zero=(0,)*d;self.one=(1,)+(0,)*(d-1)
        # carry-free Kronecker encoding of length-d nonnegative residues
        self.bits=2*self.P.bit_length()+d.bit_length()+1;self.mask=(1<<self.bits)-1
    def add(self,x,y):return tuple((a+b)%self.P for a,b in zip(x,y))
    def neg(self,x):return tuple(-a%self.P for a in x)
    def mul(self,x,y):
        if x==self.zero or y==self.zero:return self.zero
        bits=self.bits;mask=self.mask;d=self.d;P=self.P;Q=self.Q
        a=b=0
        for i,j in zip(reversed(x),reversed(y)):a=(a<<bits)|i;b=(b<<bits)|j
        c=a*b;z=[0]*d
        for i in range(2*d-1):
            v=c&mask;c>>=bits
            if i<d:z[i]=v
            else:z[i-d]+=Q*v
        return tuple(v%P for v in z)
    @lru_cache(None)
    def monomial(self,e):
        assert e>=0
        u,v=divmod(e,self.d);z=[0]*self.d;z[v]=pow(self.p,self.a*u,self.P);return tuple(z)
    @lru_cache(None)
    def inverse(self,e):
        assert e>0
        # 1+X^e+...+X^((2^j-1)e) until next monomial vanishes.
        z=self.one
        while (a:=self.monomial(e))!=self.zero:
            z=self.mul(z,self.add(self.one,a));e*=2
        return z
    @lru_cache(None)
    def factor(self,e,coupled):
        assert e
        u=self.inverse(abs(e))
        if (e>0 and not coupled) or (e<0 and coupled):return self.neg(self.mul(u,self.monomial(abs(e))))
        return u


def rank_one_G(weights,arrows,n,p,f,B,root=0):
    M=sum(weights);g=gcd(M,f);a=f//g;d=M//g;K=len(weights)
    R=Ring(p,a,d,B);adj=[[] for _ in weights]
    for i,j in arrows:adj[i].append((j,True));adj[j].append((i,False))
    E=[weights[i]+M*(n-1)*(1-sum(b for _,b in adj[i])) for i in range(K)]
    def put(A,e,x):
        if x!=R.zero:A[e]=R.add(A.get(e,R.zero),x)
    def dfs(v,pa):
        A={E[v]:R.one}
        for u,forward in adj[v]:
            if u==pa:continue
            C={}
            for e,x in dfs(u,v).items():
                assert e
                if forward:
                    put(C,0,R.mul(x,R.factor(e,False)))
                    put(C,e,R.mul(x,R.factor(e,True)))
                else:put(C,e,R.mul(x,R.factor(e,False)))
            D={}
            for e,x in A.items():
                for h,y in C.items():put(D,e+h,R.mul(x,y))
            A={e:x for e,x in D.items() if x!=R.zero}
        return A
    ans=R.zero
    for e,x in dfs(root,-1).items():ans=R.add(ans,R.mul(x,R.factor(e,False)))
    return ans


def rank_one_H(weights,arrows,n,p,f,B,root=0):
    # x^(Mn)=p^(fn), H=(1-x^(-Mn))*G. Divide only after lifting precision.
    ans=rank_one_G(weights,arrows,n,p,f,B+f*n,root);scale=p**(f*n);P=p**B
    assert all(v%scale==0 for v in ans)
    return tuple((scale-1)*(v//scale)%P for v in ans)


def exact_precision(weights,n,p,f):
    M=sum(weights);K=len(weights);g=gcd(M,f);d=M//g;a=f//g
    W=M*n*K;L=K*W*(W+1)//2
    return K*W+a*(L//d)+1


def decide(weights,arrows,n,p,f,initial=8):
    """True = proved nonzero, False = exactly zero. Finite, no probabilistic test."""
    bound=exact_precision(weights,n,p,f);B=min(initial,bound)
    while True:
        v=rank_one_G(weights,arrows,n,p,f,B)
        if any(v):return True,B,v
        if B==bound:return False,B,v
        B=min(2*B,bound)


def brute(weights,arrows,n,p,f,B):
    # Literal recursion over weak ideal-chain generating series.
    # G(S) = (sum over proper ideals J of S G(J)*z? )/(1-z_S).
    # All maps on S have positive support an order ideal J. Subtract 1 from
    # all positive coordinates, giving G(S)=sum_{J ideal of S} z_J G(J).
    M=sum(weights);K=len(weights);g=gcd(M,f);R=Ring(p,f//g,M//g,B)
    E=[weights[i]+M*(n-1)*(1-sum(a==i for a,b in arrows)) for i in range(K)]
    @lru_cache(None)
    def go(S):
        if not S:return R.one
        res=R.one;J=(S-1)&S
        while J:
            if all(not(S>>a&1 and J>>b&1) or J>>a&1 for a,b in arrows):
                e=sum(E[i] for i in range(K) if J>>i&1)
                # z_J*G(J) may need Laurent powers; instead use G of maps
                # whose minimum-zero on S and normalize. z_J G(J)=G(J)-sum_{I proper ideal} z_I G(I).
                # z_J G(J) = denominator normalized coupled * numerator.
                res=R.add(res,R.mul(num(J),R.neg(R.factor(e,True))))
            J=(J-1)&S
        return R.mul(res,R.factor(sum(E[i] for i in range(K) if S>>i&1),False))
    @lru_cache(None)
    def num(S):
        if not S:return R.one
        res=R.one;J=(S-1)&S
        while J:
            if all(not(S>>a&1 and J>>b&1) or J>>a&1 for a,b in arrows):
                e=sum(E[i] for i in range(K) if J>>i&1)
                res=R.add(res,R.mul(num(J),R.neg(R.factor(e,True))))
            J=(J-1)&S
        return res
    return go((1<<K)-1)


def diagnostic():
    rng=Random(6804081);count=0
    for _ in range(300):
        K=rng.randint(2,7);w=[rng.randint(1,4) for i in range(K)];n=rng.randint(2,4);p=rng.choice([2,3,5]);f=rng.randint(1,3)
        es=[(i,rng.randrange(i)) for i in range(1,K)];es=[e if rng.randrange(2) else e[::-1] for e in es]
        v=rank_one_G(w,es,n,p,f,10);b=brute(w,es,n,p,f,10)
        assert v==b,(w,es,n,p,f,v,b)
        assert rank_one_G(w,es,n,p,f,10,root=K-1)==v
        count+=1
    print('PASS',count,'literal ideal-chain and rerooting comparisons')
    # Earlier GF2 first-layer zero, resolved by finite p-adic precision.
    w=[3,1,4,11,3,5];es=[(3,0),(3,1),(1,2),(4,2),(4,5)]
    v1=rank_one_H(w,es,2,2,1,1);v2=rank_one_H(w,es,2,2,1,2)
    assert not any(v1) and any(v2),(v1,v2)
    print('GF2 first-layer zero; H mod 4 nonzero at',[(i,x) for i,x in enumerate(v2) if x])

if __name__=='__main__':diagnostic()
