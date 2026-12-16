#!/usr/bin/env python3
"""Exact finite adjacent-rank comparison, PF4..15, D>=4.
Run: python pf_finite_rank_switch_agent53.py 15 8 all
Optional PF_D=4,5,6,7,0 selects rank classes, 0 is D>=M.
No accepting floating decisions; polynomial and dyadic interval arithmetic.
"""
import sys,time,os
from sympy.polys.rings import ring
from sympy.polys.domains import ZZ
from fractions import Fraction
S,r,u,Q=ring('r,u,Q',ZZ)
N=int(sys.argv[1]) if len(sys.argv)>1 else 15
v=u+u*u
f=[S.one,S.one]
for j in range(2,N+1):f.append(f[-1]+v*(1-r**(j-1))*f[-2])
choose=[[S.one]]
for j in range(1,N+1):choose.append([S.one]+[choose[j-1][k-1]+r**k*choose[j-1][k] for k in range(1,j)]+[S.one])
l=[S.one];p=[S.one]
for j in range(1,N+1):l.append(l[-1]*(1-r**j));p.append(p[-1]*(r**(j-1)-r*Q))
g=[];P=[];K=[]
t=time.monotonic()
for j in range(N+1):
    g.append(sum((choose[j][h]*choose[j-h][h]*l[h]*f[j-2*h]*u**(2*h)*Q**h*r**(h*(h-1)//2)*p[j-h] for h in range(j//2+1)),S.zero))
    P.append(S.one if j==0 else sum(((-1)**(i-1)*choose[j][i]*g[i]*P[j-i] for i in range(1,j+1)),S.zero))
    terms={}
    for (a,b,k),val in P[j].items():
        for i in range(k):
            idx=(a+i,b,k-1);terms[idx]=terms.get(idx,0)-val
    K.append(S.from_dict({idx:val for idx,val in terms.items() if val}))
    print(j,len(g[j]),len(P[j]),len(K[j]),P[j].degrees(),round(time.monotonic()-t,2),flush=True)

# Independent normalized recurrence for exact endpoint signs and optional cross-check.
def coeff_rank(rr,uu,d,n):
    g0=[Fraction(1)]+[Fraction(0)]*n
    g1=[Fraction(1),Fraction(1),uu**2]+[Fraction(0)]*max(0,n-2)
    g1=g1[:n+1]
    for i in range(2,d+1):
        qq=rr**(i-1);t=(1-qq)*((uu+uu**2)*rr+uu**2*qq)
        gn=[rr**j*g1[j]+(rr**(j-1)*g1[j-1] if j>=1 else 0)+(uu**2*qq**2*rr**(j-2)*g1[j-2]+t*rr**(2*(j-2))*g0[j-2] if j>=2 else 0) for j in range(n+1)]
        g0,g1=g1,gn
    return g1 if d else g0

def evalpoly(poly,x,y,z):
    return sum(int(val)*x**i*y**j*z**k for (i,j,k),val in poly.items())
if __name__=='__main__' and os.environ.get('PF_CROSSCHECK'):
 for rr,uu in [(Fraction(1,2),Fraction(3,5)),(Fraction(2,7),Fraction(2,5)),(Fraction(1,8),Fraction(1,1))]:
  for d in range(4,8):
   cc=coeff_rank(rr,uu,d,N);L=Fraction(1);hh=[Fraction(1)]
   for j in range(1,N+1):
    L*=1-rr**j
    assert evalpoly(g[j],rr,uu,rr**(d-1))==L*cc[j],(rr,uu,d,j)
    hh.append(sum((-1)**(i-1)*cc[i]*hh[j-i] for i in range(1,j+1)))
    assert evalpoly(P[j],rr,uu,rr**(d-1))==L*hh[j]
 print('normalized recurrence cross-check PASS',flush=True)

from pf_low_rank_switch_agent53 import BITS,SCALE,ZERO,ONE,rat,add,sub,neg,mulI,mulPos,div,scale,pos,nz,bracket as limit_bracket
from functools import lru_cache

# Outer Horner variable Q, then u, then r.
def dense3(poly):
    if not poly:return [[[0]]]
    L=[[] for _ in range(poly.degree(Q)+1)]
    for (i,j,k),val in poly.items():
        while len(L[k])<=j:L[k].append([])
        while len(L[k][j])<=i:L[k][j].append(0)
        L[k][j][i]=int(val)*SCALE
    return [[row[::-1] if row else [0] for row in l[::-1]] if l else [[0]] for l in L[::-1]]

def horner3(C,x,y,z):
    lo=hi=0;xl,xh=x;yl,yh=y;zl,zh=z
    for layer in C:
        l=h=0
        for row in layer:
            a=b=0
            for c in row:
                a=((a*(xl if a>=0 else xh))>>BITS)+c
                b=-((-(b*(xh if b>=0 else xl)))>>BITS)+c
            l=((l*(yl if l>=0 else yh))>>BITS)+a
            h=-((-(h*(yh if h>=0 else yl)))>>BITS)+b
        lo=((lo*(zl if lo>=0 else zh))>>BITS)+l
        hi=-((-(hi*(zh if hi>=0 else zl)))>>BITS)+h
    return lo,hi

@lru_cache(maxsize=16384)
def powers(x,n):
    a=[ONE]
    for j in range(n):a.append(mulPos(a[-1],x))
    return tuple(a)

def pown(x,n):return powers(x,n)[n]

def c_rank_interval(x,y,d,n):
    rs=powers(x,max(d,2*n));uu=mulPos(y,y);vv=add(y,uu)
    a=[ONE]+[ZERO]*n;b=[ONE,ONE,uu]+[ZERO]*max(0,n-2);b=b[:n+1]
    for i in range(2,d+1):
        qq=rs[i-1];t=mulPos(sub(ONE,qq),add(mulPos(vv,x),mulPos(uu,qq)))
        q2u=mulPos(uu,rs[2*(i-1)]) if 2*(i-1)<len(rs) else mulPos(uu,mulPos(qq,qq))
        c=[]
        for j in range(n+1):
            cc=mulPos(b[j],rs[j])
            if j:cc=add(cc,mulPos(b[j-1],rs[j-1]))
            if j>=2:cc=add(cc,add(mulPos(q2u,mulPos(b[j-2],rs[j-2])),mulPos(t,mulPos(a[j-2],rs[2*(j-2)]))))
            c.append(cc)
        a,b=b,c
    return b

def edges_from_coeff(c):
    h=[ONE]
    for j in range(1,len(c)):
        hh=ZERO
        for i in range(1,j+1):
            v=mulI(c[i],h[j-i]);hh=add(hh,v) if i%2 else sub(hh,v)
        h.append(hh)
    return h

def exact_pf_rank(rp,up,d,n):
    c=coeff_rank(Fraction(rp,SCALE),Fraction(up,SCALE),d,n);h=[Fraction(1)];strict=True
    for j in range(1,n+1):
        hh=sum((-1)**(i-1)*c[i]*h[j-i] for i in range(1,j+1))
        if hh<0:return False,False
        if hh==0:strict=False
        h.append(hh)
    return True,strict

def point_pf_rank(rp,up,d,n):
    h=edges_from_coeff(c_rank_interval((rp,rp),(up,up),d,n))
    if any(v[1]<0 for v in h):return False,False
    if all(pos(v) for v in h):return True,True
    return exact_pf_rank(rp,up,d,n)

@lru_cache(maxsize=None)
def bracket_rank(rp,d,n):
    ok,strict=point_pf_rank(rp,SCALE,d,n)
    if ok:return SCALE,SCALE,strict
    lo=SCALE//16;hi=SCALE
    assert point_pf_rank(rp,lo,d,n)[0]
    while hi-lo>SCALE//(1<<28):
        mid=(lo+hi)//2
        if point_pf_rank(rp,mid,d,n)[0]:lo=mid
        else:hi=mid
    return lo,hi,False

class FiniteChecker:
    def __init__(self,n,M=8):
        self.n=n;self.M=M
        self.pp=[dense3(P[j]) for j in range(n+1)]
        self.pr=dense3(P[n].diff(r));self.pu=dense3(P[n].diff(u));self.pq=dense3(P[n].diff(Q))
        self.k=dense3(K[n]);self.kr=dense3(K[n].diff(r));self.ku=dense3(K[n].diff(u));self.kq=dense3(K[n].diff(Q))
        self.tail_cache={}
    def rank_box(self,x,d):
        # d=0 stands for all ranks D>=M.
        if d:
            z=pown(x,d-1);lam=scale(pown(x,d-2),d-1)
        else:
            z=(0,pown(x,self.M-1)[1]);lam=(0,scale(pown(x,self.M-2),self.M-1)[1])
        return z,lam
    def pf_tail(self,rp,up):
        x=(rp,rp);y=(up,up);z=self.rank_box(x,0)[0]
        if getattr(self,'last_rp',None)!=rp:
            self.last_rp=rp;self.point_poly={}
        for j in range(self.n,0,-1):
            if j not in self.point_poly:
                rows=[]
                for layer in self.pp[j]:
                    ll=[]
                    for row in layer:
                        a=b=0
                        for c in row:
                            a=((a*rp)>>BITS)+c;b=-((-(b*rp))>>BITS)+c
                        ll.append((a,b))
                    rows.append(ll)
                self.point_poly[j]=rows
            a=ZERO
            for layer in self.point_poly[j]:
                b=ZERO
                for c in layer:b=add(mulPos(b,y),c)
                a=add(mulPos(a,z),b)
            if a[1]<0:return -1
            if not pos(a):return 0
        return 1
    def bracket_tail(self,rp):
        if rp in self.tail_cache:return self.tail_cache[rp]
        if self.pf_tail(rp,SCALE)==1:
            v=SCALE,SCALE,True
        else:
            a,b,_=limit_bracket(rp,self.n)
            step=SCALE//(1<<23)
            lo=a;hi=b
            while self.pf_tail(rp,lo)!=1:
                lo=max(SCALE//16,a-step)
                if lo==SCALE//16 and self.pf_tail(rp,lo)!=1:raise RuntimeError('tail lower bracket')
                step*=2
            step=SCALE//(1<<23)
            while hi<SCALE and self.pf_tail(rp,hi)!=-1:
                hi=min(SCALE,b+step);step*=2
            v=lo,hi,False
        self.tail_cache[rp]=v;return v
    def bracket(self,rp,d):return bracket_rank(rp,d,self.n) if d else self.bracket_tail(rp)
    def interval_k(self,x,y,z):
        k=horner3(self.k,x,y,z)
        if nz(k):return k,None,None,None
        kr=horner3(self.kr,x,y,z);ku=horner3(self.ku,x,y,z);kq=horner3(self.kq,x,y,z)
        a=(x[0]+x[1])//2;b=(y[0]+y[1])//2;c=(z[0]+z[1])//2
        kc=horner3(self.k,(a,a),(b,b),(c,c))
        rad=add(add(mulI(kr,(x[0]-a,x[1]-a)),mulI(ku,(y[0]-b,y[1]-b))),mulI(kq,(z[0]-c,z[1]-c)))
        km=add(kc,rad)
        return (max(k[0],km[0]),min(k[1],km[1])),kr,ku,kq
    def endpoints(self,d):
        n=self.n;sw=n>=5 or (n==4 and d==4)
        for rp,sgn in [(SCALE//2,-1 if sw else 1)]+([(SCALE//4,1)] if sw else []):
            if d:
                a=self.bracket(rp,d);b=self.bracket(rp,d+1)
                if sgn>0:assert a[1]<b[0],('endpoint',n,d,rp,sgn,a,b)
                else:assert b[1]<a[0],('endpoint',n,d,rp,sgn,a,b)
            else:
                a=self.bracket(rp,d);assert a[1]<SCALE
                k,*_=self.interval_k((rp,rp),a[:2],self.rank_box((rp,rp),d)[0])
                assert pos(k) if sgn>0 else k[1]<0,('tail endpoint',n,rp,sgn,k)
    def run(self,d,limit=500000):
        self.endpoints(d);n=self.n;sw=n>=5 or (n==4 and d==4)
        def pair(rp):return (self.bracket(rp,d),self.bracket(rp,d+1) if d else self.bracket(rp,0))
        left=SCALE//16;right=SCALE//2
        stack=[(left,right,pair(left),pair(right),0)]
        counts=[0,0,0,0,0];depthmax=0;start=time.monotonic()
        while stack:
            l,h,al,ah,depth=stack.pop();counts[0]+=1;depthmax=max(depth,depthmax)
            if counts[0]>limit:raise RuntimeError('box budget')
            if ah[0][2] or ah[1][2]:counts[1]+=1;continue
            x=l,h;y=max(ah[0][0],ah[1][0]),min(al[0][1],al[1][1])
            if y[0]>y[1]:counts[2]+=1;continue
            z,lam=self.rank_box(x,d)
            k,kr,ku,kq=self.interval_k(x,y,z)
            if nz(k):counts[3]+=1;continue
            if sw:
                if kr is None:kr=horner3(self.kr,x,y,z);ku=horner3(self.ku,x,y,z);kq=horner3(self.kq,x,y,z)
                pr=horner3(self.pr,x,y,z);pu=horner3(self.pu,x,y,z);pq=horner3(self.pq,x,y,z)
                krt=add(kr,mulI(lam,kq));prt=add(pr,mulI(lam,pq))
                J=sub(mulI(krt,pu),mulI(ku,prt))
                if pos(J):
                    zg=(mulPos(x,z)[0],z[1]);z2=mulPos(mulPos(x,x),z)
                    kd=horner3(self.kq,x,y,zg)
                    if n==4 or (kd[1]<0 and all(pos(horner3(self.pp[j],x,y,z2)) for j in range(n-1,0,-1))):
                        counts[4]+=1;continue
            mid=(l+h)//2
            if depth>=35 or mid==l:raise RuntimeError(('failed box',n,d,depth,tuple(a/SCALE for a in x),tuple(a/SCALE for a in y),tuple(a/SCALE for a in k)))
            am=pair(mid)
            stack.append((mid,h,am,ah,depth+1));stack.append((l,mid,al,am,depth+1))
        assert sum(counts[1:])==(counts[0]+1)//2
        if sw:assert counts[4]>0
        print('FINITE PASS',n,d if d else 'tail>='+str(self.M),*counts,'depth',depthmax,'secs',round(time.monotonic()-start,2),flush=True)

def exceptional_bracket():
    lo=SCALE//4;hi=SCALE//2
    for _ in range(24):
        md=(lo+hi)//2;a=bracket_rank(md,4,4);b=bracket_rank(md,5,4)
        if a[1]<b[0]:lo=md
        elif b[1]<a[0]:hi=md
        else:break
    print('PF4 exceptional q bracket / 10^6:',10**6*SCALE//hi,-((-10**6*SCALE)//lo),flush=True)

if __name__=='__main__':
 M=int(sys.argv[2]) if len(sys.argv)>2 else 8
 assert 4<M
 Rlist=[N] if len(sys.argv)<4 or sys.argv[3]!='all' else range(4,N+1)
 for n in Rlist:
    c=FiniteChecker(n,M)
    for d in list(map(int,os.environ.get("PF_D","").split(","))) if os.environ.get("PF_D") else list(range(4,M))+[0]:c.run(d)
    if n==4:exceptional_bracket()
