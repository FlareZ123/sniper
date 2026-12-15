#!/usr/bin/env python3
"""Independent exact algebra for A125 and extended gap exclusion."""
from math import factorial
from fractions import Fraction as F

def add(a,b):
    n=max(len(a),len(b));c=[0]*n
    for i,x in enumerate(a):c[i]+=x
    for i,x in enumerate(b):c[i]+=x
    while len(c)>1 and c[-1]==0:c.pop()
    return c

def scale(a,c):return [c*x for x in a]
def sub(a,b):return add(a,scale(b,-1))
def mul(a,b):
    c=[0]*(len(a)+len(b)-1)
    for i,x in enumerate(a):
        for j,y in enumerate(b):c[i+j]+=x*y
    while len(c)>1 and c[-1]==0:c.pop()
    return c

def power(a,k):
    z=[1]
    for _ in range(k):z=mul(z,a)
    return z

def falling(n,k):
    z=[1]
    for j in range(k):z=mul(z,sub(n,[j]))
    return z

def schur(b):
    n=[b+1,1]
    # Scale P_b(n*y/2) by 2*B_2*b!*2^(b-1), no cancellation.
    twoB=mul(n,sub(n,[1]));fb=falling(n,b)
    a=[scale(mul(twoB,mul(falling(n,j),power(n,b-1-j))),
             factorial(b)//factorial(j)*2**j) for j in range(b)]
    a[-2]=sub(a[-2],scale(mul(fb,n),2**(b-1)))
    a[-1]=sub(a[-1],scale(mul(fb,n),2**b))
    degrees=[];counts=[]
    while len(a)>1:
        lead,tail=a[0],a[-1]
        mi,pl=sub(lead,tail),add(lead,tail)
        for p in (mi,pl):assert p[0]>0 and all(x>=0 for x in p)
        degrees.append((len(mi)-1,len(pl)-1));counts.append((sum(x!=0 for x in mi),sum(x!=0 for x in pl)))
        a=[sub(mul(lead,x),mul(tail,y)) for x,y in zip(a[:-1],a[:0:-1])]
    assert a[0][0]>0 and all(x>=0 for x in a[0])
    return degrees,counts

class P(dict):
    def __init__(self,x=0):
        super().__init__(x if isinstance(x,dict) else {(0,0):x})
    def __add__(self,other):
        z=P(self);other=P(other)
        for k,v in other.items():z[k]=z.get(k,0)+v
        return P({k:v for k,v in z.items() if v})
    __radd__=__add__
    def __neg__(self):return P({k:-v for k,v in self.items()})
    def __sub__(self,other):return self+-P(other)
    def __rsub__(self,other):return P(other)+-self
    def __mul__(self,other):
        z=P();other=P(other)
        for (i,j),v in self.items():
            for (k,l),w in other.items():z[i+k,j+l]=z.get((i+k,j+l),0)+v*w
        return P({k:v for k,v in z.items() if v})
    __rmul__=__mul__
    def __pow__(self,k):
        z=P(1)
        for _ in range(k):z=z*self
        return z

def positive(p):
    assert p.get((0,0),0)>0 and all(v>0 for v in p.values())
    return len(p)

def margins():
    b=P({(1,0):1,(0,0):4});h=P({(0,1):1});n=b+h;D=(b+1)*(b+2)
    L=2*D*h*h-2*D*n*h*b+D*b*b*n*(n-1)-2*b*b*h*(h-1)-b**4*(n+1)*n
    M=2*D*b*b*n*(n-1)-4*b*b*h*(h-1)-4*D*b*n*h+4*D*h*h-D*b*b*n*n
    assert positive(L)==15 and positive(M)==18
    assert b*(b-1)*n*(n-1)-2*(h+2)*(h+1)==(b-2)*(n+1)*((b+1)*n-2*b+2)
    h=P({(0,1):1,(0,0):2});b=h+3+P({(1,0):1});n=b+h
    E=n*(n-1)*(b+1)**2-2*(h+1)*(h+2)*(n*(b+1)+h+2)
    assert positive(E)>0
    return len(L),len(M),len(E)

if __name__=='__main__':
    for b in [4,5,6]:
        d,c=schur(b);print('b',b,'Schur degrees',d,'positive coefficient counts',c)
    print('positive exact margin coefficient counts',margins())
    assert F(68,945)<F(3,4)**8
    assert F(343,20736)>F(1,64)
    assert F(1,14)+F(3,2048)<F(1,8)
    print('PASS independent real-parameter disk certificates and extension')
