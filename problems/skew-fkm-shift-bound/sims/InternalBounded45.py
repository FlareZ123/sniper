#!/usr/bin/env python3
"""Exact coefficientwise certificate: bounded internal length, q >= 64."""
from math import comb,factorial
from fractions import Fraction as F
from FourRunRankOne45 import mul,rising
from InternalGeneral45 import margin

A0=64

class P:
    n=4
    def __init__(self,x=0):
        self.p=x if isinstance(x,dict) else ({(0,)*self.n:x} if x else {})
    @staticmethod
    def cast(x):return x if isinstance(x,P) else P(x)
    def __add__(self,y):
        r=self.p.copy()
        for e,v in self.cast(y).p.items():r[e]=r.get(e,0)+v
        return P({e:v for e,v in r.items() if v})
    __radd__=__add__
    def __neg__(self):return P({e:-v for e,v in self.p.items()})
    def __sub__(self,y):return self+-self.cast(y)
    def __rsub__(self,y):return self.cast(y)+-self
    def __mul__(self,y):
        r={}
        for e,v in self.p.items():
            for f,w in self.cast(y).p.items():
                z=tuple(a+b for a,b in zip(e,f));r[z]=r.get(z,0)+v*w
        return P({e:v for e,v in r.items() if v})
    __rmul__=__mul__
    def __pow__(self,n):return prod([self]*n)

def prod(xs):
    r=1
    for x in xs:r*=x
    return r

def vars4():return [P({tuple(int(i==j) for i in range(4)):1}) for j in range(4)]

def marked(s,b,d,c,k):
    D=d+2;E=b+c+2;K=k+1
    H=factorial(s)*prod(D+u for u in range(s))*prod(E+u for u in range(s))*prod(K+u for u in range(s))
    st=[P() for _ in range(s+1)]
    for i in range(s+1):
        for j in range(s-i+1):
            h=s-i-j
            w=(factorial(s)//factorial(h))*prod(D+u for u in range(i,s))*prod(E+u for u in range(j,s))*prod(K+u for u in range(j,s))*prod(c+1+u for u in range(j))
            p=mul(mul(rising(1,i,-1),rising(1,j,-1)),rising(0,h))
            for e,x in enumerate(p):st[e]+=w*x
    return st,H

def stocks2(s,b,d,c):
    D=d+2;E=b+c+2
    H=factorial(s+1)*prod(D+u for u in range(s))*prod(E+u for u in range(s))
    st=[[P() for _ in range(s+1)] for k in range(2)]
    for i in range(s+1):
        for j in range(s-i+1):
            h=s-i-j
            w=prod(D+u for u in range(i,s))*prod(E+u for u in range(j,s))*prod(c+1+u for u in range(j))
            p=mul(mul(rising(1,i,-1),rising(1,j,-1)),rising(0,h))
            for k in range(2):
                den=factorial(j+k)*factorial(h)
                assert factorial(s+1)%den==0
                z=w*(factorial(s+1)//den)*(b*c if k else 1)
                for e,x in enumerate(p):st[k][e]+=z*x
    return st,H

def mark_bounds(a):
    s=a-1;x,y,z,w=vars4();k=1+w;b=k+x;c=k+y;d=2+z
    st,H=marked(s,b,d,c,k);low=[None];terms=0
    assert H.p and all(v>0 for v in H.p.values())
    for j in range(1,a):
        p=sum((-1)**(j-i)*comb(s-i,j-i)*st[i]*A0**i for i in range(j+1))
        assert all(v>=0 for v in p.p.values()),(a,j)
        v=min(F(p.p.get(e,0),A0**j*h) for e,h in H.p.items());assert v>0
        assert all(z>=0 for z in (p-H*(v*A0**j)).p.values())
        low.append(v);terms+=len(p.p)
    return low,terms

def ideal(a):
    s=a-1;x,y,z,w=vars4();b=a+x;c=A0-2*a+1+y;d=2+z;A=A0+w
    st,H=stocks2(s,b,d,c)
    ps=[[sum((-1)**(j-i)*comb(s-i,j-i)*st[k][i]*A**i for i in range(j+1)) for j in range(a)]+[P()] for k in range(2)]
    terms=0
    for j in range(a):
        p=A*ps[1][j]+4*ps[0][j+1]+(4*(A-1)*ps[0][j] if j else 0)
        assert all(v>=0 for v in p.p.values()),(a,j)
        terms+=len(p.p)
    return terms

def scalar(a,low):
    s=a-1;q=A0;c=q-2*a+1;alpha=a*c;E=1+a*(a+1)//2;fact=factorial(a);bin3=comb(q+c+2,3)
    f=rising(1,a,-1)
    D=[sum(F(comb(a-i,j+1-i)*abs(f[i]),q**(j+1-i)) for i in range(j+2)) for j in range(a)]
    for m in range(2,a+1):
        slack=F(m*a,a+1)*(q-m-a+1)*prod(F(q-m+1-i,q) for i in range(1,a))
        assert slack>=a+1,(a,m,slack)
    falling=prod(F(q-a+1-i,q) for i in range(a))
    for r in range(2,a+1,2):assert falling*F(q**r,factorial(r))>=margin(a,r),(a,r)
    assert F(s,q*bin3)<=F(alpha,4*a*4**s),(a,0)
    for j in range(1,a):
        cost=F(s,q**j*bin3);nu=j if j%2==0 else j+1
        if nu<a:cost+=2*F(3,4)**a*D[nu]/fact+F(2*E,q**(nu+1))
        assert cost<=alpha*low[j]/4,(a,j,'cost',cost,alpha*low[j]/4)
        assert low[j]*q**j*bin3/2>=2*(margin(s,j)+1),(a,j,'rounding')
    eps=F(a*(a+1),(q-a+1)*(q-a+2))
    factor=F(q-a+1,q-a+2)*(1-eps)**2/(1+3*(F(1,q)+F(1,c)+F(a+2,q*c)))
    assert factor>=F(1,2)
    K=2**(s+2)*sum(factorial(i)*factorial(s-i) for i in range(a))
    ratio=K*factor*F(q,q+2*s+1)**(s+2)
    w=F(comb(q-a+1,a+1),q**s)
    assert (ratio/2-D[0])*w>=a+5,(a,'constant weighted')
    for j in range(1,a):
        reserve=low[j]*q**s/16-(D[j] if j%2==0 else 0)
        assert reserve*w*q**j>=E+3,(a,j,'weighted')
    return ratio

def main():
    import sys
    for a in range(int(sys.argv[1]),int(sys.argv[2])+1):
        low,n=mark_bounds(a);r=ideal(a);ratio=scalar(a,low)
        print('PASS length',a,'marked numerator terms',n,'relocation terms',r,'constant weighted lower',float(ratio),flush=True)
if __name__=='__main__':main()
