#!/usr/bin/env python3
"""Exact polynomial and interval certificate for limiting PF rank-drift switches.
Work in r=1/q, u=1/(E-1), v=u+u^2. All enclosures use signed integer
endpoints with fixed denominator 2^72; no floating decision accepts a box.
"""
from sympy.polys.rings import ring
from sympy.polys.domains import ZZ
from fractions import Fraction
import sys, time

S,r,v=ring('r,v',ZZ)
N=15
# (r;r)_j g_j = r^(j(j-1)/2) f_j
f=[S.one,S.one]
for j in range(2,N+1):
    f.append(f[-1]+v*(1-r**(j-1))*f[-2])
p=[r**(j*(j-1)//2)*f[j] for j in range(N+1)]
choose=[[S.one]]
for n in range(1,N+1):
    choose.append([S.one]+[choose[n-1][k-1]+r**k*choose[n-1][k] for k in range(1,n)]+[S.one])
P=[S.one]
for n in range(1,N+1):
    P.append(sum(((-1)**(i-1)*choose[n][i]*p[i]*P[n-i] for i in range(1,n+1)),S.zero))

def mul(L,M,nmax):
    return [sum((choose[n][i]*L[i]*M[n-i] for i in range(n+1)),S.zero) for n in range(nmax+1)]
pr=[(-r)**j*p[j] for j in range(N+1)]
B=mul(pr,mul(P,P,N-2),N-2)
D=mul(mul(pr,pr,N-4),mul(mul(P,P,N-4),P,N-4),N-4)
# substitute v=u+u^2 in ring r,u (the v symbol is now u)
from math import comb

def subst(poly):
    out={}
    for (i,j),val in poly.items():
        for k in range(j+1):
            idx=(i,j+k)
            out[idx]=out.get(idx,0)+int(val)*comb(j,k)
    return S.from_dict({idx:val for idx,val in out.items() if val})
P=[subst(x) for x in P]
B=[subst(x) for x in B]
D=[subst(x) for x in D]
K=[None,None,None]+[r*P[j-1]-(r*v-(1-r)*v**2)*(1-r**(j-1))*B[j-2] for j in range(3,N+1)]

# Exact directed fixed-point arithmetic. A pair (lo,hi) encloses x with
# lo/SCALE <= x <= hi/SCALE. Python integers have arbitrary precision.
BITS=72
SCALE=1<<BITS
ZERO=(0,0);ONE=(SCALE,SCALE)

def rat(a,b=1):
    return (a*SCALE//b,-((-a*SCALE)//b))
def add(x,y):return (x[0]+y[0],x[1]+y[1])
def neg(x):return (-x[1],-x[0])
def sub(x,y):return (x[0]-y[1],x[1]-y[0])
def mulI(x,y):
    a,b=x;c,d=y
    z=(a*c,a*d,b*c,b*d)
    return (min(z)>>BITS,-((-max(z))>>BITS))
def mulPos(x,y):
    # y nonnegative; Horner multiplication.
    a,b=x;c,d=y
    return ((a*(c if a>=0 else d))>>BITS,-((-(b*(d if b>=0 else c)))>>BITS))
def div(x,y):
    a,b=x;c,d=y
    if c<=0<=d:raise ZeroDivisionError
    if d<0:return div(neg(x),neg(y))
    return (min(a*SCALE//c,a*SCALE//d),max(-((-b*SCALE)//c),-((-b*SCALE)//d)))
def scale(x,k):return (x[0]*k,x[1]*k) if k>=0 else (x[1]*k,x[0]*k)
def pos(x):return x[0]>0
def nz(x):return x[0]>0 or x[1]<0

def dense(poly):
    deg=poly.degree(v)
    if deg<0:return [[0]]
    L=[[] for _ in range(deg+1)]
    for (i,j),val in poly.items():
        while len(L[j])<=i:L[j].append(0)
        L[j][i]=int(val)*SCALE
    return [l[::-1] if l else [0] for l in L[::-1]]

def horner(C,x,y):
    # All coefficient rows and columns are descending powers, scaled integers.
    lo=hi=0
    for row in C:
        a=b=0
        for k in row:
            a=((a*(x[0] if a>=0 else x[1]))>>BITS)+k
            b=-((-(b*(x[1] if b>=0 else x[0])))>>BITS)+k
        lo=((lo*(y[0] if lo>=0 else y[1]))>>BITS)+a
        hi=-((-(hi*(y[1] if hi>=0 else y[0])))>>BITS)+b
    return (lo,hi)

def point_pf(rp,up,n):
    """PF_r test by exact edge signs; fallback to rational calculation on
    any ambiguous rounding interval. All parameters are exact dyadic points."""
    rr=(rp,rp);uu=(up,up)
    rs=[ONE]
    for j in range(1,2*n+1):rs.append(mulPos(rs[-1],rr))
    vv=add(uu,mulPos(uu,uu));g=[ONE];h=[ONE];strict=True
    for j in range(1,n+1):
        num=mulPos(g[j-1],rs[j-1])
        if j>=2:num=add(num,mulPos(g[j-2],mulPos(vv,rs[2*j-3])))
        g.append(div(num,sub(ONE,rs[j])))
        hh=ZERO
        for i in range(1,j+1):
            x=mulI(g[i],h[j-i]);hh=add(hh,x) if i%2 else sub(hh,x)
        if hh[1]<0:return False,False
        if hh[0]<=0:
            return exact_pf(rp,up,n)
        h.append(hh)
    return True,strict

def exact_pf(rp,up,n):
    rr=Fraction(rp,SCALE);uu=Fraction(up,SCALE);vv=uu+uu**2
    g=[Fraction(1)];h=[Fraction(1)];strict=True
    for j in range(1,n+1):
        g.append((rr**(j-1)*g[j-1]+(vv*rr**(2*j-3)*g[j-2] if j>=2 else 0))/(1-rr**j))
        hh=sum((-1)**(i-1)*g[i]*h[j-i] for i in range(1,j+1))
        if hh<0:return False,False
        if hh==0:strict=False
        h.append(hh)
    return True,strict

def bracket(rp,n,lo=SCALE//16,hi=SCALE):
    """Return lower and upper dyadic bounds on u=1/(E_R-1).
    True flag means PF_R strict at E=2 (no zero on this endpoint).
    Bounds supplied by parent are valid by parameter monotonicity."""
    ok,strict=point_pf(rp,SCALE,n)
    if ok:return SCALE,SCALE,strict
    # Always validate lower/upper endpoint premises, not assume a bracket.
    if not point_pf(rp,lo,n)[0]:raise AssertionError(('bad lower',n,rp,lo))
    if point_pf(rp,hi,n)[0]:
        # If equality exactly at upper bracket, PF is weak there. Use the
        # safe original non-PF upper endpoint instead.
        hi=SCALE
    if point_pf(rp,hi,n)[0]:raise AssertionError('bad upper')
    while hi-lo>SCALE//(1<<28):
        mid=(lo+hi)//2
        if point_pf(rp,mid,n)[0]:lo=mid
        else:hi=mid
    return lo,hi,False

class Checker:
    def __init__(self,n):
        self.n=n
        self.k=dense(K[n]); self.kr=dense(K[n].diff(r)); self.ku=dense(K[n].diff(v))
        self.pr=dense(P[n].diff(r));self.pu=dense(P[n].diff(v))
        self.b1=dense(B[n-2]);self.b2=dense(B[n-3]);self.d=dense(D[n-4]) if n>=4 else [[0]]
        self.count=[0,0,0,0];self.depth=0;self.rootboxes=[]
    def rangeK(self,x,y):
        k=horner(self.k,x,y)
        if nz(k):return k,None,None
        # Mean-value enclosure, exact centered evaluation and full box derivative intervals.
        kr=horner(self.kr,x,y);ku=horner(self.ku,x,y)
        xm=(x[0]+x[1])//2;ym=(y[0]+y[1])//2
        kc=horner(self.k,(xm,xm),(ym,ym))
        rad=add(mulI(kr,(x[0]-xm,x[1]-xm)),mulI(ku,(y[0]-ym,y[1]-ym)))
        km=add(kc,rad)
        return (max(k[0],km[0]),min(k[1],km[1])),kr,ku
    def second_positive(self,x,y):
        # Check all nonnegative terms of the exact h_{R,2} identity.
        q=div(ONE,x);A=div(ONE,y);E=add(A,ONE);s=sub(E,q)
        if not pos(s):return False
        z1=sub(A,div(mulI(q,s),E))
        z2=add(sub(s,ONE),div(mulI(q,q),E))
        z3=sub(div(mulI(mulI(q,q),A),E),mulI(s,add(q,rat(2))))
        if not all(map(pos,(z1,z2,z3))):return False
        # (r;r)_j positive so these numerators certify coefficient signs.
        return pos(horner(self.b1,x,y)) and pos(horner(self.b2,x,y)) and pos(horner(self.d,x,y))
    def endpoint(self,rp,expect):
        lo,hi,_=bracket(rp,self.n)
        if lo==hi==SCALE:raise AssertionError(('endpoint clipped',self.n,rp))
        kk,_,_=self.rangeK((rp,rp),(lo,hi))
        if expect>0 and not pos(kk):raise AssertionError(('endpoint not positive',self.n,rp,kk))
        if expect<0 and kk[1]>=0:raise AssertionError(('endpoint not negative',self.n,rp,kk))
        return lo,hi,kk
    def run(self,limit=1000000):
        n=self.n;left=SCALE//16;right=SCALE//2
        # q=2 and q=4 interior tests. R=3 and 4 need only q=2.
        e2=self.endpoint(right,1 if n<=4 else -1)
        if n>=5:self.endpoint(SCALE//4,1)
        stack=[(left,right,bracket(left,n),(e2[0],e2[1],False),0)]
        start=time.monotonic()
        while stack:
            xlo,xhi,yl,yh,depth=stack.pop();self.count[0]+=1
            self.depth=max(depth,self.depth)
            if self.count[0]>limit:raise RuntimeError(('box budget exhausted',n,self.count,depth))
            if yh[2]:self.count[1]+=1;continue # strict at largest r, hence strict throughout
            # monotone u(r) decreasing: lower bound from right, upper from left
            x=(xlo,xhi);y=(yh[0],yl[1])
            if y[0]>y[1]:raise AssertionError('invalid monotone tube')
            k,kr,ku=self.rangeK(x,y)
            if (n<=4 and pos(k)) or (n>=5 and nz(k)):
                self.count[2]+=1;continue
            if n>=5:
                if kr is None:kr=horner(self.kr,x,y);ku=horner(self.ku,x,y)
                pu=horner(self.pu,x,y);pr=horner(self.pr,x,y)
                J=sub(mulI(kr,pu),mulI(ku,pr))
                if pos(J) and self.second_positive(x,y):
                    self.count[3]+=1;self.rootboxes.append((x,y));continue
            mid=(xlo+xhi)//2
            if mid==xlo or depth>=40:
                raise RuntimeError(('failed box',n,depth,tuple(a/SCALE for a in x),tuple(a/SCALE for a in y),k))
            ym=bracket(mid,n,y[0],y[1])
            stack.append((mid,xhi,ym,yh,depth+1));stack.append((xlo,mid,yl,ym,depth+1))
        assert self.count[1]+self.count[2]+self.count[3]==(self.count[0]+1)//2
        if n>=5:assert self.rootboxes
        print('PASS',n,*self.count,'depth',self.depth,'secs',round(time.monotonic()-start,2),flush=True)
        if self.rootboxes:
            # This outer hull is for orientation only, not a proof input.
            qlo=min(Fraction(SCALE,x[1]) for x,y in self.rootboxes);qhi=max(Fraction(SCALE,x[0]) for x,y in self.rootboxes)
            elo=min(1+Fraction(SCALE,y[1]) for x,y in self.rootboxes);ehi=max(1+Fraction(SCALE,y[0]) for x,y in self.rootboxes)
            print('  switch-cover hull q,E',float(qlo),float(qhi),float(elo),float(ehi),flush=True)

    def tight_switch_bracket(self):
        n=self.n
        lo=SCALE//4;hi=SCALE//2
        self.endpoint(lo,1);self.endpoint(hi,-1)
        for _ in range(24):
            mid=(lo+hi)//2
            a,b,_=bracket(mid,n)
            k,_,_=self.rangeK((mid,mid),(a,b))
            if k[0]>0:lo=mid
            elif k[1]<0:hi=mid
            else:break
        # Outward rounding to a millionth in q, exact integer arithmetic.
        qlo=10**6*SCALE//hi
        qhi=-((-10**6*SCALE)//lo)
        print('  certified q bracket / 10^6:',qlo,qhi,flush=True)

if __name__=='__main__':
 for n in list(map(int,sys.argv[1:])) or range(3,N+1):
    checker=Checker(n);checker.run()
    if n>=5:checker.tight_switch_bracket()
