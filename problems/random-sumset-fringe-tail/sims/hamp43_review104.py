#!/usr/bin/env python3
'''Independent replay of A145's exact Harris margins and all-other-bin coupling.'''
from pathlib import Path
from sys import argv
from fractions import Fraction as Q
from functools import lru_cache

G = [8592305829704,4442759682300,2367846591103,1174068145740,559669653171,256031157923,114186380080,49736070308,21123843993,8778930083,3543398884,1378772067,508048560,174732658,54900922,15344643,3692910,737437,116855,13885,1134,55,1]
assert sum(G)==2**44
x,y,z=map(lambda a:Q(a,2**44),G[:3])
base=z/4-x/16
lo=[Q(v,100000) for v in [12165,18434,18713,15728,11801,8188,5355,3334,1981,1115,580]]
hi=[Q(v,100000) for v in [12255,18614,18959,16019,12119,8523,5700,3685,2335,1471,937]]
assert sum(lo)==Q(97394,100000)
other=max(max(hi[4:]),1-sum(lo)); gap=Q(2895,100000)
assert other==Q(12119,100000) and lo[2]-max(hi[0],other)>gap
# An independent recurrence based on *remaining* sites, with previous bit fixed,
# instead of the original forward DP. Iterate backward along each residue path.
@lru_cache(None)
def absence(n,d,anchors):
 c=1
 for r in range(d):
  p=q=1
  for i in reversed(range(r,n,d)):
   p,q=(q,0) if anchors and i in (0,n-1) else (p+q,p)
  c*=p
 return Q(c,2**(n-2*anchors))
def eps(n,m,anchor):return sum(absence(n,d,anchor) for d in range(1,n-m))
def e(n):return eps(n,n//2,False)+4*Q(3,4)**(n//2+1)
def D(a,b,c):return base-((x+y+z)*a+(x+y)*b)/4-3*x*c/16
A={}
for line in Path(argv[1] if len(argv)>1 else 'hamp_mode145_counts.txt').read_text().splitlines():
 n,*v=map(int,line.split());A[n]=v
assert set(A)==set(range(2,48))
def F(n,k):return n if k==n-1 else sum((s+1)*A[n-s][k-s] for s in range(k+1))
mins=[]
for n in range(15,37):
 f=[F(n,k) for k in range(n)]; assert sum(f)+1==2**n
 mins.append((Q(f[2]-max([1]+f[:2]+f[3:]),2**n),n))
assert min(mins)==(Q(105,65536),16)
mins=[]
for n in range(37,48):
 f=[F(n,k) for k in range(4)]
 mins.append((min(Q(f[2]-max(1,f[0],f[1],f[3]),2**n),Q(f[2],2**n)-other-e(n)),n))
assert min(mins)==(Q(449149500937,140737488355328),47)
mins=[]
for n in range(48,202):
 d=D(*[eps(n-i,23,True) for i in range(3)])
 mins.append((d,n))
 assert d>0 and 2*e(n)<gap and lo[2]-e(n)>Q(1,2**n)
assert min(mins)==(Q(447354520709267216093941,4951760157141521099596496896),48)
r=Q(5,6);s=Q(3,4)
assert r*r>=r/2+Q(1,4) and r>=s and Q(203,201)*r<1
b=s**22+804*r**100; E=201*r**100+4*s**101
assert D(b,b,b)>0 and 2*E<gap and lo[2]-E>Q(1,2**202)
assert [n for n in range(3,15) if F(n,1)==F(n,2)]==[3,11,12,14]
print('PASS independent A145 replay, min Harris margin:',min(mins),'uniform margin:',float(D(b,b,b)))
