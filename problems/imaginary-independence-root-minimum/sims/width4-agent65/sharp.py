"""Sharp width-four minimum 38, exact replay. Run python3 sharp.py."""
from verify import RAYS,universal,field,support,run,dot
from pathlib import Path
from math import gcd,comb
from functools import reduce
import subprocess,tempfile
RAYS={**RAYS,22:((-3092615044,2931833765,1179862814,-1119743288),45833879000,958808302000)}
W={12:(-10,2,4,-1),13:(-50,-12,20,5),14:(-21,-12,8,5),15:(-3,-11,1,4)}
G=[(1,0,0,0),(0,1,0,0),(0,0,1,0),(0,0,0,1),(5,0,-2,0),(0,3,0,-1)]

def cases(n,r,sup,atom):
 w,T,N=RAYS[r];m=n-r;B=m*T-N;assert B>=0
 Y,_=field(r,w);assert -dot(w,Y[r])==N
 lo=[0]
 for p in range(1,5):
  a,b=support(sup,r,w,p,p);assert b==p;lo.append(p*T-a)
 assert all(x>=0 for x in lo)
 patterns=[];limits=[-1]*5
 for a in range(m+1):
  for b in range((m-a)//2+1):
   for c in range((m-a-2*b)//3+1):
    z=m-a-2*b-3*c
    if z%4:continue
    h=[0,a,b,c,z//4];s=dot(h,lo)
    if s>B:continue
    patterns.append((h,B-s))
    for p in range(1,5):
     if h[p]:limits[p]=max(limits[p],B-s+lo[p])
 print('CORE',r,'B',B,'minimum slacks',lo[1:],'patterns',len(patterns),flush=True)
 if not patterns:return [],[],B,lo,Y[r]
 rows=[list(map(int,l.split())) for l in run(atom,f'{r} {T}\n'+' '.join(map(str,w))+'\n'+' '.join(map(str,limits[1:]))+'\n').splitlines()]
 A=[(a[0],a[1],tuple(a[2:6])) for a in rows]
 assert len(set(A))==len(A)
 assert all(s==p*T-dot(w,v) and lo[p]<=s<=limits[p] for p,s,v in A)
 return A,patterns,B,lo,Y[r]

def proj(A,h,B,Y,w,g,M,exe):
 lo={p:min(s for q,s,v in A if q==p) for p in range(1,5) if h[p] and any(q==p for q,s,v in A)}
 if len(lo)!=sum(bool(h[p]) for p in range(1,5)):return []
 B0=B-sum(h[p]*lo[p] for p in lo)
 if B0<0:return []
 k=reduce(gcd,(s-lo[p] for p,s,v in A),B0) or 1
 inp=f'{len(A)} {B0//k} {M}\n'+' '.join(map(str,w))+'\n'+' '.join(map(str,g))+'\n'+' '.join(map(str,[-a for a in Y]))+'\n'+' '.join(map(str,h[1:]))+'\n'+'\n'.join(' '.join(map(str,(p,(s-lo[p])//k,*v))) for p,s,v in A)+'\n'
 l=run(exe,inp).splitlines();ids=list(map(int,l[1].split())) if len(l)>1 else [];assert len(ids)==int(l[0]) and ids==sorted(set(ids)) and all(0<=i<len(A) for i in ids)
 return [A[i] for i in ids]

def lower37(sup,atom,project):
 # Universal r<=8 and r>=23 at order 37.
 universal(8,33,(1000000,-507003,-1887955,36415))
 universal(37,14,(1000000,-199538,-2042691,417447))
 cases_left=[]
 for r,(w,T,N) in RAYS.items():
  Y,_=field(r,w);assert -dot(w,Y[r])==N
  a,b=support(sup,r,w,1,4);assert a<=b*T
  if r+(N+T-1)//T<=37:cases_left.append(r)
 assert cases_left==[12,13,14,15,16]
 for r in cases_left:
  A,patterns,B,lo,Y=cases(37,r,sup,atom)
  if r==16:assert not patterns;continue
  for h,rem in patterns:
   V=[(p,s,v) for p,s,v in A if h[p] and s<=rem+lo[p]];counts=[len(V)]
   for g in G:
    V=proj(V,h,B,Y,W[r],g,64,project);counts.append(len(V))
    if not V:break
   assert not V,(r,h,len(V))
   print('  EXCLUDED',h[1:],'survivors',counts,flush=True)

WITNESS=[
(6,0,1,0,1,0,0,1,1,1,0,0,0,0,0,3),
(0,1,1,0,1,0,0,1,0,1,1,1,1,1,1,4),
(0,0,0,1,0,1,1,1,1,1,1,0,1,0,0,6),
(0,0,0,2,0,1,1,0,0,1,1,0,2,0,0,6),
(0,0,0,2,0,1,1,0,0,1,1,0,2,0,0,6),
(0,0,0,1,0,1,1,0,7,0,0,1,1,0,0,2),
]
def witness():
 r=14;P=[comb(r,j) for j in range(r+1)]
 for w in WITNESS:
  assert len(w)==16 and sum(w)==r and all(x>=0 for x in w)
  for mask in range(1,16):
   j=mask.bit_count();d=sum(w[i] for i in range(16) if i&mask);assert d>=j
   for l in range(r-d+1):P[l+j]+=comb(r-d,l)
 assert P[1]==38
 Q=P[:];quot=[0]*(len(P)-4)
 for i in range(len(P)-1,3,-1):
  c=Q[i];quot[i-4]=c;Q[i]-=c;Q[i-2]-=3*c;Q[i-4]-=c
 assert Q==[0]*len(P)
 print('WITNESS 38: polynomial',P,'quotient',quot,flush=True)

if __name__=='__main__':
 base=Path(__file__).resolve().parent
 with tempfile.TemporaryDirectory() as d:
  exes=[str(Path(d)/name) for name in ('support','atoms','project')]
  for exe in exes:subprocess.run(['g++','-O3','-std=c++17',str(base/(Path(exe).name+'.cpp')),'-o',exe],check=True)
  lower37(*exes);witness()
 print('PROVED: width-four attachment minimum =38')
