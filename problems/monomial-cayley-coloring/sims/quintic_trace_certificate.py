#!/usr/bin/env python3
"""Exact fixed-point interval enumeration for quintic trace-factor reductions."""
from cubic_trace_certificate import *
from quartic_trace_certificate import golden_intervals
from itertools import combinations
import time,sys

S=10**12
ONE=(S,S)
def C(x):return (x*S,x*S)
def Iadd(a,b):return(a[0]+b[0],a[1]+b[1])
def Ineg(a):return(-a[1],-a[0])
def Isub(a,b):return(a[0]-b[1],a[1]-b[0])
def Imul(a,b):
 w=[x*y for x in a for y in b];return(min(w)//S,-((-max(w))//S))
def Idiv(a,b):
 assert b[0]*b[1]>0
 w=[(x*S,y) for x in a for y in b]
 return(min(x//y for x,y in w),max(-((-x)//y) for x,y in w))
def Iscale(a,n):return (a[0]*n,a[1]*n) if n>=0 else (a[1]*n,a[0]*n)
def Iabs(a):return(max(0,a[0],-a[1]),max(abs(a[0]),abs(a[1])))
def Iprod(xs):
 a=ONE
 for x in xs:a=Imul(a,x)
 return a
def Isect(xs):
 xs=list(xs);return(max(x[0] for x in xs),min(x[1] for x in xs))
def ints(a):return range(-((-a[0])//S),a[1]//S+1)
def Ifrom(a):return(a[0].numerator*S//a[0].denominator,-((-a[1].numerator*S)//a[1].denominator))

def prime_intervals(p):
 endpoints={7:[1246979603,-445041868,-1801937736],11:[1682507065,830830026,-284629677,-1309721468,-1918985948],13:[1770912051,1136129493,241073360,-709209775,-1497021497,-1941883635],17:[1864944458,1478017834,891476711,184536718,-547325981,-1205269273,-1700434272,-1965946200]}[p]
 prev=[2];cur=[0,1];P=[1]+[0]*len(endpoints)
 for j in range(len(endpoints)):
  for i,v in enumerate(cur):P[i]+=v
  nxt=[0]+cur
  for i,v in enumerate(prev):nxt[i]-=v
  prev,cur=cur,nxt
 ts=[(R(k,10**9),R(k+1,10**9)) for k in endpoints]
 assert all(evalpoly(P,a)*evalpoly(P,b)<0 for a,b in ts)
 assert len(ts)==len(P)-1 and all(a[1]<b[0] for a,b in zip(sorted(ts),sorted(ts)[1:]))
 return list(map(Ifrom,ts))

def IPQ(t,non):
 t2=Imul(t,t);P=Imul(t,Isub(t2,C(4)))
 if not non:P=Imul(P,Isub(t2,C(1)))
 return P,Isub(t2,C(2))

def nodes(non):
 t5,u5=map(lambda x:list(map(Ifrom,x)),golden_intervals())
 t8=list(map(Ifrom,intervals(8)));t16=list(map(Ifrom,intervals(16)))
 groups=[(t5,14 if non else 6),(u5,14 if non else 6),(t8,9 if non else 6),(t16,12 if non else 8)]
 for m in [7,11,13,17]:
  L=next(k for k in range(1,100) if (k*(m-3))**2>=9*(m-1)*(m*m-1)) if non else next(k for k in range(1,100) if (k*(m-2))**2>=4*(m-1)*(m*m-1))
  ts=prime_intervals(m);groups.extend([(ts,L),(list(map(Ineg,ts)),L)])
 return groups

def cases5(non):
 a=2 if non else 1
 G=nodes(non);root2=(1414213562373,1414213562374)
 assert root2[0]**2<2*S*S<root2[1]**2
 data={}
 for ts,L in G:
  for t in ts:
   P,B=IPQ(t,non);H=Imul(P,B);assert Iabs(H)[0]>0
   t2=Imul(t,t);t3=Imul(t2,t)
   E=Iscale(t3,a);R0=Idiv((-L*S,L*S),H)
   bound=Iadd(Iadd(Idiv(C(L+1),Iabs(H)),Idiv(C(2),Iabs(B))),Iabs(E))
   data[t]=(t,t2,P,H,E,R0,bound,L)
 sels=[];maxA=0
 for ts in product(*(x[0] for x in G[:4])):
  W=[];B=[]
  for J in combinations(range(4),3):
   w=[Idiv(ONE,Iprod(Isub(ts[i],ts[j]) for j in J if j!=i)) for i in J];W.append((J,w))
  w=[Idiv(ONE,Iprod(Isub(ts[i],ts[j]) for j in range(4) if j!=i)) for i in range(4)]
  M=sum(Imul(Iabs(w[i]),data[t][6])[1] for i,t in enumerate(ts))
  for r in [Ineg(root2),root2]:
   b=Imul((0,M),Iabs(Iprod(Isub(t,r) for t in ts)))[1]//S
   B.append(b);maxA=max(maxA,b)
  pairs=[(i,j,Isub(ts[i],ts[j])) for i,j in combinations(range(4),2)]
  sels.append((ts,B,W,pairs))
 print('A bound',maxA,flush=True)
 out=set();pre=set();t0=time.time()
 for s in [-1,1]:
  for A in range(-maxA,maxA+1):
   for N in ([1,-7] if non else [1]):
    n=(s-4*A)**2-N
    if n<0 or n%8 or isqrt(n//8)**2!=n//8:continue
    z=isqrt(n//8);sig=int(A>=0)
    D={}
    for t,(tt,t2,P,H,E,R0,_,L) in data.items():
     K=Iadd(Imul(P,Iadd(Iscale(t,A),C(z))),C(s));T=Isub(Isub(R0,Idiv(K,H)),E)
     D[t]=(T,t2)
    for ts,B,W,pairs in sels:
     if abs(A)>B[sig]:continue
     T=[D[t][0] for t in ts];T2=[D[t][1] for t in ts]
     bs=[]
     for J,w in W:
      q=(0,0)
      for i,j in enumerate(J):q=Iadd(q,Imul(w[i],T[j]))
      bs.append(q)
     for b in ints(Isect(bs)):
      M=[Isub(T[i],Iscale(T2[i],b)) for i in range(4)]
      cs=Isect(Idiv(Isub(M[i],M[j]),den) for i,j,den in pairs)
      for c in ints(cs):
       for C0 in ints(Isect(Isub(M[i],Iscale(ts[i],c)) for i in range(4))):
        p=(s,A,z,b,c,C0)
        if p in pre:continue
        pre.add(p)
        for TT,L in G[4:]:
         if all(Isect([Iadd(Iadd(Iscale(D[t][1],b),Iscale(t,c)),C(C0)),D[t][0]])[0]>Isect([Iadd(Iadd(Iscale(D[t][1],b),Iscale(t,c)),C(C0)),D[t][0]])[1] for t in TT):break
        else:out.add(p)
 print('pre',len(pre),'filtered',len(out),'seconds',round(time.time()-t0,2),flush=True)
 if not non:assert maxA==149767 and len(pre)==46336 and len(out)==18807
 return sorted(out)

def poly5(p,non):
 s,A,z,b,c,C0=p;a=2 if non else 1
 F=conv([0,-4,0,1] if non else [0,4,0,-5,0,1],[z-2*C0,A-2*c,C0-2*b,c-2*a,b,a]);F[0]+=s
 r=len(F)-1;f=[0]*(2*r+1)
 for k,v in enumerate(F):
  for j in range(k+1):f[r-k+2*j]+=v*comb(k,j)
 assert sum(f)==s and f==f[::-1]
 return f

EXTRA_M5={
 (-1,-25,35,-5,4,11):('P',471638,[-3437,33965,-3437,-60847,-97711,-106325,-102391,-102391,-106325,-97711,-60847]),
 (-1,-25,35,-2,-3,14):('A',37105022,[-5657269,-4089113,-921819,1717709,1449313,-1826693,-6543039,-7689213,-1004613,4643411,4725591,4021521,6421819,8902549,9061347,6920419]),
 (-1,-25,35,-1,-6,16):('P',465518,[19303,36255,-15991,-78817,-108465,-78817,-15991,36255,19303,-22897,-22897]),
 (-1,-1,1,-6,10,-4):('P',60278,[-8071,-8071,2593,12303,8095,839,-1379,839,8095,12303,2593]),
 (-1,-1,1,-3,3,-1):('A',14558,[3341,1785,511,-511,-1785,-3341,-1559,1249,1881,-1545,-1545,1881,1249,-1559]),
 (-1,4,6,3,3,3):('A',8314,[785,-667,-605,1279,-1211,1279,-605,-667,785,1041,-1041]),
 (-1,4,6,4,6,5):('A',156158,[38303,-32799,-32799,38303,-8013,16675,1763,3735,-22829,-8055,8055,22829,-3735,-1763,-16675,8013]),
 (-1,4,6,5,9,7):('A',12,[-2,0,0,1,-3]),
 (-1,144,204,12,47,96):('P',427898,[69067,-82027,103335,-45727,99905,-75157,99905,-45727,103335,-82027,69067]),
 (-1,144,204,14,52,99):('P',38,[9,3,3,9,-5]),
 (1,-144,204,5,-39,93):('A',22,[4,-3,5,-1,-2]),
 (1,-144,204,6,-42,95):('P',867994294,[-171100157,-54041475,100644807,82741497,-37991569,-37991569,82741497,100644807,-54041475,-171100157,-113855579,-46792195,-113855579]),
 (1,-4,6,-4,4,1):('A',58,[7,3,13,-13,-3,-7,-5]),
 (1,-4,6,-3,1,3):('P',1058,[195,-67,-187,-37,223,-37,-187,-67,195,249,249]),
 (1,-4,6,-1,-4,6):('P',9802,[-1869,-1869,131,2295,1421,605,1145,1173,1173,1145,605,1421,2295,131]),
 (1,1,1,3,2,0):('A',22,[-5,-1,1,5,-3]),
 (1,1,1,4,5,2):('A',79042,[-2447,-7735,12971,-12345,12971,-7735,-2447,9695,-1087,-6111,6111,1087,-9695]),
 (1,25,35,4,8,15):('A',118,[-18,-28,-2,-24,27]),
 (1,25,35,5,11,17):('A',198746,[-14789,21747,9415,-39025,48903,-39025,9415,21747,-14789,-13331,13331])
}

if __name__=='__main__':
 non='--noninteger' in sys.argv;C0=cases5(non);print('cases',len(C0),flush=True)
 if '--list' in sys.argv:
  print(repr(C0));sys.exit()
 bad=[];n=0
 for p in C0:
  f=poly5(p,non);cert=(EXTRA_M5.get(p) if not non else None) or search(f,3 if non else 4)
  if cert is None:bad.append(p);print('BAD',p,flush=True)
  else:n+=verify(f,cert,3 if non else 4)
 print('covered',len(C0)-len(bad),'shifts',n,'remaining',bad,flush=True)
 if not non:assert bad==[(-1,-1,1,-1,-2,1)] and n==173713
