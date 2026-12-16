#!/usr/bin/env python3
"""Exact rational/outward-integer certificates for the Class 1 carry theorem.
No floating point or probability estimates. Run with Python 3.8+.
"""
from fractions import Fraction as F
from math import gcd

SCALE = 1 << 120

class I:
    def __init__(self, lo, hi=None, raw=False):
        if raw:
            self.lo, self.hi = lo, hi
        else:
            lo, hi = F(lo), F(lo if hi is None else hi)
            self.lo = (lo.numerator*SCALE)//lo.denominator
            self.hi = -((-hi.numerator*SCALE)//hi.denominator)
        assert self.lo <= self.hi
    @staticmethod
    def as_i(x): return x if isinstance(x,I) else I(x)
    def __add__(self,y):
        y=I.as_i(y);return I(self.lo+y.lo,self.hi+y.hi,True)
    __radd__=__add__
    def __neg__(self):return I(-self.hi,-self.lo,True)
    def __sub__(self,y):return self+-I.as_i(y)
    def __rsub__(self,y):return I.as_i(y)+-self
    def __mul__(self,y):
        y=I.as_i(y);z=[a*b for a in (self.lo,self.hi) for b in (y.lo,y.hi)]
        return I(min(z)//SCALE,-((-max(z))//SCALE),True)
    __rmul__=__mul__
    def __truediv__(self,y):
        y=I.as_i(y);assert y.lo>0
        z=[F(a*SCALE,b) for a in (self.lo,self.hi) for b in (y.lo,y.hi)]
        l,h=min(z),max(z)
        return I(l.numerator//l.denominator,-((-h.numerator)//h.denominator),True)
    def __rtruediv__(self,y):return I.as_i(y)/self
    def upper_lt(self,x): return F(self.hi,SCALE)<x
    def lower_gt(self,x): return F(self.lo,SCALE)>x

def normalized(q,lo,hi,N):
    """Outward enclosure of E_j(x)/q**j for j=0,...,N."""
    X=I(lo,hi);Q=I(q);powers=[I(1)]
    for _ in range(max(N*(N-1)//2,2*N)+1):powers.append(powers[-1]*Q)
    out=[I(1)]
    for j in range(1,N+1):
        v=I(0)
        for l in range(1,j+1):
            t=powers[j-l]*X
            den=1+(1-powers[l])*t
            for k in range(1,l+1):den=den*(1-powers[k])*(1+powers[k]*t)
            term=powers[l*(l-1)//2]/den*out[j-l]
            v=v+term if l%2 else v-term
        out.append(v)
    return out

def cover(q,lo,hi,N,predicate,max_depth=24):
    stack=[(F(lo),F(hi),0)];leaves=visits=depth=0
    while stack:
        l,h,d=stack.pop();visits+=1;depth=max(depth,d)
        if predicate(normalized(q,l,h,N)):
            leaves+=1;continue
        assert d<max_depth,(q,l,h,N)
        m=(l+h)/2;stack.extend([(l,m,d+1),(m,h,d+1)])
    assert visits==2*leaves-1
    return leaves,depth

def S(q,x):return 1+(1-q*q)*x-q*q*(1-q)**2*x*x

def depth(a,b,M):
    d=0;t=M
    while t>=b:
        t=a*(t//b);d+=1
    return d

def fixed_final(a,b,M,J,D):
    q=F(a,b)
    assert M%b and M*q**J<1 and depth(a,b,M)==D and D<J
    results=[]
    for d in range(D+1):
        l=M*q**d-q**(d+1);h=M*q**d
        results.append(cover(q,l,h,J-d,lambda e:e[-1].upper_lt(0)))
    return results

def main():
    # For q in [1/4,1/2], 1-q^2 <= 15/16, q^2(1-q)^2 >=9/256.
    # b>=30 implies x=b-1-q>=57/2. Upper quadratic is negative and decreasing.
    x=F(57,2)
    assert 1+F(15,16)*x-F(9,256)*x*x<0
    assert F(15,16)-2*F(9,256)*x<0
    # Exhaustive remaining finite cases. The list is deliberately a residual list,
    # not a claim that the exceptions are positive or that the criterion fails forever.
    exceptions={(1,2),(1,3),(1,4),(2,5),(2,7),(3,7),(3,8),
                (3,10),(3,11),(4,13),(4,15)}
    seen=set();direct=0;interval_cases=[]
    for b in range(2,30):
        for a in range((b+3)//4,b//2+1):
            if gcd(a,b)!=1:continue
            q=F(a,b);seen.add((a,b));l=b-1-q;h=F(b-1)
            if (a,b) in exceptions:continue
            if S(q,l)<0:
                direct+=1
            else:
                leaves,dep=cover(q,l,h,6,lambda e:any(v.upper_lt(0) for v in e[1:]))
                interval_cases.append((a,b,leaves,dep))
    assert exceptions<=seen
    print('finite fractions',len(seen),'E2',direct,'interval',len(interval_cases),'residual',len(exceptions))
    print('finite interval certificates',interval_cases)
    print('finite total leaves',sum(x[2] for x in interval_cases))
    # All-negative carry certificates; every competing word has d=0 or d=1,
    # and every preceding transition is T0 or T1, both positive.
    for a,b,M,J in [(3,7,18,5),(3,8,23,6),(4,13,41,5),(4,15,59,6)]:
        print('one-carry',a,b,M,J,fixed_final(a,b,M,J,1))
    # Two-carry case q=3/10, M=139, J=8.
    q=F(3,10);M=139;J=8
    assert M%10 and M*q**J<1 and depth(3,10,M)==2
    assert S(q,12)>0 # two-exponent grouped-prefix positivity theorem
    # Final d=1 negative absolute weight E7 < -10^-9; d=2 negative E6.
    print('3/10 d=1',cover(q,M*q-q*q,M*q,7,
          lambda e:e[-1].upper_lt(-F(1,10**9)/q**7)))
    print('3/10 d=2',cover(q,M*q*q-q**3,M*q*q,6,
          lambda e:e[-1].upper_lt(0)))
    # Direct d=0 coefficient |E8|<1; no sign assumption.
    print('3/10 d=0',cover(q,M-q,M,8,
          lambda e:e[-1].upper_lt(1/q**8) and e[-1].lower_gt(-1/q**8)))
    # Compare one particular negative d=1 history after cancelling common
    # translations and rho(z). z=129-r, r in (0,q].
    assert 1/((1-q)*(1+F(1297,10)))<F(1,90) # all ten direct rho factors
    assert q/((1-q)*(1+(1-q)*129)*(1+q*129))>F(1,10000)
    # y=1+q z >= 39.61, y+1, qx <= 41.7; rho(t) >= (1-q/((1-q)t))/(1+t).
    assert (1-q/((1-q)*F(3961,100)))/(1+F(417,10))>F(1,100)
    assert F(1,90)**10 < F(1,10000)*F(1,100)**3*F(1,10**9)
    print('3/10 strict dominance rational constants PASS')
    residual=exceptions-{(3,7),(3,8),(3,10),(4,13),(4,15)}
    assert residual=={(1,2),(1,3),(1,4),(2,5),(2,7),(3,11)}
    print('Final exceptions',sorted(residual))

if __name__=='__main__':main()
