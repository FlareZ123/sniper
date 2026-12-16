#!/usr/bin/env python3
"""Exact finite remainders for the A33 mixed-direction one-layer theorem.
No external libraries. The fixed-order resonance tail is checked by exact affine
integer arithmetic, with branch stability certified for every n>=0.
"""
from dataclasses import dataclass
from math import gcd, isqrt

def prime(p):
    return p>=2 and all(p%d for d in range(2,isqrt(p)+1))

def raw_uniform(p,k,D,J,B,T):
    r=k-p
    L=[0]*p
    for i in range(1,r+1):
        if i%p==0: continue
        for j in range(r-i+1):
            L[(T-B*j)*pow(i,-1,p)%p]+=1
    for l in dict.fromkeys((0,1,(D+1)//2,2,D-1,*range(2,D))):
        R=[0]*p
        for i in range(1,k+1):
            if i%p==0:continue
            a=(J-i*l)%D
            inv=pow(i,-1,p)
            for j in range(a,k-i+1,D):R[(T-B*j)*inv%p]+=1
        values={R[v]-L[v] for v in range(p) if not ((l==0 and v==0) or (l==1 and v==B))}
        if len(values)!=1:return False
    return True

def mass(p,k,D,J,l):
    return sum((k-i-((J-i*l)%D))//D+1 for i in range(1,k+1) if i%p and ((J-i*l)%D)<=k-i)

def small_remainders():
    counts=[0,0,0,0]
    for p in (3,5,7):
        for r in range(1,p+1):
            k=p+r
            if r!=p-1:
                M=r*(r+1)//2-(r==p)
                cap=k*(k+1)*(k+2)//6+2
                for D in range(3,cap+1,2):
                    if D%p==0:continue
                    for J in range(D):
                        counts[0]+=1
                        if any((mass(p,k,D,J,l)-M)%p for l in (2,D-1,(D+1)//2)):continue
                        for T in range(p):
                            counts[1]+=1
                            assert not raw_uniform(p,k,D,J,1,T),(p,k,D,J,1,T)
            for D in range(3,k+1,2):
                if D%p==0:continue
                for J in range(D):
                    counts[2]+=1
                    assert not raw_uniform(p,k,D,J,0,1),(p,k,D,J,0,1)
    for p in (5,7,11,13):
        k=2*p-1
        for D in range(3,k+1,2):
            if D%p==0:continue
            for J in range(D):
                for T in range(p):
                    counts[3]+=1
                    assert not raw_uniform(p,k,D,J,1,T),(p,k,D,J,1,T)
    print('small interior mass/target, zero-direction, small resonance:',*counts)

@dataclass(frozen=True)
class Aff:
    """a*n+b for ALL integers n>=0. Every comparison must be stable."""
    a:int
    b:int
    @staticmethod
    def lift(x):return x if isinstance(x,Aff) else Aff(0,int(x))
    def __add__(self,x):
        x=Aff.lift(x);return Aff(self.a+x.a,self.b+x.b)
    __radd__=__add__
    def __neg__(self):return Aff(-self.a,-self.b)
    def __sub__(self,x):return self+-Aff.lift(x)
    def __rsub__(self,x):return Aff.lift(x)+-self
    def __mul__(self,x):
        assert isinstance(x,int);return Aff(self.a*x,self.b*x)
    __rmul__=__mul__
    def __floordiv__(self,d):
        assert d>0 and self.a%d==0,(self,d)
        return Aff(self.a//d,self.b//d)
    def __mod__(self,d):
        assert d>0 and self.a%d==0,(self,d)
        return self.b%d
    def __ge__(self,x):
        z=self-x
        if z.a>=0 and z.b>=0:return True
        if z.a<=0 and z.b<0:return False
        raise AssertionError(('unstable comparison',self,x,z))
    def __le__(self,x):return Aff.lift(x)>=self
    def __gt__(self,x):return not self<=x
    def __lt__(self,x):return not self>=x

def endpoint(p,D,J,T,l):
    k=2*p-1
    def count(m,a):
        a=a%D or D
        return (m+D-a)//D-(m>=p and p%D==a%D)
    r0=sum(count(k-j,((J-j)%D)*pow(l,-1,D)) for j in (T,T+p))
    r1=sum(count(s,((J-s)%D)*pow(l-1,-1,D)) for s in (T,T+p))
    return r0,r1

def diagonal(p,D,J,T,kind):
    k=2*p-1
    out=0
    if kind==2:
        for h in range(4):
            s=T+h*p
            if s%D!=J:continue
            a=max(1,s-k);b=s//2
            out+=max(0,b-a+1)-(a<=p<=b)
    elif kind==-1:
        for h in range(-2,2):
            s=T+h*p
            if s%D!=J:continue
            a=max(1,-s);b=(k-s)//2
            out+=max(0,b-a+1)-(a<=p<=b)
    else:
        for h in range(-1,4):
            s=2*T+h*p
            if s%D!=2*J%D:continue
            b=min(s,2*k-s)
            out+=max(0,(b+(s%2))//2)-(p<=b and s%2==1)
    return out

def equations(p,D,J,d):
    T=(p-1)//2+d
    out=[]
    for l,kind in ((2,2),(D-1,-1),((D+1)//2,0)):
        a,b=endpoint(p,D,J,T,l)
        out.extend((a-b+2*d,2*diagonal(p,D,J,T,kind)-a-b))
    return out

def no_common_zero(eqs):
    """Either a nonzero constant or inconsistent linear equations; exact."""
    candidate=None
    for z in eqs:
        z=Aff.lift(z)
        if z.a==0:
            if z.b!=0:return True
        else:
            n=(-z.b)//z.a
            if n<0 or z.a*n+z.b!=0:return True
            if candidate is not None and candidate!=n:return True
            candidate=n
    return False

def fixed_orders():
    small=0;affine=0
    for D in (3,5):
        for p in range(5,257,2):
            if not prime(p) or p%D==0:continue
            for J in range(D):
                for d in range(-min(7,(p-1)//2),min(7,(p-1)//2)+1):
                    small+=1
                    assert any(equations(p,D,J,d)),(p,D,J,d)
        period=4*D
        for p0 in range(257,257+period,2):
            if gcd(p0,D)!=1:continue
            p=Aff(period,p0)
            for J in range(D):
                for d in range(-7,8):
                    affine+=1
                    # Every comparison and floor is certified stable in Aff.
                    eqs=equations(p,D,J,d)
                    assert no_common_zero(eqs),(p0,D,J,d,eqs)
    print('fixed-order numeric/affine profiles:',small,affine)

if __name__=='__main__':
    small_remainders()
    fixed_orders()
