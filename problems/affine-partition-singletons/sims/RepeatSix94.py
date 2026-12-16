"""Exact small enumerations for nonunit residue-two classes, no dependencies."""
from itertools import product,combinations
from math import prod
p=11
A=(-1,-1,0,0,1,1,1,1,3,3,3)
B=(-1,-1,0,0,0,0,1,1,1,5,5)
D=(-1,-1,0,0,1,1,3,3,4,6,6)
R={1:{1:set(),2:set(),3:set(),4:set()},2:{1:set(),2:set()}}
ct={}
for d in range(1,5):
 for a in range(1,p):
  for b in product(range(p),repeat=d-1):
   cs=(a,0)+b;v=[]
   for x in range(p):
    z=0
    for c in cs:z=(z*x+c)%p
    v.append(z-11 if z>8 else z)
   if -sum(min(0,z) for z in v)>2 or sum(v)%p:continue
   k=sum(v)//p
   if k not in R or d not in R[k]:continue
   typ=tuple(sorted(v));R[k][d].add((a,typ));ct[k,d]=ct.get((k,d),0)+1
assert not any(R[1][d] for d in (1,2,3))
assert R[1][4]=={(a,B if pow(a,5,p)==1 else A) for a in range(1,p)}
assert not R[2][1] and {v for a,v in R[2][2]}=={D}
print('PASS centered profile census',ct)
# Exact unit-slice classification: normalize P=(0,0), Q=(0,1), B direction horizontal.
Qsq={x*x%p for x in range(1,p)}
def profile(H,a,b):
 f=[0]*p
 for x,y in H:f[(a*x+b*y)%p]+=1
 f[0]-=1;f[b%p]-=1
 return tuple(sorted(f))
n=0;good=[]
for a,b in combinations(range(2,p),2):
 for U in (Qsq,set(range(1,p))-Qsq):
  V={x*b*pow(a,-1,p)%p for x in U}
  if {x*pow(a-1,-1,p)%p for x in U}!={x*pow(b-1,-1,p)%p for x in V}:continue
  for C in combinations([x for x in range(2,p) if x not in (a,b)],3):
   n+=1;H=[(x,a) for x in U]+[(x,b) for x in V]+[(0,y) for y in C]
   if all(profile(H,x,y) in (A,B,(1,)*p) for x,y in [(1,d) for d in range(p)]+[(0,1)]):good.append((a,b,tuple(sorted(U)),tuple(sorted(V)),C))
assert n==1120 and len(good)==2
assert all(a==5 and b==7 and set(V)=={-x%p for x in U} and C==(3,6,9) for a,b,U,V,C in good)
print('PASS local split shape',n,len(good))
# The signed degree-six moment of the normalized, midpoint-centered shape.
from math import comb
for v,w in product(range(p),repeat=2):
 H=[(-2*v+s*w)%p for s in Qsq]+[(2*v-s*w)%p for s in Qsq]+[0,6*v%p,-6*v%p]
 assert (sum(pow(x,6,p) for x in H)-2*pow(v,6,p)-(v*pow(w,5,p)-pow(v,6,p)))%p==0
print('PASS sextic identity, 121 evaluations')
n=0
for T in combinations(range(p),5):
 for d in T:
  U=[t for t in T if t!=d]
  g=[prod(t-s for s in T if s!=t)%p for t in U]
  for mode in (0,1):
   n+=1
   z=[g[i]*(1 if mode==0 else pow(t-d,6,p))%p for i,t in enumerate(U)]
   assert len(set(z))!=1,(T,d,mode,z)
assert n==4620
print('PASS four-unit time coupling',n,'zero survivors')
