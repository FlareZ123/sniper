#!/usr/bin/env python3
"""Exact scalar and direction-profile verifier for prime affine bound."""
import sys
from functools import lru_cache

@lru_cache(None)
def cap(p,J,K,t):
 if J<0 or K<0:return False
 hi=min(p,t)
 if hi<1:return True
 k=max(1,min(hi,(p+J-K)//2))
 return all((l-J)*(p-l)<=l*K for l in (k,min(hi,k+1)))

def profiles(q,b,c,s,t):
 a=b+c;u=q-s;g=c-t;h=s-a-t
 for r in range(c):
  if r and r<2*t-u:continue
  for R in range(b):
   for z in range(u):
    if r and z<2*t-c:continue
    if R and z<2*u+a-q:continue
    if z and R<2*b+a-q:continue
    K=u-t-z
    for p in range(min(b-R,c-r)+1):
     for f in range(min(p,b-R,c-r)+1):
      ra=R+r+p+f
      if ra>=a:continue
      if R and ra<2*a-s:continue
      if z and ra<2*a+b-q:continue
      if ra and z<2*u+b-q:continue
      if ra and R<2*b-s:continue
      if p:
       if K<0 or r+f>g:continue
       if R and (R>h+1 or b-R-p>h or K>h-R+1):continue
       if not cap(p,g-r-f,K,t):continue
      if f:
       if r+p>g:continue
       if R and b-R-f>h:continue
       if not cap(f,g-r-p,K,t):continue
      yield (R,r,z,p,f)

def pack(q,b,c,s,t):
 u=q-s;g=c-t;K=u+c-3*t;R=max(1,2*t-u)
 caps=[]
 if K>=0:
  for r in range(R,g+1):
   J=g-r
   p=min([b,c]+[k+k*K//(k-J) for k in range(J+1,t+1)])
   caps.append((r,p,2*J))
 for l in range(g+1,c+1):
  for k in range(1,min(b,c)+1):
   N,D=l,max(k,2*min(k,g))
   for r,p,tw in caps:
    m=max(min(k,p),min(2*k,tw))
    if m and (l-r)*D<N*m:N,D=l-r,m
   if D*l*min(q,2*c-l)+2*N*k*min(q,b+c-k)>D*l*q:return True
 return False

CERTS={
 (17,4,5,13,3,1,0,1):({'massB-':2,'massMix+':2,'pollC1':5},4),
 (19,5,5,15,3,1,0,1):({'massB-':2,'pollB1':1,'pollC1':5,'pollBC4':2},4),
 (23,5,6,17,4,2,0,1):({'pollC1':4,'pollC4':1,'pollBC4':4},4),
 (23,5,7,18,4,2,0,1):({'massMix+':57,'pollC1':100,'pollD3':14},312),
 (23,7,5,19,3,1,0,1):({'massD+':2,'pollC1':5,'pollBC4':4},4),
 (59,13,12,40,10,3,0,1):({'pollC4':1,'pollBC1':2,'pollBC6':1},6),
 (89,20,18,60,15,3,0,1):({'pollC7':1,'pollBC1':4,'pollBC10':1},8),
 (103,24,20,70,17,3,0,1):({'pollC5':31,'pollBC1':100,'pollBC11':12,'pollBC12':6},420),
}

def coeff(name,row,P):
 q,b,c,s,t=row[:5];u=q-s;R,r,z,p,f=P
 if name.startswith('mass'):
  x=name[4:-1];v,n={'B':(R,b*(b-1)//2),'C':(r,c*(c-1)//2),'D':(z,u*(u-1)//2),'Mix':(p+f,b*c)}[x]
  return (v,n) if name[-1]=='+' else (-v,-n)
 if name.startswith('pollBC'):
  k=int(name[6:]);return min(k,p)+min(k,f),k*min(q,b+c-k)
 if name.startswith('poll'):
  x=name[4];k=int(name[5:]);v,n={'B':(R,b),'C':(r,c),'D':(z,u)}[x]
  return 2*min(k,v),k*min(q,2*n-k)-k
 raise ValueError(name)

def verify(row):
 weights,expected=CERTS[row];assert all(w>=0 for w in weights.values())
 rhs=sum(w*coeff(n,row,(0,0,0,0,0))[1] for n,w in weights.items())
 mx=max(sum(w*coeff(n,row,P)[0] for n,w in weights.items()) for P in profiles(*row[:5]))
 gap=rhs-(row[0]-1)//2*mx
 assert gap==expected and gap>0,(row,gap)

def last79():
 q,b,c,s,t=79,18,15,53,13;h=s-b-c-t;g=c-t;out=[]
 for w in range(h+1):
  H=h-w;M=b-w-1
  if H==0:
   if M>1:continue
  else:
   if any(2*(b+c-2*g)+min(q,1+j*(M-1))>q for j in range(1,1+(t-g-1)//H)):continue
   if any(sum(min(q,1+(i//H)*(M-1)) for i in range(k))>k*k for k in range(1,t+1)):continue
  for p in range(1,min(c,b-w-1)+1):
   l=b-w-p;z=t+h-l+1
   if z<t:continue
   for y in range(t,min(c,t+h-w)+1):
    if all(k*(y+p-k)<=k*z+p*(y-t) for k in range(1,min(y,p)+1)):out.append((w,p,l,y,z))
 assert out==[(1,15,2,15,19)],out
 return out

if __name__=='__main__':
 rows=[tuple(map(int,l.split()[1:])) for l in open(sys.argv[1]) if l.startswith('ROW')]
 rem=[r for r in rows if not pack(*r[:5])]
 assert len(rem)==37
 assert set(CERTS)<=set(rem)
 for r in CERTS:verify(r)
 rem=[r for r in rem if r not in CERTS]
 print('scalar',len(rows),'mixed',len(rows)-37,'after mixed',37,'direction certs',len(CERTS),'after certs',len(rem),'last79',last79(),file=sys.stderr)
 assert len(rows)==370 and len(rem)==29
 for r in rem:
  if 23<=r[0]<79:print(*r[:5])
 assert [r[:5] for r in rem if r[0]>=79]==[(79,18,15,53,13)]
