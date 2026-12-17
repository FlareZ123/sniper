"""Exact rational dual bounds for actual short-scale masks.
Numerical LP proposes witnesses only. Every exclusion/forcing has exact dual verification.
"""
from awan89_dual import *
from awan89_small import det,neg,cross_sign
from itertools import product
from functools import cmp_to_key
from collections import Counter
from pathlib import Path
import numpy as np
from scipy.optimize import linprog
import fast109 as fast
import top_fan119 as t
import weighted109 as w
import subprocess,sys,time,json

def contexts(p,q):
    rays=[(1,0)]+sorted(signedpath(p)|signedpath(q)|{(0,1)},key=cmp_to_key(cross_sign))
    M=len(rays);S=rays+[neg(f) for f in rays]
    Z=[(-a[1]-b[1],a[0]+b[0]) for a,b in zip(S,S[1:]+S[:1])]
    def crossing(p):
        a,b=signedparents(p)
        X=[z for z in Z if dot(z,a)>0>dot(z,b)]
        Y=[z for z in Z if dot(z,b)>0>dot(z,a)]
        assert len(X)==len(Y)==2
        return X,Y
    out=set()
    for z in product(*crossing(p),*crossing(q),Z):
        i=next(i for i in range(2*M) if dot(z[0],S[i])<0<dot(z[0],S[i-1]))
        O=(S+S)[i:i+M];a,b=O[0],O[-1];assert det(a,b)==1
        chart=lambda r:(det(r,b),det(a,r))
        P=tuple(map(chart,O));u,v=chart((1,0)),chart((0,1))
        zz=[(dot(r,a),dot(r,b)) for r in z]
        rep=[(1,1)]+[(-u[1]-v[1],u[0]+v[0]) for u,v in zip(P,P[1:])];rep+=[neg(r) for r in rep]
        def sig(r):return tuple(dot(r,t)>0 for t in P)
        si={sig(r):j for j,r in enumerate(rep)}
        ss=tuple(sorted({si[sig(r)] for r in zz}))
        out.add((P,ss,u,v))
    return out

def exact_dual(A,b,E,e,c,y,z,strict,strictx):
    y=[F(float(x)).limit_denominator(100000) for x in y]
    z=[F(float(x)).limit_denominator(100000) for x in z]
    if any(v>0 for v in y):return None
    slack=[F(c[j])-sum(F(int(a[j]))*v for a,v in zip(A,y))-sum(F(int(a[j]))*v for a,v in zip(E,z)) for j in range(len(c))]
    if any(v<0 for v in slack):return None
    val=sum(F(int(a))*v for a,v in zip(b,y))+sum(F(int(a))*v for a,v in zip(e,z))
    is_strict=any(s and v<0 for s,v in zip(strict,y)) or any(s and v>0 for s,v in zip(strictx,slack))
    return val,is_strict

class Model:
 def __init__(self,P,ss,u,v,ge,L,imp,on0,off0,cap=5):
    M=len(P);Z,B,T,SP,req=ge
    self.P,self.ss,self.u,self.v=P,ss,u,v
    self.d=2*len(ss)+1;d=self.d
    self.G=[g for j in ss for g in B[j]]
    self.A=[];self.b=[];self.strict=[];self.E=[];self.e=[]
    self.strictx=[True]*(d-1)+[False]
    self.H=np.array([0]*(d-1)+[1],dtype=np.int64)
    W=lambda r:np.array([abs(dot(r,g))for g in self.G]+[0],dtype=np.int64)
    self.W=W
    # W(r) upper bounds the row absolute weight for any r, and is exact for fan rays.
    self.eq([g[0]for g in self.G]+[0],0);self.eq([g[1]for g in self.G]+[0],0);self.eq(W(u),2)
    self.add(self.H,2*cap,True)
    self.add(W(u)-W(v))
    for j in range(-4,5):
      if j:self.add(W(v)-W((v[0]+j*u[0],v[1]+j*u[1])))
    for p in P:
      self.add(W(p)-self.H)
      if det(u,p):self.add(W(v)-W(p))
    for a,b in zip(SP,SP[1:]+SP[:1]):
      if any(dot(a,Z[j])>0>dot(b,Z[j]) for j in ss) and any(dot(b,Z[j])>0>dot(a,Z[j])for j in ss):
        self.add(self.H-W(a)-W(b),0,True)
    if any(dot(P[0],Z[j])>0 and dot(P[-1],Z[j])>0 for j in ss):self.add(self.H-W(P[0])-W(P[-1]),0,True)
    idx=[j for j in ss if j!=M];cuts=[]
    for f in L:
      a=[]
      for j in ss:
        if j==M:a.extend([0,0]);continue
        k=idx.index(j);a.extend(2*dot(f[2*k:2*k+2],g) for g in B[j])
      cuts.append(np.array(a+[-1],dtype=np.int64))
    self.cuts=cuts
    self.on,self.off=on0,off0;self.imp=imp;self.rev=[sum(1<<j for j,x in enumerate(imp) if x>>i&1)for i in range(len(L))]
    for i,c in enumerate(cuts):
      if on0>>i&1:self.add(c)
      if off0>>i&1:self.add(-c,0,True)
    self.ncalls=0
 def add(self,a,b=0,strict=False):self.A.append(tuple(map(int,a)));self.b.append(int(b));self.strict.append(strict)
 def eq(self,a,b):self.E.append(tuple(map(int,a)));self.e.append(int(b))
 def lower(self,c):
    self.ncalls+=1
    c=tuple(map(int,c));s=linprog(c,A_ub=self.A,b_ub=self.b,A_eq=self.E,b_eq=self.e,bounds=(0,None),method='highs')
    if s.status==2:return 'infeasible'
    if not s.success:return None
    return exact_dual(self.A,self.b,self.E,self.e,c,s.ineqlin.marginals,s.eqlin.marginals,self.strict,self.strictx)
 def infeasible_cert(self):
    A=np.array(self.A,dtype=np.int64);E=np.array(self.E,dtype=np.int64);b=np.array(self.b,dtype=np.int64);e=np.array(self.e,dtype=np.int64)
    m=len(b);n=len(e)
    # y=-lambda <=0, z free. seek A^T y + E^T z <=0, b.y+e.z>=1.
    G=np.concatenate([-A.T,E.T],axis=1);g=np.r_[b,-e]
    s=linprog(np.zeros(m+n),A_ub=np.vstack([G,g]),b_ub=[0]*self.d+[-1],bounds=[(0,None)]*m+[(None,None)]*n,method='highs')
    if not s.success:return False
    ans=exact_dual(self.A,self.b,self.E,self.e,[0]*self.d,-s.x[:m],s.x[m:],self.strict,self.strictx)
    return ans is not None and ans[0]>0
 def force(self,j,val):
    oldon,oldoff=self.on,self.off
    if val:self.on|=self.imp[j]
    else:self.off|=self.rev[j]
    if self.on&self.off:return False
    for k,c in enumerate(self.cuts):
      if ((self.on^oldon)>>k)&1:self.add(c)
      if ((self.off^oldoff)>>k)&1:self.add(-c,0,True)
    return True
 def prune(self):
    # First the minimal H; H<10 for actual cells.
    x=self.lower(self.H)
    if x=='infeasible' and self.infeasible_cert():return None,'infeasible'
    if isinstance(x,tuple) and x[0]>=10:return None,'scale'
    for j,c in enumerate(self.cuts):
      if ((self.on|self.off)>>j)&1:continue
      x=self.lower(c)
      if x=='infeasible':
        if self.infeasible_cert():return None,'infeasible'
      elif isinstance(x,tuple) and (x[0]>0 or (x[0]==0 and x[1])):
        if not self.force(j,False):return None,'conflict'
        continue
      y=self.lower(-c)
      if y=='infeasible':
        if self.infeasible_cert():return None,'infeasible'
      elif isinstance(y,tuple) and y[0]>=0:
        if not self.force(j,True):return None,'conflict'
    return (self.on,self.off),'kept'

def run(shards=1,shard=0):
    assert 0<=shard<shards
    start=time.time();left=residuals();ctx=set().union(*(contexts(p,q)for M,p,q in left))
    assert len(left)==14 and len(ctx)==4368 and len({(P,ss)for P,ss,u,v in ctx})==4368
    print('contexts',len(ctx),'supports',len({(P,ss)for P,ss,u,v in ctx}),flush=True)
    stat=Counter();blocks=[];dat=[];selected=sorted(ctx)[shard::shards]
    geom=lru_cache(None)(t.geom)
    for k,(P,ss,u,v) in enumerate(selected):
      ge=geom(P);assert ge is not None
      rec=fast.prepare(P,ss,ge)
      if rec is None:stat['prior_prune']+=1;continue
      L,co,imp,on0,off0=rec
      model=Model(P,ss,u,v,ge,L,imp,on0,off0)
      ans,reason=model.prune();stat[reason]+=1;stat['LPcalls']+=model.ncalls
      if ans is not None:
        on,off=ans;stat['before_unknown']+=len(L)-(on0|off0).bit_count();stat['after_unknown']+=len(L)-(on|off).bit_count()
        idx=len(dat);dat.append((P,ss,u,v,L,co));blocks.append(f'{idx} {len(L)} {len(L[0])} {on} {off}\n');blocks.extend(' '.join(map(str,(ip,c,*f)))+'\n'for f,c,ip in zip(L,co,imp))
      if (k+1)%100==0:print('PRUNE',shard,k+1,dict(stat),'secs',time.time()-start,flush=True)
    print('PRUNE_RESULT',shard,shards,dict(stat),'secs',time.time()-start,flush=True)
    binary=Path(fast.__file__).with_name('rank3_109');proc=subprocess.run([str(binary)],input=''.join(blocks),text=True,capture_output=True,check=True)
    st=Counter();bad=[];complete=set()
    for line in proc.stdout.splitlines():
      a=line.split()
      if a[0]=='T':
        _,idx,tot,r3,zero=a;idx=int(idx);assert idx not in complete and 0<=idx<len(dat);complete.add(idx)
        st['patterns']+=int(tot);st['rank3']+=int(r3);st['zero_support']+=int(zero)
      elif a[0]=='R':
        _,idx,on=a;P,ss,u,v,L,co=dat[int(idx)];on=int(on)
        fs={f:c for j,(f,c) in enumerate(zip(L,co))if c and on>>j&1};assert fs and w.rank_radical(fs)[0]<3
        cert=w.weighted_certificate(fs)
        if cert:st[cert]+=1;continue
        cat,x,y=t.criterion(fs)
        if cat=='collapse':st['collapse']+=1;continue
        if cat=='pair':
          rest={f:c for f,c in fs.items()if f not in(x,y)}
          if rest and t.nonzero_moment(rest):st['pair']+=1;continue
        if t.certificate(fs):st['geometric']+=1;continue
        st['unresolved']+=1;bad.append((P,ss,u,v,list(fs.items())))
      else:raise ValueError(line)
    assert len(complete)==len(dat)
    print('RESULT',shard,shards,dict(st),'elapsed',time.time()-start,flush=True)
    if bad:print('BAD',json.dumps(bad[:20]),flush=True)
    assert st['patterns']==sum(v for k,v in st.items()if k not in('patterns','zero_support'))
    assert not st['unresolved'] and not st['zero_support'],st
    return st
if __name__=='__main__':run(*map(int,sys.argv[1:]))
