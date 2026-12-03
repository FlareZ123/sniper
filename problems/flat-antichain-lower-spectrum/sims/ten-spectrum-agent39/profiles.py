from itertools import combinations
from collections import Counter
from math import ceil,comb
from functools import lru_cache
from pathlib import Path
BASE=Path(__file__).parent
@lru_cache(None)
def covers():
 return {int(a):int(b) for a,b,*_ in (l.split() for l in (BASE/"covers.tsv").read_text().splitlines())}
@lru_cache(None)
def localp():
 return {tuple(z[:-1]):z[-1] for z in (list(map(int,l.split())) for l in (BASE/"localp.tsv").read_text().splitlines())}

@lru_cache(None)
def vertex_residue(l,r,odd_degrees,fv):
 # Pivot has degree l and least F_v among vertices of degree l.
 # Each other vertex degree l+d and F_x congruent l+d mod 3.
 dp={0:0}
 for odd in odd_degrees:
  nd={}
  for used,cost in dp.items():
   for d in range(r-used+1):
    lo=max(odd,fv if d==0 else 0)
    f=lo+(l+d-lo)%3
    z=used+d;nd[z]=min(nd.get(z,10**9),cost+f)
  dp=nd
 return fv+dp[r]

P=list(combinations(range(9),2)); PI={p:i for i,p in enumerate(P)}
T=list(combinations(range(9),3)); TI={t:i for i,t in enumerate(T)}
U=list(combinations(range(9),4)); TF=[sum(1<<PI[p] for p in combinations(t,2)) for t in T]
UF=[[TI[t] for t in combinations(u,3)] for u in U]

# P lower bounds given number of pairs, total degree, and upper bound on odd degrees.
def pbound(s,k,odd):
 return max(0,*(r*s-k*r*(r+1)//2 for r in range(8)), *((s*(2*r+1)-k*r*(r+2)-odd+1)//2 for r in range(0,8,2)))

def profiles(mask,maxm,minm=53,stage=1):
 l=mask.bit_count(); cover=covers()[mask] if stage>=2 else 0
 if cover<0:return []
 c=Counter((mask&f).bit_count() for f in TF);no=[i for i,f in enumerate(TF) if not mask&f];yes=[i for i,f in enumerate(TF) if mask&f];Y=len(yes)
 if 3*Y<4*(84+l-maxm):return []
 if any(not(mask>>j&1) and not any(TF[i]>>j&1 for i in no) for j in range(36)):return []
 deg=[sum(bool(mask>>j&1) for j,p in enumerate(P) if x in p) for x in range(9)]
 odd=sum(d%2 for d in deg);pv=sum(comb(d,2) for d in deg)
 out=[]
 for m in range(minm,maxm+1):
  for a in range((10*l+2)//3,m+1):
   b=m-a; E=7*a+b-210;F=4*b+a-120
   if E<0 or F<0 or 3*F<odd:continue
   pmin=max(pbound(3*a,45,3*F),pv+pbound(3*a-2*l,36,3*F-odd))
   D=2*E-pmin
   if D<c[2]:continue
   for bv in range(max(cover,(36-l+odd//2+2)//3,84+l-a-Y),min(len(no),b,(36-l+F)//3)+1):
    fv=3*bv+l-36
    if stage>=2 and vertex_residue(l,3*a-10*l,tuple(sorted(d%2 for d in deg)),fv)>3*F:continue
    z=b-bv;u=84+l-a-bv
    if u<0 or u>Y or u>4*z or z>126:continue
    # Forced defect from s=1 Y faces not in H and s=3 Y faces in H.
    dvmin=c[2]+max(0,c[1]-u,u-c[1]-c[2])
    if dvmin>D:continue
    loc=localp()[(m,l,a,b,bv,*sorted(deg))] if stage>=4 else 0
    D=min(D,2*E-(loc+1)//2)
    if dvmin>D:continue
    out.append((m,a,b,bv,u,z,D))
 return out
