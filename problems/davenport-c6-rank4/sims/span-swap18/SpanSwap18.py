#!/usr/bin/env python3
"""Independent six-case full-singleton-span gate for family B, p=5.
Exact int16 arithmetic (every intermediate magnitude < 2**15). Requires NumPy,
Python 3.10+ and a C++17 compiler. No cached input. The six cases can be run
individually with --case; the default writes the domain file and runs the DFS.
"""
import argparse
from itertools import combinations, combinations_with_replacement, product
from collections import defaultdict, Counter
from functools import reduce
from pathlib import Path
import subprocess
import numpy as np

G=list(range(4,16))
def dual(cols):
 return [sum(((a&g).bit_count()%2)<<j for j,g in enumerate(cols)) for a in range(16)]
def kernel(cols):
 return np.array([[m>>j&1 for j in range(len(cols))]
   for m in range(1<<len(cols))
   if reduce(int.__xor__,(cols[i] for i in range(len(cols)) if m>>i&1),0)==0],dtype=np.int16)
D=dual(G);K=kernel(G);assert K.shape==(256,12)
classes=defaultdict(list)
for J in combinations(range(12),3):
 mask=sum(1<<j for j in J);classes[min(mask^d for d in D)].append(J)
assert len(classes)==116
U=np.array(list(product(range(5),repeat=4)),dtype=np.int16)
powers=np.array([125,25,5,1],dtype=np.int16)
def enc(x):return np.asarray(x)@powers
mon3=list(combinations_with_replacement(range(4),3))+[(i,) for i in range(4)]
mon4=[()]+list(combinations_with_replacement(range(4),2))+list(combinations_with_replacement(range(4),4))
def eval_table(mon):
 return np.stack([np.prod(U[:,m],axis=1)%5 if m else np.ones(625) for m in mon],axis=1).astype(np.int16)
V3=eval_table(mon3);V4=eval_table(mon4)
base=np.array([[(v//5**i)%5 for i in range(4)] for v in [17,17,23,23,55,55,80,80,68,68,93,93]],dtype=np.int16)
x=np.array([0,0,0,1],dtype=np.int16)
def swapped(j):
 Y=base.copy();Y[j]=x;return Y

def echelon(rows, ini=None):
 """Return a row-echelon basis of a consistent augmented system, else None."""
 rows=np.array(rows,dtype=np.int16).copy()%5
 if ini is not None:rows=np.vstack((ini,rows))
 i=0
 for j in range(rows.shape[1]-1):
  nz=np.flatnonzero(rows[i:,j]);
  if len(nz)==0:continue
  k=i+nz[0];rows[[i,k]]=rows[[k,i]]
  rows[i]=rows[i]*pow(int(rows[i,j]),-1,5)%5
  rows[i+1:]=(rows[i+1:]-rows[i+1:,j:j+1]*rows[i])%5
  i+=1
  if i==len(rows):break
 if np.any(rows[i:,-1]):return None
 return rows[:i]

def expanded(j):
 # Direct 14-singleton interpolation is an independent replay of the
 # much smaller top-quartic line certificate in SwapLine18.lean.
 K14=kernel(G+[G[j],G[j]]);assert K14.shape==(1024,14)
 Y=np.vstack((swapped(j),base[j]));T=Y.sum(axis=0)%5
 A=(3*T-K14[:,:13]@Y)%5;fac=3-K14[:,13:14]
 rhs=np.zeros(1024,dtype=np.int16);rhs[0]=rhs[-1]=1
 out=[];counts=Counter()
 for z in U:
  ix=enc((A+fac*z)%5)
  if ix[0] in ix[1:-1] or ix[-1] in ix[1:-1]:counts['collision']+=1;continue
  rows=np.unique(np.column_stack((V4[ix],rhs)),axis=0)
  if echelon(rows) is not None:out.append(int(enc(z)))
  else:counts['inconsistent']+=1
 assert sorted(out)==sorted(int(enc((base[j]+t*(x-base[j]))%5)) for t in range(5))
 assert counts=={'collision':49,'inconsistent':571}
 return out

def puncture(j,g):
 Y=swapped(j);Y[g]=0;S=K@Y%5;T=S[-1];A=(3*T-S)%5;fac=3-K[:,g:g+1]
 rhs=np.zeros(256,dtype=np.int16);rhs[0]=1;rhs[-1]=4
 out=[]
 for y in U:
  ix=enc((A+fac*y)%5)
  if ix[0] in ix[1:-1] or ix[-1] in ix[1:-1] or ix[0]==ix[-1]:continue
  if echelon(np.unique(np.column_stack((V3[ix],rhs)),axis=0)) is not None:out.append(int(enc(y)))
 assert int(enc(swapped(j)[g])) in out
 return out

def quartic_domains(j):
 Y=swapped(j);s=K@Y%5;total=s[-1];S=-total%5;Senc=int(enc(S))
 F=set(map(int,enc(-s[1:-1]%5)));assert not F.intersection({0,Senc})
 E=[]
 for g in range(12):
  es=[]
  for Js in classes.values():
   if any(g in J for J in Js):continue
   rr=np.zeros(46,dtype=np.int16)
   for J in Js:
    Z=Y[list(J)+[g]]
    for mask in product(range(2),repeat=4):
     rr+=(-1)**sum(mask)*V4[enc(np.array(mask)@Z%5)]
   es.append(np.r_[rr%5,3])
  assert len(es)==61
  E.append(echelon(es))
 ss,inds=np.unique(s,axis=0,return_index=True);assert len(ss)==36
 typed=[];nD=0
 for a in U:
  aa=int(enc(a))
  if aa==0 or aa==Senc or aa in F or enc((S-a)%5) in F:continue
  rows=np.column_stack((V4[enc((3*(total+a)-ss)%5)],(inds==0).astype(np.int16)))
  R=echelon(rows)
  if R is None:continue
  nD+=1;gs=[g for g,R2 in enumerate(E) if R2 is not None and echelon(R2,R) is not None]
  if gs:typed.append((aa,gs))
 return Senc,sorted(F),typed,nD

def run(j):
 P=[expanded(j) if g==j else puncture(j,g) for g in range(12)]
 S,F,T,nD=quartic_domains(j)
 A=[]
 for a,gs in T:
  H=[g for g in gs if any(int(enc((U[a]-U[u])%5)) in P[g] for u in P[g])]
  if H:A.append((a,H))
 forced=[a for a,gs in A if j in gs and int(enc((U[a]-base[j])%5)) in P[j]]
 expected={0:(500,47,82,33),2:(501,69,103,31),4:(495,52,92,37),6:(495,52,92,37),8:(497,65,109,39),10:(497,65,109,39)}
 got=(nD,len(T),sum(len(gs) for a,gs in T),len(A));assert got==expected[j],(j,got)
 assert len(forced)==5
 print('case',j,'punctures',[len(p) for p in P],'D/DE/typed/final',got,'forced',forced,flush=True)
 return ' '.join(map(str,[j,S,len(F),*F,len(A),*[a for a,gs in A],len(forced),*forced]))+'\n'

if __name__=='__main__':
 ap=argparse.ArgumentParser();ap.add_argument('--case',type=int,choices=range(0,12,2));a=ap.parse_args()
 if a.case is not None:print(run(a.case),end='')
 else:
  here=Path(__file__).resolve().parent
  out=''.join(run(j) for j in range(0,12,2))
  (here/'span_swap_domains.txt').write_text(out)
  subprocess.run(['g++','-std=c++17','-O3','SpanSwap18.cpp','-o','SpanSwap18'],cwd=here,check=True)
  subprocess.run(['./SpanSwap18'],cwd=here,check=True)
