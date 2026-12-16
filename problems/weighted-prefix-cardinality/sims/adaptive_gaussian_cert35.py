#!/usr/bin/env python3
"""Exact rational certificate for a quantized Gaussian stopping policy.

No numerical integration, floating point, or solver assumptions. See Agent35's
adaptive Gaussian stopping note for the coupling proof. Absence of a certificate
is not an exclusion of the policy or of the adaptive criterion.
"""
from fractions import Fraction as F
from math import lcm
from dataclasses import dataclass
import argparse, json, sys
if hasattr(sys,"set_int_max_str_digits"): sys.set_int_max_str_digits(0)


def floor(x): return x.numerator // x.denominator

def ceil(x): return -floor(-x)


def antiderivative(x, m):
    """Integral of degree-2m Taylor polynomial of exp(-x^2/2), and next term."""
    term = x
    total = term
    for k in range(1, m + 2):
        term *= -x*x * F(2*k-1, 2*k*(2*k+1))
        if k <= m: total += term
    return total, term


def gaussian_lattice(h, J, bits=48, m=201):
    assert h>0 and J>=1 and bits>=1 and m>=1 and m%2==1
    S=1<<bits
    # Odd and even Taylor polynomials bound exp(-u), for all u>=0.
    low=[0]*(J+1); high=low.copy()
    prev=F(0); prev_extra=F(0)
    for j in range(J+1):
        x=h*F(2*j+1,2)
        z,extra=antiderivative(x,m)
        if j==0:
            l=2*z; u=2*(z+extra)
        else:
            l=z-prev; u=l+extra-prev_extra
        low[j]=max(0,floor(S*l)); high[j]=ceil(S*u)
        assert high[j]>=low[j]
        prev,prev_extra=z,extra
    q=low[:0:-1]+low
    Q=sum(q)
    assert Q>0
    U=high[0]+2*sum(high[1:])
    # Chernoff bound P(|Z|>=L)<=2 exp(-L^2/2).
    v=(h*F(2*J+1,2))**2/2
    term=F(1); E=term
    for k in range(1,m+1):
        term*=v/k; E+=term
    eta=min(F(1), F(U-Q,Q)+2/E)
    return Poly(-J,q),Q,eta


@dataclass
class Poly:
    lo: int
    a: list
    def __post_init__(self):
        i=0;j=len(self.a)
        while i<j and self.a[i]==0:i+=1
        while j>i and self.a[j-1]==0:j-=1
        self.lo+=i;self.a=self.a[i:j]
        if not self.a:self.lo=0
    def mass(self):return sum(self.a)
    def hi(self):return self.lo+len(self.a)-1
    def __add__(self,other):
        if not self.a:return other
        if not other.a:return self
        lo=min(self.lo,other.lo);hi=max(self.hi(),other.hi())
        v=[0]*(hi-lo+1)
        for p in (self,other):
            for i,c in enumerate(p.a):v[p.lo-lo+i]+=c
        return Poly(lo,v)
    def scale(self,k):return Poly(self.lo,[k*c for c in self.a])
    def mul(self,other):
        if not self.a or not other.a:return Poly(0,[])
        if len(self.a)==1:return Poly(self.lo+other.lo,[self.a[0]*x for x in other.a])
        if len(other.a)==1:return other.mul(self)
        # Nonnegative polynomial multiplication by carry-free integer packing.
        b=max(1,(self.mass()*other.mass()).bit_length()+7)//8
        b=max(1,b)
        z=int.from_bytes(b''.join(c.to_bytes(b,'little') for c in self.a),'little')
        w=int.from_bytes(b''.join(c.to_bytes(b,'little') for c in other.a),'little')
        n=len(self.a)+len(other.a)-1
        raw=(z*w).to_bytes(b*n,'little')
        return Poly(self.lo+other.lo,[int.from_bytes(raw[i:i+b],'little') for i in range(0,len(raw),b)])
    def trim_bottom(self,m):
        assert 0<=m<=self.mass()
        v=self.a.copy()
        for i,c in enumerate(v):
            d=min(c,m);v[i]-=d;m-=d
            if m==0:break
        assert m==0
        return Poly(self.lo,v)
    def tails(self):
        s=[0]*(len(self.a)+1)
        for i in range(len(self.a)-1,-1,-1):s[i]=s[i+1]+self.a[i]
        return s

ZERO=Poly(0,[]); ONE=Poly(0,[1])


def policy_measures(q,h,rows):
    """rows[d-1]=(cuts, decisions); intervals (-inf,c1],(c1,c2],... .
    Decisions are labels or 'continue'. Actual rule uses sum of individually
    rounded Gaussian increments, with overflow assigned increment zero.
    """
    H=ONE; T={}
    for d,(cuts,labels) in enumerate(rows,1):
        cuts=list(map(F,cuts));assert cuts==sorted(set(cuts)) and len(labels)==len(cuts)+1
        if d==len(rows):assert 'continue' not in labels
        V=H.mul(q);out={k:[0]*len(V.a) for k in set(labels)}
        for j,c in enumerate(V.a):
            x=(V.lo+j)*h; k=0
            while k<len(cuts) and x>cuts[k]:k+=1
            out[labels[k]][j]=c
        H=Poly(V.lo,out.pop('continue',[0]*len(V.a)))
        for k,v in out.items():T.setdefault(k,{})[d]=Poly(V.lo,v)
    assert not H.a
    return T


def graded_mul(A,B,r):
    out={}
    for i,a in A.items():
        if not a.a:continue
        for j,b in B.items():
            if i+j<=r and b.a:out[i+j]=out.get(i+j,ZERO)+a.mul(b)
    return out


def sp_ud(words):
    words=set(words)
    if '' in words:return False
    R={v[len(u):] for u in words for v in words if u!=v and v.startswith(u)}
    seen=set()
    while R:
        if '' in R:return False
        seen|=R
        R={v[len(u):] for s in R for w in words for u,v in ((s,w),(w,s)) if v.startswith(u)}-seen
    return True


def demands(T,words,r,token_den=1):
    # Cache commutative type prefixes; denominator at time d for a
    # word of macro length j is token_den**j * Q**d.
    P={};cache={'':{0:ONE}}; L=max(map(len,words),default=0)
    for w in words:
        s=''.join(sorted(w))
        if s not in cache:
            for i in range(1,len(s)+1):
                k=s[:i]
                if k not in cache:cache[k]=graded_mul(cache[k[:-1]],T.get(k[-1],{}),r)
        for d,p in cache[s].items():P[d]=P.get(d,ZERO)+p.scale(token_den**(L-len(w)))
    return P


def tail_at(poly,tails,k):
    return tails[min(len(poly.a),max(0,k-poly.lo))]


def largest_robust_gap(P,V,r):
    # For threshold z = h*k/2 or h*(k+1/2)/2, the demand lower tail
    # uses index ceil(z/h+r/2), envelope upper tail ceil(z/h-r/2).
    pt=P.tails();vt=V.tails()
    best=0;z4=4*max(P.hi()+r,V.hi()+r)+8
    # It suffices to check points immediately after envelope jump locations
    # and at jump locations of either shifted tail. Integer quarters suffice.
    lo=min(P.lo-r,V.lo-r)-2;hi=max(P.hi()+r,V.hi()+r)+2
    for k in range(4*lo,4*hi+1):
        a=(k+2*r+3)//4;b=(k-2*r+3)//4
        d=tail_at(P,pt,a)-tail_at(V,vt,b)
        if d>best:best=d;z4=k
    return best,z4


def certify(words,rows,h,J,r,*,bits=48,m=201,alpha=None):
    assert len(set(words))==len(words) and sp_ud(words),'not UD'
    q,Q,eta=gaussian_lattice(h,J,bits,m)
    T=policy_measures(q,h,rows)
    alpha={k:F(v) for k,v in (alpha or {}).items()};gamma=1-sum(alpha.values())
    assert all(v>=0 for v in alpha.values()) and gamma>0
    S=lcm(*(x.denominator for x in [gamma,*alpha.values()]))
    for k in T:
        T[k]={d:p.scale(int(S*gamma)) for d,p in T[k].items()}
    for k,v in alpha.items():
        T.setdefault(k,{})[0]=ONE.scale(int(S*v))
    P=demands(T,words,r,S);L=max(map(len,words));mult=L if gamma<1 else 1
    den=S**L; R=ONE.scale(den-P.get(0,ZERO).mass()); assert R.mass()>=0
    best=None
    for d in range(1,r+1):
        den*=Q;V=R.mul(q);pd=P.get(d,ZERO)
        err=(mult*d*(d+1)//2+1)*eta
        gap,z4=largest_robust_gap(pd,V,d)
        certified=F(gap,den)-err
        if best is None or certified>best[0]:best=(certified,d,F(z4,4)*h)
        if certified>0:
            return {'strict_gap':True,'time':d,'threshold':str(F(z4,4)*h),'gap_lower_bound':str(certified),'eta':str(eta)}
        R=V.trim_bottom(pd.mass())
    return {'strict_gap':False,'best_time':best[1],'best_threshold':str(best[2]),'best_certified_lower_bound_float':float(best[0]),'eta_float':float(eta)}


def main():
    p=argparse.ArgumentParser();p.add_argument('input');p.add_argument('--h',default='1/10');p.add_argument('--J',type=int,default=80);p.add_argument('--r',type=int,required=True);p.add_argument('--bits',type=int,default=48);p.add_argument('--m',type=int,default=201)
    a=p.parse_args();cfg=json.load(open(a.input));print(json.dumps(certify(cfg['words'],cfg['rows'],F(a.h),a.J,a.r,bits=a.bits,m=a.m,alpha=cfg.get('alpha')),indent=2))
if __name__=='__main__':main()
