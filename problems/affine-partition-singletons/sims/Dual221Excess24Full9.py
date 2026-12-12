#!/usr/bin/env python3
"""Mass221, e=24, J<=12. Exact proof replay; numerical LP proposes integer separators only.
  python Dual221Excess24Full9.py generate signed24.txt cert24.jsonl 4
  python Dual221Excess24Full9.py verify signed24.txt cert24.jsonl
"""
from Dual221High9 import instance,solve as propose,check,feasible_j,star
from math import comb
from heapq import heappush,heappop
from itertools import combinations_with_replacement
from collections import Counter
import numpy as np
import multiprocessing as mp
import json,sys

def solve(C,b):
 try:return propose(C,b)
 except RuntimeError:return None

def js(H,E,e=24):return feasible_j(H,E,e,jmax=12)
def minV(T,n):
 m=T//n
 return n*m*(m-1)+2*m*(T-n*m)

def signed_tests(H,maxD=24):
 # active types include zero, which can be split just like any other class.
 types=[0]+[i+1 for i,h in enumerate(H) if h]
 hh=np.array([307-sum(H)]+[H[i-1] for i in types[1:]],dtype=np.int64)
 out=[]
 for a in range(1,9):
  q=np.array([(a*i+8)%17-8 for i in types],dtype=np.int64)
  r=(13*a+8)%17-8;G=int(hh@q);Q=int(hh@(q*q))
  def append(g,qq,c,t):
   assert (g-18*r)%17==0 and (qq-r*r)%17==0
   E=(g-18*r)//17;T=r+18*E;V=(qq-r*r)//17+E*E-T;m=T//307;D=V-minV(T,307)
   if D<=maxD:
    assert D>=0
    out.append((D,tuple(map(int,q)),r,E,m,c,t,int(hh[c]) if c>=0 else 0))
  append(G,Q,-1,0)
  for c in sorted(range(len(q)),key=lambda i:q[i]):
   x=int(q[c]);h=int(hh[c]);
   for t in range(1,h):append(G+17*t,Q+17*(2*x+17)*t,c,t)
   G+=17*h;Q+=17*(2*x+17)*h;q[c]+=17
   append(G,Q,-1,0)
 return sorted(set(out))

def mask_lines(H,A,tests=None,maxD=24):
 # A has zero column followed by active nonzero weights.
 if tests is None:tests=signed_tests(H,maxD)
 valid=np.arange(len(A)); B=A
 for D,q,r,E,m,c,t,h in tests:
  if not len(valid):break
  q=np.array(q,np.int64);base=(B@q-r)//17-m;s=E+q-18*m
  assert np.all((B@q-r)%17==0)
  ok=np.ones(len(B),dtype=bool)
  if c<0:
   b=base;lower=b*(b-1)+np.sum(B*minV(s[None,:]-b[:,None],17),axis=1)
   ok=lower<=D
  else:
   n=B[:,c];lo=np.maximum(0,t-h+n);hi=np.minimum(t,n)
   # Every k in the interval can occur by choosing the flipped subset.
   for k in range(int(lo.min()),int(hi.max())+1):
    z=(k>=lo)&(k<=hi)&ok
    if not z.any():continue
    b=base[z]+k;S=s[None,:]-b[:,None];req=b*(b-1)+np.sum(B[z]*minV(S,17),axis=1)
    req+=k*(minV(s[c]+17-b,17)-minV(s[c]-b,17))
    ids=np.flatnonzero(z);ok[ids[req>D]]=False
  if not ok.all():valid=valid[ok];B=B[ok]
 return valid

def refined_instance(H,tests=None,maxD=24):
 C,b=instance(H);n=sum(h>0 for h in H);A=C[:,1:1+n];A=np.column_stack([18-A.sum(1),A]);ix=mask_lines(H,A,tests,maxD)
 return C[ix],b,len(C)

def forced_l(H,J,S,e=24):
    N=sum(H); delta=N+S//2-(47+e)
    if N+S//2>=64+e or J==0:return 0
    d=J//2;D=d*delta;l=min(d,2)
    if d>=3 and H[0]>3*delta+1:return d
    for k in range(3,d+1):
        if H[0]-D//(d-k+1)>comb(d,k):l=k
    return l

def min_line_S(m,A,K,minpos):
    vals=[];mass=0;ss=0;pos=0
    for i,c in enumerate(m,1):
        lb=max(0,(A-(13-i)+16)//17)
        if lb>i:return None
        vals.extend((lb,i) for _ in range(c));mass+=lb*c;ss+=lb*(lb-1)*c;pos+=c if lb else 0
    if A>13 and sum(m)<18:return None
    if mass>K:return None
    hp=[]
    for j,(b,i) in enumerate(vals):
        if b<i:heappush(hp,(b,j,i))
    for _ in range(K-mass):
        if not hp:return None
        b,j,i=heappop(hp);ss+=2*b;pos+=b==0;b+=1
        if b<i:heappush(hp,(b,j,i))
    if pos<minpos:return None
    return ss

def candidate_lines_all(H,E,J,S,e=24):
    N=sum(H);delta=N+S//2-(47+e);d=J//2;l=forced_l(H,J,S,e)
    if l<2:return None
    # enumerate possible actual # doubles on the chosen line, at least l
    for k in range(l,d+1):
        D=k*delta
        # outside misses <=D -> constrain first k-1 classes before enumeration
        def rec(i,left,V,cost,wt):
            if i==12:
                if cost>D or wt%17!=13:return
                yield tuple(V),wt,cost
                return
            w=i+1;miss=max(0,k-w);h=H[i]
            lo=max(0,h-(D-cost)//miss) if miss else 0
            for n in range(lo,min(left,h)+1):
                yield from rec(i+1,left-n,V+[n],cost+miss*(h-n),wt+w*n)
        for m,wt,Cout in rec(0,18,[],0,0):
            t=(wt-13)//17;assert t>=0
            n=sum(m);minpos=n-(D-Cout)//k
            for A in list(range(2*k,14))+list(range(max(17,2*k),18+k)):
                K=A+t
                ss=min_line_S(m,A,K,minpos)
                if ss is None or ss>S:continue
                off=[h-v for h,v in zip(H,m)]
                if k*K+sum(min(k,i+1)*v for i,v in enumerate(off))+(S-ss)//2 < k*(47+e):continue
                yield m,k,A,ss

def marked_instance(rows,H,M):
 # Columns represent an off-M 17-point group indexed by the unique M point.
 ht=np.array([307-sum(H),*H],dtype=np.int64);m=np.array([18-sum(M),*M],dtype=np.int64);off=ht-m
 aa=np.flatnonzero(off);bb=np.flatnonzero(m);pairs=list(combinations_with_replacement(range(len(aa)),2))
 cols=[]
 for j,b in enumerate(bb):
  a=rows[rows[:,b]>0].copy();a[:,b]-=1;a=a[(a<=off).all(1)];a=a[:,aa]
  if not len(a):continue
  q=np.column_stack([np.ones(len(a),np.int64),a]);c=np.zeros((len(a),(len(aa)+1)*len(bb)),dtype=np.int64);c[:,j*(len(aa)+1):(j+1)*(len(aa)+1)]=q
  C=np.column_stack([c]+[a[:,i]*(a[:,i]-1)//2 if i==j else a[:,i]*a[:,j] for i,j in pairs]);cols.append(C)
 O=off[aa];v=np.array([306,*[x for b in bb for x in (17*m[b],*(m[b]*O))],*[O[i]*(O[i]-1)//2 if i==j else O[i]*O[j] for i,j in pairs]],np.int64)
 if not cols:return np.zeros((0,len(v)),np.int64),v
 C=np.vstack(cols);return np.column_stack([np.ones(len(C),np.int64),C]),v

def job(item):
 H,E=item;C,b,orig=refined_instance(H);y=solve(C,b);cnt=Counter(hist=1,columns=len(C));
 if y is not None:return H,E,dict(cnt),[y,check(C,b,y)],[],[]
 n=sum(h>0 for h in H);weights=[i for i in range(1,13) if H[i-1]];rows=np.zeros((len(C),13),dtype=np.int64);rows[:,weights]=C[:,1:1+n];rows[:,0]=18-rows[:,1:].sum(1);rowset={tuple(map(int,r[1:])) for r in rows}
 cnt['need_geometry']+=1;res=[];certs=[]
 for J,S in js(H,E):
  if forced_l(H,J,S)<2:res.append((J,S,None));continue
  cand={m for m,k,A,ss in candidate_lines_all(H,E,J,S)};cnt['candidate']+=len(cand);M=cand&rowset;cnt['rowpass']+=len(M)
  for m in sorted(M):
   K,v=marked_instance(rows,H,m);z=solve(K,v)
   if z is None:res.append((J,S,m));continue
   certs.append((J,S,m,z,check(K,v,z)));cnt['lp']+=1
 return H,E,dict(cnt),None,certs,res

def read_data(path):
 data=[]
 for l in open(path):
  x=list(map(int,l.split()));assert len(x)==13;H=tuple(x[:-1]);E=x[-1]
  assert all(h>=0 for h in H) and sum(H)<=307
  assert sum((i+1)*h for i,h in enumerate(H))==642
  assert sum((i+1)*(11-i)*h for i,h in enumerate(H))==E
  assert (E-378)%34==0 and E<=582
  if list(js(H,E)) and star(H,E,24):data.append((H,E))
 assert len(data)==len(set(data))==3159
 return data

def verify_one(record):
 H,E,c,y,certs,res=record;H=tuple(H);assert not res
 C,b,orig=refined_instance(H);cnt=Counter(hist=1,columns=len(C))
 if y is not None:
  assert not certs and check(C,b,y[0])==y[1]
  return cnt
 cnt['need_geometry']+=1
 weights=[i for i in range(1,13) if H[i-1]];n=len(weights)
 rows=np.zeros((len(C),13),dtype=np.int64);rows[:,weights]=C[:,1:1+n];rows[:,0]=18-rows[:,1:].sum(1)
 rowset={tuple(map(int,r[1:])) for r in rows}
 D={}
 for J,S,m,z,score in certs:
  key=J,S,tuple(m);assert key not in D;D[key]=z,score
 seen=set()
 for J,S in js(H,E):
  assert forced_l(H,J,S)>=2
  cand={m for m,k,A,ss in candidate_lines_all(H,E,J,S)};cnt['candidate']+=len(cand)
  M=cand&rowset;cnt['rowpass']+=len(M)
  for m in M:
   K,v=marked_instance(rows,H,m);key=J,S,m;z,s=D[key];assert check(K,v,z)==s;seen.add(key);cnt['lp']+=1
 assert seen==set(D)
 return cnt

def main():
 assert __debug__
 mode,inp,out,*rest=sys.argv[1:];data=read_data(inp)
 if mode=='generate':
  with mp.Pool(int(rest[0]) if rest else 1) as pool,open(out,'w') as f:
   C=Counter();bad=0
   for i,rec in enumerate(pool.imap_unordered(job,data,chunksize=1),1):
    H,E,c,y,certs,res=rec;C.update(c);bad+=bool(res);f.write(json.dumps(rec)+'\n');f.flush()
    if i%100==0:print(i,dict(C),'unresolved',bad,flush=True)
   print('FINAL',dict(C),'unresolved',bad,flush=True);assert bad==0
 elif mode=='verify':
  D={}
  for l in open(out):
   rec=json.loads(l);key=tuple(rec[0]),rec[1];assert key not in D;D[key]=rec
  assert set(D)==set(data)
  C=Counter()
  with mp.Pool(int(rest[0]) if rest else 1) as pool:
   for i,c in enumerate(pool.imap_unordered(verify_one,[D[x] for x in data],chunksize=1),1):
    C.update(c)
    if i%100==0:print(i,dict(C),flush=True)
  assert C['hist']==3159
  print('EXACT PASS',dict(C),flush=True)
 else:raise ValueError(mode)
if __name__=='__main__':main()
