#!/usr/bin/env python3
"""Exact outward-rounded dyadic boxes: prime quotient, overlap, nonclique.
Usage: python3 residual-prime-boxes44.py 2000 16
       python3 residual-prime-boxes44.py 70 17 conditional
The second run assumes the specified asymmetric prime inverse conjecture.
"""
from math import isqrt
from collections import Counter
import sys
Q0=int(sys.argv[1]) if len(sys.argv)>1 else 2000
DEN=int(sys.argv[2]) if len(sys.argv)>2 else 16
COND=len(sys.argv)>3 and sys.argv[3]=="conditional"
assert (Q0,DEN,COND) in [(2000,16,False),(70,17,True)]
D=1<<24
E=(D+Q0-1)//Q0
MAXDEPTH=66
N=Counter();bad=[];maxdepth=0

def close(box):
 b,B,c,C,s,S=box;U=D-s;ul=D-S
 if B<=0 or 2*b+c-E>S:return 'Kneser'
 T=s*D//(DEN*B)
 hi=min(C,U,S-b-c)
 if T>hi:return 'degree'
 loell=s-2*B-C
 if loell>=min(B,hi):return 'excess'
 if COND:
  h=S-2*b-c+E
  if h+3*E<=b and h+3*E<=ul and D-B-C>2*h and T>3*h+E:return 'inverse-conjecture'
 else:
  h=S-2*b-c+3*E
  if 9*h<=b and 9*h<=ul and 50*h<=D:return 'inverse'
 G=C-T
 if G<0:return 'degree'
 L=max(0,min(D-E,2*c-2*E))
 if L*max(0,2*T-U)>C*C:return 'difference'
 k=(2*c-U)//2
 if k>E and k<=c:
  if (k-E)*max(0,min(D,2*c-k)-U)>C*G:return 'CC'
 if 2*T-U>G:
  K=max(E,2*G+E)
  if K<=min(b,c) and 2*min(D,b+c-K)>D-max(0,min(D,2*c-E)):return 'BP'
 lstar=isqrt(max(0,2*G*(b+c-4*G)))
 for l in {min(c,lstar),min(c,2*G+E+1),c,*[(i*c)//12 for i in range(1,12)]}:
  if l<=G+E or l>c:continue
  k=max(G,(2*G*(l-G)+l-1)//l)+E
  if k>min(b,c):continue
  if (min(D,2*c-l)-D)*(l-E)+2*(l-E-G)*min(D,b+c-k)>0:return 'W'
 return None

def visit(box,depth):
 global maxdepth
 N['nodes']+=1;maxdepth=max(maxdepth,depth)
 r=close(box)
 if r:N[r]+=1;return
 if depth>=MAXDEPTH:
  bad.append(box);N['bad']+=1
  if len(bad)<=10:print('BAD',tuple(x/D for x in box),flush=True)
  if len(bad)>=100:raise RuntimeError('too many')
  return
 widths=[box[1]-box[0],box[3]-box[2],box[5]-box[4]]
 i=2*max(range(3),key=widths.__getitem__);m=(box[i]+box[i+1])//2
 if m==box[i] or m==box[i+1]:raise RuntimeError('grid exhausted')
 L=list(box);R=list(box);L[i+1]=m;R[i]=m
 visit(tuple(L),depth+1);visit(tuple(R),depth+1)

visit((D//DEN,D//2,0,D,0,D),0)
print('Q0',Q0,'DEN',DEN,'D',D,'E',E,'depth',maxdepth,'counts',dict(N),'bad',len(bad))
assert not bad
