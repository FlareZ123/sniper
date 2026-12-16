#!/usr/bin/env python3
"""Exact row-norm height bound for A22 quotient-19 interpolation plans.
No modular systems are rerun: the established full-rank and residual GCD
checks apply to identical spaces. All calculations here are integers."""
from collections import defaultdict
from math import comb
from pathlib import Path
import ast,sys

def cbits(z):
 assert z>0
 return ((z-1).bit_length()+1)//2

def row0(D,Ij,h):
 # K^j=sum C[j][e][eps]*(K^2-K-18)^e*K^eps.
 C=[[[1,0]]]
 for j in range(1,D+1):
  old=C[-1];new=[[0,0] for _ in range((j//2)+1)]
  for e,(a,b) in enumerate(old):
   new[e][0]+=18*b;new[e][1]+=a+b
   if b:new[e+1][0]+=b
  C.append(new)
 pref=[]
 for t in range(h):
  a=[];s=0
  for i in range(Ij[0]+1):
   if i>=t:s+=comb(i,t)**2
   a.append(s)
  pref.append(a)
 bits=0;rows=0
 for e in range(h):
  for ep in range(2):
   c=[(C[j][e][ep] if e<len(C[j]) else 0)**2 for j in range(D+1)]
   for t in range(h-e):
    z=sum(cj*pref[t][I] for cj,I in zip(c,Ij));assert z
    bits+=cbits(z);rows+=1
 assert rows==h*(h+1)
 return bits

def exact_period_norms(plans,l):
 # A schedule contribution: polynomial A^p*(A-1)^d, p in [start,end],
 # all squared coefficient sums multiplied by binom(j,e)^2.
 tasks=defaultdict(list);norms={}
 for idx,plan in enumerate(plans):
  b,g,D,W,h,m,u,v=plan;I=[(W-g*j)//48 for j in range(D+1)]
  blocks=[(1,m)] if l==19 else [(2,u),(3,v)]
  for block,deg in blocks:
   for e in range(deg):
    T=deg-e;key=(idx,block,e);norms[key]=[0]*(T*l)
    for j in range(e,D+1):
     if block==2 and j!=e:continue
     # Block 1: q^(D-j+T) A^(i+D-j) (Z-1)^j.
     # Block 2: q^T A^i K^e.
     # Block 3: q^T A^(i+D-j) (Z+1)^j.
     d=D-j+T if block==1 else T
     s=0 if block==2 else D-j
     tasks[d].append((s,s+I[j],T,comb(j,e)**2,key))
 if not tasks:return {}
 maxT=max(t[2] for ts in tasks.values() for t in ts);L=l*maxT
 # Coordinates r + l*t in A^r T^t with T=A^l-1.
 def mul_A(B):
  C=[0]*L
  for t in range(maxT):
   k=t*l;C[k+1:k+l]=B[k:k+l-1];C[k]=B[k+l-1]+(B[k-1] if t else 0)
  return C
 B=[1]+[0]*(L-1)
 for d in range(1,max(tasks)+1):
  B=[x-y for x,y in zip(mul_A(B),B)]
  if d not in tasks:continue
  # Only p values needed by this d, inclusive prefix of coefficient squares.
  P=max(t[1] for t in tasks[d]);pref=[[0]*L];C=B
  for p in range(P+1):
   pref.append([a+x*x for a,x in zip(pref[-1],C)])
   if p<P:C=mul_A(C)
  for s,end,T,weight,key in tasks[d]:
   a,b=pref[s],pref[end+1];v=norms[key]
   for i in range(T*l):v[i]+=weight*(b[i]-a[i])
 out=defaultdict(int)
 for (idx,block,e),a in norms.items():
  for t in range(len(a)//l):
   # q^(deg-e) divides the polynomial. One residue in each order is
   # redundant, even if the chosen residue changes with order.
   z=sorted(a[t*l:(t+1)*l]);assert all(x>0 for x in z[:-1])
   out[idx,block]+=sum(cbits(x) for x in z[:-1])
 return out

def run(plans):
 n19=exact_period_norms(plans,19);print('BLOCK19 done',file=sys.stderr,flush=True)
 n18=exact_period_norms(plans,18);print('BLOCK18 done',file=sys.stderr,flush=True)
 top=0
 for idx,plan in enumerate(plans):
  b,g,D,W,h,m,u,v=plan;I=[(W-g*j)//48 for j in range(D+1)];N=sum(i+1 for i in I);lg=(N-1).bit_length();R=h*(h+1)+9*m*(m+1)+17*(u*(u+1)+v*(v+1))//2
  assert D==W//g and N>R
  bits=[row0(D,I,h),n19.get((idx,1),0),n18.get((idx,2),0),n18.get((idx,3),0)]
  H=sum(bits)+lg+17;L=h+m+v+max(h,u,v)+m+u+v
  gap=48*h+(b+96)*m+b*u+(b+48)*v-W;assert gap>0
  S=32*(H+lg+D+L)//gap+1;top=max(top,S)
  print(b,g,S,*bits,flush=True)
 print('CUTOFF',top,flush=True)
 return top
if __name__=='__main__':
 path=Path(sys.argv[1]) if len(sys.argv)>1 else Path(__file__).with_name('q19_interpolation_plans_agent22.py')
 src=path.read_text()
 if path.suffix=='.py':
  rows=[ast.literal_eval(n.value) for n in ast.parse(src).body if isinstance(n,ast.Assign) and any(isinstance(t,ast.Name) and t.id=='TABLE' for t in n.targets)]
  assert len(rows)==1
  src=rows[0]
 plans=[tuple(map(int,l.split())) for l in src.splitlines() if l.strip()]
 assert len(plans)==54 and plans[0][0]==24 and plans[-1][1]==208 and all(x[1]==y[0] for x,y in zip(plans,plans[1:]))
 assert run(plans)==334036
