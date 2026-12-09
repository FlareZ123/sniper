#!/usr/bin/env python3
"""Independent exact two-event sieve and fractional edge-partition duals.
Generate with numpy/scipy; --verify checks supplied integer duals (no LP solve).
The first-cover reduction varies the missing matching modulo automorphisms
of a fixed color, rather than orbiting colors under the missing matching.
"""
import argparse, itertools as it, json, math, time
from collections import defaultdict
from functools import lru_cache
import numpy as np
N=10; ALL=(1<<N)-1; E=list(it.combinations(range(N),2)); ID={e:i for i,e in enumerate(E)}
EV=[(1<<a)|(1<<b) for a,b in E]; EB=[1<<i for i in range(len(E))]
def eid(a,b):return ID[tuple(sorted((a,b))) ]
def mask(es):return sum(EB[e] for e in es)
def bits(m):
 while m:
  b=m&-m;yield b.bit_length()-1;m^=b
@lru_cache(None)
def partial_match(vs,k):
 if k==0:return ((),)
 if len(vs)<2*k:return ()
 a,*rest=vs;out=list(partial_match(tuple(rest),k))
 for b in rest:
  out.extend((eid(a,b),)+s for s in partial_match(tuple(x for x in rest if x!=b),k-1))
 return tuple(out)

def trans(m,p):return mask(eid(p[E[e][0]],p[E[e][1]]) for e in bits(m))
def perm_swap(a,b):
 p=list(range(N));p[a],p[b]=p[b],p[a];return p
def perm_exchange(aa,bb):
 p=list(range(N))
 for a,b in zip(aa,bb):p[a],p[b]=p[b],p[a]
 return p

def representatives(m,t):
 if t==0:
  ce=tuple(eid(i,i+1) for i in range(0,N,2));cent=0
  gens=[perm_swap(i,i+1) for i in range(0,N,2)]+[perm_exchange((i,i+1),(i+2,i+3)) for i in range(0,N-2,2)]
 else:
  ce=tuple(eid(a,b) for a,b in [(0,1),(0,2),(3,4),(3,5),(6,7),(8,9)]);cent=(1<<0)|(1<<3)
  gens=[perm_swap(1,2),perm_swap(4,5),perm_swap(6,7),perm_swap(8,9),perm_exchange((0,1,2),(3,4,5)),perm_exchange((6,7),(8,9))]
 cm=mask(ce);fm={mask(es) for es in partial_match(tuple(v for v in range(N) if not cent>>v&1),m) if not mask(es)&cm};out=[];total=len(fm)
 while fm:
  root=min(fm);fm.remove(root);Q=[root]
  for s in Q:
   for p in gens:
    r=trans(s,p)
    if r in fm:fm.remove(r);Q.append(r)
  # Canonical missing matching, transport X.
  seq=[v for e in bits(root) for v in E[e]];seq+= [v for v in range(N) if v not in seq]
  p=[seq.index(v) for v in range(N)];out.append((trans(cm,p),sum(1<<p[v] for v in bits(cent)),len(Q)))
 assert sum(x[2] for x in out)==total
 return out

def completions(m):
 fm=tuple(E[eid(2*i,2*i+1)] for i in range(m));P=np.zeros(1<<N,dtype=np.int64)
 @lru_cache(None)
 def count(vs,k):
  # Number of perfect matchings on vs vertices avoiding k disjoint forbidden edges.
  def df(j):return math.prod(range(1,j,2)) if j>=0 else 0
  return sum((-1)**i*math.comb(k,i)*df(vs-2*i) for i in range(k+1))
 for s in range(1<<N):
  if s.bit_count()%2:continue
  rem=ALL^s;k=sum((rem>>a&1) and (rem>>b&1) for a,b in fm)
  P[s]=count(rem.bit_count(),k)
 return P

def covers(m,t):
 F=mask(eid(2*i,2*i+1) for i in range(m));badcent=(1<<(2*m))-1;out=[]
 def rec(V,stars,es,C):
  if not V:
   if stars==0:out.append((tuple(sorted(es)),mask(es),C))
   return
  if V.bit_count()<stars*3 or (V.bit_count()-3*stars)%2:return
  u=(V&-V).bit_length()-1;W=V^(1<<u)
  for v in bits(W):
   e=eid(u,v)
   if not F&EB[e]:rec(W^(1<<v),stars,es+(e,),C)
  if stars:
   for v,w in it.combinations(bits(W),2):
    tri=(u,v,w)
    for a in tri:
     if badcent>>a&1:continue
     z=tuple(eid(a,b) for b in tri if a!=b)
     if mask(z)&F:continue
     rec(W^(1<<v)^(1<<w),stars-1,es+z,C|(1<<a))
 rec(ALL,2*t,(),0)
 assert len({x[1] for x in out})==len(out)
 return out

def subs(es):
 out=[]
 for r in range(2,len(es)+1):
  for s in it.combinations(es,r):
   V=0
   for e in s:
    if V&EV[e]:break
    V|=EV[e]
   else:out.append((V,(-1)**r*(r-1)))
 return out

def table(m):
 P=completions(m);types=[]
 for t in (0,1):
  C=covers(m,t);S=[subs(x[0]) for x in C];L=max((len(s) for s in S),default=1);W=np.zeros((len(C),L),dtype=np.int16);K=np.zeros((len(C),L),dtype=np.int8)
  for i,s in enumerate(S):
   for j,(v,c) in enumerate(s):W[i,j]=v;K[i,j]=c
  U=(P[W]*K).sum(axis=1);types.append(dict(C=C,W=W,K=K,U=U,masks=np.array([x[1] for x in C],dtype=np.int64),cent=np.array([x[2] for x in C],dtype=np.int16)))
 return P,types

def evaluate(m,t,X,P,T):
 xm,xc,_=X;xs=subs(tuple(bits(xm)));ux=sum(c*int(P[v]) for v,c in xs)
 coeff=np.zeros(1<<N,dtype=np.int64)
 # I(X,Y)=sum_{disjoint submatchings S,T} c_S*c_T*P[V(S) union V(T)]
 for v in range(1<<N):
  if v.bit_count()<4 or v.bit_count()%2:continue
  coeff[v]=sum(c*int(P[v|u]) for u,c in xs if not u&v)
 out=[]
 for z in range(2):
  d=T[z];ok=((d['masks']&xm)==0)&((d['cent']&xc)==0);ids=np.flatnonzero(ok)
  inter=(coeff[d['W'][ids]]*d['K'][ids]).sum(axis=1)
  assert (inter>=0).all()
  costs=7*inter-ux-d['U'][ids]
  out.append((ids,inter,costs))
 return ux,out

def main():
 p=argparse.ArgumentParser();p.add_argument('--verify');p.add_argument('--write');p.add_argument('--m',type=int);a=p.parse_args();cert=json.load(open(a.verify)) if a.verify else {};gen={};start=time.monotonic()
 if not a.verify:
  from scipy.optimize import linprog
  from scipy.sparse import coo_matrix
 for m in range(6) if a.m is None else [a.m]:
  P,T=table(m);b=5-m;A=8-b;reps=[representatives(m,t) if (A,b)[t] else [] for t in range(2)];mins=[10**9,10**9];umax=[int(max(d['U'],default=0)) for d in T];Lpair=[[10**9]*2 for _ in range(2)];maxzero=0;minpos=10**9
  for t in range(2):
   ntype=[A,b];ntype[t]-=1
   for xm,xc,orb in reps[t]:
    ux,out=evaluate(m,t,(xm,xc,orb),P,T);F=mask(eid(2*i,2*i+1) for i in range(m));left=list(bits(((1<<len(E))-1)&~(xm|F)));lookup={e:j for j,e in enumerate(left)};ne=len(left);nc=ne+2;rhs=[1]*ne+ntype;rows=[];cols=[];cost=[];j=0
    for z,(ids,inter,cs) in enumerate(out):
     if ntype[z]<=0:continue
     if len(inter):Lpair[t][z]=min(Lpair[t][z],int(min(inter)))
     if m==5:
      maxzero=max(maxzero,int((inter==0).sum()));pos=inter[inter>0]
      if len(pos):minpos=min(minpos,int(min(pos)))
     for i,w in zip(ids,cs):
      C=T[z]['C'][int(i)][0];rows.extend(lookup[e] for e in C);cols.extend([j]*len(C));rows.append(ne+z);cols.append(j);cost.append(int(w));j+=1
    key=f'{m}:{t}:{xm}'
    if a.verify:
     item=cert[key];D=item['D'];dual=item['dual'];assert len(dual)==nc
    else:
     mat=coo_matrix((np.ones(len(rows)),(rows,cols)),shape=(nc,j)).tocsc();res=linprog(cost,A_eq=mat,b_eq=rhs,bounds=(0,None),method='highs')
     if not res.success:raise RuntimeError((key,res.message))
     D=10000;dual=[math.floor(D*x) for x in res.eqlin.marginals]
     # Correct any numerical error using exact maximum type violation.
     sums=[0]*j
     for r,c in zip(rows,cols):sums[c]+=dual[r]
     for z in range(2):
      js=[c for r,c in zip(rows,cols) if r==ne+z];viol=max([sums[c]-D*cost[c] for c in js]+[0]);dual[ne+z]-=viol
    sums=[0]*j
    for r,c in zip(rows,cols):sums[c]+=dual[r]
    assert all(v<=D*c for v,c in zip(sums,cost)),key
    bound=-((-sum(a*b for a,b in zip(rhs,dual)))//D)
    mins[t]=min(mins[t],bound);gen[key]={'D':D,'dual':dual,'bound':bound}
  low_num=14*int(P[0])+A*mins[0]+(b*mins[1] if b else 0);lb=-((-low_num)//14)
  simple=int(P[0])-A*umax[0]-b*umax[1]
  for t,z,mul in [(0,0,math.comb(A,2)),(0,1,A*b),(1,1,math.comb(b,2))]:
   if mul:simple+=mul*Lpair[t][z]
  if m==5:simple=int(P[0])-A*umax[0]+(math.comb(A,2)-A*maxzero//2)*minpos
  print('m',m,'P',int(P[0]),'counts',[len(d['C']) for d in T],'orbits',list(map(len,reps)),'U',umax,'Lpair',Lpair,'zero',maxzero,'minpos',minpos,'original lower',simple,'dual bounds',mins,'scaled',low_num,'lower',lb,'elapsed',round(time.monotonic()-start,2),flush=True)
  assert simple==[73,46,21,22,1,24][m]
  assert lb==[86,68,55,44,35,26][m]
  assert [len(d['C']) for d in T]==[[945,56700],[840,32760],[750,16290],[672,6048],[604,936],[544,0]][m]
  assert list(map(len,reps))==[[1,1],[1,4],[3,12],[4,14],[5,6],[2,0]][m]
 if a.verify and a.m is None:assert set(gen)==set(cert)
 if a.write:json.dump(gen,open(a.write,'w'),sort_keys=True,separators=(',',':'))
if __name__=='__main__':main()
