#!/usr/bin/env python3
"""Independent exact checks of Charlier cut-and-join and content correction.

Uses the literal Murnaghan--Nakayama evaluator from the earlier stable checker.
No finite check is a premise of the analytic comparison theorem.
"""
from collections import Counter
from functools import lru_cache
from fractions import Fraction
from math import comb, factorial, prod
import sys
from check_ding_stable_agent38 import partitions, chi, lower_tails

@lru_cache(None)
def cycle_type(perm):
    seen=set(); lengths=[]
    for i in range(len(perm)):
        if i not in seen:
            j=i; k=0
            while j not in seen:
                seen.add(j); j=perm[j]; k+=1
            lengths.append(k)
    return tuple(sorted(lengths, reverse=True))

@lru_cache(None)
def literal_transitions(rho):
    p=[]; start=0
    for k in rho:
        p.extend(list(range(start+1,start+k))+[start]); start+=k
    counts=Counter()
    for a in range(len(p)):
        for b in range(a+1,len(p)):
            p[a],p[b]=p[b],p[a]
            counts[cycle_type(tuple(p))]+=1
            p[a],p[b]=p[b],p[a]
    return counts

def formula_transitions(rho):
    out=Counter(); x=Counter(rho)
    for a in x:
        for b in x:
            if a>b: continue
            k=x[a]*x[b] if a!=b else comb(x[a],2)
            if not k: continue
            y=list(rho); y.remove(a); y.remove(b); y.append(a+b)
            out[tuple(sorted(y,reverse=True))]+=a*b*k
    for k,num in x.items():
        for a in range(1,k//2+1):
            b=k-a
            y=list(rho); y.remove(k); y.extend([a,b])
            out[tuple(sorted(y,reverse=True))]+=num*(k if a!=b else k//2)
    return out

def content(lam):
    return sum(c-r for r,k in enumerate(lam) for c in range(k))

@lru_cache(None)
def monic(a,z,lam):
    return sum(Fraction((-1)**(a-b)*comb(a,b))*lam**(a-b)*prod(range(z-b+1,z+1))
               for b in range(min(a,z)+1))

def charlier_p(rho,z):
    """Image of the ordinary (not normalized) power-sum monomial p_rho."""
    return prod(i**a*monic(a,z.get(i,0),Fraction(1,i)) for i,a in Counter(rho).items())

def zrho(rho):
    return prod(i**a*factorial(a) for i,a in Counter(rho).items())

def stable(nu,z):
    @lru_cache(None)
    def K(mu):
        I=sum(chi(mu,rho)*prod(comb(z.get(i,0),a) for i,a in Counter(rho).items())
              for rho in partitions(sum(mu))
              if all(z.get(i,0)>=a for i,a in Counter(rho).items()))
        return I-sum(K(tail) for tail in lower_tails(mu))
    return K(nu)

def raise_op(i,f):
    def g(z):
        zm=z.copy(); zm[i]=max(0,z.get(i,0)-1)
        return z.get(i,0)*f(zm)-Fraction(1,i)*f(z)
    return g

def lower_op(i,f):
    def g(z):
        zp=z.copy(); zp[i]=z.get(i,0)+1
        return f(zp)-f(z)
    return g

def check(nmax=14):
    counts=eigens=balances=ratios=bases=operators=0
    for j in range(1,nmax+1):
        ps=partitions(j)
        for rho in ps:
            T=literal_transitions(rho)
            assert T==formula_transitions(rho),(rho,T,formula_transitions(rho))
            counts+=1
            for sig,v in T.items():
                assert Fraction(v,zrho(rho))==Fraction(literal_transitions(sig)[rho],zrho(sig)),(rho,sig)
                balances+=1
            for nu in ps:
                assert sum(v*chi(nu,sig) for sig,v in T.items())==content(nu)*chi(nu,rho),(nu,rho)
                eigens+=1
        for lam in ps:
            nu=lam[1:]; d=sum(nu)
            assert 2*content(lam)==j*(j-1)-2*j*d+d*(d-1)+2*content(nu)
            ratios+=1
        if j<=9:
            # Non-permutation count vectors deliberately exercise the stable
            # polynomial identities outside the finite-group admissible range.
            for z in [{i:(i*7+j)%5 for i in range(1,j+1)},
                      {i:(i*i+2*j)%7 for i in range(1,j+1)}]:
                for nu in ps:
                    assert stable(nu,z)==sum(Fraction(chi(nu,rho),zrho(rho))*charlier_p(rho,z) for rho in ps),(nu,z)
                    bases+=1
                for rho in ps:
                    f=lambda z: charlier_p(rho,z)
                    cf=Fraction(0)
                    for a in range(1,j):
                        for b in range(1,j-a+1):
                            cf+=Fraction(a*b,2)*raise_op(a,raise_op(b,lower_op(a+b,f)))(z)
                            cf+=Fraction(a+b,2)*raise_op(a+b,lower_op(a,lower_op(b,f)))(z)
                    target=sum(v*charlier_p(sig,z) for sig,v in literal_transitions(rho).items())
                    assert cf==target,(rho,z,cf,target)
                    operators+=1
    print(f'PASS {counts} literal transition rows; {eigens} exact character eigenrelations; '
          f'{balances} detailed-balance pairs; {ratios} content identities; '
          f'{bases} Charlier/stable basis identities; {operators} direct difference-operator identities')

if __name__=='__main__':
    check(int(sys.argv[1]) if len(sys.argv)>1 else 14)
