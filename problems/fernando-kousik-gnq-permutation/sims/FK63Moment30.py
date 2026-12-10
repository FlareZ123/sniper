#!/usr/bin/env python3
"""Independent exact support, norm-one group moment, and literal Q6.3 checks.
Run with Python 3; no dependencies. All arithmetic is over integers or GF(2).
"""
from collections import Counter
from math import comb

L = {(2,1),(1,3),(0,1),(1,1),(0,2),(1,2)}
LQ = {(2-v,1+u) for u,v in L}

def mul(A,B):
    out = Counter((a+x,b+y) for a,b in A for x,y in B)
    return {p for p,c in out.items() if c%2}

def power(A,n):
    out={(0,0)}
    for _ in range(n): out=mul(out,A)
    return out

def support(a,b): return mul(power(L,a),power(LQ,b))

def coeff(s,j): return int((s & ((j-1)%16)) == 0)

def direct_count(a,b,q):
    Q=q*q; inv=pow(q+2,-1,Q+1); s=a+b
    c=[comb(j+s-1,s)%2 if j else 0 for j in range(Q+1)]
    count=0
    for u,v in support(a,b):
        t=(-(u+v*q)*inv)%(Q+1)
        H=sum(c[l]*c[(t-q*l)%(Q+1)] for l in range(Q+1))%2
        assert H==coeff(s,t//q+1)*coeff(s,t%q)
        count+=H
    return count

def stable_count(a,b,res):
    s=a+b; count=0
    for u,v in support(a,b):
        d=u-2*v
        e=next(e for e in range(1,6) if (d+e*(res+2))%5==0)
        de=-1 if e<=2 else -2 if e<=4 or 1-2*(d//5)-v>=0 else -3
        n0=(13*(d+2*e))%16
        count+=coeff(s,n0+de+1)*coeff(s,-2*n0+e-v)
    return count

def prime_factors(n):
    out=[]; d=2
    while d*d<=n:
        if n%d==0:
            out.append(d)
            while n%d==0:n//=d
        d+=1
    if n>1:out.append(n)
    return out

def rem(a,b):
    while a and a.bit_length()>=b.bit_length():
        a ^= b << (a.bit_length()-b.bit_length())
    return a

def gcd_poly(a,b):
    while b:a,b=b,rem(a,b)
    return a

class Field:
    def __init__(self,n,mod): self.n=n; self.mod=mod; self.order=1<<n
    def mul(self,a,b):
        ans=0
        while b:
            if b&1: ans^=a
            b>>=1; a<<=1
            if a&self.order:a^=self.mod
        return ans
    def pow(self,a,b):
        ans=1
        while b:
            if b&1:ans=self.mul(ans,a)
            a=self.mul(a,a);b>>=1
        return ans
    def div(self,a,b):
        assert b
        return self.mul(a,self.pow(b,self.order-2))
    def irreducible(self):
        return self.pow(2,self.order)==2 and all(
            gcd_poly(self.pow(2,1<<(self.n//p))^2,self.mod)==1
            for p in prime_factors(self.n))
    def primitive_x(self):
        return self.irreducible() and all(self.pow(2,(self.order-1)//p)!=1
                                         for p in prime_factors(self.order-1))

def find_field(n):
    for low in range(1,1<<n,2):
        f=Field(n,(1<<n)|low)
        if f.primitive_x(): return f
    raise AssertionError('no primitive polynomial')

def normalized_field_moment(k):
    q=1<<k; Q=q*q; f=find_field(4*k); root=f.pow(2,Q-1)
    x=1; total=0; base=0; vals=set(); zeros=0
    for _ in range(1,Q+1):
        x=f.mul(x,root); assert x!=1 and x not in vals;vals.add(x)
        p=f.div(x,x^1);r=f.pow(p,q)
        assert f.pow(p,Q)==p^1
        B=r^f.div(r^1,p^1)^f.div(p,r^1)
        t=B^f.pow(B,Q)
        if t==0:zeros+=1;continue
        assert f.pow(t,q)==t
        P=f.div(B,t);assert f.pow(P,Q)^P==1
        total^=f.pow(P,3+6*q)
    assert f.mul(x,root)==1 and len(vals)==Q
    if k%4==3: assert zeros==4
    else: assert zeros==0 and total==1
    print('direct field moment',k,hex(f.mod),'zero traces',zeros,'moment',total)

def literal_positive_q4e4():
    f=find_field(16)
    F4=[a for a in range(f.order) if f.pow(a,4)==a]
    F256=[a for a in range(f.order) if f.pow(a,256)==a]
    assert len(F4)==4 and len(F256)==256
    target=set(F256); reps={}
    for X in range(f.order):
        x=f.pow(X,4)^X
        if x in target and x not in reps:reps[x]=X
        if len(reps)==256:break
    assert set(reps)==target
    n=1+3*4**2+3*4**4
    assert n==817
    image=[]
    for x,X in reps.items():
        val=0
        for a in F4:val^=f.pow(X^a,n)
        # independently evaluate the source displayed polynomial
        S2=x^f.pow(x,4);S3=S2^f.pow(x,16);S4=S3^f.pow(x,64)
        displayed=f.pow(S3,16)^S4^f.mul(S4,f.pow(f.pow(S2,16),3))
        assert val==displayed
        image.append(val)
    assert set(image)==target
    print('literal q=4,e=4 positive',hex(f.mod),'all 256 inputs')

if __name__=='__main__':
    assert len(support(3,6))==150
    assert all(-45<=u-2*v<=-6 and 9<=v<=27 for u,v in support(3,6))
    for a,b,q,r,expected in [(3,3,16,1,3),(7,1,32,2,23),(5,3,64,4,25)]:
        d=direct_count(a,b,q);s=stable_count(a,b,r)
        assert d%2==1 and s==expected
        print('original certificate',a,b,q,d,s)
    for q,r,expected in [(16,1,15),(32,2,9),(64,4,11)]:
        d=direct_count(3,6,q);s=stable_count(3,6,r)
        assert d==s==expected
        print('uniform certificate',q,d,s)
    for k in (3,4,5,6): normalized_field_moment(k)
    literal_positive_q4e4()
    print('PASS')
