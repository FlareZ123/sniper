#!/usr/bin/env python3
"""Three remaining central geometries of three-cell disjoint-arm skew cores.
Exact rational conditioning formulas, original-normalization integer radix
constructors, full endpoint obstructions, and symbolic tail inequalities.
Reuse the mixed-offset horizontal cubic constructor, but no prior finite scan.
"""
from fractions import Fraction as F
from collections import Counter
from math import comb
from pathlib import Path
import runpy,argparse

old=runpy.run_path(str(Path(__file__).with_name("mixed-offset-three34.py")))
conv,word,synthetic,radix,complete,verify,quotient,carry,verify_full,endpoint,Poly=(
    old[x] for x in ("conv","word","synthetic","radix","complete","verify",
                    "quotient","carry","verify_full","endpoint","Poly"))

def coeffs(r,s,kind):
    # Numeric inputs are Fractions; the same expressions work over Rat below.
    n=r+s;p=r*s
    if kind=="L":
        c2=1/(n+2);c1=(r*r-2*s-1)/(n+1)/(n+2)
        c0=(n*n+n*p+p*p-p-r*(n+p)*(n+2))/n/(n+1)/(n+2)
        cm1=p*p*(r+1)**2/n/(n-1)/(n+1)/(n+2)
        return [2*r/(r+1)/(r+2)/(r+3)+2/(s+1)/(s+2)+(c0+cm1)/(r+1),
                F(1,6)+(r*r+2)/(r+1)/(r+2)/(r+3)+1/(s+2)+(c1+c0)/(r+1),
                F(1,2)-r/(r+2)/(r+3)-2/(s+1)/(s+2)+(c2+c1)/(r+1),
                F(1,3)-1/(r+1)/(r+3)-1/(s+2)+c2/(r+1)]
    def U(a):
        return [-2*a/(a+1)/(a+2)/(a+3),-(a*a+2)/(a+1)/(a+2)/(a+3),
                a/(a+2)/(a+3),1/(a+1)/(a+3)]
    def V(a):
        return [-2*a/(a+1)/(a+2)/(a+3),-(a*a-a+10)/2/(a+1)/(a+2)/(a+3),
                -(a-3)/(a+1)/(a+2)/(a+3),(a+4)/2/(a+2)/(a+3)]
    M=[(n**4+2*n**3-4*n*n*p+n*n-3*n*p*p-5*n*p-p**3-2*p*p-p)/n/(n+1)/(n+2)/(n+3),
       (-2*n**3-4*n*n+4*n*p-n+p*p+4*p+1)/(n+1)/(n+2)/(n+3),
       (n*n-p-3)/(n+2)/(n+3),1/(n+3)]
    a=1/(r+2)+1/(s+2);MV=[2*a-1,3-5*a,4*a-3,1-a]
    f=U if kind=="F" else V
    return [b-x-y+(m+(mv if kind=="V" else 0))/(r+1)/(s+1)
            for b,x,y,m,mv in zip([0,F(1,6),F(1,2),F(1,3)],f(r),f(s),M,MV)]

def parts(kind,r,s):
    n=r+s;C=(n+1)*(n+2)*(n+3)*comb(n,s)
    P=[C*x for x in coeffs(F(r),F(s),kind)]
    assert all(x.denominator==1 for x in P),(kind,r,s,P)
    H=[];ar=as_=1
    for k in range(min(r,s)):
        a=r*s*ar*as_
        H.append((n+3)*(r+1)*a*(1-k) if kind=="L" else (r+1)*(s+1)*a)
        if k+1<min(r,s):
            ar=ar*(r-1-k)//(k+1);as_=as_*(s-1-k)//(k+1)
    return C,list(map(int,P)),H

def transport(P,H,K):
    f=list(P); cert=[]
    for k,h in enumerate(H):
        if not h:continue
        if k==0:ws=list(radix(h,K,4))
        elif h<0:
            ws=[(q,tuple(k-x for x in xs)+(k+1,)) for q,xs in radix(-h,k,3)]
        else:
            ws=[(q,tuple(k-x for x in xs)) for q,xs in radix(h,k,4)]
        check=0
        for q,xs in ws:
            assert q>0 and len(xs)==4 and min(xs)>=0 and max(xs)<=K
            b,a=synthetic(word(xs),k);check+=q*a
            for j,x in enumerate(b):f[j]-=q*x
            cert.append((k,q,xs))
        assert check==h
    return f,cert

def attempt(P,H,K):
    f,c=transport(P,H,K); a=complete(f,K)
    if a is not None:
        verify(P,H,K,c,a);return "radix"
    for A in range(K,1,-1):
        a=carry(f,A)
        if a is not None:
            verify(P,H,K,c,a);return "residual carry"
    q=quotient(P,H)
    for A in range(K,1,-1):
        a=carry(q,A)
        if a is not None:
            verify_full(q,K,a);return "full carry"
    return None

def obstruction(r,s,P,H,K):
    f=conv(word(range(max(r,s))),quotient(P,H))
    return next(((j,x) for j,x in enumerate(endpoint(f,K)) if x<0),None)

def literal(kind,r,s,t):
    def F_r(a,x):return comb(x+a-1,a) if x>=1 else 0
    A=lambda z:F_r(r,t)-F_r(r,t-z)
    B=lambda z:F_r(s,t)-F_r(s,t-z)
    if kind=="L":
        return sum(A(z)*(B(y)-y*F_r(s-1,t-w))
                   for y in range(1,t+1) for z in range(y,t+1) for w in range(y,t+1))
    if kind=="F":
        return sum(A(z)*B(w) for y in range(1,t+1) for z in range(y,t+1) for w in range(y,t+1))
    return sum(A(y)*B(w) for z in range(1,t+1) for y in range(1,z+1) for w in range(1,z+1))

# Exact factored-denominator bivariate arithmetic.  Every denominator is a
# product of positive affine factors after the orthant shift; numerator signs
# prove each inequality on its entire unbounded orthant, not a sampled grid.
def product(xs):
    p=Poly(1)
    for x in xs:p*=x
    return p

class Rat:
    def __init__(self,p=0,d=None):self.p=Poly.of(p);self.d=Counter(d or {})
    @staticmethod
    def of(a):return a if isinstance(a,Rat) else Rat(a)
    @staticmethod
    def lin(a):
        assert set(a.p.c)<={(1,0),(0,1),(0,0)} and not a.d
        return tuple(a.p.c.get(k,0) for k in [(1,0),(0,1),(0,0)])
    @staticmethod
    def pol(k):return Poly(dict(zip([(1,0),(0,1),(0,0)],k)))
    @staticmethod
    def prod(d):return product(Rat.pol(k)**v for k,v in d.items())
    def __add__(self,z):
        z=self.of(z);d=self.d|z.d
        return Rat(self.p*self.prod(d-self.d)+z.p*self.prod(d-z.d),d)
    __radd__=__add__
    def __neg__(self):return Rat(-self.p,self.d)
    def __sub__(self,z):return self+-self.of(z)
    def __rsub__(self,z):return self.of(z)+-self
    def __mul__(self,z):
        z=self.of(z);return Rat(self.p*z.p,self.d+z.d)
    __rmul__=__mul__
    def __pow__(self,p):
        a=Rat(1)
        for i in range(p):a=a*self
        return a
    def __truediv__(self,z):
        if isinstance(z,(int,F)):return Rat(self.p*(1/F(z)),self.d)
        k=self.lin(self.of(z));assert k[2]>0 and k[0]>=0 and k[1]>=0,k
        if k[0]==k[1]==0:return self/k[2]
        return Rat(self.p,self.d+Counter({k:1}))
    def __rtruediv__(self,z):return self.of(z)/self

def symbolic(kind):
    checks=terms=0
    def cert(z,name):
        nonlocal checks,terms
        z=Rat.of(z)
        assert z.p.c and min(z.p.c.values())>=0,(kind,name,z.p.c)
        # strict lower margin, including boundary x=y=0
        assert z.p.c.get((0,0),0)>0,(kind,name,"zero corner")
        checks+=1;terms+=len(z.p.c)
    for orient in range(2 if kind=="L" else 1):
        for small in (1,2,3):
            if kind=="L" and orient==0 and small==1:continue
            R=Rat(Poly({(1,0):1,(0,0):128}))
            S=Rat(Poly({(0,1):1,(0,0):3})) if small==3 else Rat(small)
            r,s=(R,S) if orient==0 else (S,R);n=r+s;p=r*s
            P=coeffs(r,s,kind)
            alpha=(r+1)*(s+1)/(n+1)/(n+2)/(n+3);beta=(r+1)/(n+1)/(n+2)
            tag=(orient,small)
            cert(P[3]-F(1,16),("P3 lower",tag))
            cert(P[2]-F(1,8),("P2 lower",tag))
            if kind!="L":cert(P[1]-F(1,20),("P1 lower",tag))
            else:
                # The exact simplification used in the analytic 1/54 proof.
                want=F(1,6)+(r*r+2)/(r+1)/(r+2)/(r+3)+1/(s+2)-p*(r+1)/n/(n+1)/(n+2)-1/(n+2)/(r+1)
                assert not (P[1]-want).p.c
            for j in (1,2,3):cert(1-P[j],("P upper",j,tag))
            if small==3:
                if kind=="L":
                    c0=(n*n+n*p+p*p-p-r*(n+p)*(n+2))/n/(n+1)/(n+2)
                    dbase=2*r/(r+1)/(r+2)/(r+3)+2/(s+1)/(s+2)+c0/(r+1)
                    upper=dbase+beta*(p/n+3)+2/R/R/R
                else:upper=P[0]+alpha*(p/n+2)+6/R/R
                cert(F(1,3)-upper,("D upper",tag))
            else:
                if kind=="L":
                    gain=Rat(0)
                    zero=4*beta*p/n if small==1 else 8*beta*p/n/(n-1)
                else:
                    gain=Rat(0) if small==1 else alpha*4*R*(R-1)/(R+1)/(R+2)
                    zero=4*alpha*p/n if small==1 else 8*alpha*p/n/(n-1)
                cert(P[0]+gain-zero,("D positive short arm",tag))
                cert(F(1,3)-P[0]-gain,("D upper short arm",tag))
    print("PASS symbolic",kind,checks,"unbounded inequalities;",terms,"strictly positive numerator terms",flush=True)

def main():
    parser=argparse.ArgumentParser()
    parser.add_argument("--kind",choices=["L","F","V"],required=True)
    parser.add_argument("--max-R",type=int,default=127)
    parser.add_argument("--strict",action="store_true")
    args=parser.parse_args();kind=args.kind
    symbolic(kind);counts=Counter();fail=[];exceptions=[]
    for R in range(1,args.max_R+1):
        pairs=[(R,s) for s in range(1,R+1)]
        if kind=="L":pairs +=[(r,R) for r in range(1,R)]
        for r,s in pairs:
            if kind=="L" and s<2:continue
            if kind=="L" and r>=2 and (s==2 or (r<=8 and s<=8)):
                counts["prior A16 (not rerun)"]+=1;continue
            C,P,H=parts(kind,r,s);h=max(r,s,3)
            K=h-1+int(kind=="L" and (r==s>=3 or r==h==3))
            how=attempt(P,H,K)
            if how:
                counts[how]+=1;continue
            ob=obstruction(r,s,P,H,K)
            if ob:
                how=attempt(P,H,K+1)
                if how:
                    exceptions.append((r,s,K,ob,how));counts["extra exact exception"]+=1;continue
            fail.append((r,s,K,ob,transport(P,H,K)[0]));print("UNRESOLVED",kind,fail[-1],flush=True)
        if R%16==0:print("through",kind,R,dict(counts),"unresolved",len(fail),flush=True)
    nv=0
    for r in range(1,9):
        for s in range(2 if kind=="L" else 1,9):
            C,P,H=parts(kind,r,s)
            for t in range(1,9):
                q=sum(c*t**j for j,c in enumerate(P))+sum(F(h,t+k) for k,h in enumerate(H))
                assert q/C*comb(t+r-1,r)*comb(t+s-1,s)==literal(kind,r,s,t),(kind,r,s,t)
                nv+=1
    print("PASS",kind,nv,"independent literal evaluations")
    print("SUMMARY",kind,dict(counts),"extra exceptions",exceptions,"unresolved",len(fail),flush=True)
    if args.strict:assert not fail,fail[:20]

if __name__=="__main__":main()
