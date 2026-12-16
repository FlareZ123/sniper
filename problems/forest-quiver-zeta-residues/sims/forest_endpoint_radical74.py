"""Exact radical-root exclusions for residual consecutive-gap profiles.
Requires SymPy. All calculations are over QQ or an Eisenstein number field.
"""
from math import gcd
from sympy import QQ, Rational, Integer, __version__ as sympy_version
from sympy.polys.fields import field
from functools import reduce
from operator import mul
import time

def prod(xs,one):return reduce(mul,xs,one)

def paired(F,y,z,q,S,B1,B,r,left_long):
    """The symmetric transfer H/(1-q^2), divided by x^S.
    y=x^g, z=x^b, q=x^M, and S,B1,B are their masses in units g.
    This is the original transfer, independent of the truncated formula.
    """
    one=F.one; q=F(q); ys=y**S; Bk=[y**B1,y**B]
    L,R=(r,2) if left_long else (2,r)
    a=[ys/z*y**i for i in range(L)]; b=[z*y**j for j in range(R)]
    def weights(n):
        return [one/prod((one-y**(j-i) for j in range(n) if j!=i),one) for i in range(n)]
    W=weights(L); V=weights(R)
    FL=[one/((one-q*t)*(one-q*t/ys)) for t in a]
    FR=[one/((one-q*t)*prod((one-q*t/k for k in Bk),one)) for t in b]
    L0=-ys/((one-ys)*prod((one-q*t for t in a),one))
    R0=(ys*y**r)/(prod((one-k for k in Bk),one)*prod((one-q*t for t in b),one))
    JL=sum((W[i]*FL[i]/(one-q/a[i]) for i in range(L)),F.zero)
    JR=sum((V[j]*FR[j]/(one-q/b[j]) for j in range(R)),F.zero)
    K=sum((W[i]*V[j]*a[i]*b[j]*FL[i]*FR[j]/(one-a[i]*b[j]) for i in range(L) for j in range(R)),F.zero)
    return (L0*R0/(one-q*q)-R0*JL-L0*JR-K)/ys

def no_binomial_QQ(P,lo_num,lo_den,hi_num,hi_den):
    """No root 2^(k/m) with reduced k/m in given open interval.
    The minimal polynomial is Z^m-2^k, by the valuation argument.
    """
    assert P and P.ring.domain==QQ
    D=P.degree(); candidates=0; tested=0
    terms={e[0]:c for e,c in P.items()}
    for m in range(1,D+1):
        ks=range(lo_num*m//lo_den+1,(hi_num*m-1)//hi_den+1)
        for k in ks:
            if gcd(k,m)!=1:continue
            candidates+=1
            # A residue with exactly one nonzero term is an immediate witness.
            buckets={}
            for i,c in terms.items():buckets.setdefault(i%m,[]).append((i//m,c))
            if any(len(v)==1 for v in buckets.values()):continue
            tested+=1
            # All coefficients rational; the remainder is exactly this sum.
            if all(sum(c*(2**(k*j)) for j,c in v)==0 for v in buckets.values()):
                raise AssertionError(('possible radical root',k,m))
    return D,candidates,tested,len(terms)

def no_binomial_K(P,K,y,lo,hi):
    """No z=y^(s/t) for reduced s/t in (lo,hi), K=Q(y), y^d=2.
    [K(z):K]=t, so z^t-y^s is its minimal polynomial over K.
    """
    assert P and P.ring.domain==K
    D=P.degree(); terms={e[0]:c for e,c in P.items()}; candidates=0; tested=0
    # Cache y-powers; all field operations exact.
    powcache={0:K.one,1:y}
    def power(n):
        if n not in powcache:powcache[n]=y**n
        return powcache[n]
    for t in range(1,D+1):
        ss=[s for s in range(lo*t+1,hi*t) if gcd(s,t)==1]
        if not ss:continue
        candidates+=len(ss)
        buckets={}
        for i,c in terms.items():buckets.setdefault(i%t,[]).append((i//t,c))
        if any(len(v)==1 for v in buckets.values()):continue
        for s in ss:
            tested+=1
            # Divide by z^t-y^s.  If any residue coefficient is nonzero,
            # the irreducible minimal polynomial cannot divide P.
            if all(not sum((c*power(s*j) for j,c in v),K.zero) for v in buckets.values()):
                raise AssertionError(('possible radical root',s,t))
    return D,candidates,tested,len(terms)

def cleared_K(K,y,q,Sg,B1g,Bg,r,left_long):
    """Clear the symmetric transfer with a common product of monic linear
    factors, without computing expensive polynomial gcds in the number field.
    """
    from sympy.polys.rings import ring
    from collections import Counter
    R,z=ring('z',K); one=K.one; q=K(q)
    ys=y**Sg; Bk=[y**B1g,y**Bg]
    L,N=(r,2) if left_long else (2,r)
    a=[ys*y**i for i in range(L)]; b=[y**j for j in range(N)]
    def weights(n):
        return [one/prod((one-y**(j-i) for j in range(n) if j!=i),one) for i in range(n)]
    W=weights(L); V=weights(N)
    # Term represents c*z^e / prod(z-root). Multiplication is concatenation.
    def term(c,e=0,roots=()):return c,e,tuple(roots)
    def times(t,u):return t[0]*u[0],t[1]+u[1],t[2]+u[2]
    def inv_lin(c):return term(-one/c,0,(one/c,)) # (1-c*z)^-1
    def inv_inv(c):return term(one,1,(c,)) # (1-c/z)^-1
    def tprod(ts):return reduce(times,ts,term(one))
    FL=[times(inv_inv(q*t),inv_inv(q*t/ys)) for t in a]
    FR=[tprod([inv_lin(q*t)]+[inv_lin(q*t/k) for k in Bk]) for t in b]
    L0=tprod([term(-ys/(one-ys))]+[inv_inv(q*t) for t in a])
    R0=tprod([term(ys*y**r/prod((one-k for k in Bk),one))]+[inv_lin(q*t) for t in b])
    JL=[tprod([term(W[i]),FL[i],inv_lin(q/a[i])]) for i in range(L)]
    JR=[tprod([term(V[j]),FR[j],inv_inv(q/b[j])]) for j in range(N)]
    KK=[tprod([term(W[i]*V[j]*a[i]*b[j]/(one-a[i]*b[j])),FL[i],FR[j]]) for i in range(L) for j in range(N)]
    # Numerator before division by ys, which is a nonzero constant.
    terms=[tprod([L0,R0,term(one/(one-q*q))])]
    terms += [tprod([R0,t,term(-one)]) for t in JL]
    terms += [tprod([L0,t,term(-one)]) for t in JR]
    terms += [times(t,term(-one)) for t in KK]
    all_roots=Counter()
    for c,e,roots in terms:all_roots |= Counter(roots)
    P=R.zero
    for c,e,roots in terms:
        part=R(c)*z**e
        for root,n in (all_roots-Counter(roots)).items():part*= (z-R(root))**n
        P+=part
    return P,sum(all_roots.values())

def main():
    print('SymPy',sympy_version,flush=True)
    for r,K0 in [(5,20),(6,27)]:
        F,y=field('y',QQ);z=y**K0/F(2)
        start=time.time();N=paired(F,y,z,2,3*r-7,2*r-4,2*r-3,r,False)
        assert N
        lo_den=K0-1; hi_den=K0-(r-3)
        print('f=1 r=',r,'degree/candidates/actual-tests/terms',no_binomial_QQ(N.numer,1,lo_den,1,hi_den),'elapsed',round(time.time()-start,3),flush=True)
    for r,d in [(5,13),(6,18)]:
        K=QQ.algebraic_field(Integer(2)**Rational(1,d))
        y0=K.from_sympy(Integer(2)**Rational(1,d))
        for L in [True,False]:
            start=time.time();P,degden=cleared_K(K,y0,4,3*r-7,2*r-4,2*r-3,r,L)
            assert P
            lo,hi=(r-1,2*r-5) if L else (1,r-3)
            print('f=2 r=',r,'left_long=',L,'degree/candidates/actual-tests/terms',no_binomial_K(P,K,y0,lo,hi),'elapsed',round(time.time()-start,3),flush=True)

if __name__=='__main__':main()
