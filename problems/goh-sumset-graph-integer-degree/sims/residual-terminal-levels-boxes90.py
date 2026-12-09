#!/usr/bin/env python3
"""Exact closed dyadic cover for prime overlap/nonclique, A44+A90.
Usage: python3 residual-terminal-levels-boxes90.py 2000 33 2
"""
from math import isqrt
from collections import Counter
import sys
Q0=int(sys.argv[1]); DEN=int(sys.argv[2]);NUM=int(sys.argv[3])
D=1<<24; E=(D+Q0-1)//Q0; MAXDEPTH=66
N=Counter();bad=[];maxdepth=0

def close(box):
 b,B,c,C,s,S=box;U=D-s;ul=D-S
 if B<=0 or 2*b+c-E>S:return 'Kneser'
 T=NUM*s*D//(DEN*B)
 hi=min(C,U,S-b-c)
 if T>hi:return 'degree'
 loell=s-2*B-C
 if loell>=min(B,hi):return 'excess'
 H=S-b-c-T
 if H<0:return 'degree'
 if T>2*H and 3*(S-b-c)-2*T<=D and b>max(2*E,4*H):return 'terminal'
 h=S-2*b-c+3*E
 if 9*h<=b and 9*h<=ul and 50*h<=D:return 'inverse'
 G=C-T
 if G<0:return 'degree'
 if T>2*H and 3*(S-b-c)-2*T<=D and b>2*E:
  W=min(H,4*H+E-b)
  if T>H+G and b>H+2*E:W=min(W,(4*H-b+2)//3)
  for j in range(1,9):
   if T>j*H+G and (j+1)*b+c-j*W-2*j*E>D:return 'terminal-expansion'
  if W<0:return 'terminal-Y'
  KY=min(T,D-(S-b-c))
  def term_slice(wl,wu):
   HH=H-wl if T>H+G else H
   if HH<0:return True
   M=b-wu-2*E
   if M<=0:return False
   for j in range(1,10):
    if T>j*HH+G:
     if (j+1)*b+c-j*wu-2*j*E>D:return True
     K=max(E,2*G+E)
     if K<=min(b,c) and 2*min(D,b+c-K)+min(D,j*M)>D:return True
   if KY<=E:return False
   for j in range(1,9):
    mm=min(M,(D-E)//j)
    if mm<=0:continue
    for K in {KY,min(KY,(j+1)*HH),min(KY,max(E,j*mm//2))}:
     if K<=E:continue
     low=mm*sum(max(0,K-E-i*HH) for i in range(1,j+1))
     if low>K*K:return True
   return False
  if term_slice(0,W):return 'terminal-levels'
  if W>0 and all(term_slice(W*i//8,(W*(i+1)+7)//8) for i in range(8)):return 'terminal-levels-sliced'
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
  if len(bad)<=5:print('BAD',tuple(x/D for x in box),flush=True)
  if len(bad)>=10:raise RuntimeError('too many unresolved boxes')
  return
 widths=[box[1]-box[0],box[3]-box[2],box[5]-box[4]]
 i=2*max(range(3),key=widths.__getitem__);m=(box[i]+box[i+1])//2
 if m==box[i] or m==box[i+1]:raise RuntimeError('grid exhausted')
 L=list(box);R=list(box);L[i+1]=m;R[i]=m
 visit(tuple(L),depth+1);visit(tuple(R),depth+1)
visit((NUM*D//DEN,D//2,0,D,0,D),0)
print('Q0',Q0,'DEN',DEN,'NUM',NUM,'D',D,'E',E,'depth',maxdepth,'counts',dict(N),'bad',len(bad))
assert not bad
