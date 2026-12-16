#!/usr/bin/env python3
"""Exact finite irreducible clique certificate, including the 1/19 unnormalized gap."""
from math import gcd
def ds(n):return [j for j in range(1,n+1) if n%j==0]
def cd(x,j):return (x+j-1)//j
def disjoint(q,b,c):
 return min(((2*cd(b,j)-1)*j+(cd(b,k)+cd(c,k)-1)*k if 2*k!=q else q//2+2*b-1) for j in ds(q) if 2*j<q for k in ds(q) if k<q and gcd(j,k)==1 and j*k<=q)
rows=[]
for q in range(19,180):
 if gcd(q,255255)>1 or q%4==0:continue
 for c in range(1,(q+3)//4+1):
  for b in range(1,(q+3-4*c)//2+1):
   s0=2*b+c-1;smin=max(s0,min(b+2*c,disjoint(q,b,c)));smax=max((209*b*c+10)//(12*q),209*b*(c-1)//(12*q-57))
   smax=min(smax,q-2*c+1)
   if smin<=smax:rows.append((q,b,c,smin,smax,q-(2*b+4*c-3)))
def K(p,x,y):return min(p,x+y-1) if min(x,y)>0 else 0
pr=[];par=[]
for q,b,c,sl,su,sigma in rows:
 if q%2:
  assert sigma<=2 and c>=3
  C=set(range(c));D={(x-y)%q for x in C for y in C}
  for L in (b,b+1):
   for start in range(q):
    for hole in ([-1] if L==b else range(1,L-1)):
     B={(start+i)%q for i in range(L) if i!=hole}
     if C&B:continue
     S={(x+y)%q for x in B|C for y in B};E={(x-y)%q for x in C for y in B}
     if not (sl<=len(S)<=su) or D&E or D&{(-x)%q for x in E} or E&{(-x)%q for x in E}:continue
     if 209*b*c+10<12*q*len(S) and 209*b*(c-1)<(12*q-57)*len(S):continue
     pr.append((q,b,c,start,L,hole,len(S)))
 else:
  p=q//2
  for b0 in range(b+1):
   for c0 in range(c+1):
    b1=b-b0;c1=c-c0;a0=b0+c0;a1=b1+c1
    if max(a0,a1)>p:continue
    d0=max(K(p,c0,c0),K(p,c1,c1));d1=K(p,c0,c1)
    e0=max(K(p,c0,b0),K(p,c1,b1));e1=max(K(p,c0,b1),K(p,c1,b0))
    s0=max(K(p,a0,b0),K(p,a1,b1));s1=max(K(p,a0,b1),K(p,a1,b0))
    if max(d0+2*e0,d1+2*e1,s0+d0,s1+d1)>p or s0+s1>su:continue
    for E0 in range(e0,(p-d0)//2+1):
     for E1 in range(e1,(p-d1)//2+1):
      if not b+c-1<=E0+E1<=(q-(2*c-1))//2:continue
      par.append((q,b,c,su,b0,b1,c0,c1,E0,E1,e0,e1,s0,s1,d0,d1))
critical=0;placements=0;co=[]
for q,b,c,su,b0,b1,c0,c1,E0,E1,e0,e1,s0,s1,d0,d1 in par:
 p=q//2
 if s0+s1==su and any(K(p,bx+cx,bx)==s0 and bx>=2 and cx>=2 and s0<=p-2 for bx,cx in [(b0,c0),(b1,c1)]):
  critical+=1;continue
 assert b0==b1 and c0==c1 and min(E0,E1)==b0+c0-1
 C0=set(range(c0))
 for x in range(p):
  C1={(x+i)%p for i in range(c1)}
  for y in range(p):
   B0={(y+i)%p for i in range(b0)}
   z=(y+x if E0==e0 else y-x)%p
   B1={(z+i)%p for i in range(b1)}
   placements+=1
   if B0&C0 or B1&C1:continue
   B={(0,v) for v in B0}|{(1,v) for v in B1};C={(0,v) for v in C0}|{(1,v) for v in C1}
   S={(i^j,(u+v)%p) for i,u in B|C for j,v in B}
   if len(S)>su:continue
   if S&{(i^j,(u+v)%p) for i,u in C for j,v in C}:continue
   if any({((i^a),(v+d)%p) for i,v in S}==S for a,d in [(1,0),(0,1)]):continue
   co.append((q,b,c,x,y,z,len(S)))
print('rows',len(rows),'prime survivors',pr,'parity rows',len(par),'critical',critical,'placements',placements,'composite survivors',co)
assert len(rows)==62 and len(par)==28 and critical==16 and placements==11820
assert pr==[(19,3,4,7,3,-1,11),(19,3,4,13,3,-1,11)] and not co
B={7,8,9};C={0,1,2,3};A=B|C;S={(a+b)%19 for a in A for b in B}
assert len(S)==11 and not S&{(x+y)%19 for x in C for y in C}
assert not [x for x in range(19) if x not in A and {(x+y)%19 for y in A}<=S]
