"""Exact tangent-coupled support checker, Agent 13. Standard library only."""
from fractions import Fraction as F
from math import isqrt
from bisect import bisect_left
from pathlib import Path
import gzip,json
import verify_joint50_core as core
import verify_joint16 as base
from verify_charge_capped50 import check_test,TS
T=[F(t,192) for t in TS]
Y=F(23,10)
S=10**10
HERE=Path(__file__).parent

def sqrt_up(x):
    assert x>=0
    z=isqrt((x.numerator*S*S)//x.denominator)
    if z*z*x.denominator<x.numerator*S*S:z+=1
    return F(z,S)

def source_anchors():
    data=json.load(gzip.open(HERE/'joint50_unified_data.json.gz','rt'))
    assert base.TS==TS
    old=[(*x,F(0),F(10),F(10)) for x in base.make_rows(json.load(open(HERE/'joint16_tests.json')))]
    assert len(old)==29
    rows=old.copy();cnt=0
    for t in data['tests']:
        if 'vbound' in t:
            assert F(*t['dmax'])*(1-F(*t['vbound']))**2<=1
        row,c=check_test(t);rows.append(row);cnt+=c
    A={('new',y):a for y,a in core.prepare(rows,data).items()}
    print('PASS source finite rows',len(old),'new exact endpoints',cnt,flush=True)
    return A

def mix(anchors,recipe):
    assert sum(F(z) for _,_,z in recipe)==1
    W=[F(0)]*len(T);Q=W.copy();J=F(0);k=F(0);yc=F(10);dc=F(10)
    for src,y,z in recipe:
        z=F(z);assert z>=0
        if not z:continue
        w,t,j,c,ym,dm=anchors[src,F(y)]
        W=[a+z*b for a,b in zip(W,w)];Q=[a+z*b for a,b in zip(Q,t)];J+=z*j;k+=z*c;yc=min(yc,ym);dc=min(dc,dm)
    return W,Q,J,k,yc,dc

def pool(w,A):
    blocks=[]
    for v,a in zip(w,A):
        assert a>0 and v>=0
        blocks.append((v,a))
        while len(blocks)>1 and blocks[-2][0]*blocks[-1][1]>blocks[-1][0]*blocks[-2][1]:
            v,a=blocks.pop();w,b=blocks.pop();blocks.append((v+w,a+b))
    return [(v,a) for v,a in blocks if v]

def energy_tangent(l,r,y):
    h=min(r,max(l,1/y));x=y*y
    return 1-h-1/(x*h),1/(h*x*x)

def price(E,cap,blocks,x):
    # Every nonnegative price gives a valid bound; this merely selects one.
    if E<=0:return F(10**6)
    coords=[(F(1),F(1),cap)]+[(w,A/x,F(1)) for w,A in blocks]
    coords=[c for c in coords if c[2]>0]
    coords.sort(key=lambda c:c[1]*c[2]/c[0]);Q=sum(w*w/k for w,k,c in coords)
    for w,k,c in coords:
        if E<=Q*(k*c/w)**2:return sqrt_up(Q/E)/2
        E-=k*c*c;Q-=w*w/k
    return F(0)

def phi(w,A,x,lam):
    if lam==0:return w,F(0)
    if w*x<=2*lam*A:
        s=w*w/(4*lam*A);return s*x,s
    return w-lam*A/x,lam*A/(x*x)

def cphi(cap,lam):
    if lam==0:return cap
    c=min(cap,1/(2*lam));return c-lam*c*c

def L_tangent(y,d,k):
    x=y*y;s=sqrt_up(d);L=(y-x+x*x/d)/s;Lp=(1/(2*y)-1+2*x/d)/s
    assert L>0 and Lp>0
    return L+k*L*L,Lp*(1+2*k*L)

class Checker:
    def __init__(self,a,b,d,anchor,maxdepth=14):
        self.a=a;self.b=b;self.d=d;self.anchor=anchor;self.maxdepth=maxdepth
        self.y=(a+b)/2;self.x=self.y*self.y;self.xl=a*a;self.xr=b*b
        self.W,self.Q,self.J,self.k,yc,dc=anchor
        assert F(2)<=a<=b<=min(Y,yc) and d<=dc
        assert self.k>=0 and all(w>=0 for w in self.W+self.Q)
        self.L,self.Lp=L_tangent(self.y,d,self.k)
        self.cnt=0;self.mingap=None;self.fail=None
    def cell(self,l,r,depth):
        self.cnt+=1
        Er,_=energy_tangent(l,r,self.b)
        if Er<0:return True
        n=bisect_left(T,r);kk=n-int(n>0 and T[n-1]==l)
        A=[1/T[i]-1/(T[i+1] if i+1<n else l) for i in range(kk)]
        blocks=pool(self.W[:kk],A)
        cap=sqrt_up(1-2*l);E,Ep=energy_tangent(l,r,self.y)
        lam=price(E,cap,blocks,self.x)
        lam2=price(Er,cap,blocks,self.xr) if E<=0 else lam
        vals=[]
        for p in set([lam,lam2]):
            assert p>=0
            v=p*E+cphi(cap,p);s=p*Ep
            for w,A in blocks:
                z,zp=phi(w,A,self.x,p);v+=z;s+=zp
            v+=self.J-sum(self.W[:kk])-sum(self.Q[n:])
            gap=min(self.L-v+(self.Lp-s)*(xx-self.x) for xx in (self.xl,self.xr))
            vals.append(gap)
        gap=max(vals)
        if gap>0:
            self.mingap=gap if self.mingap is None else min(self.mingap,gap);return True
        if depth>=self.maxdepth:
            self.fail=(l,r,gap);return False
        mid=(l+r)/2
        return self.cell(l,mid,depth+1) and self.cell(mid,r,depth+1)
    def run(self):
        cuts=[F(1,4)]+[t for t in T if F(1,4)<t<F(1,2)]+[F(1,2)]
        for l,r in zip(cuts,cuts[1:]):
            if not self.cell(l,r,0):return False
        return True

def check(a,b,d,anchor,maxdepth=14):
    c=Checker(a,b,d,anchor,maxdepth);z=c.run();return z,c.cnt,c.mingap,c.fail

def scalar(d):
    assert 2<d<8
    h=F(1,4);assert h+1/(Y*Y*h)>1
    z=1-Y+Y**3/d
    assert z>0 and -1+3*Y*Y/d>0
    assert Y*Y/d*z*z+2/Y>1
    assert 2*Y/d*z*z+2*Y*Y/d*z*(-1+3*Y*Y/d)-2/(Y*Y)>0

def verify():
    d=F(884,125)
    A=source_anchors();scalar(d)
    e=F(2);n=0;gap=None
    boxes=json.load(open(HERE/'joint13_tangent_data.json'))
    for a,b,R in boxes:
        a,b=F(a),F(b);assert a==e and b>a;e=b
        ok,c,g,f=check(a,b,d,mix(A,R),14);assert ok,(a,b,f);n+=c
        gap=g if gap is None else min(gap,g)
    assert e==Y
    print('PASS coefficient',d,'intervals',len(boxes),'visited h cells',n,'minimum gap >=',(gap*10**12).__floor__(),'/ 1e12',flush=True)
if __name__=='__main__':verify()
