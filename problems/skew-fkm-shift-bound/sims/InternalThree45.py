#!/usr/bin/env python3
"""Exact all-order stock-bound proof and finite certificate for internal length 3."""
from collections import Counter
from fractions import Fraction as F
from math import ceil, factorial
import argparse
from FourRunRankOne45 import stocks, quotient, order_count, mul, chain
from InternalUnit45 import C, add_word, transport, product, evaluate

class Poly:
    def __init__(self,x=0):
        self.p=x if isinstance(x,dict) else ({(0,0,0):x} if x else {})
    @staticmethod
    def cast(x):return x if isinstance(x,Poly) else Poly(x)
    def __add__(self,y):
        r=self.p.copy()
        for e,v in self.cast(y).p.items():r[e]=r.get(e,0)+v
        return Poly({e:v for e,v in r.items() if v})
    __radd__=__add__
    def __neg__(self):return Poly({e:-v for e,v in self.p.items()})
    def __sub__(self,y):return self+-self.cast(y)
    def __rsub__(self,y):return self.cast(y)+-self
    def __mul__(self,y):
        r={}
        for e,v in self.p.items():
            for f,w in self.cast(y).p.items():
                k=tuple(a+b for a,b in zip(e,f));r[k]=r.get(k,0)+v*w
        return Poly({e:v for e,v in r.items() if v})
    __rmul__=__mul__

def base_numerators(b,d,c,A,m):
    q=b+d;N=q+c+4;D=d+2;E=b+c+2
    H0=D*(D+1)*E*(E+1);H=2*H0
    un=2*(D+1)*E*(E+1);vn=2*D*(D+1)*(E+1)*(c+1)
    Un=2*E*(E+1);Vn=D*(D+1)*(c+1)*(c+2);uvn=2*(D+1)*(E+1)*(c+1)
    hn=H0-un-vn+Un+uvn+Vn
    jn=H0+un+vn-3*Un-2*uvn-3*Vn
    kn=2*Un+uvn+2*Vn
    Rn=6*N*(N-1)*(N-2);Rd=(m+1)*(c+1)*(c+2)*(c+3)
    for i in range(1,m+1):Rn*=b+c+1+i;Rd*=b+i
    return [5*(hn*A*A-jn*A+kn)*Rn-6*Rd*H*A*A,(jn*A-2*kn)*Rn-12*Rd*H*A,kn*Rn-22*Rd*H]

def check_tail():
    x,y,z=[Poly({tuple(int(i==j) for i in range(3)):1}) for j in range(3)]
    n=terms=0
    for small in (True,False):
        m=2 if small else 3
        for side in (-2,-1,0,1,2):
            if small and side==-2:continue
            names=([0,1] if small else [0,1,2]) if side==2 else ([0] if small else [0,2])
            q0=5 if small else 6
            shift=ceil(F(48-q0,len(names)))
            for v in names:
                xx=x+(shift if v==0 else 0);yy=y+(shift if v==1 else 0);zz=z+(shift if v==2 else 0)
                d=2 if small else zz+3
                b=xx+yy+3 if side==2 else xx+3
                c=b+d-1+xx if side==2 else b+d-3+side
                A=c+3 if side==2 else b+d+max(0,side)
                for p in base_numerators(b,d,c,A,m):
                    assert p.p and min(p.p.values())>=0,(small,side,v)
                    n+=1;terms+=len(p.p)
    assert n==48
    v=80*F(49**2*50*51,53**4)*F(46,47)*F(999,1000)**2/(1+3*(F(1,50)+F(1,45)+F(1,2250)))
    assert v>48 and F(60,46*47*48)<F(1,1000)
    assert F(5,16)-13*F(67,120)/36-2*F(67,120)/48>F(1,12)
    assert F(11,120)-3*F(67,120)/36-F(5,4)/48>F(1,60)
    assert 1+F(6,48)+F(11,48**2)+F(8,C(46,3))<F(23,20)
    assert C(46,3)>=4*48**2
    print(f'PASS {n} unbounded symbolic inequalities, {terms} nonzero numerator terms; marked rational margins')

def quad_words(h,j,k,A):
    if min(h,j,k)<0:return None
    u,r=divmod(k,A*A);v,w=divmod(r,A)
    plan=[]
    if u:plan.append(((A,A),u))
    if v:plan.append(((A,v),1))
    if w:plan.append(((1,w),1))
    n=sum(m for z,m in plan);L=sum(sum(z)*m for z,m in plan)
    h-=n;j-=L
    if not 0<=j<=A*h:return None
    q,r=divmod(j,A)
    if q:plan.append(((0,A),q))
    if r:plan.append(((0,r),1))
    if h-q-bool(r):plan.append(((0,0),h-q-bool(r)))
    return plan

def best_lin(E,A):
    u,v=divmod(E,A);plan=[]
    if u:plan.append(((A,u),1))
    if v:plan.append(((1,v),1))
    if A<25 and E:
        best=sum(sum(z)*m for z,m in plan);opts={}
        for x in range(1,A+1):
            for y in range(x,A+1):
                k=x*y
                if k not in opts or x+y<sum(opts[k]):opts[k]=(x,y)
        if E in opts and sum(opts[E])<=best:plan=[(opts[E],1)];best=sum(opts[E])
        for k,z in opts.items():
            if E-k in opts:
                zz=opts[E-k];val=sum(z)+sum(zz)
                if val<best:plan=[(z,1),(zz,1)];best=val
    return plan

def base_plan(P,A):
    D=C(P,3);L1=3*P*P-6*P+2;L2=3*P-3
    s=(11*D+L1+A*A-1)//(A*A);E=s*A*A-11*D-L1
    plan=[((P,P-1,P-2),1)]
    lp=best_lin(E,A);L=sum(sum(z)*m for z,m in lp);nn=sum(m for z,m in lp)
    for z,m in lp:plan.append(((0,)+z,m))
    J=6*D+2*A*s-L2-L
    if J<0:return None
    r,rem=divmod(J,A);n0=max(0,D+1+nn+r+bool(rem)-s)
    if r:plan.append(((0,0,A),r))
    if rem:plan.append(((0,0,rem),1))
    n=n0+s-D-1-nn-r-bool(rem)
    if n:plan.append(((0,0,0),n))
    assert min(n0,s,n)>=0
    return n0,s,plan

def fixed_K(A):
    if A>=13:return (2,11),2,[((1,2,3),1),((0,0,13),1)]
    if A>=6:return (5,5),3,[((1,2,3),1),((0,1,3),1),((0,0,6),1)]
    return (5,5),4,[((1,2,3),1),((0,1,3),1),((0,0,5),1),((0,0,1),1)]

def plan_coeff(plan,degree):
    p=[0]*(degree+1)
    for w,m in plan:
        assert len(w)==degree and m>0
        for i,v in enumerate(product(tuple(sorted(w)))):p[i]+=m*v
    return tuple(p)

def separated(b,d,c,construct=False):
    q=b+d;P=c+3;A=max(P,q);B=C(q,b);m=min(b,c)
    st=stocks(3,b,d,c);k0,j0,h0=st[0]
    bp=base_plan(P,A)
    if bp is None:return None
    n0,s,base=bp
    remcoeff=(k0-B*A*A*s,j0-B*2*A*s,h0-B*(n0+s))
    rem=quad_words(*reversed(remcoeff),A)
    if rem is None:return None
    D=C(P,3)
    assert plan_coeff(base,3)==(6*D,s*A*A-11*D,6*D+2*A*s,n0+s-D)
    assert plan_coeff(rem,2)==remcoeff
    z,nz,output=fixed_K(A);K=(z[0]*z[1],sum(z),nz+1)
    assert plan_coeff(output,3)==(6,K[0]-11,K[1]+6,K[2]-1)
    stock=[];remplans=[]
    for k,j,h in st[1:]:
        n=k//36
        pp=quad_words(h-K[2]*n,j-K[1]*n,k-K[0]*n,A)
        if pp is None:
            low=0;high=n
            while low<high:
                mid=(low+high+1)//2
                if quad_words(h-K[2]*mid,j-K[1]*mid,k-K[0]*mid,A) is not None:low=mid
                else:high=mid-1
            n=low;pp=quad_words(h-K[2]*n,j-K[1]*n,k-K[0]*n,A)
        if pp is None:return None
        assert plan_coeff(pp,2)==(k-K[0]*n,j-K[1]*n,h-K[2]*n)
        stock.append(n);remplans.append(pp)
    dl=[C(q,l)*C(P,l+3) for l in range(1,min(q,c)+1)]
    if sum(F(x,B*k) for k,x in enumerate(stock,1))<sum(F(x,l) for l,x in enumerate(dl,1))+sum(F(1,l) for l in range(1,len(dl)+1))+2*m:return None
    if not construct:return True
    R=tuple(range(1,q+1));S=tuple(sorted(tuple(range(1,b+1))+tuple(range(1,d+1))))
    Cs=[tuple(x for i,x in enumerate(S) if i!=S.index(k)) for k in range(1,m+1)]
    Ks=[tuple(x for x in R if x!=l) for l in range(1,len(dl)+1)]
    out=Counter()
    for w,h in rem:add_word(out,(0,)+S+w,h)
    for w,h in base:add_word(out,R+w,h)
    for w,h in [((0,0),n0),((A,A),s)]:
        if h:assert transport(out,S,R,h,A,(0,)+w)==B*h
    for source,pp in zip(Cs,remplans):
        for w,h in pp:add_word(out,(0,0)+source+w,h)
    k=0
    for l,(target,D) in enumerate(zip(Ks,dl),1):
        for w,h in output:add_word(out,(0,)+target+w,D*h)
        while D:
            assert k<m,(b,d,c,l,D)
            n=min(D,stock[k]*l//(B*(k+1))-1)
            if n<=0:k+=1;continue
            used=transport(out,Cs[k],target,n,A,(0,0)+z)
            for _ in range(nz):assert transport(out,Cs[k],target,n,A,(0,0,0,0))==used
            stock[k]-=used;D-=n
            if D:k+=1
    for source,n in zip(Cs,stock):
        add_word(out,(0,0)+source+z,n);add_word(out,(0,0,0,0)+source,n*nz)
    return out

def radix(p,A):
    p=list(p);n=len(p)-1;out=Counter()
    for j in range(n+1):
        x=p[j];r=n-j
        if x<0:return None
        m,x=divmod(x,A**r);plan=[]
        if m:plan.append(((A,)*r,m))
        for k in range(r-1,-1,-1):
            v,x=divmod(x,A**k)
            if v:plan.append(((A,)*k+(v,)+(1,)*(r-k-1),1))
        for w,m in plan:
            add_word(out,(0,)*j+w,m)
            for i,c in enumerate(product(tuple(sorted(w)))):p[j+i]-=m*c
        assert p[j]==0
    return out

def cases(maxq):
    for q in range(5,maxq+1):
        for b in range(3,q-1):
            d=q-b
            for P in range(max(5,q-min(3,d)+1),q+b):
                c=P-3
                if P>=q+min(b,c):continue
                yield b,d,c

def check_words(out,b,d,c):
    q=b+d;A=max(q,c+3);p=[0]*(q+4)
    assert out is not None and all(len(w)==q+3 and 0<=min(w)<=max(w)<=A and n>0 for w,n in out.items())
    for w,m in out.items():
        for i,x in enumerate(product(w)):p[i]+=m*x
    assert tuple(p)==quotient(3,b,d,c),(b,d,c)
    f=factorial(q+c+4);p=mul((0,1),mul(chain(c),p))
    for t in (1,2,3,7):assert evaluate(p,t)==f*order_count(3,b,d,c,t),(b,d,c,t)

if __name__=='__main__':
    ap=argparse.ArgumentParser();ap.add_argument('--lo',type=int,default=5);ap.add_argument('--hi',type=int,default=47);ap.add_argument('--sample',type=int,default=30);a=ap.parse_args()
    check_tail()
    scalar=rad=words=literal=0
    for b,d,c in cases(a.hi):
        if b+d<a.lo:continue
        A=max(b+d,c+3)
        if separated(b,d,c):
            scalar+=1
            if scalar<=a.sample or scalar%503==0:
                out=separated(b,d,c,True);check_words(out,b,d,c);literal+=4
        else:
            out=radix(quotient(3,b,d,c),A);check_words(out,b,d,c)
            rad+=1;words+=len(out);literal+=4
    if a.lo==5 and a.hi==47:assert (scalar,rad)==(17811,118)
    print(f'PASS {scalar} scalar stock certificates, {rad} full radix certificates ({words} words), {literal} independent weak-map evaluations')
    for b,d,c in [(3,45,43),(46,2,89),(24,24,44),(40,30,66),(2+48,3,90),(50,50,95),(7,75,79)]:
        out=separated(b,d,c,True);check_words(out,b,d,c)
    print('PASS 7 explicit large constructive examples')
