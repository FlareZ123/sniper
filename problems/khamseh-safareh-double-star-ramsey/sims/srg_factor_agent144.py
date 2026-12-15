"""Exact homogeneous coefficient certificate for dense SRG exclusion.
Only Python standard library. The positivity proof covers a continuum,
not a sampling grid. See manuscript section 8 for the reduction.
"""
from fractions import Fraction as F


class Poly:
    def __init__(self, value=0):
        if isinstance(value, dict):
            self.c = {m: F(v) for m,v in value.items() if v}
        else:
            self.c = {(0,0,0,0): F(value)} if value else {}

    def __add__(self, other):
        other = other if isinstance(other, Poly) else Poly(other)
        terms = self.c.copy()
        for m,v in other.c.items():
            terms[m] = terms.get(m, 0) + v
        return Poly(terms)

    __radd__ = __add__

    def __neg__(self):
        return Poly({m:-v for m,v in self.c.items()})

    def __sub__(self, other):
        return self + (-other)

    def __rsub__(self, other):
        return other + (-self)

    def __mul__(self, other):
        other = other if isinstance(other, Poly) else Poly(other)
        terms = {}
        for m,v in self.c.items():
            for k,w in other.c.items():
                j = tuple(a+b for a,b in zip(m,k))
                terms[j] = terms.get(j,0) + v*w
        return Poly(terms)

    __rmul__ = __mul__

    def __pow__(self, e):
        assert isinstance(e,int) and e>=0
        z=Poly(1)
        for _ in range(e): z=z*self
        return z


def var(i):
    return Poly({tuple(int(i==j) for j in range(4)): 1})


def verify_coefficients():
    p,q,r,w=map(var,range(4)); H=p+q+r+w
    b=2*H+F(2,3)*p
    totals=[]
    for case in ('largest','middle'):
        if case=='largest':
            c=b+q; a=c+2*r; T=b*c-H*(b+c)
        else:
            a=b+F(2,3)*q+r; c=a+F(2,3)*q; T=a*b-H*(a+b)
        k=F(1,3)*(a+b+c)
        A1=a*(b+c)
        B1=b*c*(a*(b+c-6*H)-H*(b+c))
        C1=b*c*(a*(b+c)-b*c)*H**2
        AU=a*b-a*c+b*c
        BU=2*a*c*(a*b-a*H+b*c-4*b*H-c*H)
        CU=-(a**2)*c*(b-H)*(b*c-b*H-2*c*H)
        target=a*b*c*k*(2*k-5*H)**2
        certs=[('d1',4,-2*A1*T-B1),('du',4,-2*AU*T-BU),
               ('end1',6,A1*T*T+B1*T+C1-target),
               ('endu',6,AU*T*T+BU*T+CU-target)]
        for name,degree,P in certs:
            assert P.c and all(sum(m)==degree and v>0 for m,v in P.c.items())
            pure=[P.c.get(tuple(degree if j==i else 0 for j in range(4)),0) for i in range(4)]
            assert pure[1]>0 and pure[2]>0
            if name.startswith('d'): assert pure[3]>0
            totals.append((case,name,len(P.c),str(min(P.c.values())),tuple(map(str,pure))))
    expected=[('largest','d1',34,'320/27'),('largest','du',34,'640/27'),
              ('largest','end1',77,'2560/243'),('largest','endu',77,'2560/243'),
              ('middle','d1',34,'320/27'),('middle','du',34,'640/27'),
              ('middle','end1',76,'2560/243'),('middle','endu',76,'2560/243')]
    assert [row[:4] for row in totals]==expected
    for row in totals: print('POSITIVE_COEFFICIENTS',*row)


def sparse_census():
    rows=[]
    for n in range(2,4753):
        for d in range(7*n//24+1,(n-1)//3+1):
            for r in range(1,5):
                t,rem=divmod(d*(n-d+r),d+r*(n-1))
                if rem or t==0: continue
                mu=d-r*t; lam=mu+r-t
                if 8*mu<n or lam<0: continue
                f,rem=divmod(d+(n-1)*r,r+t)
                if rem or n>f*(f+3)//2: continue
                rows.append((n,d,lam,mu,r,t,f))
    expected=[(16,5,0,2,1,3,5),(154,51,8,21,2,15,21),
              (205,68,15,26,3,14,40),(460,153,32,60,3,31,45),
              (676,225,54,85,4,35,75),(1027,342,81,130,4,53,78)]
    assert rows==expected and all(3*d==n-1 for n,d,*_ in rows)
    print('SPARSE_EQUALITY_CENSUS',rows)


if __name__=='__main__':
    verify_coefficients()
    sparse_census()
