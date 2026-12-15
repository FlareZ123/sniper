"""Exact polynomial stable-phase transfer and independent weak-composition checks.
Requires SymPy 1.14.0 for symbolic determinants; all counts are exact.
"""
from collections import Counter
from functools import lru_cache
from itertools import product
from math import comb
import argparse
import sympy as sp
from sympy.polys.matrices import DomainMatrix

z = sp.Symbol('z')
y = z*(1-z)

@lru_cache(None)
def prefix(w):
    # 0 = sink (+1); 1 = source (arbitrary nonnegative descent).
    f = {0: 1}
    for a in w:
        g = Counter()
        for h, v in f.items():
            if a == 0:
                g[h+1] += v
            else:
                for j in range(h+1):
                    g[j] += v
        f = dict(g)
    return f

@lru_cache(None)
def high_polynomial(R, Q):
    # y^2 times the unrestricted nonnegative high-path series.
    s = len(R)
    short = sum(y**(m+2)*sum(prefix(R[:m]).values())
                for m in range(s) if R[m:] == Q[:s-m])
    long = sum(v*z**(s+2)*(1-z)**(s-h)
               for h, v in prefix(R).items())
    return sp.expand(short+long)

def transfer(s):
    words = list(product(range(2), repeat=s))
    states = [(h,R) for h in range(s) for R in words if sum(R) <= h]
    ix = {q:i for i,q in enumerate(states)}
    B = sp.zeros(len(states))
    ends = []
    for R in words:
        if R[0] == 1:
            for x in range(2):
                Q = R[1:]+(x,)
                for h in range(sum(Q),s):
                    ends.append((R,ix[h,Q]))
    for i,(h,R) in enumerate(states):
        for x in range(2):
            Q = R[1:]+(x,)
            if R[0] == 1:
                for h2 in range(sum(Q),h+1):
                    B[i,ix[h2,Q]] += y
            elif h+1 < s:
                B[i,ix[h+1,Q]] += y
            else:
                for P,j in ends:
                    B[i,j] += high_polynomial(Q,P)
    assert len(states) == s*2**(s-1)
    return B.applyfunc(sp.expand)

def polynomial(s):
    if s == 0:
        return sp.Poly(1,z)
    B = transfer(s)
    P = DomainMatrix.from_Matrix(sp.eye(B.rows)-B).det().as_expr()
    P = sp.Poly(P,z)
    assert P.eval(0) == 1
    assert P.degree() <= (2*s+2)*s*2**(s-1)
    return P

def increment(Pprev,P,d):
    # Lagrange inversion: d[y^d] log(Pprev(z(y))/P(z(y))).
    # Compute first d coefficients of the logarithmic derivative exactly.
    def logder(Q):
        a = [int(Q.nth(i)) for i in range(d+1)]
        b = []
        for i in range(d):
            b.append((i+1)*a[i+1]-sum(a[j]*b[i-j] for j in range(1,i+1)))
        return b
    a,b = logder(Pprev),logder(P)
    return sum((a[j]-b[j])*comb(2*d-2-j,d-1-j) for j in range(d))

def comps(n,k):
    if k==1:
        yield (n,); return
    for a in range(n+1):
        for t in comps(n-a,k-1):
            yield (a,)+t

def direct(d,smax):
    # Independent ordered weak-composition census, no transfer or Catalan GF.
    # First accumulate per source count; only then multiply by d/l.
    from fractions import Fraction
    cumulative = [Fraction(0)]*(smax+1)
    for l in range(1,d):
        r=d-l
        cs=list(comps(r,l)); local=[0]*(smax+1)
        for g in cs:
            w=[];pos=[]
            for a in g:
                pos.append(len(w));w.extend([1]+[0]*a)
            c=[[sum(w[(p+j)%d]==0 for j in range(1,s+1)) for p in pos]
               for s in range(smax+1)]
            for t in cs:
                u=[0]
                for i in range(l-1):
                    u.append(u[-1]+g[i]-t[i])
                a=min(u);u=[v-a for v in u]
                for s in range(1,smax+1):
                    local[s]+=min(u[i]+c[s][i] for i in range(l))
        for s in range(1,smax+1):
            cumulative[s]+=Fraction(d*local[s],l)
    assert all(v.denominator==1 for v in cumulative)
    return [int(cumulative[s]-cumulative[s-1]) for s in range(1,smax+1)]

def main():
    parser=argparse.ArgumentParser()
    parser.add_argument('--phase',type=int,default=5)
    parser.add_argument('--degree',type=int,default=11)
    args=parser.parse_args()
    ps=[polynomial(s) for s in range(args.phase+1)]
    if args.phase>=1: assert ps[1].as_expr()==1-z*z
    if args.phase>=2: assert sp.expand(ps[2].as_expr()-(1-(1+y)**2*z*z))==0
    if args.phase>=3:
        q=1+2*z+2*z**2+2*z**3-2*z**4-2*z**5+z**6+2*z**7-5*z**8+4*z**9-z**10
        assert sp.expand(ps[3].as_expr()-(1-z)**3*(1+z)*q)==0
    for s,P in enumerate(ps[1:],1):
        prev=ps[s-1]
        v=sp.Rational(1,2)
        K=sp.factor((prev.diff().eval(v)/prev.eval(v)-P.diff().eval(v)/P.eval(v))/4)
        assert K>=sp.Rational(1,4**s)
        print('phase',s,'degree',P.degree(),'polynomial',sp.factor(P.as_expr()),'asymptotic constant',K,flush=True)
    for d in range(2,args.degree+1):
        a=direct(d,args.phase)
        b=[increment(ps[s-1],ps[s],d) for s in range(1,args.phase+1)]
        assert a==b,(d,a,b)
        print('exact',d,b,flush=True)
    print('all checks passed',flush=True)

if __name__=='__main__':
    main()
