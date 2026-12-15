#!/usr/bin/env python3
"""Exact finite checks for finite-moment generating functions and pole algebra."""
from fractions import Fraction as Q
from collections import defaultdict
from finite_moments import paths, pair_graph, brute_second, brute_cross_second

def term(numerators, steps, factors, L):
    """Truncate rational series with two geometric denominators."""
    a,b=steps; u,v=factors
    out=[Q(0)]*(L+1)
    for k,c in numerators:
        for i in range((L-k)//a+1):
            for j in range((L-k-a*i)//b+1):
                out[k+a*i+b*j]+=c*u**i*v**j
    return out

def polynomial_identity():
    # Universal cross-numerator identity (11) after clearing s*t.
    # Variables t,s,delta,C=Q*d0,B.  This is polynomial coefficient
    # comparison over Z, not merely a list of numerical substitutions.
    class P:
        def __init__(self,x=0):
            if isinstance(x,dict): self.d={k:v for k,v in x.items() if v}
            else: self.d={(0,)*5:x} if x else {}
        def __add__(self,y):
            if not isinstance(y,P): y=P(y)
            out=defaultdict(int,self.d)
            for k,v in y.d.items(): out[k]+=v
            return P(dict(out))
        __radd__=__add__
        def __neg__(self): return P({k:-v for k,v in self.d.items()})
        def __sub__(self,y): return self+-P(y) if not isinstance(y,P) else self+-y
        def __rsub__(self,y): return -self+y
        def __mul__(self,y):
            if not isinstance(y,P): y=P(y)
            out=defaultdict(int)
            for a,x in self.d.items():
                for b,yc in y.d.items():
                    out[tuple(i+j for i,j in zip(a,b))]+=x*yc
            return P(dict(out))
        __rmul__=__mul__
    t,s,delta,C,B=[P({tuple(int(i==j) for i in range(5)):1}) for j in range(5)]
    A=1+C; h=1-t; D=t-s
    lhs=(A*s+B*t+delta*D)*(h+delta*D)+(A+B)*(-h*s-delta*D)
    rhs=D*(B*h*(1-delta)-delta*((1-delta)*D+C*(1-s)))
    assert not (lhs-rhs).d

def self_coeff(p,L,a):
    q=1-p; t=1-p*p
    summed=[Q(0)]*(L+1)
    first=None
    for k in range(1,L+1):
        U,V=a[2*k+2],a[2*k]
        values=term([(k,q*a[k-1]),(2*k,V),(2*k+1,q*q*a[k]*a[k-1]),
                     (3*k+1,q*a[k]*V)],(2*k+2,2*k),(U,V),L)
        if k==1: first=values
        summed=[x+y for x,y in zip(summed,values)]
    mean=[Q(0)]+[q*t**(N//2) if N%2==0 else t**((N+1)//2)
                  for N in range(L)]
    return [2*x-y for x,y in zip(summed,mean)],mean,first

def cross_coeff(p,L,a):
    t=1-p*p
    summed=[Q(0)]*(L+1)
    first=None
    for k in range(1,L+1):
        U,V=a[2*k+2],a[2*k]
        values=term([(k,V)],(k+1,k),(U,V),L)
        if k==1: first=values
        summed=[x+y for x,y in zip(summed,values)]
    mean=[Q(0)]+[t**(N+1) for N in range(L)]
    return [2*x-y for x,y in zip(summed,mean)],mean,first

def tail_decomp_check(p,L,a,mean,first,cross):
    q=1-p; t=a[2]; A=a[4]; D=1-A/t**2
    B=2/D-1 if cross else 2*(1+q/t)/D-1
    # (12) or (13), multiplied by the mean numerator without z.
    if cross:
        num={0:-2*A/(t*D),1:-2*A/D}; step=2
    else:
        c=-2*(q*D+A*(1+q/t)/t)/(t*D)
        d=-2*A*(1+q/t)/(t*D)
        num={0:q*c,1:t*c,2:q*d,3:t*d}; step=4
    for j in range(L):
        pred=sum(v*A**((j-i)//step) for i,v in num.items()
                 if j>=i and (j-i)%step==0)
        observed=2*first[j+1]-(1+B)*mean[j+1]
        assert pred==observed,(p,j,cross,pred,observed)
    return L

def main():
    polynomial_identity()
    graphs=coefficients=brute=logconcavity=tail=uniform=0
    for p in (Q(1,11),Q(1,5),Q(1,3),Q(1,2),Q(4,5),Q(19,20)):
        q=1-p;t=1-p*p;L=50
        a=paths(p,2*L+4)
        assert a[4]==t*t-p*p*q*q
        for k in range(1,L):
            assert a[2*k]**2>a[2*k-2]*a[2*k+2]
            assert q*q*a[k-1]**2<a[2*k]
            logconcavity+=2
        selfc,ms,fs=self_coeff(p,L,a)
        crossc,mc,fc=cross_coeff(p,L,a)
        tail+=tail_decomp_check(p,L,a,ms,fs,False)
        tail+=tail_decomp_check(p,L,a,mc,fc,True)
        cumulative_s=cumulative_c=Q(0)
        for N in range(L):
            expected_s=ms[N+1]
            expected_c=mc[N+1]
            for h in range(N):
                k,x=divmod(N+1,N-h); y=N-h-x
                s=a[2*k+2]**(x//2)*(q*a[k])**(x%2)*a[2*k]**(y//2)*(q*a[k-1])**(y%2)
                c=a[2*k+2]**x*a[2*k]**y
                assert s==pair_graph(p,h,N)
                graphs+=1
                if k>=2 and p<=Q(1,2):
                    # Loose explicit absolute bound used in Section 6:
                    # u+|v| <= 6, at most two odd components.
                    assert s**4 <= 36**4*a[4]**(N+1)
                    assert c**2 <= a[4]**(N+1)
                    uniform+=2
                expected_s+=2*s;expected_c+=2*c
            assert expected_s==selfc[N+1]
            assert expected_c==crossc[N+1]
            coefficients+=2
            cumulative_s+=selfc[N+1];cumulative_c+=crossc[N+1]
            if N<=10:
                assert cumulative_s==brute_second(p,N)
                brute+=1
            if N<=6:
                assert cumulative_c==brute_cross_second(p,N)
                brute+=1
    print(f"PASS: universal integer-polynomial identity; {logconcavity} strict even-path and central-vacancy inequalities; "
          f"{graphs} pair graphs; {coefficients} generating coefficients; {brute} subset enumerations; "
          f"{tail} exact leading-pole decompositions; {uniform} uniform component bounds")

if __name__=="__main__":
    main()
