#!/usr/bin/env python3
"""Exact all-order nonanchor-barbell comparison, using integer Newton coefficients.
The 81 charts in the accompanying proof cover every a,b>=2, l>=1, n>=7.
No external libraries or finite-range inference.
"""
from collections import defaultdict
from math import factorial

ZERO=(0,0,0)

class Poly:
    def __init__(self,v):
        self.d=v if isinstance(v,dict) else ({ZERO:v} if v else {})
    @staticmethod
    def aspoly(v):return v if isinstance(v,Poly) else Poly(v)
    def __add__(self,v):
        v=self.aspoly(v);d=self.d.copy()
        for k,c in v.d.items():d[k]=d.get(k,0)+c
        return Poly({k:c for k,c in d.items() if c})
    __radd__=__add__
    def __neg__(self):return Poly({k:-c for k,c in self.d.items()})
    def __sub__(self,v):return self+-self.aspoly(v)
    def __rsub__(self,v):return self.aspoly(v)+-self
    def __mul__(self,v):
        if isinstance(v,int):return Poly({k:v*c for k,c in self.d.items() if v*c})
        d=defaultdict(int)
        for (i,j,k),c in self.d.items():
            for (p,q,r),e in v.d.items():d[i+p,j+q,k+r]+=c*e
        return Poly({k:c for k,c in d.items() if c})
    __rmul__=__mul__
    def __pow__(self,p):
        assert p>=0
        ans=Poly(1);v=self
        while p:
            if p&1:ans=ans*v
            p//=2
            if p:v=v*v
        return ans

X,Y,Z=[Poly({tuple(int(i==j) for i in range(3)):1}) for j in range(3)]


def ratio(a,b,l):
    A=a*(a-1)+1; B=b*(b-1)+1; q=A+B+2*(l-1)
    m=B*l+l*(l-1)+b-a
    z3=3*B*l*l+6*l*(b-1)+(l-1)*l*(2*l-1)
    H=3*l*(A*A+B*B)+6*l*(l-1)*(A+B)+4*l*(l-1)*(2*l-1)+6*((a-1)**3+(b-1)**3)+3*q*(m*m-2*(a+b-2))-q*q*z3
    den=3*q*q*a*a*b*b
    num=H*a*a*b*b+3*q*q*(-2*a*a*b*b+a*b*b+2*b*b+b*a*a+2*a*a)
    return num,den

# x^i = sum_j StirlingSecond(i,j) j! binom(x,j)
MAX=25
S2=[[0]*(MAX+1) for _ in range(MAX+1)];S2[0][0]=1
for n in range(1,MAX+1):
    for k in range(1,n+1):S2[n][k]=k*S2[n-1][k]+S2[n-1][k-1]
COEF=[[(j,S2[i][j]*factorial(j)) for j in range(i+1) if S2[i][j]] for i in range(MAX+1)]


def newton(f):
    g=f.d
    for i in range(3):
        h=defaultdict(int)
        for ex,c in g.items():
            assert ex[i]<=MAX
            for j,w in COEF[ex[i]]:h[ex[:i]+(j,)+ex[i+1:]]+=c*w
        g={ex:c for ex,c in h.items() if c}
    return g


def shifts(h,n):
    if n==1:yield (h,)
    else:
        for i in range(h+1):
            for s in shifts(h-i,n-1):yield (i,)+s


def check(r,k,a,b,name,eq):
    # n=4k+r, r=-1,0,1,2. Compare candidate against (k,k,2k+r+1).
    l=4*k+r-a-b+1
    p,q=ratio(a,b,l); P,Q=ratio(k,k,2*k+r+1)
    g=newton(p*Q-P*q)
    assert g and min(g.values())>0,(r,name)
    if eq is None:
        # Every nonnegative triple is a strict competitor.
        assert g.get(ZERO,0)>0,(r,name)
    else:
        # Equality is allowed only if both indicated coordinates are zero.
        assert all(g.get(tuple(int(j==i) for j in range(3)),0)>0 for i in eq),(r,name,eq)
        assert all(any(e[i]>0 for i in eq) for e in g),(r,name,'equality face')
    return len(g)


def main():
    charts=terms=0
    def record(*args):
        nonlocal charts,terms
        terms+=check(*args);charts+=1
    for r in (-1,0,1,2):
        record(r,2+X+Y+Z,2+X,2+X+Y,'below',(1,2))
        # k<=a<=b, b-a=2z+e, l>=1. Split off invalid k<2 by shifts.
        for e in (0,1):
            off=(e-r+1)//2
            for i,j,h in shifts(max(0,2-off),3):
                k=X+Y+Z+i+j+h+off;a=k+Y+j;b=a+2*(Z+h)+e
                record(r,k,a,b,f'above {e} {i}{j}{h}',(1,2) if e==0 and j==h==0 else None)
        # a<=k<=b, z=b-k<=2a+r; z=2w+e.
        for e in (0,1):
            off=(e-r+1)//2
            for i,j in shifts(max(0,2-off),2):
                a=X+Z+i+j+off;k=a+Y;b=k+2*(Z+j)+e
                record(r,k,a,b,f'mixed low {e} {i}{j}',(1,2) if e==0 and j==0 else None)
        # a<=k<=b, z=b-k>2a+r; h=z-(2a+r)=3w+e in [1,3(k-a)].
        for e in (0,1,2):
            z=Z+int(e==0);a=2+X;y=z+Y+int(e>0);k=a+y;b=k+2*a+r+3*z+e
            record(r,k,a,b,f'mixed high {e}',None)
    assert charts==81
    print('all-order exact Newton charts:',charts,'positive coefficients:',terms,'PASS')
    # For opposite-clique marks, moving a mark from anchor to nonanchor
    # strictly decreases D. The other mark's nonanchor offset only helps.
    a=2+X;b=2+Y;l=1+Z;B=b*(b-1)+1;q=a*(a-1)+b*(b-1)+2*l;r=a-1
    g=a*a*r*(2*B*l+2*l*(l-1)+2-r)+q*(a-2)*(a+1)
    assert min(g.d.values())>0 and g.d[ZERO]==28
    print('anchor improvement polynomial:',len(g.d),'positive coefficients PASS')
    # Degenerate barbell: clique of size b=n-1 and a pendant leaf, b>=6.
    b=6+X;g=2*b**3-3*b*b-32*b-12
    assert min(g.d.values())>0
    print('pendant-clique vs path polynomial:',len(g.d),'positive coefficients PASS')

if __name__=='__main__':main()
