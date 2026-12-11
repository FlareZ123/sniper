#!/usr/bin/env python3
from math import gcd,isqrt

def prime(n):return n>=2 and all(n%d for d in range(2,isqrt(n)+1))
def count_interval(n,a,D):
    a=a%D or D
    return max(0,1+(n-a)//D)
def endpoints(p,k,D,J,T,l):
    a=b=0
    for s in range(T,k+1,p):
        a+=count_interval(k-s,(J-s)*pow(l,-1,D),D)
        b+=count_interval(s,(J-s)*pow(l-1,-1,D),D)
    return a,b

def diag(p,k,D,J,T,which):
    ans=0
    if which==2:
        for a in range(-1,7):
            s=T+a*p
            if s%D!=J:continue
            ans+=max(0,s//2-max(1,s-k)+1)
    elif which==-1:
        for a in range(-4,4):
            s=T+a*p
            if s%D!=J:continue
            ans+=max(0,(k-s)//2-max(1,-s)+1)
    else:
        # i+2j=s, require s=2T mod p and 2J mod D
        for a in range(-2,7):
            s=2*T+a*p
            if s%D!=2*J%D:continue
            upper=min(s,2*k-s)
            ans+=max(0,(upper+(s%2))//2)
    return ans

def constraints(p,D,J,d,c):
    T=(p-1)//2+d;k=3*p-1
    out=[]
    for which,l in [(2,2),(-1,D-1),(0,pow(2,-1,D))]:
        a,b=endpoints(p,k,D,J,T,l)
        z=diag(p,k,D,J,T,which)
        out += [a-b-2*c*d,2*z-a-b]
    return out

# Exact symbolic tail: pair (a,b) is a*n+b, n>=0.
class Aff:
    def __init__(self,a,b):self.a=a;self.b=b
    @staticmethod
    def of(x):return x if isinstance(x,Aff) else Aff(0,x)
    def __add__(self,x):
        x=Aff.of(x);return Aff(self.a+x.a,self.b+x.b)
    __radd__=__add__
    def __neg__(self):return Aff(-self.a,-self.b)
    def __sub__(self,x):return self+-Aff.of(x)
    def __rsub__(self,x):return Aff.of(x)+-self
    def __mul__(self,x):
        assert isinstance(x,int);return Aff(self.a*x,self.b*x)
    __rmul__=__mul__
    def __floordiv__(self,m):
        assert m>0 and self.a%m==0,(self,m)
        return Aff(self.a//m,self.b//m)
    def __mod__(self,m):
        assert m>0 and self.a%m==0,(self,m)
        return self.b%m
    def __repr__(self):return f'({self.a}*n+{self.b})'

def amax(x,y):
    x,y=Aff.of(x),Aff.of(y);d=x-y
    if d.a>=0 and d.b>=0:return x
    if d.a<=0 and d.b<=0:return y
    raise AssertionError(('unstable max branch',x,y))
def amin(x,y):return -amax(-Aff.of(x),-Aff.of(y))

def affine_constraints(p0,D,J,d,c):
    p=Aff(4*D,p0);k=3*p-1;T=(p-1)//2+d
    def acount(n,a):
        a=a%D or D
        return amax(0,1+(n-a)//D)
    def ends(l):
        a=b=Aff(0,0)
        for u in range(3):
            s=T+u*p
            a+=acount(k-s,(J-s)*pow(l,-1,D))
            b+=acount(s,(J-s)*pow(l-1,-1,D))
        return a,b
    def ad(wh):
        z=Aff(0,0)
        if wh==2:
            for u in range(-1,7):
                s=T+u*p
                if s%D!=J:continue
                z+=amax(0,s//2-amax(1,s-k)+1)
        elif wh==-1:
            for u in range(-4,4):
                s=T+u*p
                if s%D!=J:continue
                z+=amax(0,(k-s)//2-amax(1,-s)+1)
        else:
            for u in range(-2,7):
                s=2*T+u*p
                if s%D!=2*J%D:continue
                z+=amax(0,(amin(s,2*k-s)+(s%2))//2)
        return z
    out=[]
    for wh,l in ((2,2),(-1,D-1),(0,pow(2,-1,D))):
        a,b=ends(l);z=ad(wh)
        out.extend((a-b-2*c*d,2*z-a-b))
    return out

def common_root(eq):
    root=None
    for z in eq:
        if z.a==0:
            if z.b:return False
        else:
            if (-z.b)%z.a:return False
            r=(-z.b)//z.a
            if r<0:return False
            if root is not None and r!=root:return False
            root=r
    return True # all zero or one common nonnegative integer root

def affine_tail(base=101):
    cases=0;bad=[];audits=0
    for D in (5,7,9):
        for p0 in range(base,base+4*D,2):
            if gcd(p0,D)!=1:continue
            for J in range(D):
                if D%3==0 and J%3!=1:continue
                for d in (-1,0,1) if D==9 else (0,):
                    e=affine_constraints(p0,D,J,d,2);cases+=1
                    # Independent integer replay at multiple points, not used
                    # in place of exact sign/quotient checks above.
                    for n in (0,1,17):
                        assert [z.a*n+z.b for z in e]==constraints(p0+4*D*n,D,J,d,2)
                        audits+=1
                    if common_root(e):bad.append((p0,D,J,d,e))
    print('affine profiles:',cases,'integer audits:',audits,'common-root profiles:',len(bad));print(bad[:30])
    return bad

def finite_resonance(base=101):
    cases=0;bad=[]
    for p in range(5,base):
        if not prime(p):continue
        Ds=range(5,3*p,2) if p<17 else (5,7,9)
        for D in Ds:
            if gcd(p,D)>1:continue
            for J in range(D):
                if D%3==0 and J%3!=1:continue
                for d in (-1,0,1) if D==9 else (0,):
                    cases+=1
                    if not any(constraints(p,D,J,d,2)):bad.append((p,D,J,d))
    print('finite resonance profiles:',cases,'survivors:',bad)
    return bad

def direct_audit():
    n=0
    for p in (5,7,11,13,17,19,23):
        k=3*p-1
        for D in (3,5,7,9,11,13):
            if gcd(p,D)>1:continue
            for J in range(D):
                for d in (-1,0,1):
                    T=(p-1)//2+d
                    for wh,l,v in ((2,2,2),(-1,D-1,p-1),(0,pow(2,-1,D),pow(2,-1,p))):
                        direct=[0,0,0]
                        for i in range(1,k+1):
                            for j in range((J-i*l)%D,k-i+1,D):
                                for idx,x in enumerate((0,1,v)):
                                    direct[idx]+=(i*x+j-T)%p==0
                        assert direct==[*endpoints(p,k,D,J,T,l),diag(p,k,D,J,T,wh)],(p,D,J,T,wh,direct)
                        n+=1
    print('independent direct diagonal/endpoint audits:',n)

if __name__=='__main__':
    direct_audit()
    assert affine_tail()==[]
    assert finite_resonance()==[]
