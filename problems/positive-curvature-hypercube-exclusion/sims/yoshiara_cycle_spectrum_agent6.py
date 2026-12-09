#!/usr/bin/env python3
"""Exact distinct-degree factorization and witnesses over GF(2^r). Standard library."""
from math import gcd
SPREAD=[sum(((i>>j)&1)<<(2*j) for j in range(8)).to_bytes(2,'little') for i in range(256)]
def sqbit(a):
    return int.from_bytes(b''.join(SPREAD[x] for x in a.to_bytes((a.bit_length()+7)//8,'little')),'little')
def gf_mul(a,b,r,mod):
    z=0
    while b:
        if b&1:z^=a
        b>>=1;a<<=1
        if a>>r:a^=mod
    return z
def irreducible_mod(r):
    if r==1:return 3
    for p in range((1<<r)|1,1<<(r+1),2):
        x=1
        for k in range(1,(1<<r)):
            x=gf_mul(x,2,r,p)
            if x==0 or x==1:break
        if k==(1<<r)-1 and x==1:return p
    raise Exception('no primitive')
class Ring:
    def __init__(self,r):
        self.r=r;self.Q=1<<r;self.mod=irreducible_mod(r)
        self.zero=(0,)*r;self.one=(1,)+(0,)*(r-1);self.X=(2,)+(0,)*(r-1)
        self.mul_table=[[gf_mul(a,1<<i,r,self.mod) for i in range(r)]for a in range(self.Q)]
        self.sqt=self.mul_table[0][:]
        for i in range(r):self.sqt[i]=self.mul_table[1<<i][i]
    def add(self,a,b):return tuple(x^y for x,y in zip(a,b))
    def deg(self,a):return max(map(int.bit_length,a))-1
    def lead(self,a):
        d=self.deg(a)
        return sum(((x>>d)&1)<<i for i,x in enumerate(a)) if d>=0 else 0
    def scalar(self,a,b):
        if b==1:return a
        if b==0:return self.zero
        o=[0]*self.r
        for x,m in zip(a,self.mul_table[b]):
            if x:
                while m:
                    j=(m&-m).bit_length()-1;o[j]^=x;m&=m-1
        return tuple(o)
    def mul(self,a,b):return gf_mul(a,b,self.r,self.mod)
    def pow(self,a,n):
        y=1
        while n:
            if n&1:y=self.mul(y,a)
            a=self.mul(a,a);n>>=1
        return y
    def monic(self,a):
        c=self.lead(a)
        if c<2:return a
        return self.scalar(a,self.pow(c,self.Q-2))
    def modpoly(self,a,b):
        d=self.deg(b)
        if d<0:raise ZeroDivisionError
        b=self.monic(b)
        M=[self.scalar(b,i) for i in range(self.Q)]
        a=list(a)
        while True:
            top=max(map(int.bit_length,a))-1
            if top<d:return tuple(a)
            c=sum(((x>>top)&1)<<i for i,x in enumerate(a));s=top-d
            a=[x^(y<<s) for x,y in zip(a,M[c])]
    def div(self,a,b):
        d=self.deg(b)
        if d<0:raise ZeroDivisionError
        assert self.lead(b)==1
        M=[self.scalar(b,i) for i in range(self.Q)];a=list(a);q=[0]*self.r
        while True:
            top=max(map(int.bit_length,a))-1
            if top<d:
                assert not any(a), (top,d)
                return tuple(q)
            c=sum(((x>>top)&1)<<i for i,x in enumerate(a));s=top-d
            a=[x^(y<<s) for x,y in zip(a,M[c])]
            for i in range(self.r):
                if c>>i&1:q[i]^=1<<s
    def gcd(self,a,b):
        while any(b):a,b=b,self.modpoly(a,b)
        return self.monic(a)
    def square(self,a):
        o=[0]*self.r
        for x,m in zip(a,self.sqt):
            if x:
                y=sqbit(x)
                while m:
                    j=(m&-m).bit_length()-1;o[j]^=y;m&=m-1
        return tuple(o)
    def sqrtpoly(self,a):
        o=[0]*self.r
        for i,x in enumerate(a):
            assert all(not(x>>j&1) for j in range(1,x.bit_length(),2))
            y=sum(((x>>j)&1)<<(j//2) for j in range(0,x.bit_length(),2))
            m=self.pow(1<<i,1<<(self.r-1))
            while m:
                j=(m&-m).bit_length()-1;o[j]^=y;m&=m-1
        return tuple(o)
    def deriv(self,a):
        d=self.deg(a)
        mask=int.from_bytes(b'\xaa'*((d+8)//8),'little')
        return tuple((x&mask)>>1 for x in a)
    def squarefree(self,a):
        # Recursive radical, including even multiplicity factors.
        a=self.monic(a)
        if self.deg(a)<=0:return a
        b=self.gcd(a,self.deriv(a))
        c=self.div(a,b)
        if self.deg(b)==0:return c
        if not any(self.deriv(a)):
            return self.squarefree(self.sqrtpoly(a))
        br=self.squarefree(b)
        g=self.gcd(c,br)
        return self.product(c,self.div(br,g))
    def product(self,a,b):
        if self.deg(a)>self.deg(b):a,b=b,a
        o=[0]*self.r
        for j in range(self.deg(a)+1):
            c=sum(((x>>j)&1)<<i for i,x in enumerate(a))
            if c:
                for i,x in enumerate(self.scalar(b,c)):o[i]^=x<<j
        return tuple(o)
    def sparse(self,terms):
        o=[0]*self.r
        for c,d in terms:
            for i in range(self.r):
                if c>>i&1:o[i]^=1<<d
        return tuple(o)
    def ddf(self,p,maxd=None,verbose=False):
        p=self.squarefree(p);d0=self.deg(p);u=self.X;res=[];d=1
        while self.deg(p)>=2*d and (maxd is None or d<=maxd):
            for _ in range(self.r):u=self.modpoly(self.square(u),p)
            g=self.gcd(p,self.add(u,self.X));gdeg=self.deg(g)
            if gdeg:
                assert gdeg%d==0,(gdeg,d)
                res.append((d,gdeg//d));p=self.div(p,g)
                if self.deg(p):u=self.modpoly(u,p)
            if verbose and d%10==0:print('   d=',d,'remaining',self.deg(p),'found',res,flush=True)
            d+=1
        pd=self.deg(p)
        if pd:
            if pd<2*d:res.append((pd,1));pd=0
        return d0,res,pd
def poly(R,m,h,a):
    b=(1<<m)-1;c=(1<<h)-1;rb=R.pow(a^1,b);ab=R.pow(a,1<<m)
    return R.sparse([(1,0),(1,b*(1<<h)),(ab,c*(1<<m)),(ab,b*(1<<h)+c*(1<<m)),(rb,b*c),(rb,b*c+b),(R.mul(rb,a),b*c+c),(R.mul(rb,a),b*c+b+c)])
def direct_85(R,a):
    exps=[i for i in range(86) if i&85==i]
    return R.sparse([(1,i) for i in exps]+[(a,i+85) for i in exps]+[(a^1,85)])
def check_ddf(r,m,h,reps,expected,direct=False):
    R=Ring(r);seen=set()
    for a,exp in zip(reps,expected):
        b=a;orb=[]
        while b not in orb:
            assert b not in seen;orb.append(b);seen.add(b);b=R.mul(b,b)
        P=direct_85(R,a) if direct else poly(R,m,h,a)
        deg,lst,left=R.ddf(P)
        assert left==0 and lst==exp and sum(d*n for d,n in lst)==deg,(r,m,h,a,deg,lst,left)
        print('DDF',r,m,h,'a',a,'orbit',len(orb),'raddeg',deg,lst,flush=True)
    assert seen==set(range(2,R.Q))
def witness(r,m,h,a,coeffs,direct=False):
    R=Ring(r);p=R.sparse([(a,i) for i,a in enumerate(coeffs)]);d=R.deg(p)
    assert R.lead(p)==1
    prime_divs=[];n=d
    for ell in range(2,d+1):
        if n%ell==0:
            prime_divs.append(ell)
            while n%ell==0:n//=ell
    v=R.X
    for k in range(1,d+1):
        for _ in range(r):v=R.modpoly(R.square(v),p)
        if k in [d//ell for ell in prime_divs]:assert R.deg(R.gcd(p,R.add(v,R.X)))==0
    assert v==R.X
    P=direct_85(R,a) if direct else poly(R,m,h,a)
    assert not any(R.modpoly(P,p))
    def mul(u,v):return R.modpoly(R.product(u,v),p)
    def powr(u,n):
        v=R.one
        while n:
            if n&1:v=mul(v,u)
            u=R.modpoly(R.square(u),p);n>>=1
        return v
    q=1<<(r*d);order=q-1
    k=((1<<h)-1)*pow((1<<m)-1,-1,order)%order;ki=pow(k,-1,order)
    t=R.X if direct else powr(R.X,(1<<m)-1)
    def g(u):return R.add(R.one,powr(R.add(R.one,powr(u,k)),ki))
    s=g(t)
    assert s!=t and g(s)==t and powr(t,1<<r)!=t
    print('EXPLICIT WITNESS e',r*d,'m,h',m,h,'PASS',flush=True)
if __name__=='__main__':
    a=[(1,1),(4,4),(7,4),(8,3),(10,1),(16,1),(74,1)]
    check_ddf(3,2,8,[2,3],[a,a],True)
    b=[(1,3),(3,4),(7,36),(33,8),(54,12),(61,12)]
    check_ddf(2,3,7,[2],[b])
    c=[(1,3),(3,4),(7,36),(9,8),(10,2),(34,8),(99,4),(221,4)]
    d=[(1,3),(3,4),(7,36),(27,24),(33,8),(61,12)]
    check_ddf(4,3,7,[2,6,8,9],[c,d,c,c])
    e=[(1,3),(3,4),(5,12),(18,8),(21,12)]
    check_ddf(2,3,5,[2],[e])
    f=[(1,3),(2,2),(5,12),(38,4)]
    check_ddf(3,2,5,[2,3],[f,f])
    witness(3,2,8,2,[6,2,1,7,0,5,4,1],True)
    witness(4,3,7,2,[13,8,14,1,6,1,15,9,4,1,1])
    witness(2,3,7,2,[2,1,1,2,0,0,1,0,1,1,0,3,2,0,3,3,1,3,0,3,1,0,2,0,3,2,1,3,0,1,1,2,0,0,1,0,0,2,3,2,0,3,3,1,1,2,1,0,0,0,1,1,1,3,2,2,3,3,1,3,0,1])
    print('All complete spectra and explicit witnesses PASS')
