#!/usr/bin/env python3
"""Exact Brion/chamber certificate for every acyclic orientation of K3,3.
Requires Python 3, SymPy, NumPy; NumPy is used only for bounded integer
linear algebra, not floating arithmetic. Polynomial and PSD arithmetic
uses arbitrary Python integers/Fraction. See flow-jensen-agent85.md.
"""
import itertools as I, math, sys
import numpy as np
import sympy as S
from fractions import Fraction as Q
from collections import defaultdict, Counter
from functools import reduce
from transport_jensen85 import mul,deriv,sub,psd

def signperm(p):return (-1)**sum(p[i]>p[j] for i in range(len(p)) for j in range(i+1,len(p)))
def det_batch(A):
 n=A.shape[1];r=np.zeros(A.shape[0],dtype=np.int64)
 for p in I.permutations(range(n)):
  r+=signperm(p)*np.prod(A[:,np.arange(n),p],axis=1,dtype=np.int64)
 return r

def cutform(S):
 # b=(r1,r2,r3,s1,s2); physical net vector (r,-s)
 v=[int(i in S) for i in range(3)]+[-int(i in S) for i in [3,4]]
 if 5 in S: v=[v[i]+(-1 if i<3 else 1) for i in range(5)]
 return tuple(v)
def connected(S):
 return len(S)==1 or (any(i<3 for i in S) and any(i>=3 for i in S))
allcuts=[set(i for i in range(6) if k>>i&1) for k in range(1,32)] # exclude v5 to choose complement representative
cuts=[(S,cutform(S)) for S in allcuts if connected(S) and connected(set(range(6))-S)]
forms0=[f for S,f in cuts]

# All directed source cuts give necessary and sufficient inequalities for feasibility.
def base_for(A):
 forms=[]
 for S in allcuts:
  signs=[]
  for i in range(3):
   for j in range(3):
    if (i in S)==(j+3 in S):continue
    signs.append((1 if i in S else -1)*(1 if A[3*i+j]==0 else -1))
  if all(k==1 for k in signs):forms.append(cutform(S))
  elif all(k==-1 for k in signs):forms.append(tuple(-v for v in cutform(S)))
 # sort within identical row and column patterns
 for i,j in I.combinations(range(3),2):
  if A[3*i:3*i+3]==A[3*j:3*j+3] and all(A[3*k:3*k+3]!=A[3*i:3*i+3] for k in range(i+1,j)):
   v=[0]*5;v[i]=-1;v[j]=1;forms.append(tuple(v))
 for i,j in I.combinations(range(3),2):
  if A[i::3]==A[j::3] and all(A[k::3]!=A[i::3] for k in range(i+1,j)):
   v=[0]*5
   if j<2:v[3+i]=-1;v[3+j]=1
   else:v=[1,1,1,-1,-1];v[3+i]-=1
   forms.append(tuple(v))
 return list(dict.fromkeys(forms))

def candidate_rays(forms):
 assert max(abs(v) for w in forms for v in w)<=2
 V=np.array(forms,dtype=np.int64);inds=np.array(list(I.combinations(range(len(forms)),4)),dtype=np.int64);A=V[inds]
 C=np.stack([(-1)**j*det_batch(A[:,:,[i for i in range(5) if i!=j]]) for j in range(5)],axis=1)
 assert np.max(np.abs(C))<=384
 C=C[np.any(C!=0,axis=1)];g=np.gcd.reduce(np.abs(C),axis=1);C=C//g[:,None];C=np.unique(np.vstack([C,-C]),axis=0)
 return C

def bitmask(ids):return sum(1<<int(i) for i in ids)
def idxs(mask):
 while mask:
  low=mask&-mask;yield low.bit_length()-1;mask-=low

def fan(A):
 base=base_for(A); forms=list(dict.fromkeys(base+forms0));R=candidate_rays(forms)
 D=R@np.array(base,dtype=np.int64).T;R=R[np.all(D>=0,axis=1)];D=R@np.array(forms,dtype=np.int64).T
 pos=[bitmask(np.where(D[:,i]>0)[0]) for i in range(len(forms))];neg=[bitmask(np.where(D[:,i]<0)[0]) for i in range(len(forms))];allmask=(1<<len(R))-1
 # candidate rays satisfy base; all inequalities strict somewhere iff full-dimensional
 cells=[(allmask,tuple(pos[:len(base)]))]
 for i in range(len(base),len(forms)):
  nex=[]
  for m,req in cells:
   for disallowed,wanted in [(neg[i],pos[i]),(pos[i],neg[i])]:
    mm=m&~disallowed
    if mm&wanted and all(mm&p for p in req):nex.append((mm,req+(wanted,)))
  cells=nex
 # all candidates satisfying final signs are extreme rays, since each has 4 independent active forms.
 return base,forms,R,[tuple(idxs(m)) for m,_ in cells]

# common unsigned row/column margin matrix
A0=np.array([[int(k==i) if k<3 else int(k-3==j) for i in range(3) for j in range(3)] for k in range(5)],dtype=np.int64)
W=np.array([0,0,0,0,1,3,0,9,27],dtype=np.int64)

def exps(n,d):
 if n==1:yield (d,);return
 for i in range(d+1):
  for z in exps(n-1,d-i):yield (i,)+z
EXPS=[x for d in range(5) for x in exps(5,d)]
MUL=[math.factorial(sum(x))//math.prod(math.factorial(k) for k in x) for x in EXPS]

def powlin(l,e):return math.prod(int(x)**k for x,k in zip(l,e))
def trees():
 out=[]
 for T in I.combinations(range(9),5):
  B=S.Matrix(A0[:,T].tolist());det=B.det()
  if det==0:continue
  assert abs(det)==1
  inv=np.array(B.inv().tolist(),dtype=np.int64);assert np.max(np.abs(inv))<=1
  N=tuple(i for i in range(9) if i not in T)
  L=W[list(T)]@inv;D=W[list(N)]-L@A0[:,N];assert np.all(D!=0)
  V=[m*powlin(L,e) for m,e in zip(MUL,EXPS)]
  out.append((T,N,inv,L,D,V))
 assert len(out)==81
 return out
TREES=trees()

def contributions(bits):
 signs=np.array([1-2*v for v in bits],dtype=np.int64);out=[]
 for T,N,inv,L,D,V in TREES:
  ds=[int(d)*int(signs[e]) for d,e in zip(D,N)];c=[Q(1),Q(0),Q(0),Q(0),Q(0)]
  for d in ds:
   h=[Q(1),Q(-d,2),Q(d*d,12),Q(0),Q(-d**4,720)]
   c=[sum(c[i]*h[k-i] for i in range(k+1)) for k in range(5)]
  q=[Q(24)*c[4-k]/(math.prod(ds)*math.factorial(k)) for k in range(5)]
  out.append([q[sum(e)]*v for e,v in zip(EXPS,V)])
 den=math.lcm(*(x.denominator for v in out for x in v));return den,[[int(x*den) for x in v] for v in out]

def mask_at(x,bits):
 out=[]
 for k,(T,N,inv,L,D,V) in enumerate(TREES):
  y=(inv@x)*np.array([1-2*bits[i] for i in T]);assert np.all(y!=0)
  if np.all(y>0):out.append(k)
 return tuple(out)

def p_at_mask(mask,den,ct):
 P={}
 for j,e in enumerate(EXPS):
  val=sum(ct[i][j] for i in mask);assert val%den==0,(mask,e,val,den)
  if val:P[e]=val//den
 return P

def subst(P,rs):
 # P in original x coordinates; substitute ray linear forms, any number of rays.
 n=len(rs);zero=(0,)*n;linear=[];powers=[]
 for i in range(5):
  l={tuple(int(k==j) for k in range(n)):int(r[i]) for j,r in enumerate(rs) if r[i]}
  pp=[{zero:1}]
  for _ in range(4):pp.append(mul(pp[-1],l))
  powers.append(pp)
 out=defaultdict(int)
 for e,c in P.items():
  q={zero:c}
  for i,k in enumerate(e):
   if k:q=mul(q,powers[i][k])
  for t,v in q.items():out[t]+=v
 return {e:v for e,v in out.items() if v}

def check(P,n):
 if not all(c>0 for c in P.values()):return False,'negative coefficient'
 if P[(0,)*n]!=24:return False,'constant'
 g=[deriv(P,i) for i in range(n)];M={}
 for i,j in I.combinations_with_replacement(range(n),2):
  for e,v in sub(mul(g[i],g[j]),mul(P,deriv(g[i],j))).items():
   if e not in M:M[e]=[[0]*n for _ in range(n)]
   M[e][i][j]=M[e][j][i]=v
 for e,m in M.items():
  if not psd(m):return False,(e,m)
 return True,len(M)

def rank4(R):
 if len(R)<4:return False
 return S.Matrix(R.tolist()).rank()==4

def sorts(bits):
 result={}
 for typ in (0,1):
  pat=[bits[3*i:3*i+3] if typ==0 else bits[i::3] for i in range(3)]
  for i,j in I.combinations(range(3),2):
   if pat[i]!=pat[j] or any(pat[k]==pat[i] for k in range(i+1,j)):continue
   if typ==0:
    w=[0]*5;w[i]=-1;w[j]=1
   elif j<2:
    w=[0]*5;w[3+i]=-1;w[3+j]=1
   else:
    w=[1,1,1,-1,-1];w[3+i]-=1
   def transform(v,typ=typ,i=i,j=j):
    z=list(v)+[sum(v[:3])-sum(v[3:])];ii=i+3*typ;jj=j+3*typ;z[ii],z[jj]=z[jj],z[ii];return z[:5]
   result[tuple(w)]=np.array([transform(v) for v in np.eye(5,dtype=np.int64)],dtype=np.int64)
 return result

def jump(P,Q,w,r):
 if P==Q:return True
 D=sub(P,Q)
 if subst(D,r):return False,'continuity'
 k=next(i for i,v in enumerate(w) if v)
 g=subst(deriv(D,k),r)
 return (True if all(c*int(w[k])<=0 for c in g.values()) else (False,('positive jump',w,[(e,c) for e,c in g.items() if c*int(w[k])>0][:10])))

def check_glue(bits,verbose=True):
 base,forms,R,cells=fan(bits);den,ct=contributions(bits);Pcache={};polys=[];D=R@np.array(forms,dtype=np.int64).T;facets=defaultdict(list);mids=[]
 for i,rs in enumerate(cells):
  r=R[list(rs)];mid=r.sum(axis=0);mids.append(mid);mask=mask_at(mid,bits)
  if mask not in Pcache:Pcache[mask]=p_at_mask(mask,den,ct)
  polys.append(Pcache[mask]);seen=set()
  for j,w in enumerate(forms):
   face=tuple(k for k in rs if D[k,j]==0)
   if face in seen or len(face)<4:continue
   seen.add(face)
   if rank4(R[list(face)]):facets[face].append((i,j))
 internal=reflected=outer=0;bad=0;realjumps=0;syms=sorts(bits)
 for face,adj in facets.items():
  r=R[list(face)]
  if len(adj)==2:
   (i,j),(k,l)=adj;w=np.array(forms[j],dtype=np.int64)
   assert (w@mids[i])*(w@mids[k])<0
   if w@mids[i]<0:w=-w
   z=jump(polys[i],polys[k],w,r);internal+=1;realjumps+=int(polys[i]!=polys[k])
  elif len(adj)==1:
   i,j=adj[0];sy=[w for w in syms if np.all(r@np.array(w,dtype=np.int64)==0)]
   if not sy:
    # actual boundary of flow cone, some feasible-cut inequality active
    assert any(np.all(r@np.array(w,dtype=np.int64)==0) for w in base if w not in syms)
    outer+=1;continue
   assert len(sy)==1
   w=sy[0];Q=subst(polys[i],syms[w]);z=jump(polys[i],Q,w,r);reflected+=1
  else:raise Exception('not a fan',face,adj)
  if z is not True:
   bad+=1
   if verbose and bad<=3: print('BAD JUMP',face,adj,z,flush=True)
 if verbose:print('FACETS',len(cells),'internal',internal,'genuine',realjumps,'sorting',reflected,'outer',outer,'bad',bad,flush=True)
 return internal,reflected,outer,bad

TYPES=[(0,0,0),(0,0,1),(0,0,2),(0,0,3),(0,1,2),(0,1,3),(0,2,2)]
EXPECTED=[(26,5408,38,44,10),(216,55356,454,136,76),(204,40205,424,114,94),(47,6520,80,50,25),(740,177122,1818,0,332),(307,59832,696,80,143),(154,20344,310,76,90)]

def ferrers(l):return tuple(int(j<l[i]) for i in range(3) for j in range(3))
def orbit(A):
 return {tuple((A[p[j]*3+q[i]] if tr else A[p[i]*3+q[j]])^sgn for i in range(3) for j in range(3)) for p in I.permutations(range(3)) for q in I.permutations(range(3)) for tr in (0,1) for sgn in (0,1)}
def nested(A):
 rows=[{j for j in range(3) if A[3*i+j]} for i in range(3)]
 return all(u<=v or v<=u for u,v in I.combinations(rows,2))
def verify_types():
 covered=set()
 for l in TYPES:
  O=orbit(ferrers(l));assert not covered&O;covered|=O
 actual={a for a in I.product((0,1),repeat=9) if nested(a)}
 assert covered==actual and len(covered)==230

def monotonic_polynomials(P,bits):
 g=[deriv(P,k) for k in range(5)];d=[]
 for e in range(9):
  p=defaultdict(int)
  for i in range(5):
   for m,v in g[i].items():p[m]+=int(A0[i,e])*(1-2*bits[e])*v
  d.append({m:v for m,v in p.items() if v})
 return d

def main():
 verify_types(); total=[0]*5
 ids=range(7) if len(sys.argv)==1 else [int(sys.argv[1])]
 for k in ids:
  l=TYPES[k];bits=ferrers(l);base,forms,R,cells=fan(bits);den,ct=contributions(bits);Pcache={};Mcache={};cnt=0
  assert len(cells)==EXPECTED[k][0]
  for i,rs in enumerate(cells):
   r=R[list(rs)];mid=r.sum(axis=0);mask=mask_at(mid,bits);assert mask
   if mask not in Pcache:
    Pcache[mask]=p_at_mask(mask,den,ct);Mcache[mask]=monotonic_polynomials(Pcache[mask],bits)
   P=Pcache[mask];Q=subst(P,r);ok,z=check(Q,len(r));assert ok,(l,i,z);cnt+=z
   for p in Mcache[mask]:assert all(v>=0 for v in subst(p,r).values()),(l,i,'monotonicity')
  internal,reflected,outer,bad=check_glue(bits,False);assert not bad
  actual=(len(cells),cnt,internal,reflected,outer);assert actual==EXPECTED[k],(l,actual)
  print('PASS',l,'cells, PSD, internal facets, symmetry facets, outer facets',actual,'monotonic',9*len(cells),flush=True)
  total=[a+b for a,b in zip(total,actual)]
 print('TOTAL',total,'monotonic',9*total[0],flush=True)

if __name__=='__main__':main()
