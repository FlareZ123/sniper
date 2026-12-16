#!/usr/bin/env python3
"""Exact closed dyadic q=2p cover. Based on A90's prime terminal-start cover.
All inequalities use explicit outward integer bounds; proof in accompanying note.
"""
from math import isqrt
from collections import Counter
import sys
Q0=int(sys.argv[1]) if len(sys.argv)>1 else 1000
D=1<<27
E=(D+Q0-1)//Q0
MAXDEPTH=80
N=Counter(); bad=[]; maxdepth=0

def close(box):
 b,B,c,C,s,S=box; U=D-s; ul=D-S
 if B<=0 or 2*b+c-E>S:return 'Kneser'
 T=s*D//(17*B)
 hi=min(C,U,S-b-c)
 if T>hi:return 'degree'
 loell=s-2*B-C
 if loell>=min(B,hi):return 'excess'
 H=S-b-c-T
 if H<0:return 'degree'
 ell=S-2*b-c+E
 # All four fibers populated in this small-excess case; one of four e_ij <= (ell+1)/2.
 if (b>=10*ell+46*E and ul>=10*ell+46*E and D>=50*ell+250*E and c>2*ell+2*E
     and 2*T>C+6*ell+8*E):return 'inverse-parity'
 G=C-T
 if G<0:return 'degree'
 L=max(c,min(D//2,2*c-2*E))
 if max(0,L-E)*max(0,2*T-U)>C*C:return 'difference'
 for k in {min(c,(2*c-U)//2),*[i*c//12 for i in range(1,13)]}:
  if k>E and k<=c:
   if (k-E)*max(0,min(D//2,2*c-k)-U)-E*E>C*G:return 'CC'
 if 2*T-U>G:
  K=max(2*E,2*G+E); klo=K-E
  if K<=min(b,c) and 2*(klo*min(D//2,b+c-K)-E*E)>klo*(D-L):return 'BP'
 lstar=isqrt(max(0,2*G*(b+c-4*G)))
 for l in {min(c,lstar),min(c,2*G+E+1),c,*[(i*c)//12 for i in range(1,12)]}:
  if l<=G+E or l>c:continue
  k=max(G,(2*G*(l-G)+l-1)//l)+E
  if k>min(b,c) or k<=E:continue
  # W: Dval >= min(p,2c-l)-1/(lq), Eval similarly.
  dl=min(D//2,2*c-l)-(E*E+l-E-1)//(l-E)
  el=min(D//2,b+c-k)-(E*E+k-E-1)//(k-E)
  if (dl-D)*(l-E)+2*(l-E-G)*max(0,el)>0:return 'W'
 if b<=4*E:return None
 W=min(H,B)
 Y=T>H+G
 KY=min(T,D//2-(S-b-c))
 def term_slice(wl,wu):
  HH=H-wl if Y else H
  if HH<0:return True
  M=b-wu-4*E
  A=b-wu-H-E; J=max(0,min(G,H-wl)); Mhi=B-wl
  # Exact T_k lower when y+p-k <= q/2. Sufficient: y+p<=c+b.
  if A>E and T>E and C+B<=D//2:
   Kmax=min(T,A)
   for K in {Kmax,min(Kmax,(A+J)//2),min(Kmax,A//2),*[Kmax*i//8 for i in range(1,8)]}:
    if K>E and (K-E)*(A-K)-E*E>(Mhi-K+E)*J:return True
  if M<=0:return False
  for j in range(1,21):
   if T>j*HH+G:
    V=min(D,j*M)
    Lmix=max(b,c,min(D//2,b+c-2*E))
    if V+Lmix>D:return True
    K=max(2*E,2*G+E);klo=K-E
    if K<=min(b,c) and 2*(klo*min(D//2,b+c-K)-E*E)>klo*(D-V):return True
  if KY<=E:return False
  for j in range(1,21):
   # With no mixed avoidance, an index-two period may cap growth at q/2.
   mm=min(M,(D//2)//j)
   if mm<=0:continue
   for K in {KY,min(KY,(j+1)*HH),min(KY,max(E,j*mm//2)),min(KY,max(E,j*mm//2+E))}:
    if K<=E:continue
    low=mm*sum(max(0,K-E-i*HH) for i in range(1,j+1))
    if low>K*K+E*E:return True
  return False
 if term_slice(0,W):return 'terminal-start'
 def covers(wl,wu,dep):
  if term_slice(wl,wu):return True
  if dep==0 or wu-wl<=1:return False
  mid=(wl+wu)//2
  return covers(wl,mid,dep-1) and covers(mid,wu,dep-1)
 if W>0 and covers(0,W,7):return 'terminal-sliced'
 return None

def visit(box,depth):
 global maxdepth
 N['nodes']+=1; maxdepth=max(maxdepth,depth)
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
visit((D//17,D//2,0,D,0,D),0)
print('Q0',Q0,'D',D,'E',E,'depth',maxdepth,'counts',dict(N),'bad',len(bad))
assert not bad
