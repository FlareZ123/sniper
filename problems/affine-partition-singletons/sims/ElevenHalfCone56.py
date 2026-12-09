"""Exact F11 next-boundary mixed split-cone classification and lift certificate.
No external dependencies. Run python3 ElevenHalfCone56.py.
"""
from itertools import combinations
from collections import Counter
p=11
S={1,3,4,5,9}
def chi(x):return 0 if x%p==0 else (1 if x%p in S else -1)
def dot(a,b):return sum(x*y for x,y in zip(a,b))%p
normals=[(1,a,b) for a in range(p) for b in range(p)]+[(0,1,b) for b in range(p)]+[(0,0,1)]
def row_pattern(a,b):return [1+chi(t+a)-chi(t+b) for t in range(p)]
def rank(M):
 M=[list(r) for r in M];r=0
 for j in range(len(M[0])):
  x=next((x for x in range(r,len(M)) if M[x][j]%p),None)
  if x is None:continue
  M[x],M[r]=M[r],M[x];iv=pow(M[r][j]%p,-1,p);M[r]=[a*iv%p for a in M[r]]
  for i in range(len(M)):
   if i!=r:
    a=M[i][j];M[i]=[(b-a*c)%p for b,c in zip(M[i],M[r])]
  r+=1
 return r

def check(rays):
 assert len(rays)==15 and len(set(v for v,s in rays))==15
 f=Counter({(0,0,0):2})
 for v,sgn in rays:
  for s in range(1,p):
   if chi(s)==sgn:f[tuple(s*x%p for x in v)]+=1
 assert sum(f.values())==77 and sum(n*(n-1) for n in f.values())==2 and len(f)==76
 res=Counter();nmax=0
 for u in normals:
  c=[0]*p
  for x,n in f.items():c[dot(u,x)]+=n
  assert len({n%p for n in c})==1 and min(c)>0
  res[c[0]%p]+=1
  nmax=max(nmax,sum(dot(u,v)==0 for v,s in rays))
 assert nmax==5
 M=[[pow(x,a,p)*pow(y,b,p)*pow(z,5-a-b,p)%p for (x,y,z),s in rays]for a in range(6) for b in range(6-a)]
 assert rank(M)==14
 return res

def main():
 T0=(0,1,2,4,7)
 witness=[((1,t,6),1) for t in T0]+[((1,t,4),-1) for t in T0]+[((1,5,7),1),((1,5,9),1),((1,5,1),-1),((1,5,3),-1),((0,0,1),1)]
 print('explicit weighted witness:',dict(sorted(check(witness).items())))
 # Normalize negative points of the character transform to (0,0),(1,0).
 # Every unit wing must have two distinct negative rows, precisely 0,1.
 pairs=[]
 for a in range(p):
  for b in range(p):
   if a==b:continue
   rr=row_pattern(a,b);n=rr.count(-1);assert n in (2,3)
   if [t for t in range(p) if rr[t]<0]==[0,1]:pairs.append((a,b))
 assert pairs==[(6,4)]
 r=row_pattern(6,4);target=[max(0,v) for v in r];assert sum(target)==13
 allowed={t for t in range(p) if r[t]>0};negative=[(0,0),(1,0)]
 candidate_counts=Counter();unit_candidates=0;survivors=[];subsets=0
 for T in combinations(range(p),5):
  C=[(x,y) for x in range(p) for y in range(p) if all((x+t*y)%p in allowed for t in T)]
  candidate_counts[len(C)]+=1
  for P in combinations(C,13):
   subsets+=1
   if any([sum((x+t*y)%p==a for x,y in P) for a in range(p)]!=target for t in T):continue
   unit_candidates+=1
   nonuniform=[]
   for t in [a for a in range(p+1) if a not in T]:
    d=(1,t) if t<p else (0,1)
    row=[sum(dot(d,u)==a for u in P)-sum(dot(d,u)==a for u in negative) for a in range(p)]
    if row!=[1]*p:nonuniform.append((d,row))
   if len(nonuniform)!=1:continue
   d,row=nonuniform[0]
   values=[sum(row[t]*chi(t+z) for t in range(p)) for z in range(p)]
   if sorted(values)!=[-11]*2+[0]*7+[11]*2:continue
   rays=[((1,t,6),1) for t in T]+[((1,t,4),-1) for t in T]+[((d[0],d[1],z),v//11) for z,v in enumerate(values) if v]+[((0,0,1),1)]
   check(rays)
   survivors.append((T,P))
 assert len(survivors)==unit_candidates==22
 assert len(set(T for T,P in survivors))==22
 orbit={tuple(sorted((a*t+b)%p for t in T0)) for a in range(1,p) for b in range(p)}
 assert set(T for T,P in survivors)==orbit and len(orbit)==22
 print('candidate site counts',dict(sorted(candidate_counts.items())))
 print('13-subsets tried',subsets,'unit candidates',unit_candidates,'survivors',len(survivors))
 print('all survivors max projective secant 5 and degree-five evaluation rank 14')
 print('ELEVEN NEXT-BOUNDARY HALF-CONE CERTIFICATE PASS')
if __name__=='__main__':main()
