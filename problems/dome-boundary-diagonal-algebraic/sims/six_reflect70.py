#!/usr/bin/env python3
"""Exact I=6 coordinate-reflection and circle certificates (Agent 70).
A37's canonical enumeration, noncoincidence and distance propagation are reused.
Every arithmetic operation is exact; only real-nonzero homogeneous factors are canceled.
"""
from collections import Counter
from functools import lru_cache
from sympy.polys.rings import ring
from sympy.polys.domains import QQ, GF
from six_depend37 import CASES,geometry,prop
from cert_gb import certify
import sys

Z=(0,)*4
class Base:
 def __init__(self,kind,num):
    self.E,self.N,self.dep=geometry(CASES[kind][num]); self.D=prop(self.E,self.dep)
    R,*t=ring('t0,t1,t2,t3',QQ,'grevlex'); self.R=R; self.t=t
    self.d=[1+x*x for x in t]+[R.one]*4
    self.M=[(-5,10,5),(5,10,5),(5,-10,5),(-5,-10,5),(-10,0,0),(0,20,10),(10,0,0),(0,-20,10)]
    U=[(30,0,-10),(-30,0,-10),(-30,8,6),(30,8,6)]
    V=[(15,-10,15),(-15,-10,15),(15,6,17),(-15,6,17)]
    self.U=[tuple(U[i][j]*(1-t[i]*t[i])+2*V[i][j]*t[i] for j in range(3)) for i in range(4)]+[(R.zero,)*3]*4
    self.factors=[(d,tuple(2*(i==j) for j in range(4))) for i,d in enumerate(self.d[:4])]
    self.polys=[];self.keys=set()
    # distances evaluated before building equations so denominators are available to primitive reducer
    for pair in self.D:self.frac(pair)
 def dot(self,a,b):return sum(x*y*k for x,y,k in zip(a,b,(1,3,3)))
 @lru_cache(None)
 def dist(self,i,j):
    d,e=self.d[i],self.d[j];U,V=self.U[i],self.U[j];w=tuple(a-b for a,b in zip(self.M[i],self.M[j]))
    return ((self.dot(w,w)+1200*((i<4)+(j<4)))*d*e+2*self.dot(w,U)*e-2*self.dot(w,V)*d-2*self.dot(U,V))/1600
 def factor(self,f,deg):
    # normalize scalar to make equivalent denominator factors share a key
    c=f.LC; f=f/c
    for i,(g,d) in enumerate(self.factors):
        if g==f and d==deg:return i,c
    self.factors.append((f,deg));return len(self.factors)-1,c
 def degree(self,fs):return tuple(sum(self.factors[i][1][j]*n for i,n in fs.items()) for j in range(4))
 def product(self,fs):
    out=self.R.one
    for i,n in fs.items():out*=self.factors[i][0]**n
    return out
 @lru_cache(None)
 def frac(self,pair):
    a,flip=self.D[pair];i,j=a
    if a in self.E:n,fs=self.R.one,Counter()
    else:
        assert j<8
        n=self.dist(i,j);fs=Counter(k for k in (i,j) if k<4)
    if flip:
        d=self.product(fs);g=4*d-n;n=12*d-4*n;deg=self.degree(fs)
        # cancel factors known nonzero (entire d_i)
        for k,m in list(fs.items()):
            v,w=self.factors[k]
            for _ in range(m):
                ng,r=g.div(v)
                if r:break
                nn,r=n.div(v)
                if r:break
                g,n=ng,nn;deg=tuple(a-b for a,b in zip(deg,w))
        k,c=self.factor(g,deg);n=n/c;fs=Counter({k:1})
    return n,fs
 def add(self,f,deg,label):
    f=self.R(f)
    if not f:return
    deg=list(deg)
    # remove d_i and every denominator of propagated distances, each known nonzero in real solution
    for g,d in self.factors:
        if g.is_ground and not any(d):continue
        while all(a>=b for a,b in zip(deg,d)):
            h,r=f.div(g)
            if r:break
            if any(max((e[i] for e in h),default=0)>deg[i]-d[i] for i in range(4)):break
            f=h;deg=[a-b for a,b in zip(deg,d)]
    assert all(all(x<=y for x,y in zip(e,deg)) for e in f),(label,deg,f)
    # primitive integer equation, avoids false loss of content in mod p
    _,f=f.clear_denoms();gcd=0
    import math
    for c in f.values():gcd=math.gcd(gcd,int(c))
    f=f/gcd
    if f.LC<0:f=-f
    key=(tuple(deg),f)
    if key not in self.keys:self.keys.add(key);self.polys.append((label,f,tuple(deg)))
 def init(self):
    for i,j in sorted(self.E):
        if j<4:self.add(self.dist(i,j)-self.d[i]*self.d[j],tuple(2*(k in (i,j)) for k in range(4)),f'E{i}{j}')
    for i,a,b in self.dep:
        if a not in self.D or b not in self.D:continue
        n,fs=self.frac(a);m,gs=self.frac(b);d,e=self.product(fs),self.product(gs)
        self.add((4*d-n)*(4*e-m)-4*d*e,self.degree(fs+gs),f'D{i}')
 def chart(self,p,mask):
    R,*_=ring('t0,t1,t2,t3',GF(p),'grevlex');out=[]
    for label,f,d in self.polys:
        # x_i=0,y_i=1 picks precisely the nominal homogeneous top coefficient
        g=R.from_dict({tuple(0 if mask>>i&1 else x for i,x in enumerate(e)):int(c)%p for e,c in f.items() if all(not mask>>i&1 or x==d[i] for i,x in enumerate(e))})
        if g:out.append(g)
    return out

class Frac:
 def __init__(self,S,n,fs=None):
    self.S=S;self.n=S.R(n);self.fs=Counter() if fs is None else +fs
    if not self.n:self.fs.clear();return
    # Homogeneous cancellation of certified-nonzero denominator factors.
    deg=list(S.degree(self.fs))
    for i,k in list(self.fs.items()):
        g,d=S.factors[i]
        for _ in range(k):
            h,r=self.n.div(g)
            if r or any(max((e[j] for e in h),default=0)>deg[j]-d[j] for j in range(4)):break
            self.n=h;self.fs[i]-=1;deg=[a-b for a,b in zip(deg,d)]
    self.fs=+self.fs
    assert all(all(a<=b for a,b in zip(e,deg)) for e in self.n)
 def lift(self,x):return x if isinstance(x,Frac) else Frac(self.S,x)
 def __neg__(self):return Frac(self.S,-self.n,self.fs)
 def __add__(self,x):
    x=self.lift(x);fs=self.fs|x.fs
    return Frac(self.S,self.n*self.S.product(fs-self.fs)+x.n*self.S.product(fs-x.fs),fs)
 def __radd__(self,x):return self+x
 def __sub__(self,x):return self+-self.lift(x)
 def __rsub__(self,x):return self.lift(x)+-self
 def __mul__(self,x):
    x=self.lift(x);return Frac(self.S,self.n*x.n,self.fs+x.fs)
 def __rmul__(self,x):return self*x
 def inv(self):
    assert self.n
    k,c=self.S.factor(self.n,self.S.degree(self.fs));return Frac(self.S,self.S.product(self.fs)/c,Counter({k:1}))
 def __truediv__(self,x):return self*self.lift(x).inv()
 def __repr__(self):return str((len(self.n),self.fs))

class System(Base):
 def __init__(self,kind,num,maxmoves=2):
    super().__init__(kind,num)
    self.P={i:[Frac(self,self.M[i][j]*self.d[i]+self.U[i][j],Counter([i] if i<4 else [])) for j in range(3)] for i in range(8)}
    self.origin={};self.moves=[]
    while True:
        old=len(self.P)
        for v,p,q in self.dep:
            if v not in self.P or len(self.moves)>=maxmoves:continue
            for a,b in [(p,q),(q,p)]:
                if len(self.moves)>=maxmoves or not set(a)<=self.P.keys() or len(set(b)-self.P.keys())!=1:continue
                h=next(iter(set(b)-self.P.keys()));w=next(iter(set(b)&self.P.keys()))
                u=self.distance(*a);g=(4-u).inv()
                V,P,Q,W=[self.P[k] for k in (v,*a,w)]
                self.P[h]=[2*x-y+2*(p+q-2*x)*g for x,y,p,q in zip(V,W,P,Q)]
                self.origin[h]=v;self.moves.append((h,v,a,w))
        if len(self.P)==old:break
 def distance(self,i,j):
    a=tuple(sorted((i,j)))
    if a in self.D:
        n,fs=self.frac(a);return Frac(self,n,fs)
    return self.dot([a-b for a,b in zip(self.P[i],self.P[j])],[a-b for a,b in zip(self.P[i],self.P[j])])*QQ(1,1600)
 def eq(self,f,label):self.add(f.n,self.degree(f.fs),label)
 def dotpos(self,i,j):return self.dot(self.P[i],self.P[j])
 def edges(self):
    for i,j in sorted(self.E):
        if j<8 or not {i,j}<=self.P.keys():continue
        # subtract a known unit equation at the reflection center of each constructed vertex
        w=self.origin[j];c=self.dotpos(j,w)*2-self.dotpos(w,w)
        if i<8:
            f=c-2*self.dotpos(i,j)+self.dotpos(i,i)
        else:
            v=self.origin[i];f=c+2*self.dotpos(i,v)-self.dotpos(v,v)-2*self.dotpos(i,j)+1600
        self.eq(f,f'R{i}{j}')
 def reflections(self):
    for v,p,q in self.dep:
        # If both opposite pairs are known, use the scalar relation even when v is unknown.
        if set(p+q)<=self.P.keys():
            u=self.distance(*p);w=self.distance(*q);self.eq((4-u)*(4-w)-4,f'G{v}')
        # The full vector identity, including those not used in construction.
        if {v,*p,*q}<=self.P.keys():
            for a,b in [(p,q),(q,p)]:
                g=4-self.distance(*a)
                for k in range(3):
                    f=g*(self.P[b[0]][k]+self.P[b[1]][k]-2*self.P[v][k])-2*(self.P[a[0]][k]+self.P[a[1]][k]-2*self.P[v][k])
                    self.eq(f,f'V{v}{a[0]}{k}')
 def distances_check(self):
    for i,j in self.D:
        if j<8 or (i,j) in self.E or not {i,j}<=self.P.keys():continue
        # difference of squared distances without squaring constructed point
        assert i<8
        w=self.origin[j];u=self.distance(i,j)
        self.eq(2*self.dotpos(j,w)-self.dotpos(w,w)-2*self.dotpos(i,j)+self.dotpos(i,i)+1600*(1-u),f'F{i}{j}')

def circle_system(num):
    S=System('one',num,0);S.init()
    O=4 if num==2 else 5
    a,b=(0,3) if num==2 else (0,1)
    assert set(S.N[8])=={a,b,O,9} and set(S.N[9])=={0,1,2,3,8}
    p,r,A=[S.P[i] for i in (a,b,O)]
    u=S.distance(a,b);v=S.distance(O,9) # propagated f(u)
    C=1-2*v/(4-u)
    m=[(x+y)*QQ(1,2) for x,y in zip(p,r)];w=[x-y for x,y in zip(A,m)];e=[x-y for x,y in zip(r,p)]
    # scaled q-metric cross product, orthogonal to e,w with q(n)=q(e)q(w)
    n=[3*(e[1]*w[2]-e[2]*w[1]),e[2]*w[0]-e[0]*w[2],e[0]*w[1]-e[1]*w[0]]
    K=[x+C*y for x,y in zip(m,w)]
    B2=(1-C*C)/(1600*u)
    LH=[]
    for i in (k for k in range(4) if k not in (a,b)):
        X=S.P[i];d=[x-y for x,y in zip(X,p)]
        L=2*S.dot(K,d)-S.dot(X,X)+S.dot(p,p)
        H=2*S.dot(n,d)
        LH.append((L,H));S.eq(L*L-B2*H*H,f'circle{i}')
    (L,H),(l,h)=LH;S.eq(L*h-l*H,'circle-cross')
    return S

CASES70=[('adj',n,11 if n in (7,8) else 7) for n in (1,4,5,6,7,8,10,11,12)]+[('one',n,7) for n in (1,2,4,5)]
def replay(selected=None):
    charts=nodes=terms=0
    for kind,num,p in CASES70:
        if selected is not None and (kind,num)!=selected:continue
        if kind=='one' and num in (2,4):S=circle_system(num)
        else:
            S=System(kind,num,1 if kind=='adj' and num in (4,6,8,11) else 2)
            S.init();S.edges();S.reflections();S.distances_check()
        N=T=0
        for m in range(16):
            fs=S.chart(p,m)
            n,t,_=certify(p,4,[{e:int(c)%p for e,c in f.items()} for f in fs],[{Z:1}])
            N+=n;T+=t;charts+=1
        nodes+=N;terms+=T
        print(kind,num,p,'PASS',N,T,flush=True)
    assert charts==(208 if selected is None else 16)
    print('TOTAL',charts,nodes,terms,flush=True)
if __name__=='__main__':replay((sys.argv[1],int(sys.argv[2])) if len(sys.argv)>1 else None)
