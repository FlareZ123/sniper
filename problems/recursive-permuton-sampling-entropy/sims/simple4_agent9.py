#!/usr/bin/env python3
"""Exact interval certificate: 2413 recursive permuton has unequal phase limits.
Dependencies: finite_pattern_agent9.py, simple7_agent9.py, transpose20_agent9.py,
transpose49_agent9.py. Only Python standard library. See simple4-agent9.md.
"""
from collections import Counter
from functools import lru_cache
from fractions import Fraction as Q
from math import factorial, comb, lcm
from finite_pattern_agent9 import laws
from simple7_agent9 import log_int
from transpose20_agent9 import S,I,iv,em,B,pois,show

SIGMA=(1,3,0,2)
M=10
N=80

@lru_cache(None)
def lg(x):
    x=Q(x); assert x>0
    return log_int(x.numerator)-log_int(x.denominator)

def entropy_bit(p):
    assert 0<=p<=1
    return -p*lg(p)-(1-p)*lg(1-p) if 0<p<1 else iv(0)

def weighted_logs(hist):
    lo=hi=0
    for w,c in hist.items():
        if w==0:continue
        x=log_int(w);lo+=w*c*x.lo;hi+=w*c*x.hi
    return lo,hi

def mul_scaled_pair(pair,k,den):
    lo,hi=pair
    assert k>=0 and den>0
    return I(lo*k//den,-((-hi*k)//den))

def split_stats(D,W,n):
    """Return entropy J for each sign, and Q for each sign and endpoint."""
    den=lcm(*(D[k]*D[n-k] for k in range(1,n)))
    mult=[0]+[den//(D[k]*D[n-k]) for k in range(1,n)]
    # Histograms of exact weights: all conditional split masses and their sums.
    zs=[Counter(),Counter()];ss=[Counter(),Counter()];q=[[0,0],[0,0]]
    for p,w in W[n].items():
        cuts=[[],[]];mx=-1;mn=n
        for k in range(1,n):
            v=p[k-1];mx=max(mx,v);mn=min(mn,v)
            if mx==k-1:cuts[0].append(k)
            if mn==n-k:cuts[1].append(k)
        assert not(cuts[0] and cuts[1])
        for s in range(2):
            z=[]
            for k in cuts[s]:
                if s==0:a=p[:k];b=tuple(v-k for v in p[k:])
                else:a=tuple(v-(n-k) for v in p[:k]);b=p[k:]
                z.append(mult[k]*W[k][a]*W[n-k][b])
            zs[s].update(z)
            if z:ss[s][sum(z)]+=1
            # Find first/last component under sign s. For sign + these
            # have contiguous increasing value ranges; sign - descending.
            k=cuts[s][0] if cuts[s] else n
            l=cuts[s][-1] if cuts[s] else 0
            for e,block in enumerate((p[:k],p[l:])):
                m=len(block);mi=min(block);ma=max(block)
                assert ma-mi+1==m
                # Opposite-sign decomposability of this component.
                curmin=ma+1;curmax=mi-1
                for j,v in enumerate(block[:-1],1):
                    curmin=min(curmin,v);curmax=max(curmax,v)
                    if (s==0 and curmin==ma-j+1) or (s==1 and curmax==mi+j-1):
                        q[s][e]+=w;break
    Js=[]
    for s in range(2):
        norm=(2**n-2)*den
        assert factorial(n)*sum(w*c for w,c in ss[s].items())==norm
        assert factorial(n)*sum(w*c for w,c in zs[s].items())==norm
        a,b=weighted_logs(ss[s]);c,d=weighted_logs(zs[s])
        Js.append(mul_scaled_pair((a-d,b-c),factorial(n),norm))
    Qs=[Q(x*factorial(n),D[n]) for row in q for x in row]
    return Js,Qs

def stats():
    D,W=laws(SIGMA,M,True);H=[iv(0),iv(0)];J=[iv(0),iv(0)];Qup=[Q(0),Q(0)]
    for n in range(2,M+1):
        E=mul_scaled_pair(weighted_logs(Counter(W[n].values())),factorial(n),D[n])
        H.append(log_int(D[n])-log_int(factorial(n))-E)
        js,qs=split_stats(D,W,n)
        # Bounds cover both signs; no sign-symmetry assumption needed.
        J.append(I(max(0,min(x.lo for x in js)),max(x.hi for x in js)))
        Qup.append(max(qs))
        show('H_'+str(n),H[-1]);show('J_'+str(n),J[-1]);show('Q_'+str(n),iv(Qup[-1]))
    return H,J,Qup

def occurrence(n,k):
    return Q(comb(4,k)*sum((-1)**i*comb(k,i)*(k-i)**n for i in range(k+1)),4**n)

def ambiguity(n,J,Qu):
    """Bound H(root counts | n-pattern), for n>M."""
    p1,p2,p3=(occurrence(n,k) for k in (1,2,3))
    def j(r):return J[r] if r<=M else I(0,lg(r-1).hi)
    def q(r):return Qu[r] if r<=M else Q(1)
    e=p1*lg(4)+p2*(lg(3)+j(n))
    extra=iv(0);den=3**n-3*2**n+3
    for r in range(2,n):
        w=p3*Q(comb(n,r)*(2**r-2),den)
        e+=w*j(r);extra+=w*q(n-r)*lg(2)
    extra+=entropy_bit(p1)+(p2+p3)*entropy_bit(p2/(p2+p3))
    return I(max(0,e.lo),e.hi+extra.hi)

def extend(H,J,Qu):
    for n in range(M+1,N+1):
        p=[Q(comb(n,k)*3**(n-k),4**n) for k in range(n+1)]
        C=n*lg(4)-lg(factorial(n))+4*sum((p[k]*lg(factorial(k)) for k in range(n+1)),iv(0))
        a=(C+4*sum((p[k]*H[k] for k in range(n)),iv(0))-ambiguity(n,J,Qu))/(1-4*p[n])
        H.append(I(max(0,a.lo),min(a.hi,lg(factorial(n)).hi)))
    return H

def b(t,H):
    v=sum((pois(t,n)*H[n] for n in range(N+1)),iv(0))/t
    # H_n <= log(n!) <= n(n-1)/2. Omitted terms after N:
    # t/2 * Pr(Pois(t)>=N-1) <= t/2 * p_(N-1)/(1-t/N).
    tail=t*pois(t,N-1)/(2*(1-t/N))
    return B(t)/t+I(v.lo,v.hi+tail.hi)

def main():
    H,J,Qu=stats();H=extend(H,J,Qu)
    u=Q(15);t=Q(27);bu=b(u,H);bt=b(t,H)
    tail=24*em(t);lo=bt-tail
    for name,x in [('b(15)',bu),('b(27)',bt),('reconstruction tail',tail),('lower A(27)',lo)]:show(name,x)
    assert bu.hi*1000<1315*S
    assert lo.lo*1000>1318*S
    print('PASS: A(15) < 1.315 < 1.318 < A(27), arity 4.')
if __name__=='__main__':main()
