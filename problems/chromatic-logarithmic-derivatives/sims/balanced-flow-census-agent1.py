#!/usr/bin/env python3
"""Exact balanced-subdivision census. Python 3, numpy, networkx.
No floating sign decisions; bincount uses exact integer-valued doubles under proved norm bound.
"""
import argparse, collections, itertools, math, sys, time
import numpy as np
import networkx as nx

def kernel(name):
 if name=='petersen': return nx.petersen_graph()
 if name=='heawood': return nx.heawood_graph()
 if name=='cube': return nx.cubical_graph()
 if name=='mobius8':
  G=nx.cycle_graph(8);G.add_edges_from((i,i+4) for i in range(4));return G
 raise ValueError(name)

def flow_terms(G):
 E=sorted(tuple(sorted(e)) for e in G.edges());p=len(E);b=p-len(G)+1
 assert nx.is_connected(G) and p<=24 and 3**p*2**b<2**53
 idx={e:i for i,e in enumerate(E)}
 cy=[0]
 for C in nx.cycle_basis(G):
  mask=sum(1<<idx[tuple(sorted((u,v)))] for u,v in zip(C,C[1:]+C[:1]))
  cy += [s^mask for s in cy]
 assert len(cy)==2**b and len(set(cy))==2**b
 count=np.zeros(1<<p,dtype=np.int32);count[cy]=1
 for k in range(p):
  a=count.reshape(-1,2,1<<k);a[:,1,:]+=a[:,0,:]
 assert np.all(count>0) and np.all((count&(count-1))==0)
 ranks=np.zeros_like(count,dtype=np.int8)
 for r in range(b+1):ranks[count==2**r]=r
 # coefficient of q^j in F_{G[S]}(q) is the Boolean Mobius
 # transform of indicator(cycle_rank(T)==j).
 # Substitute q=1-z^-1, collecting all shifted monomials.
 expanded=np.zeros((b+1,1<<p),dtype=np.int32)
 for j in range(b+1):
  v=(ranks==j).astype(np.int32)
  for k in range(p):
   a=v.reshape(-1,2,1<<k);a[:,1,:]-=a[:,0,:]
  # Per S, sum absolute values across F coefficients <=2^|S|.
  # For expansion, 2^p * max binomial(b,k) <2^31 for chosen kernels.
  assert (1<<p)*math.comb(b,b//2)<2**31
  for k in range(j+1):expanded[k]+=((-1)**k*math.comb(j,k))*v
 k,mask=np.nonzero(expanded);coef=expanded[k,mask].astype(np.int64)
 assert int(np.abs(coef).sum()) <= 3**p*2**b
 pop=np.zeros(1<<p,dtype=np.int8)
 for i in range(p):pop[1<<i:1<<(i+1)]=pop[:1<<i]+1
 return E,b,mask.astype(np.int32),k.astype(np.int16),coef,pop

def edge_permutations(G,E):
 idx={e:i for i,e in enumerate(E)};p=len(E)
 perms=[]
 for phi in nx.algorithms.isomorphism.GraphMatcher(G,G).isomorphisms_iter():
  perms.append(tuple(idx[tuple(sorted((phi[u],phi[v])))] for u,v in E))
 assert len(set(perms))==len(perms)
 return perms

def orbit_masks(perms,p):
 # Mark all relabelings under the complete automorphism group.
 # Tables for each permutation split in two chunks, to get O(1) mask image.
 h=p//2; low=np.arange(1<<h,dtype=np.int32);high=np.arange(1<<(p-h),dtype=np.int32)
 tab0=np.zeros((len(perms),len(low)),dtype=np.int32)
 tab1=np.zeros((len(perms),len(high)),dtype=np.int32)
 for i,perm in enumerate(perms):
  for k,j in enumerate(perm):
   if k<h:tab0[i]|=((low>>k)&1)<<j
   else:tab1[i]|=((high>>(k-h))&1)<<j
 seen=np.zeros(1<<p,dtype=np.bool_);orbits=[];card=collections.Counter()
 for a in range(1<<p):
  if seen[a]:continue
  orbit=tab0[:,a&((1<<h)-1)]|tab1[:,a>>h];seen[orbit]=True
  assert int(orbit.min())==a
  orbits.append(a);card[a.bit_count()]+=1
 # Independent Burnside by subset size: fixed subsets are unions of permutation cycles.
 totals=[0]*(p+1)
 for perm in perms:
  used=set();cyc=[]
  for i in range(p):
   if i in used:continue
   j=i;k=0
   while j not in used:used.add(j);k+=1;j=perm[j]
   cyc.append(k)
  a=[1]+[0]*p
  for k in cyc:
   for i in range(p,k-1,-1):a[i]+=a[i-k]
  totals=[u+v for u,v in zip(totals,a)]
 assert all(t%len(perms)==0 and t//len(perms)==card[i] for i,t in enumerate(totals))
 return orbits,card

def rpoly(m,s,mask,k,coef,pop,extra):
 exp=s*pop[mask].astype(np.int16)+pop[mask&extra]-k
 assert np.min(exp)>=0 and np.max(exp)<m
 # Since the sum of absolute integer coefficients is <2^53, every double
 # addition here is exact, regardless of accumulation order.
 h=np.bincount(exp,weights=coef,minlength=m)
 assert np.all(h==h.astype(np.int64))
 return [int(x) for x in h]

def conv(a,b):
 r=[0]*(len(a)+len(b)-1)
 for i,x in enumerate(a):
  if x:
   for j,y in enumerate(b):
    if y:r[i+j]+=x*y
 return r

def numerator(r,m,b):
 rr=conv(r,r);d=[i*x for i,x in enumerate(r)];dd=conv(d,d)
 p=[0]*(2*m+1)
 for i,(a,c) in enumerate(zip(rr,dd)):
  u=(m-i*(i+1)//2)*a+2*c
  p[i]+=u-(b-1)*a;p[i+1]-=2*u;p[i+2]+=u
 return p

def quotient(p,b):
 for _ in range(2*b):
  q=list(itertools.accumulate(p));assert q[-1]==0;p=q[:-1]
 return p

_basis={}
def bernstein(p):
 n=len(p)-1
 if n not in _basis:
  # All coefficients multiplied by n!: i falling j times (n-j)!.
  fac=[math.factorial(j) for j in range(n+1)]
  _basis[n]=[[fac[i]//fac[i-j]*fac[n-j] for j in range(i+1)] for i in range(n+1)]
 return [sum(x*y for x,y in zip(p,row)) for row in _basis[n]]

def split(b):
 n=len(b)-1;a=b[:];l=[a[0]<<n];r=[a[-1]<<n]
 for h in range(1,n+1):
  a=[x+y for x,y in zip(a,a[1:])];l.append(a[0]<<(n-h));r.append(a[-1]<<(n-h))
 return l,r[::-1]

def certify(b,dep=0,j=0):
 if j and b[0]<=0:return (j,1<<dep)
 if j+1<(1<<dep) and b[-1]<=0:return (j+1,1<<dep)
 if min(b)>=0 and max(b)>0:return None
 assert dep<30,('UNRESOLVED',dep,j)
 l,r=split(b)
 if l[-1]<=0:return (2*j+1,1<<(dep+1))
 a=certify(l,dep+1,j*2)
 return a if a else certify(r,dep+1,j*2+1)

def homogeneous(p,a,b):
 d=len(p)-1
 return sum(c*a**i*b**(d-i) for i,c in enumerate(p))

def bipartite(G,E,s,extra):
 idx={e:i for i,e in enumerate(E)}
 return all(sum(s+((extra>>idx[tuple(sorted((u,v)))])&1) for u,v in zip(c,c[1:]+c[:1]))%2==0 for c in nx.cycle_basis(G))

def run(name,maxn):
 G=kernel(name);t=time.monotonic();E,b,mask,k,coef,pop=flow_terms(G);p=len(E)
 perms=edge_permutations(G,E);orbits,card=orbit_masks(perms,p)
 assert len(perms)=={'petersen':120,'heawood':336,'cube':48,'mobius8':16}[name]
 print('KERNEL',name,'edges',E,'rank',b,'terms',len(coef),'norm',int(np.abs(coef).sum()),'automorphisms',len(perms),'subset_orbits',len(orbits),'Burnside_by_size',sorted(card.items()),flush=True)
 maxm=maxn+b-1;counts=collections.Counter();wit=collections.Counter()
 for s in range(1,maxm//p+1):
  for extra in orbits:
   if extra==(1<<p)-1:continue # same as base s+1, extra=0
   m=s*p+extra.bit_count();n=m-b+1
   if n>maxn:continue
   r=rpoly(m,s,mask,k,coef,pop,extra);P=numerator(r,m,b);Q=quotient(P,b)
   z=certify(bernstein(Q));counts[n]+=1
   if z:
    a,d=z;assert 0<a<d and homogeneous(P,a,d)<=0
    wit[n]+=1
    print('WITNESS',name,'n',n,'s',s,'extra',extra,'z',f'{a}/{d}','bipartite',bipartite(G,E,s,extra),'lengths',[s+(extra>>i&1) for i in range(p)],'sign', (homogeneous(P,a,d)>0)-(homogeneous(P,a,d)<0),flush=True)
 for n in range(len(G),maxn+1):
  m=n+b-1;s,r=divmod(m,p);assert counts[n]==card[r]
  print('COUNT',name,n,counts[n],wit[n],flush=True)
 print('PASS',name,'total',sum(counts.values()),'witnesses',sum(wit.values()),'elapsed',time.monotonic()-t,flush=True)
if __name__=='__main__':
 ap=argparse.ArgumentParser();ap.add_argument('kernel');ap.add_argument('maxn',type=int);a=ap.parse_args();run(a.kernel,a.maxn)
