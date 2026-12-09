"""Exact certificates for A46 unconditional parameter-step MLR.

Standard-library symbolic bivariate polynomial arithmetic; the four rational
identities are checked as polynomial identities, not by finite point sampling.
The additional rank tests are diagnostics only.  The unbounded proof is in
../im-results/discrete-e-order-agent46.md.
"""
from fractions import Fraction as F
from random import Random
from parametric46 import poly


P3 = [
    [125,379,382,160,24],
    [232,630,597,240,35],
    [252,572,479,176,24],
    [112,232,180,62,8],
    [16,32,24,8,1],
]
P4 = [
    [1386,15226,42454,56978,43820,20448,5748,898,60],
    [21919,114215,243205,283187,199779,88118,23849,3633,239],
    [38621,181941,363101,404297,276180,118957,31631,4756,310],
    [31144,138008,263258,283220,188376,79454,20780,3084,199],
    [13392,56656,104120,108672,70509,29139,7494,1097,70],
    [2944,12032,21472,21856,13880,5632,1426,206,13],
    [256,1024,1792,1792,1120,448,112,16,1],
]


class Poly:
    """Integer coefficient polynomials in two variables, no approximation."""
    def __init__(self,x=0):
        if isinstance(x,Poly): self.d=x.d.copy()
        elif isinstance(x,dict): self.d={k:v for k,v in x.items() if v}
        else: self.d={(0,0):x} if x else {}
    def __add__(self,y):
        y=Poly(y); z=self.d.copy()
        for k,v in y.d.items(): z[k]=z.get(k,0)+v
        return Poly(z)
    __radd__=__add__
    def __neg__(self): return Poly({k:-v for k,v in self.d.items()})
    def __sub__(self,y): return self+-Poly(y)
    def __rsub__(self,y): return Poly(y)+-self
    def __mul__(self,y):
        y=Poly(y); z={}
        for (i,j),v in self.d.items():
            for (k,l),w in y.d.items(): z[i+k,j+l]=z.get((i+k,j+l),0)+v*w
        return Poly(z)
    __rmul__=__mul__
    def __pow__(self,n):
        assert n>=0
        z=Poly(1); x=self
        while n:
            if n&1: z=z*x
            n//=2
            if n:x=x*x
        return z
    def __eq__(self,y):return self.d==Poly(y).d


class Rat:
    """Unreduced rational polynomial. Cross-multiplication is exact."""
    def __init__(self,n=0,d=1):
        if isinstance(n,Rat):self.n,self.d=n.n,n.d
        else:self.n,self.d=Poly(n),Poly(d)
        assert self.d.d
    def __add__(self,y):
        y=Rat(y)
        if not self.n.d:return y
        if not y.n.d:return self
        return Rat(self.n*y.d+y.n*self.d,self.d*y.d)
    __radd__=__add__
    def __neg__(self):return Rat(-self.n,self.d)
    def __sub__(self,y):return self+-Rat(y)
    def __rsub__(self,y):return Rat(y)+-self
    def __mul__(self,y):
        y=Rat(y);return Rat(self.n*y.n,self.d*y.d)
    __rmul__=__mul__
    def __truediv__(self,y):
        y=Rat(y);return Rat(self.n*y.d,self.d*y.n)
    def __rtruediv__(self,y):return Rat(y)/self
    def __pow__(self,n):return Rat(self.n**n,self.d**n)
    def __eq__(self,y):
        y=Rat(y);return self.n*y.d==y.n*self.d


def symbolic():
    # C_t=N_t/(E^t L_t), A_h=q^h/(E^h L_h),
    # L_t=product_{i=1}^t(q^i-1). This avoids unreduced recurrence denominators.
    u=Poly({(1,0):1});v=Poly({(0,1):1});q=u+2;E=v+2
    L=[Poly(1)]
    for t in range(1,5):L.append(L[-1]*(q**t-1))
    def setup(E):
        N=[Poly(1)]
        for t in range(1,5):
            N.append(q**t*((E-1)*N[-1]+(E*(q**(t-1)-1)*N[-2] if t>1 else 0)))
        C=[Rat(N[t],E**t*L[t]) for t in range(5)]
        A=[Rat(q**h,E**h*L[h]) for h in range(5)]
        M=[sum(A[h]**2*C[t-2*h] for h in range(t//2+1)) for t in range(5)]
        return C,M
    A,M=setup(E);B,N=setup(E+1)
    def tab(rows):
        assert min(c for row in rows for c in row)>0
        return Poly({(j,i):c for i,row in enumerate(rows) for j,c in enumerate(row)})
    target=[None,Rat(q,E*(q-1)),Rat(q**4*(E-2),E**2*(q-1)**3*(q+1)),
            Rat(q**5*tab(P3),E**3*(E+1)**2*(q-1)**5*(q+1)**2*(q*q+q+1)),
            Rat(q**8*tab(P4),E**4*(E+1)**3*(q-1)**7*(q+1)**3*(q*q+1)*(q*q+q+1)**2)]
    for t in range(1,5):
        H=Rat(E+1,E)*A[t-1]*N[t]-B[t-1]*M[t]
        assert H==target[t],t
    print('PASS 4 exact symbolic rational identities; 88 positive coefficients')


def constants():
    # The two unbounded geometric tail budgets.
    assert F(3,4)+F(157,864)+2/(441*(1-F(1,225)))==F(277465,296352)<F(15,16)
    assert F(285,448)+F(9,128)/(1-F(3,676))<F(97,124)
    # Uniform rho intervals, exactly the induction arithmetic.
    lo,hi=F(0),F(0)
    intervals=[(F(2,3),F(2)),(F(16,27),F(6,5)),(F(260,297),F(54,43)),(F(6880,7857),F(594,557))]
    for j,(L,U) in enumerate(intervals,1):
        low=(1-F(1,3)**j)/max(F(1), (1+hi)/2)
        high=1/min(F(1),(1+lo)/2)
        assert (low,high)==(L,U),(j,low,high,L,U)
        lo,hi=L,U
    assert F(7,8)<=lo and hi<=F(16,15)
    assert (1-F(1,3)**5)/(1+F(1,30))>F(7,8)
    assert (1+F(54,86))/(1-F(1,16))==F(224,129)
    print('PASS exact scalar interval and geometric-tail budgets')


def rank_diagnostics():
    rng=Random(4646);comparisons=equalities=0
    for q in list(range(2,18))+[30,50,100,1000]:
        for E in list(range(2,15))+[20,50]:
            for D in range(1,31):
                p=poly(q,E,D)[D:];r=poly(q,E+1,D)[D:]
                for k in range(D):
                    det=p[k+1]*r[k]-p[k]*r[k+1]
                    assert det>=0 and (det==0)==(D==2 and k==0 and E==2)
                    comparisons+=1;equalities+=det==0
    for _ in range(300):
        q=rng.choice([F(2),F(rng.randrange(9,100),3)])
        E=F(rng.randrange(4,51),2);D=rng.randrange(1,21)
        p=poly(q,E,D)[D:];r=poly(q,E+1,D)[D:]
        for k in range(D):
            det=p[k+1]*r[k]-p[k]*r[k+1]
            assert det>=0 and (det==0)==(D==2 and k==0 and E==2)
            comparisons+=1;equalities+=det==0
    print('PASS',comparisons,'adjacent-ratio determinants;',equalities,'predicted equalities')


if __name__=='__main__':
    symbolic();constants();rank_diagnostics()
