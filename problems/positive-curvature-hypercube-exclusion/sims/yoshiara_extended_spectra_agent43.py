#!/usr/bin/env python3
"""Exact all-e Yoshiara spectra for (2,7), (4,7), and (3,8).
Uses bit-plane polynomial arithmetic (Agent6), accelerated by byte-block
reduction and cached scalar multiples, and canonical projective/Frobenius orbits.
Standard library only. Run --help for selectable stages/representatives.
"""
from math import gcd
from collections import deque
import argparse,time
from yoshiara_cycle_spectrum_agent6 import Ring as BaseRing,poly

class Ring(BaseRing):
    def __init__(self,r):
        super().__init__(r)
        self.invs=[0]+[self.pow(i,self.Q-2) for i in range(1,self.Q)]
    def coeff(self,a,d):return sum(((x>>d)&1)<<i for i,x in enumerate(a))
    def monic(self,a):
        c=self.lead(a)
        return a if c<2 else self.scalar(a,self.invs[c])
    def modpoly(self,a,b):
        d=self.deg(b)
        if d<0:raise ZeroDivisionError
        b=self.monic(b)
        M={1:b}
        a=list(a)
        while True:
            top=max(map(int.bit_length,a))-1
            if top<d:return tuple(a)
            c=self.coeff(a,top);s=top-d
            if c not in M:M[c]=self.scalar(b,c)
            a=[x^(y<<s) for x,y in zip(a,M[c])]

def a_orbit(R,a):
    seen={a};todo=[a]
    while todo:
        b=todo.pop()
        for c in [R.mul(b,b),R.pow(b,R.Q-2),R.mul(b,R.pow(b^1,R.Q-2))]:
            if c not in seen:seen.add(c);todo.append(c)
    return seen

class Reducer:
    def __init__(self,R,p,width=8):
        self.R=R; self.d=R.deg(p);self.w=width; self.mask=(1<<width)-1
        p=R.monic(p);d=self.d
        bases=[]
        for j in range(width):
            v=R.sparse([(1,d+j)])
            bases.append(R.add(v,R.modpoly(v,p)))
        tabs=[]
        for i in range(R.r):
            tv=[R.zero]
            for b in bases:
                c=R.scalar(b,1<<i)
                tv += [R.add(v,c) for v in tv]
            tabs.append(tv)
        self.tabs=tabs
    def __call__(self,a):
        d=self.d;w=self.w;mask=self.mask;tabs=self.tabs;r=self.R.r
        while True:
            top=max(map(int.bit_length,a))-1
            if top<d:return a
            s=max(0,top-d-w+1);k=d+s
            ts=[tab[(x>>k)&mask] for x,tab in zip(a,tabs)]
            v=[0]*r
            for t in ts:
                for i,x in enumerate(t):v[i]^=x
            a=tuple(x^(y<<s) for x,y in zip(a,v))

class Field:
    def __init__(self,R,p):
        self.R=R;self.p=p;self.d=R.deg(p);self.e=R.r*self.d;self.red=Reducer(R,p)
        self.zero=R.zero;self.one=R.one;self.X=R.X
    def const(self,a):return self.R.sparse([(a,0)])
    def add(self,a,b):return self.R.add(a,b)
    def mul(self,a,b):return self.red(self.R.product(a,b))
    def sq(self,a):return self.red(self.R.square(a))
    def scale(self,a,k):return self.R.scalar(a,k)
    def pow(self,a,n):
        y=self.one
        while n:
            if n&1:y=self.mul(y,a)
            n>>=1;a=self.sq(a)
        return y
    def div(self,a,b):return self.mul(a,self.inv(b))
    def is_irreducible(self):
        d=self.d; n=d;pr=[]
        for k in range(2,d+1):
            if n%k==0:
                pr.append(k)
                while n%k==0:n//=k
        z=self.X
        for i in range(1,d+1):
            for k in range(self.R.r):z=self.sq(z)
            if i in [d//k for k in pr]:assert self.R.deg(self.R.gcd(self.p,self.add(z,self.X)))==0
        assert z==self.X
    def rank(self,rows):
        R=self.R;basis={}
        for v in rows:
            while any(v):
                k=R.deg(v);z=R.lead(v)
                if k not in basis:
                    basis[k]=R.scalar(v,R.pow(z,R.Q-2));break
                v=R.add(v,R.scalar(basis[k],z))
        return len(basis)

def canonical_nine(F,t,a):
    R=F.R;d=R.pow(a,R.Q-2);D=F.const(d)
    return {F.add(t,F.one),F.sq(t),F.inv(t),F.div(t,F.add(t,F.one)),D,F.scale(t,a),F.scale(F.add(F.scale(t,a),F.one),R.pow(a^1,R.Q-2)),F.div(F.scale(t,a^1),F.add(F.scale(t,a),F.one)),F.pow(t,1<<(F.e-1))}

class FastField(Field):
 def __init__(self,R,p):
  super().__init__(R,p);self.mask=(1<<self.d)-1;self.bytes=(self.e+7)//8
 def pack(self,a):return sum(x<<(i*self.d) for i,x in enumerate(a))
 def unpack(self,a):return tuple((a>>(i*self.d))&self.mask for i in range(self.R.r))
 def linear(self,cols):
  tables=[]
  for i in range(0,self.e,8):
   tab=[0]
   for c in cols[i:i+8]:tab += [x^c for x in tab]
   tables.append(tab)
  def fn(v):
   z=0
   for tab,k in zip(tables,v):z^=tab[k]
   return z
  return fn
 def mapmul(self,a):
  R=self.R;cols=[0]*self.e;v=a
  for j in range(self.d):
   for i in range(R.r):cols[i*self.d+j]=self.pack(R.scalar(v,1<<i))
   v=self.red(tuple(x<<1 for x in v))
  return self.linear(cols)
 def mapsquare(self):
  R=self.R;cols=[0]*self.e;v=self.one
  for j in range(self.d):
   for i in range(R.r):cols[i*self.d+j]=self.pack(R.scalar(v,R.mul(1<<i,1<<i)))
   v=self.red(tuple(x<<2 for x in v))
  return self.linear(cols)
 def divrem(self,a,b):
  R=self.R;d=R.deg(b);bl=R.lead(b);iv=R.invs[bl];b=R.scalar(b,iv)
  M={1:b};q=[0]*R.r;a=list(a)
  while True:
   top=max(map(int.bit_length,a))-1
   if top<d:return tuple(q),tuple(a)
   c=R.coeff(a,top);s=top-d
   if c not in M:M[c]=R.scalar(b,c)
   a=[x^(y<<s) for x,y in zip(a,M[c])];cc=R.mul(c,iv)
   for i in range(R.r):
    if cc>>i&1:q[i]^=1<<s
 def inv(self,a):
  assert any(a);R=self.R;r0,r1=self.p,a;s0,s1=self.zero,self.one
  while any(r1):
   q,r=self.divrem(r0,r1);r0,r1=r1,r;s0,s1=s1,R.add(s0,R.product(q,s1))
  assert R.deg(r0)==0
  z=self.red(R.scalar(s0,R.invs[R.lead(r0)]));assert self.mul(a,z)==self.one
  return z

def projective(F,t,x,a):
 R=F.R;O={t:(x,a)};todo=deque([t])
 while todo:
  t=todo.popleft();x,a=O[t];iv=R.invs[a];R0=1^a
  gen=[(F.add(t,F.one),F.div(F.scale(x,R0),F.add(F.scale(x,a),F.one)),R.mul(a,R.invs[R0])),(F.inv(t),F.inv(x),iv),(F.scale(t,a),F.scale(x,a),iv)]
  for u,v,b in gen:
   if u in O:assert O[u]==(v,b)
   else:O[u]=(v,b);todo.append(u)
 assert len(O)==24,len(O)
 return O

def make_orbit(m,h,r,a,p,expected):
 R=Ring(r);F=FastField(R,p);start=time.monotonic();F.is_irreducible();assert not any(F.red(poly(R,m,h,a)))
 print('Rabin and P check',time.monotonic()-start,flush=True)
 t=F.pow(F.X,(1<<m)-1);x=F.pow(F.X,(1<<h)-1)
 assert t not in [F.zero,F.one] and F.pow(t,R.Q)!=t and F.add(F.scale(x,a),F.one)!=F.zero
 P=projective(F,t,x,a);fsq=F.mapsquare();print('projective and square table',time.monotonic()-start,flush=True)
 O={};reps=[]
 for t,(x,a) in P.items():
  ti=F.pack(t)
  if ti in O:assert O[ti]==a;continue
  reps.append((t,x,a));v=ti;b=a;n=0
  while v not in O:
   O[v]=b;v=fsq(v.to_bytes(F.bytes,'little'));b=R.mul(b,b);n+=1
  assert v==ti and b==a and n==F.e,(n,F.e)
 assert len(O)==expected,(len(O),expected)
 print('orbit',len(O),'reps',len(reps),'elapsed',time.monotonic()-start,flush=True)
 return O,reps

def check_reps(m,h,r,p,O,reps,start=0,stop=None):
 R=Ring(r);F=FastField(R,p);S=O.copy()
 for z in range(2,R.Q):S[F.pack(F.const(z))]=R.pow(z,R.Q-3)
 bs=[(u,u.to_bytes(F.bytes,'little'),b) for u,b in S.items()]
 for i,(t,x,a) in enumerate(reps[start:stop],start):
  ts=time.monotonic();lam=F.pow(t,(1<<h)-1);tx=F.mul(t,x);ltx=F.mul(lam,tx)
  V=[ltx,t,x,F.inv(lam),tx,F.one];M=[F.one,t,x,F.mul(lam,t),F.mul(lam,x),ltx]
  rank=(F.rank(V),F.rank([V[j] for j in [0,3,4,5]]),F.rank(M))
  can={F.pack(u) for u in canonical_nine(F,t,a)};assert len(can)==9
  it=F.inv(t);i1t=F.inv(F.add(t,F.one));fm=F.mapmul(it);ti=F.pack(t);cons=set();comp=set();allrat=0
  for u,ub,b in bs:
   if u==ti:continue
   v=fm(ub)
   if v not in S:continue
   allrat+=1;c=S[v]
   if b==R.mul(a,c):cons.add(u)
   if F.pack(F.mul(F.add(F.unpack(u),F.one),i1t)) in S:comp.add(u)
  print('rep',i,'rank',rank,'ratio',allrat,'consistent',len(cons),'compatible',len(comp),'extra',len(comp-can),'seconds',round(time.monotonic()-ts,2),flush=True)
  assert allrat==9 and can==cons==comp,(i,len(cons),len(comp),len(can))
  assert rank==(5,4,5 if F.d==5 else 6),rank
 return len(reps) if stop is None else min(stop,len(reps))

DDF = [
 (2,7,5,2,891,[(1,3),(2,2),(7,36),(49,4),(72,2),(146,2)]),
 (4,7,3,2,3951,[(1,3),(2,2),(4,6),(7,36),(17,4),(19,4),(22,6),(848,4)]),
 (3,8,5,2,3831,[(1,3),(2,2),(3,4),(4,14),(5,4),(6,2),(8,60),(539,4),(544,2)]),
]
BRANCHES = [
 (4,7,3,2,17,408,[4,5,1,1,4,5,3,4,0,1,6,2,6,4,3,4,3,1]),
 (4,7,3,2,19,456,[1,4,1,7,1,2,7,1,2,0,6,4,4,1,7,3,5,2,5,1]),
 (3,8,5,2,5,600,[23,23,25,25,4,1]),
 (3,8,5,2,539,64680,[15,27,11,20,17,11,2,25,30,31,9,13,22,23,26,23,9,17,24,1,28,17,1,1,3,24,19,3,15,10,31,19,16,20,10,3,31,16,9,17,9,21,3,19,6,24,16,15,2,31,9,29,17,22,28,25,13,14,9,11,7,16,10,20,6,21,16,11,11,8,6,2,24,5,23,5,5,26,31,18,9,15,27,30,11,0,1,0,29,15,7,18,7,17,10,3,0,22,28,29,10,28,28,3,24,20,12,20,2,23,21,12,16,3,3,28,28,6,25,17,2,22,9,29,27,11,3,22,5,27,19,27,31,27,11,22,30,6,16,23,31,29,2,8,20,24,7,22,4,23,26,29,27,26,21,22,9,29,28,15,12,4,16,14,29,4,18,9,2,31,18,1,10,28,3,0,15,13,6,14,4,25,14,21,8,2,21,31,29,11,6,3,1,17,20,21,14,14,23,2,13,29,22,13,10,6,15,26,20,15,28,1,11,8,4,0,12,17,9,24,18,8,7,16,11,13,23,13,11,16,1,20,9,24,31,1,27,6,27,20,22,11,15,28,24,5,17,31,19,2,11,22,8,23,29,27,30,7,8,8,16,0,26,7,25,26,18,19,6,1,27,2,3,30,7,6,1,8,22,23,2,26,24,26,22,12,11,24,15,8,13,12,29,10,23,6,18,19,7,19,19,24,1,31,8,14,19,9,25,11,21,16,20,29,20,0,11,17,20,27,31,8,7,17,3,25,4,6,8,1,28,31,16,3,6,30,28,0,7,29,6,22,31,5,3,3,13,0,22,1,3,1,9,11,21,16,16,28,20,16,8,5,17,3,15,20,17,5,9,22,9,16,25,14,29,4,5,7,22,30,16,17,9,17,28,6,24,4,1,22,8,14,14,12,27,3,28,20,25,0,17,22,0,15,18,12,27,8,29,30,31,5,26,9,29,11,2,21,11,16,16,7,21,22,5,21,31,7,2,7,0,31,21,22,7,1,4,17,12,18,30,19,19,17,16,15,20,6,10,19,19,2,3,12,13,6,4,19,25,23,12,26,0,20,3,10,13,4,1,3,25,23,15,3,22,31,30,8,18,30,31,0,25,28,21,17,25,24,5,21,4,12,27,18,0,14,23,28,4,26,31,22,18,1,19,5,16,27,9,12,25,28,21,19,13,7,0,20,24,11,30,16,24,0,25,7,20,23,9,19,1,3,5,12,22,25,6,9,13,1]),
]

def verify_ddf(m,h,r,a,expected_degree,expected):
 R=Ring(r);assert R.mod=={3:11,5:37}[r]
 assert a_orbit(R,a)==set(range(2,R.Q))
 p=R.squarefree(poly(R,m,h,a));degree=R.deg(p);d=1;u=R.X;got=[];red=Reducer(R,p)
 while R.deg(p)>=2*d:
  for _ in range(r):u=red(R.square(u))
  g=R.gcd(p,R.add(u,R.X));gd=R.deg(g)
  if gd:
   assert gd%d==0;got.append((d,gd//d));p=R.div(p,g)
   if R.deg(p):red=Reducer(R,p);u=red(u)
  d+=1
 if R.deg(p)>0:got.append((R.deg(p),1))
 assert degree==expected_degree and got==expected and sum(d*n for d,n in got)==degree,(m,h,degree,got)
 admissible=[(d,n) for d,n in got if d>1 and gcd(r*d,m*h)==1 and gcd(r*d,h-m)==r]
 assert admissible=={(2,7):[],(4,7):[(17,4),(19,4)],(3,8):[(5,4),(539,4)]}[m,h]
 print('DDF PASS',m,h,'raddeg',degree,'degrees',got,'admissible',admissible,flush=True)

def run_branch(m,h,r,a,d,expected,cs,start=0,stop=None):
 R=Ring(r);p=R.sparse([(a,i) for i,a in enumerate(cs)]);assert R.deg(p)==d
 O,reps=make_orbit(m,h,r,a,p,expected)
 assert len(reps)==expected//(r*d)
 check_reps(m,h,r,p,O,reps,start,stop)
 print('BRANCH PASS',m,h,d,'checked representatives',start,stop if stop is not None else len(reps),flush=True)

if __name__=='__main__':
 ap=argparse.ArgumentParser(description=__doc__);ap.add_argument('--ddf-only',action='store_true');ap.add_argument('--branches-only',action='store_true');ap.add_argument('--branch',type=int,choices=[5,17,19,539]);ap.add_argument('--start',type=int,default=0);ap.add_argument('--stop',type=int);args=ap.parse_args()
 if not args.branches_only and args.branch is None:
  for row in DDF:verify_ddf(*row)
 if not args.ddf_only:
  for row in BRANCHES:
   if args.branch is None or row[4]==args.branch:run_branch(*row,start=args.start,stop=args.stop)
 assert gcd(17,19)==gcd(5,539)==1
 print('Selected exact checks PASS')
