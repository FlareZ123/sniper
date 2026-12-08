#!/usr/bin/env python3
"""Independent finite-field check of the aligned progression-hyperplane count.

No geometric parametrization is used on the direct side: a 3-space is a
progression exactly when a nonidentity scalar quotient occurs at least q+1
times among ordered projective point pairs. Only small-field tests, not the proof.
"""
import argparse
from collections import Counter
import itertools
import random

def prime_factors(n):
    ans=[]
    d=2
    while d*d<=n:
        if n%d==0:
            ans.append(d)
            while n%d==0:n//=d
        d+=1
    if n>1:ans.append(n)
    return ans

class Field:
    def __init__(self,p,m,lower):
        self.p,self.m,self.n=p,m,p**m
        self.lower=lower
        self.modproj=(self.n-1)//(p-1)
        # Find and verify a primitive generator by exact polynomial arithmetic.
        primes=prime_factors(self.n-1)
        def pow_raw(x,k):
            ans=1
            while k:
                if k&1:ans=self.rawmul(ans,x)
                x=self.rawmul(x,x);k//=2
            return ans
        g=next((x for x in range(2,self.n) if pow_raw(x,self.n-1)==1 and
                all(pow_raw(x,(self.n-1)//l)!=1 for l in primes)),None)
        assert g is not None
        self.logs=[-1]*self.n
        self.exp=[0]*(self.n-1)
        z=1
        for i in range(self.n-1):
            assert z and self.logs[z]<0
            self.exp[i]=z;self.logs[z]=i
            z=self.rawmul(z,g)
        assert z==1 and all(v>=0 for v in self.logs[1:])
        self.generator=g
    def add(self,a,b):
        if self.p==2:return a^b
        p=self.p;out=0;k=1
        while a or b:
            out+=((a%p+b%p)%p)*k
            a//=p;b//=p;k*=p
        return out
    def neg(self,a):
        if self.p==2:return a
        p=self.p;out=0;k=1
        while a:
            out+=(-a%p)*k;a//=p;k*=p
        return out
    def rawmul(self,a,b):
        p=self.p;n=self.n
        if p==2:
            ans=0
            while b:
                if b&1:ans^=a
                b>>=1;a<<=1
                if a&n:a^=n|self.lower
            return ans
        ans=0;top=n//p
        while b:
            digit=b%p
            for _ in range(digit):ans=self.add(ans,a)
            b//=p
            if b:
                lead=a//top
                a=(a*p)%n
                for _ in range(lead):a=self.add(a,self.neg(self.lower))
        return ans
    def mul(self,a,b):
        if a==0 or b==0:return 0
        return self.exp[(self.logs[a]+self.logs[b])%(self.n-1)]
    def digits(self,a):
        out=[]
        for _ in range(self.m):
            out.append(a%self.p);a//=self.p
        return out
    def rank_kernel(self,cols):
        # Column elimination recording original coefficient combinations.
        p=self.p;k=len(cols);piv={};ker=[]
        for i,c in enumerate(cols):
            v=self.digits(c);w=[int(j==i) for j in range(k)]
            for j in range(self.m):
                a=v[j]
                if not a:continue
                if j not in piv:
                    z=pow(a,-1,p)
                    piv[j]=([x*z%p for x in v],[x*z%p for x in w])
                    break
                u,t=piv[j]
                v=[(x-a*y)%p for x,y in zip(v,u)]
                w=[(x-a*y)%p for x,y in zip(w,t)]
            else:ker.append(w)
        return len(piv),ker
    def proj(self,a):
        assert a
        return self.logs[a]%self.modproj
    def direct_progression(self,basis):
        assert self.rank_kernel(basis)[0]==3
        p=self.p;points=[]
        # Unique projective combinations with first nonzero coefficient 1.
        for i in range(3):
            for tail in itertools.product(range(p),repeat=2-i):
                x=basis[i]
                for c,z in zip(tail,basis[i+1:]):
                    x=self.add(x,self.mul(c,z))
                points.append(self.proj(x))
        assert len(set(points))==p*p+p+1
        cnt=Counter((a-b)%self.modproj for a in points for b in points if a!=b)
        return max(cnt.values(),default=0)>=p+1
    def alignments(self,a,b):
        p=self.p
        A=[(1,a)]+[(self.add(a,t),1) for t in range(p)]
        B=[(1,b)]+[(self.add(b,t),1) for t in range(p)]
        return [[self.mul(u,v),self.mul(u,vp),self.mul(up,v)]
                for u,up in A for v,vp in B]
    def pair_prediction(self,a,b):
        A=[1,a,self.mul(a,a)]
        B=[1,b,self.mul(b,b)]
        rank,ker=self.rank_kernel([self.mul(x,y) for x in A for y in B])
        assert rank in (7,8,9), (a,b,rank)
        if rank==9:return rank,False,0
        if rank==7:return rank,False,self.p+1
        # The unique biform must be (2,2), geometrically integral.
        # Its rational singular point, if any, is the unique geometric one.
        h=ker[0];p=self.p
        singular=False
        for x in list(range(p))+[None]:
            for y in list(range(p))+[None]:
                xx=0 if x is None else x;yy=0 if y is None else y
                v=dx=dy=0
                for i in range(3):
                    for j in range(3):
                        c=h[3*i+j]
                        ii=2-i if x is None else i
                        jj=2-j if y is None else j
                        v+=c*pow(xx,ii,p)*pow(yy,jj,p)
                        if ii:dx+=c*ii*pow(xx,ii-1,p)*pow(yy,jj,p)
                        if jj:dy+=c*jj*pow(xx,ii,p)*pow(yy,jj-1,p)
                singular|=(v%p==dx%p==dy%p==0)
        return rank,singular,int(singular)

def run(p,random_pairs,seed):
    # Both moduli have been independently verified by the full primitive log cycle.
    m=11
    low=5 if p==2 else 2+3**2 # X^11+X^2+1 or X^11+X^2+2
    F=Field(p,m,low)
    rng=random.Random(seed)
    if p==2:
        # Full b scan with a fixed generator; additional independent random pairs.
        pairs=[(p,b) for b in range(p,F.n)]
    else:
        pairs=[]
    pairs += [(rng.randrange(p,F.n),rng.randrange(p,F.n)) for _ in range(random_pairs)]
    # Include all distinct low-degree rational-function pencils in one parameter.
    s=p
    pols=list(range(1,p**3))
    ratios={F.exp[(F.logs[x]-F.logs[y])%(F.n-1)] for x in pols for y in pols}
    ratios=sorted(r for r in ratios if r>=p)
    pairs += [(a,b) for i,a in enumerate(ratios) for b in ratios[i+1:]]
    counts=Counter()
    for a,b in pairs:
        if F.rank_kernel([1,a,b,F.mul(a,b)])[0]!=4:
            counts["same-class"]+=1;continue
        r,sing,pred=F.pair_prediction(a,b)
        direct=sum(F.direct_progression(W) for W in F.alignments(a,b))
        assert direct==pred,(p,a,b,r,sing,pred,direct)
        counts[(r,sing,direct)]+=1
    print("q",p,"primitive generator",F.generator,"pair visits",len(pairs),
          "counts",dict(sorted(counts.items(),key=lambda x:str(x[0]))),flush=True)

if __name__=="__main__":
    ap=argparse.ArgumentParser()
    ap.add_argument("--q",type=int,choices=[2,3],required=True)
    ap.add_argument("--random",type=int,default=2000)
    ap.add_argument("--seed",type=int,default=20261208)
    args=ap.parse_args()
    run(args.q,args.random,args.seed)
