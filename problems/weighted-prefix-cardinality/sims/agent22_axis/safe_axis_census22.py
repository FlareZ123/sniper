#!/usr/bin/env python3
"""Agent 22 safe-axis signed-tail finite certificates. Only exact checked integer duals prove upper bounds."""
from fractions import Fraction as Q
from collections import defaultdict, Counter
from functools import lru_cache
from math import comb
from itertools import combinations
import numpy as np
from scipy.sparse import coo_matrix
from scipy.optimize import linprog
from random import Random
import ctypes as C
from pathlib import Path
from concurrent.futures import ProcessPoolExecutor
import subprocess, sys, time, json

@lru_cache(None)
def g(j,s):
    if s<0:return 0
    return 3**s if j==0 else sum(comb(j+k-1,k)*3**(s-k) for k in range(s+1))
def score(a,b,S):return g(5-a,S-b)
def words(a,b):
    for pos in combinations(range(a+b),a):
        w=['b']*(a+b)
        for p in pos:w[p]='a'
        yield ''.join(w)
def add(C,R,w):
    seen=set(R);q=[]
    def push(u,v):
        if u.startswith(v):r=u[len(v):]
        elif v.startswith(u):r=v[len(u):]
        else:return True
        if not r:return False
        if r not in seen:seen.add(r);q.append(r)
        return True
    if any(not push(v,w) for v in C) or any(not push(r,w) for r in R):return None
    D=C+[w]
    for r in q:
        if any(not push(r,v) for v in D):return None
    return frozenset(seen)
def sp(C):
    D=[];r=frozenset()
    for w in C:
        r=add(D,r,w)
        if r is None:return None
        D.append(w)
    return r
def enc(w):return int('1'+w.translate(str.maketrans('ab','01')),2)
def bases(rs=3,d=5):
    V=[('a'*l+'b'+'a'*(a-l),a) for a in range(1,d+1) for l in range(a+1)]
    def dfs(i,C,R,used):
        if tuple(sorted(map(enc,C)))<=tuple(sorted(enc(w[::-1]) for w in C)):yield tuple(C)
        for k in range(i,len(V)):
            w,a=V[k]
            if a<=rs and a in used:continue
            T=add(C,R,w)
            if T is not None:yield from dfs(k+1,C+[w],T,used|{a})
    return list(dfs(0,[],frozenset(),set()))
def automaton(B1,k=10,d=5,h=2):
    """D* prefix automaton: literal low-B blocks, arbitrary high-B>=h, a^k.
    Rows are (transient length T, period P, list of (g,j)).
    P=0 denotes termination; otherwise edges with g>=T repeat by +P.
    """
    prefixes={''}|{w[:i] for w in B1 for i in range(1,len(w)+1)}
    ends=set(B1)
    nexts={p:tuple(p+c if p+c in prefixes else None for c in 'ab') for p in prefixes}
    init=(((0,0),),('',),(0,) if k else ())
    @lru_cache(None)
    def move(st,c):
        hi,lo,ma=st;v=set();accept=False
        for a,b in hi:
            if c==0:
                if a==d:continue
                aa,bb=a+1,b
            else:aa,bb=a,min(h,b+1)
            v.add((aa,bb));accept|=bb==h
        w={nexts[p][c] for p in lo};w.discard(None)
        z={i+1 for i in ma} if c==0 else set()
        accept|=bool(k and k in z);z.discard(k)
        if accept or w&ends:
            v.add((0,0));w.add('')
            if k:z.add(0)
        lim=d+1;vv=[]
        for a,b in sorted(v,key=lambda p:(-p[1],p[0])):
            if a<lim:vv.append((a,b));lim=a
        ww=tuple(sorted(p for p in w if any(nexts[p])))
        zz=tuple(sorted(z))
        return (tuple(vv),ww,zz) if vv or ww or zz else None
    states=[init];idx={init:0};edges=[]
    for st in states:
        seen={};row=[];g0=0
        while st is not None and st not in seen:
            seen[st]=g0
            v=move(st,1)
            if v is not None:
                if v not in idx:idx[v]=len(states);states.append(v)
                row.append((g0,idx[v]))
            st=move(st,0);g0+=1
        edges.append((g0 if st is None else seen[st],0 if st is None else g0-seen[st],row))
    return edges
def cert(edges,x,Y=10**9,iterations=40):
    """Exact common-denominator positive potential certificate."""
    a,b=x.numerator,x.denominator
    M=max((g for T,P,r in edges for g,j in r),default=0)
    from math import lcm
    cyc=lcm(*(b**P-a**P for T,P,r in edges if P),1)
    den=b**M*cyc
    rr=[]
    for T,P,r in edges:
        row=defaultdict(int)
        for g,j in r:
            v=a**g*b**(M-g)*cyc
            if P and g>=T:v=v*b**P//(b**P-a**P)
            row[j]+=v
        rr.append(tuple(row.items()))
    q=[10**9]*len(rr)
    for _ in range(iterations):
        v=[sum(w*q[j] for j,w in r) for r in rr];mx=max(v)
        if mx==0:return Q(1),tuple(q)
        q=[max(1,t*10**9//mx) for t in v]
    v=[sum(w*q[j] for j,w in r) for r in rr]
    yi=min(qi*den*Y//vi for qi,vi in zip(q,v) if vi)
    assert yi>0 and all(yi*vi<=Y*den*qi for qi,vi in zip(q,v))
    return Q(yi,Y),tuple(q)
XS=[Q(x) for x in ('0.50','0.55','0.60','0.62','0.64','0.65','0.66','0.67','0.675','0.68','0.69','0.70','0.72','0.75','0.80','0.84')]+[Q(2,3)]
@lru_cache(None)
def pool(S):return tuple(w for a in range(1,6) for b in range(2,S+1) for w in words(a,b))
@lru_cache(None)
def sig(w):
 parts=w.split('b');return w.count('a'),len(parts)-1,len(parts[0]),len(parts[-1]),tuple(sorted(map(len,parts[1:-1])))
def capacities(V,m):
 if not m:return Counter(map(sig,V))
 D=defaultdict(set)
 for w in V:
  l=len(w)-len(w.lstrip('b'));r=len(w)-len(w.rstrip('b'))
  D[sig(w)].add((w.strip('b'),l%m,r%m))
 return {t:len(v) for t,v in D.items()}
def lp_bound(rows,weights,caps,target):
 if sum(c*u for c,u in zip(weights,caps))<target:return True,0,[]
 if not weights:return target>0,0,[]
 A=np.asarray([r for r,b in rows],dtype=float);rhs=np.asarray([b for r,b in rows],dtype=float);sc=np.maximum(1,np.maximum(np.max(np.abs(A),axis=1),np.abs(rhs)))
 res=linprog(-np.asarray(weights,dtype=float),A_ub=A/sc[:,None],b_ub=rhs/sc,bounds=list(zip([0]*len(weights),caps)),method='highs')
 if not res.success:return False,None,[]
 D=10**12
 y=[max(0,round(-v*D/s)) for v,s in zip(res.ineqlin.marginals,sc)]
 red=[D*c for c in weights];U=0
 for (a,b),l in zip(rows,y):
  if l:
   U+=b*l
   for i,v in enumerate(a):red[i]-=v*l
 U+=sum(u*max(0,c) for u,c in zip(caps,red))
 return U<D*target,Q(U,D),res.x
@lru_cache(1024)
def getpressure(B,k):
 E=automaton(B,k)
 return [(x,max(1-x,cert(E,x,iterations=25)[0])) for x in XS]
def massrows(F,ts,k,xy,scale=10**9):
 rows=[]
 fs=[(w.count('a'),w.count('b')) for w in F]
 for x,y in xy:
  W={(a,b):x**a*y**b for a,b,*_ in ts};fixed=sum((x**a*y**b for a,b in fs),Q(0));B=1-x**k-fixed
  rows.append(([int(scale*W[a,b]) for a,b,*_ in ts],-(-scale*B//1)))
 return rows
def test_group(F,V,k,S,m,xy):
 ca=capacities(V,m);caps=Counter()
 for (a,b,l,r,G),n in ca.items():caps[(a,b)]+=n
 for (a,b) in caps:
  if a<=3:caps[a,b]=min(caps[a,b],1)
 if k==len([w for w in F if w.count('b')==1]):
  B2=sum(w.count('a') for w in F if w.count('b')==1)-comb(k,2)-sum(w.count('b')==2 for w in F)
  if B2<0:return True,0
 else:B2=None
 ts=sorted(caps);us=[caps[t] for t in ts];weights=[score(a,b,S) for a,b,*_ in ts]
 target=g(5,S)+1-sum(score(w.count('a'),w.count('b'),S) for w in F)
 if not ts:return target>0,0
 rows=massrows(F,ts,k,xy)
 if B2 is not None:rows.append(([int(b==2) for a,b in ts],B2))
 ok,val,_=lp_bound(rows,weights,us,target)
 return ok,val
@lru_cache(None)
def gapword(w,axis):
 oth='b' if axis=='a' else 'a';p=w.split(oth)
 assert len(p)>=2
 return len(p[0]),tuple(map(len,p[1:-1])),len(p[-1])
def B(w):return len(w[1])+1
def append_norm(u,v,k,cap):
 l,G,r=u;L,H,R=v;g=r+L
 M=sum(G)+sum(H)+g
 for i in range((cap-M)//k+1):
  yield l,G+(g+k*i,)+H,R
def rows_core(F,V,k,T=4,cap=10,axis='a',phase=True):
 """Count fixed lists and all lists containing a single optional type.
 Distinct derivations are counted with multiplicity."""
 assert k>=1
 F=[gapword(w,axis) for w in F if (('b' if axis=='a' else 'a') in w)]
 V=[gapword(w,axis) if ('b' if axis=='a' else 'a') in w else None for w in V]
 base=[[] for _ in range(T+1)]
 for b in range(1,T+1):
  base[b].extend(w for w in F if B(w)==b and sum(w[1])<=cap)
  for w in F:
   if B(w)>=b:continue
   for u in base[b-B(w)]:base[b].extend(append_norm(u,w,k,cap))
 fixed=Counter()
 def keys(w):
  l,G,r=w
  yield G
  if phase:yield G,l%k,r%k
 for b in range(1,T+1):
  for w in base[b]:
   for key in keys(w):fixed[key]+=1
 def capacity(key):return 1 if phase and len(key)==3 and isinstance(key[0],tuple) else k
 if any(n>capacity(key) for key,n in fixed.items()):return None,None
 optional=defaultdict(Counter);zeros=set()
 for i,v in enumerate(V):
  if v is None or B(v)>T or sum(v[1])>cap:continue
  q=[[] for _ in range(T+1)];own=Counter();bad=False
  for b in range(B(v),T+1):
   d=b-B(v)
   if d==0:q[b].append(v)
   else:
    for u in base[d]:q[b].extend(append_norm(u,v,k,cap))
    for u in q[d]:q[b].extend(append_norm(u,v,k,cap))
   for w in F:
    if B(w)<b:
     for u in q[b-B(w)]:q[b].extend(append_norm(u,w,k,cap))
   for w in q[b]:
    for key in keys(w):
     own[key]+=1
     if own[key]+fixed[key]>capacity(key):bad=True;break
    if bad:break
   if bad:break
  if bad:zeros.add(i);continue
  for key,n in own.items():optional[key][i]=n
 rows={}
 for key,D in optional.items():
  rhs=capacity(key)-fixed[key]
  if sum(D.values())<=rhs:continue
  row=tuple(sorted(D.items()));rows[row]=min(rhs,rows.get(row,rhs))
 return [(dict(row),b)for row,b in rows.items()],zeros
def add_sparse_rows(V):
 D=defaultdict(dict)
 for i,w in enumerate(V):
  a,b=w.count('a'),w.count('b')
  if a<=3:D[a,b][i]=1
 return [(d,1)for d in D.values()if len(d)>1]
def check_lp(rows,weights,caps,target,method='highs'):
 n=len(weights)
 if sum(c*u for c,u in zip(weights,caps))<target:return True,0,[]
 if not n:return target>0,0,[]
 data=[];ii=[];jj=[];rhs=[];sc=[]
 for k,(r,b)in enumerate(rows):
  s=max(1,abs(b),max(map(abs,r.values()),default=0));sc.append(s);rhs.append(b/s)
  for i,v in r.items():
   if v and caps[i]:ii.append(k);jj.append(i);data.append(v/s)
 A=coo_matrix((data,(ii,jj)),shape=(len(rows),n)).tocsr()
 res=linprog(-np.asarray(weights,dtype=float),A_ub=A,b_ub=rhs,bounds=list(zip([0]*n,caps)),method=method)
 if not res.success:return False,None,[]
 D=10**14;y=[max(0,round(-v*D/s))for v,s in zip(res.ineqlin.marginals,sc)]
 red=[D*c for c in weights];U=0
 for (a,b),l in zip(rows,y):
  if l:
   U+=b*l
   for i,v in a.items():red[i]-=v*l
 U+=sum(u*max(0,c)for u,c in zip(caps,red))
 return U<D*target,Q(U,D),res.x
def mass_rows(F,V,k,xy,scale=10**10):
 ts=[(w.count('a'),w.count('b'))for w in V];fs=[(w.count('a'),w.count('b'))for w in F]
 rows=[]
 for x,y in xy:
  W={(a,b):x**a*y**b for a,b in ts};fixed=sum((x**a*y**b for a,b in fs),Q(0));B=1-x**k-fixed
  rows.append(({i:int(scale*W[a,b]) for i,(a,b)in enumerate(ts)},-(-scale*B//1)))
 return rows
def test(F,V,k,S,m,xy,T=4,cap=10,method='highs'):
 target=g(5,S)+1-sum(score(w.count('a'),w.count('b'),S) for w in F)
 weights=[score(w.count('a'),w.count('b'),S)for w in V]
 caps=[1]*len(V);rows=add_sparse_rows(V)+mass_rows(F,V,k,xy)
 R,Z=rows_core(F,V,k,T,cap,'a')
 if R is None:return True,-1,0,0
 rows+=R
 for i in Z:caps[i]=0
 if m:
  R,Z=rows_core(F,V,m,T,cap,'b')
  if R is None:return True,-1,0,0
  rows+=R
  for i in Z:caps[i]=0
 ok,val,_=check_lp(rows,weights,caps,target,method)
 if not ok and val is None:ok,val,_=check_lp(rows,weights,caps,target,'highs-ipm')
 return ok,val,sum(caps),len(rows)
LIB=Path(__file__).with_name("libpairsafe22.so")
SRC=Path(__file__).with_name("pairsafe22.cpp")
if not LIB.exists() or LIB.stat().st_mtime < SRC.stat().st_mtime:
    subprocess.run(["g++","-O3","-std=c++17","-shared","-fPIC",str(SRC),"-o",str(LIB)],check=True)
lib=C.CDLL(str(LIB))
P=C.POINTER(C.c_int);Qp=C.POINTER(C.c_uint8)
lib.pairsafe22.argtypes=[P,C.c_int,P,C.c_int,Qp];lib.pairsafe22.restype=C.c_int
ints=lambda v:(C.c_int*len(v))(*v)
def conflicts(F,V):
 n=len(V);out=np.zeros((n,n),dtype=np.uint8)
 assert all(0<enc(w)<1<<16 for w in F+V)
 if not lib.pairsafe22(ints(list(map(enc,F))),len(F),ints(list(map(enc,V))),n,out.ctypes.data_as(Qp)):return None
 D=defaultdict(list)
 for i,w in enumerate(V):
  a,b=w.count('a'),w.count('b')
  if a<=3:D[a,b].append(i)
 for ids in D.values():
  out[np.ix_(ids,ids)]=1
 np.fill_diagonal(out,0)
 return [int.from_bytes(np.packbits(row,bitorder='little').tobytes(),'little')for row in out]
def bits(x):
 while x:
  b=x&-x;yield b.bit_length()-1;x^=b
def clique_rows(G,weights,caps,rounds=3):
 n=len(G);N=sum((1<<i for i in range(n)if caps[i]),0);D=[x&N for x in G];out=set();rnd=Random(1122)
 for k in range(rounds):
  if k==0:order=sorted(bits(N),key=lambda i:(D[i].bit_count(),weights[i]),reverse=True)
  elif k==1:order=sorted(bits(N),key=lambda i:(weights[i],D[i].bit_count()),reverse=True)
  else:order=list(bits(N));rnd.shuffle(order)
  def fill(v,p):
   C=1<<v
   for j in order:
    if p>>j&1:C|=1<<j;p&=D[j]
    if not p:break
   return C
  todo=N
  while todo:
   v=next(i for i in order if todo>>i&1);C=fill(v,D[v]&todo);todo&=~C;out.add(C)
  for v in order:out.add(fill(v,D[v]))
 for C in out:
  assert all((C^(1<<i))&~G[i]==0 for i in bits(C))
 return [({i:1 for i in bits(C)},1)for C in out if C.bit_count()>1]
def make_problem(F,V,k,S,m,xy,T=4,cap=10):
 target=g(5,S)+1-sum(score(w.count('a'),w.count('b'),S) for w in F)
 weights=[score(w.count('a'),w.count('b'),S)for w in V]
 caps=[1]*len(V);rows=add_sparse_rows(V)+mass_rows(F,V,k,xy)
 R,Z=rows_core(F,V,k,T,cap,'a')
 if R is None:return None
 rows+=R
 for i in Z:caps[i]=0
 if m:
  R,Z=rows_core(F,V,m,T,cap,'b')
  if R is None:return None
  rows+=R
  for i in Z:caps[i]=0
 G=conflicts(F+['a'*k],V)
 if G is None:return None
 rows+=clique_rows(G,weights,caps,4)
 return rows,weights,caps,target,G
def pairtest(F,V,k,S,m,xy,T=4,cap=10):
 p=make_problem(F,V,k,S,m,xy,T,cap)
 if p is None:return True,-1,0,0
 rows,weights,caps,target,G=p
 ok,val,sol=check_lp(rows,weights,caps,target)
 if not ok and val is None:ok,val,sol=check_lp(rows,weights,caps,target,'highs-ipm')
 return ok,val,sum(caps),len(rows)
def separate_cliques(G,sol,caps,rounds=5):
 n=len(G);N=sum((1<<i for i in range(n)if caps[i] and sol[i]>1e-8),0);D=[x&N for x in G];out=set();rnd=Random(22)
 for k in range(rounds):
  if k==0:order=sorted(bits(N),key=lambda i:(sol[i],D[i].bit_count()),reverse=True)
  elif k==1:order=sorted(bits(N),key=lambda i:(sum(sol[j] for j in bits(D[i])),sol[i]),reverse=True)
  else:order=sorted(bits(N),key=lambda i:sol[i]*(0.7+0.6*rnd.random()),reverse=True)
  for v in order:
   C=1<<v;p=D[v];mass=sol[v]
   for j in order:
    if p>>j&1:C|=1<<j;p&=D[j];mass+=sol[j]
    if not p:break
   if mass>1+1e-7:out.add(C)
 for C in out:
  assert all((C^(1<<i))&~G[i]==0 for i in bits(C))
 return [({i:1 for i in bits(C)},1)for C in out]
def ambiguous_support(D,V,ids):
 W=list(ids)
 if sp(D+[V[i]for i in W])is not None:return None
 for i in W[:]:
  T=[j for j in W if j!=i]
  if sp(D+[V[j]for j in T])is None:W=T
 assert sp(D+[V[i]for i in W]) is None
 return W
def separate_ambiguous(D,V,G,sol,caps,rounds=16):
 n=len(V);N=sum((1<<i for i in range(n)if caps[i] and sol[i]>1e-6),0);out=set();rnd=Random(2022)
 for k in range(rounds):
  order=sorted(bits(N),key=lambda i:sol[i] if k==0 else sol[i]*(0.7+0.6*rnd.random()),reverse=True)
  C=[];Qn=N;loss=0
  for i in order:
   if not Qn>>i&1:continue
   if loss+1-sol[i]>=0.9999999:continue
   C.append(i);Qn&=~(G[i]|1<<i);loss+=1-sol[i]
  if len(C)>=3:
   T=ambiguous_support(D,V,C)
   if T:out.add(tuple(sorted(T)))
 return [({i:1 for i in T},len(T)-1)for T in out]
def root_separate(F,V,k,S,m,xy,T=4,cap=10,maxiter=30,log=False):
 p=make_problem(F,V,k,S,m,xy,T,cap)
 if p is None:return True,-1,0,0,None
 rows,weights,caps,target,G=p;D=F+['a'*k];keys={(tuple(sorted(r.items())),b)for r,b in rows}
 for it in range(maxiter):
  ok,val,sol=check_lp(rows,weights,caps,target)
  if not ok and val is None:ok,val,sol=check_lp(rows,weights,caps,target,'highs-ipm')
  if log:print('it',it,'bound',val,'target',target,'rows',len(rows),flush=True)
  if ok:return True,val,len(rows),it,None
  if val is None:return False,None,len(rows),it,(rows,weights,caps,target,G,sol)
  R=separate_cliques(G,sol,caps,3)
  if not R:R=separate_ambiguous(D,V,G,sol,caps,16)
  new=[]
  for r,b in R:
   K=tuple(sorted(r.items())),b
   if K not in keys:keys.add(K);new.append((r,b))
  if not new:return False,val,len(rows),it,(rows,weights,caps,target,G,sol)
  rows+=new
 return False,val,len(rows),maxiter,(rows,weights,caps,target,G,sol)
bs=bases();assert len(bs)==3662
def job(t):
 i,S,m,k=t;F=list(bs[i])+(['b'*m]if m else [])
 D=F+['a'*k];R=sp(D)
 if R is None:return t,'base-ambiguous',None
 V=[v for v in pool(S)if add(D,R,v)is not None]
 xy=getpressure(bs[i],k)
 ok,val=test_group(F,V,k,S,m,xy)
 if ok:return t,'mass',float(val)
 ok,val,n,nr=test(F,V,k,S,m,xy,T=4,cap=10)
 if ok:return t,'core',float(val)
 ok,val,n,nr=pairtest(F,V,k,S,m,xy,T=4,cap=10)
 if ok:return t,'pair',float(val)
 ok,val,nr,it,_=root_separate(F,V,k,S,m,xy,T=4,cap=10)
 return t,'refine'if ok else 'open',None if val is None else float(val)
if __name__=='__main__':
 S,m,k=map(int,sys.argv[1:4]);lo=int(sys.argv[4]) if len(sys.argv)>4 else 0;hi=int(sys.argv[5]) if len(sys.argv)>5 else len(bs)
 assert 0<=lo<=hi<=len(bs) and S in (4,5) and m in [0,*range(2,S+1)] and 6<=k<=10
 D=[(i,S,m,k)for i in range(lo,hi)];start=time.time();tot=Counter();opened=[]
 with ProcessPoolExecutor(max_workers=4)as e:
  for n,(t,st,val)in enumerate(e.map(job,D,chunksize=1),1):
   tot[st]+=1
   if st=='open':opened.append((t,val))
   if n%100==0:print(n,tot,round(time.time()-start,1),flush=True)
 print('total',tot,'time',time.time()-start,flush=True)
 json.dump(opened,open(f'census_open_{S}_{m}_{k}_{lo}_{hi}.json','w'))
 assert not opened, f'{len(opened)} unresolved bases; not a certificate'
