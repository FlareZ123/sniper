#!/usr/bin/env python3
"""Exact regression for the analytic component-pivot theorem; standard library."""
from itertools import combinations, permutations
from fractions import Fraction as Q
from math import comb, factorial
from random import Random

def masks(n,k):
 return [sum(1<<j for j in c)for c in combinations(range(n),k)]

def comps(F):
 c={};out=[]
 for x in F:
  if x in c:continue
  q=[x];c[x]=len(out)
  for y in q:
   for z in F:
    if z not in c and not z&y:c[z]=c[x];q.append(z)
  out.append(q)
 return c,out

def verify(n,k,F):
 h=n-2*k;N=comb(n,k);F=set(F);c,parts=comps(F)
 iso={x for x in F if len(parts[c[x]])==1}
 J=sum((a&b).bit_count()==1 and c[a]!=c[b]for a in F for b in F)
 cntP=cntL=cntD=cntA=0
 for pi in permutations(range(n)):
  pre=[0];full=(1<<n)-1
  for x in pi:pre.append(pre[-1]|1<<x)
  left=pre[k-1];right=full^pre[n-k+1]
  good=[]
  for r in range(k,n-k+1):
   ll=[a for a in F if a&pre[r]==a];rr=[a for a in F if not a&pre[r]]
   if ll and rr:
    assert len({c[a]for a in ll+rr})==1
    good.append((r,c[ll[0]]))
  active=bool(good) or pre[k]in iso or (full^pre[n-k])in iso
  D=L=0
  for r in range(k+1,n-k+1):
   x=1<<pi[r-1];a=left|x;b=right|x
   D+=a in F and b in F and c[a]!=c[b]
   if good:
    if r==good[0][0] and a in F and c[a]==good[0][1]:L+=1
    if r==good[-1][0]+1 and b in F and c[b]==good[-1][1]:L+=1
  assert active+D-L<=1
  cntP+=bool(good);cntA+=active;cntL+=L;cntD+=D
 P=Q(cntP,factorial(n));LL=Q(cntL,factorial(n));DD=Q(cntD,factorial(n));AA=Q(cntA,factorial(n))
 assert AA==P+Q(2*len(iso),N)
 assert DD==Q(h*J,N*k*comb(n-k,k-1))
 theoL=Q(0)
 for C in parts:
  if len(C)==1:continue
  for t in range(1,h+1):
   r=k+t
   for S in masks(n,r):
    a=[x for x in C if x&S==x];b=[x for x in C if not x&S]
    if a and b:
     inter=S
     for x in a:inter&=x
     theoL+=Q(inter.bit_count()*len(a),comb(n,r)*r*comb(r-1,k-1))
 assert LL==2*theoL
 assert AA+DD-LL<=1
 return 1

def stats(C):
 n,k=15,6;FULL=(1<<n)-1
 C=set(C);m=len(C);D={x:[y for y in C if not x&y]for x in C}
 e=sum(map(len,D.values()))//2;assert all(D.values())
 NP=Q(m);L=Q(0)
 for S in masks(n,7):
  A=[x for x in C if x&S==x];B=[x for x in C if not x&S]
  if A and B:
   a,b=len(A),len(B);u=0
   for x in B:u|=FULL^S^x
   u=u.bit_count()
   p1=Q(7-a,9);p2=Q(7*(8-u),72)
   NP+=p1+p2;L+=p1*a/6+p2*b/21
 for x in C:
  z=0
  for y in D[x]:z|=FULL^x^y
  p=Q(9-z.bit_count(),9);NP+=p;L+=p*len(D[x])/56
 J=sum((a&b).bit_count()==1 for a in C for b in C)
 return m,e,NP,L,NP-2*L+Q(2*e,63)-Q(J,252)-2*m

if __name__=='__main__':
 rng=Random(30);count=0
 for n,k,rep in [(5,2,30),(6,2,30),(7,3,20)]:
  U=masks(n,k)
  for F in [[x for x in U if x&1],U]+[rng.sample(U,rng.randrange(1,len(U)+1))for _ in range(rep)]:
   count+=verify(n,k,F)
 print('PASS',count,'families; exact pointwise and averaged pivot identities')
 center=(1<<6)-1;right=((1<<9)-1)<<6
 C=[center]+[right^(a<<6)for a in sorted(masks(9,3))[:35]]
 assert stats(C)==(36,35,Q(165,2),Q(61,9),-Q(35,18))
 f=2003;p=Q(f,5005)
 assert 2*f+f*(490*p-70)/252-5005==Q(4219,1287)
 print('PASS exact KG(15,6) negative local deficit and positive global base')
