"""Exact eligible shape/variance tables and arithmetic closing p=59,61.
Read the complete cap scan outputs (wide{p}-{cap}-{a}-{b}.txt).
Completeness of the degree-eight enumeration is proved in the manuscript.
"""
from pathlib import Path
from scan8_run import prefixes
from collections import defaultdict

def check(p,vm,expected):
 cap=p*((p*p)//4-9*vm);D=defaultdict(set)
 for a,b in prefixes(p):
  path=Path(f'wide{p}-{cap}-{a}-{b}.txt');lines=path.read_text().splitlines();last=lines[-1].split()
  assert last[:4]==['DONE',str(p),str(a),str(b)] and int(last[4])==(p**5+p*p)//2 and int(last[6])==len(lines)-1
  for l in lines[:-1]:
   z=l.split();assert z[0]=='PASS' and list(map(int,z[1:4]))==[p,a,b]
   a5,a4,a3,a2,a1,c,q=map(int,z[4:]);A=(a,b,a5,a4,a3,a2,a1)
   R=[(a*u**8+b*u**6+a5*u**5+a4*u**4+a3*u**3+a2*u**2+a1*u)%p for u in range(p)]
   assert q==sum(min((r+c)%p,(-r-c)%p)**2 for r in R) and q<=cap
   for s in (-1,1):
    for n in range(1,(p-1)//2+1):
     B=n*(p-n)
     if B<10*vm:continue
     H=[(s*(r+c)+n)%p for r in R]
     if sum(H)!=p*n:continue
     v,rem=divmod(sum((r-n)**2 for r in H),p);assert rem==0 and v%2==0
     if v<=B-9*vm:D[n].add((A,c,v))
 E={n:set(rows) for n,rows in expected.items()};assert dict(D)==E,(p,dict(D),E)
 low={A for rows in D.values() for A,c,v in rows if v==vm};assert len(low)==1
 low=next(iter(low));K=low[0]*low[3]*pow(low[1],-2,p)%p
 margin=p*p//4-10*vm
 assert (margin//2)<=5 if p==59 else (margin//8)<=1
 for n,rows in D.items():
  assert n*(p-n)!=10*vm
  for A,c,v in rows:
   if A==low:assert v==vm;continue
   if A[2] or A[4] or A[6]:assert 2*(v-vm)>margin
   else:assert (A[0]*A[3]-K*A[1]**2)%p!=0
 print(p,'PASS',len(set.union(*D.values())),'eligible normalized shapes/constant shifts; K=',K)

# Coefficients a8,a6,a5,a4,a3,a2,a1; shift of signed centered polynomial; variance.
a=((1,48,0,44,0,21,0),6,86);b=((1,31,0,38,0,1,0),35,88)
c=((1,9,0,22,0,55,0),12,92);d=((1,13,28,6,16,15,16),4,92)
e=((1,20,0,48,0,37,0),22,94);f=((1,55,20,51,44,0,21),43,94)
g=((1,10,10,33,12,10,33),5,96);h=((1,27,0,33,0,51,0),51,96);i=((1,53,0,49,0,51,0),16,96)
check(59,86,{27:[a,b],28:[a,b,c,d,e,f],29:[a,b,c,d,e,f,g,h,i]})
a=((1,25,0,3,0,39,0),0,92);b=((2,0,0,4,0,0,0),41,100)
c=((1,5,25,8,32,11,34),6,102);d=((2,9,0,18,0,0,0),39,102);e=((2,16,0,9,0,39,0),59,102)
check(61,92,{28:[a],29:[a,b],30:[a,b,c,d,e]})
