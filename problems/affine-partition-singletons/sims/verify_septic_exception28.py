"""Transport A12's canonical sextic-plus-one exception to weighted mass24.
Generate projection domains: g++ -O3 MomentProfiles10Agent28.cpp -o profiles
./profiles 7 6 > k7-gap10.out
python verify_septic_exception28.py k7-gap10.out
The slope rows are SixBase.cpp's normalized canonical configuration, in
the order S=(0,1,17,18,145,179), encoding (x,y) by 17*x+y.
The exact reconstruction of the genuine time mask is included here.
"""
from itertools import product,combinations_with_replacement,permutations
from math import comb
from pathlib import Path
import sys
q=17
S=[divmod(p,17) for p in (0,1,17,18,145,179)]
D=[(1,d) for d in range(17)]+[(0,1)]
slopes={2:[0,2,16,1,10,8],4:[3,15,13,8,4,7],5:[7,6,10,9,5,11],6:[14,1,3,7,13,8],7:[16,9,0,10,12,14],8:[11,8,6,3,12,2],9:[2,5,14,0,6,13],10:[8,15,9,16,11,13],11:[5,1,11,7,0,12],12:[15,16,1,2,14,3],13:[12,0,5,10,1,4],15:[9,7,8,6,0,15]}
allow=sorted(slopes)
assert sum(1<<d for d in allow)==49140
roots={d:[(D[d][0]*x+D[d][1]*y)%q for x,y in S] for d in allow}
assert all(len(set(u))==6 for u in roots.values())
def inv(a):return pow(int(a)%q,-1,q)
def rref(A):
 A=[[x%q for x in row] for row in A];n=len(A[0]);rank=0;piv=[]
 for j in range(n):
  p=next((k for k in range(rank,len(A)) if A[k][j]),None)
  if p is None:continue
  A[rank],A[p]=A[p],A[rank];f=inv(A[rank][j]);A[rank]=[x*f%q for x in A[rank]]
  for k in range(len(A)):
   if k==rank or not A[k][j]:continue
   f=A[k][j];A[k]=[(x-f*y)%q for x,y in zip(A[k],A[rank])]
  piv.append(j);rank+=1
 return A[:rank],piv
def es(xs):
 e=[1]+[0]*len(xs)
 for x in xs:
  for j in range(len(xs),0,-1):e[j]=(e[j]+x*e[j-1])%q
 return e
def eval_forms(xs,deg):
 ds=[d for d in xs if d<17][:deg+1];A=[[pow(d,j,q) for j in range(deg+1)]+[xs[d]] for d in ds];R,piv=rref(A);assert piv==list(range(deg+1));c=[row[-1] for row in R]
 val=[sum(c[j]*pow(d,j,q) for j in range(deg+1))%q for d in range(17)]+[c[-1]]
 assert all(val[d]==z for d,z in xs.items());return val
def code(e):
 z=0
 for a in e[2:]:z=z*q+a
 return z
def center(e):
 k=len(e)-1;mu=e[1]*inv(k)%q
 return [sum(comb(k-i,j-i)*e[i]*(-mu)**(j-i) for i in range(j+1))%q for j in range(k+1)]
def projected(h):
 A,B=D[h]
 return {d:sorted((A*u+B*s)%q for u,s in zip(roots[d],slopes[d])) for d in allow}
def genuine(pr):
 d,e=allow[:2];delta=inv(e-d)
 for v in set(permutations(pr[e])):
  points=[]
  for a,b in zip(pr[d],v):
   y=(b-a)*delta%q;points.append(((a-d*y)%q,y))
  if all(sorted((a*x+b*y)%q for x,y in points)==pr[t] for t,(a,b) in enumerate(D) if t in pr):return True
 return False
gm=sum(1<<h for h in range(18) if genuine(projected(h)))
assert gm==178013,gm
K=7;full=set()
for u in combinations_with_replacement(range(q),K):
 if sum(u)%q:continue
 full.add(code(es(u)))
nonfull=set();nr=0
for l in Path(sys.argv[1] if len(sys.argv)>1 else 'k7-gap10.out').read_text().splitlines():
 if not l.startswith('P '):continue
 nr+=1
 z=int(l.split()[1]);e=[0]*(K+1);e[0]=1
 for j in range(K,1,-1):e[j]=z%q;z//=q
 for a in range(1,q):nonfull.add(code([e[j]*pow(a,j,q)%q for j in range(K+1)]))
assert (nr,len(full),len(nonfull))==(33528,14421,536156),(nr,len(full),len(nonfull))
print('full codes',len(full),'nonfull codes',len(nonfull))
bad=[h for h in range(18) if not (gm>>h&1)]
assert len(bad)==6
surv=[]
for h in bad:
 p={d:es(u) for d,u in projected(h).items()}
 forms=[[1]*18]+[eval_forms({d:e[j] for d,e in p.items()},j) for j in range(1,7)]
 n=0
 for x,y in product(range(q),repeat=2):
  ok=True
  for d,(a,b) in enumerate(D):
   e=[f[d] for f in forms]+[0];z=(a*x+b*y)%q
   for j in range(7,0,-1):e[j]=(e[j]+z*e[j-1])%q
   c=code(center(e))
   if c not in full and c not in nonfull:ok=False;break
  if ok:surv.append((h,x,y));n+=1
 print('time',h,'survivors',n)
assert not surv
print('PASS: all',len(bad)*q*q,'weighted septic exception cases excluded')
