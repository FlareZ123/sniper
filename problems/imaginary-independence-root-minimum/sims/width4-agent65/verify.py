"""Integer certificate for width-four clique attachments, no LP solver needed.
Run: python3 verify.py (requires g++). All input rays are fixed integers.
"""
from itertools import combinations as combinations, combinations_with_replacement
from functools import lru_cache
from pathlib import Path
import subprocess, tempfile

RAYS={
9: ((89529,38143,-41383,-6089),38143,1394936),
10: ((-2594,9821,0,-4297),9821,329368),
11: ((-45545,31627,16712,-16712),65051,1732936),
12: ((-275556,46189,110888,-26890),366240,8922180),
13: ((-4532294,-933214,1816262,387270),8224335,182833260),
14: ((-10975340,-7334972,4251576,3081604),33508167,724700796),
15: ((-5731142,-18557914,2051598,7360782),77191597,1635355436),
16: ((69261520,-96708070,-27216300,36781586),524997739,11003813732),
17: ((599880474,-253572874,-229967476,93885976),2624988695,55019068660),
18: ((431518014,-17106888,-164412358,5540969),1833355160,38352332080),
19: ((1624546281,533043789,-618578229,-203483561),9166775800,191761660400),
20: ((790183060,834363221,-301319432,-317258797),9166775800,191761660400),
21: ((-160781279,4111696579,60119526,-1566716686),45833879000,958808302000),
}
Z=(0,0,0,0)
def X(v): a,b,c,d=v;return (-d,a,b-3*d,c)
def add(v,w):return tuple(a+b for a,b in zip(v,w))
def mul(v,w):
 a=Z
 for x in w:
  a=add(a,tuple(x*y for y in v));v=X(v)
 return a
def dot(v,w):return sum(a*b for a,b in zip(v,w))
@lru_cache(None)
def shapes(p):
 edges=list(combinations(range(p),2));out=[]
 for b in range(1<<len(edges)):
  E={e for j,e in enumerate(edges) if b>>j&1};V={0}
  while True:
   T=V|{v for u,v in E if u in V}|{u for u,v in E if v in V}
   if T==V:break
   V=T
  if len(V)==p:out.append(tuple(C for j in range(2,p+1) for C in combinations(range(p),j) if all(e in E for e in combinations(C,2))))
 return out

def universal(R,m,L):
 # 5/(1+x)=4-4x+x^2-x^3 in Q[x]/(x^4+3x^2+1)
 y=(1,1,0,0);iy=(4,-4,1,-1);assert mul(y,iy)==(5,0,0,0)
 V=[(1,0,0,0)]
 for i in range(R):V.append(mul(V[-1],iy))
 F={}
 for j in range(1,5):
  V=list(map(X,V))
  for d in range(1,R+1):F[j,d]=dot(L,V[d])*5**(R-d)
 I={(j,a,b):min(F[j,d] for d in range(a,b+1)) for j in range(2,5) for a in range(j,R+1) for b in range(a,R+1)}
 z=None;cases=0
 for p in range(1,5):
  for ds in combinations_with_replacement(range(1,R+1),p):
   base=sum(F[1,d] for d in ds);A={}
   for j in range(2,p+1):
    for C in combinations(range(p),j):
     lo=max(j,max(ds[i] for i in C));hi=min(R,sum(ds[i] for i in C))
     if lo<=hi:A[C]=I[j,lo,hi]
   for cs in shapes(p):
    if any(C not in A for C in cs):continue
    v=m*(base+sum(A[C] for C in cs))+p*L[0]*5**R
    z=v if z is None else min(z,v);cases+=1
 assert z>0;print('UNIVERSAL',R,m,'margin',z,'cases',cases,flush=True)

def field(r,w):
 Y=[(1,0,0,0)]
 for i in range(r):Y.append(add(Y[-1],X(Y[-1])))
 V=[Y]
 for j in range(1,5):V.append(list(map(X,V[-1])))
 F=[dot(w,V[j][r-d]) for j in range(1,5) for d in range(1,r+1)]
 # Conservative 64-bit bounds for all oracle sums and intermediate dot products.
 assert max(sum(abs(a*b) for a,b in zip(w,v)) for row in V for v in row)*16<2**62
 return Y,F

def run(exe,inp):return subprocess.run([exe],input=inp,text=True,capture_output=True,check=True).stdout

def support(exe,r,w,p,q):
 _,F=field(r,w)
 a,b,*_=map(int,run(exe,f'{r}\n'+ ' '.join(map(str,F))+f'\n{p} {q}\n').splitlines()[0].split())
 return a,b

def lower36(sup,atom):
 for r,(w,T,N) in RAYS.items():
  Y,_=field(r,w);assert -dot(w,Y[r])==N
  a,b=support(sup,r,w,1,4);assert a<=b*T
  n=r+(N+T-1)//T
  print('CORE',r,'lower',n,flush=True)
  assert n>36 or r in (13,14)
 for r in (13,14):
  w,T,N=RAYS[r];m=36-r;B=m*T-N;lo=[]
  for p in range(1,5):
   a,b=support(sup,r,w,p,p);assert b==p;lo.append(p*T-a)
  assert all(s>=0 for s in lo)
  if r==14:
   assert min(lo[:3])>B and m%4!=0
   print('CASE 36,14',B,lo,'excluded',flush=True)
  else:
   assert min(lo[:3])*2>B and min(lo[:3])>0 and m%4==3
   # exactly one size-three and five size-four atoms.
   limits=[-1,-1,B,B-lo[2]]
   rows=[list(map(int,l.split())) for l in run(atom,f'{r} {T}\n'+' '.join(map(str,w))+'\n'+' '.join(map(str,limits))+'\n').splitlines()]
   S3={a[1] for a in rows if a[0]==3};S4={a[1] for a in rows if a[0]==4};targets={B-s for s in S3}
   count=sum(sum(v) in targets for v in combinations_with_replacement(sorted(S4),5))
   assert count==0
   print('CASE 36,13',B,lo,'atoms',len(rows),'targets',len(targets),'quad slacks',len(S4),'partitions',count,'excluded',flush=True)

if __name__=='__main__':
 base=Path(__file__).resolve().parent
 with tempfile.TemporaryDirectory() as d:
  sup=str(Path(d)/'support');atom=str(Path(d)/'atoms')
  for exe,src in [(sup,'support.cpp'),(atom,'atoms.cpp')]:subprocess.run(['g++','-O3','-std=c++17',str(base/src),'-o',exe],check=True)
  universal(8,33,(1000000,-507003,-1887955,36415))
  universal(37,14,(1000000,-199538,-2042691,417447))
  lower36(sup,atom)
 print('PROVED: width-four attachment minimum >=37')
