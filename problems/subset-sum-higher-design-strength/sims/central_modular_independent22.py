#!/usr/bin/env python3
"""Independent dynamic residue-class cover for every rank exponent.
Enumerate u by CRT over the coprime prime-power factors of p-1.
No fixed-rank search and no bitset implementation from the first checker.
"""
from math import gcd,isqrt,lcm
from time import time
import sys

def spf_table(P):
 s=list(range(P+1))
 for q in range(2,isqrt(P)+1):
  if s[q]==q:
   for j in range(q*q,P+1,q):
    if s[j]==j:s[j]=q
 return s
def ppowers(a,spf):
 out=[]
 while a>1:
  q=spf[a];b=1
  while a%q==0:a//=q;b*=q
  out.append((q,b))
 return out

def profiles(p,d,factors):
 a=p-1;D=d*d
 for q,Q in factors:
  if q==d:D*=Q;break
 if D>p-2:return
 g=gcd(a,(d-1)*(d-2));vmax=(p-2)//D
 mod=1;roots=[0]
 for q,Q in factors:
  if q==d:continue
  Q//=gcd(g,Q)
  if Q==1:continue
  inv=pow(mod,-1,Q);b=pow(D,-1,Q)
  roots=[r+mod*((c-r)*inv%Q) for r in roots for c in (0,b)]
  mod*=Q
 for r in roots:
  if r==0:r=mod
  for v in range(r,vmax+1,mod):
   u=D*v
   assert 2<=u<=p-2 and u*(u-1)*(d-1)*(d-2)%(p-1)==0
   yield u

def qlist(M):
 return [q for q in range(3,M+2,2) if M%(q-1)==0 and all(q%z for z in range(2,isqrt(q)+1))]
def prepare(p,M,qs,QR):
 out=[]
 for q in qs:
  if p%q in (0,1):continue
  a=[1];x=p%q
  while x!=1:a.append(x);x=x*p%q
  assert M%len(a)==0
  out.append((len(a),q,a,QR[q]))
 return sorted(out)
def cover(p,d,u,tables):
 modulus=1;residues=[0]
 for period,q,powers,qr in tables:
  nmod=lcm(modulus,period)
  coeff=[]
  for power in powers:
   m=d*power%q
   B=(p+2*u)*m-4*u
   D=(p-1)**2*B*B-8*p*(p-1)*u*(u-1)*(m-1)*(m-2)
   coeff.append(D%q in qr)
  residues=[x for r in residues for x in range(r,nmod,modulus) if coeff[x%period]]
  if not residues:return True
  modulus=nmod
 return False

def run(P=100000):
 spf=spf_table(P);primes=[p for p in range(3,P+1,2) if spf[p]==p];ds=[d for d in primes if d*d<P]
 ms=[5040,55440];qls=[qlist(M) for M in ms];QR={q:{i*i%q for i in range((q+1)//2)} for q in set(sum(qls,[]))}
 total=0;counts=[0,0];survivors=[];start=time()
 for p in primes:
  if p<5:continue
  fac=ppowers(p-1,spf);tabs=[None,None]
  for d in ds:
   if d*d>=p-1:break
   for u in profiles(p,d,fac):
    total+=1
    for i,M in enumerate(ms):
     if tabs[i] is None:tabs[i]=prepare(p,M,qls[i],QR)
     if cover(p,d,u,tabs[i]):counts[i]+=1;break
    else:survivors.append((p,d,u))
 print('prime bound',P,'periods',ms,'profiles',total,'excluded',counts,'survivors',survivors,'seconds',round(time()-start,3),flush=True)
 assert not survivors
 return total,counts
if __name__=='__main__':run(int(sys.argv[1]) if len(sys.argv)>1 else 100000)
