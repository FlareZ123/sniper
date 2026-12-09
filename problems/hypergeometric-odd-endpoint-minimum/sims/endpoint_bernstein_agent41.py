from math import comb, factorial
from functools import lru_cache
import argparse, time

def mul(p,q):
 r=[0]*(len(p)+len(q)-1)
 for i,x in enumerate(p):
  for j,y in enumerate(q):r[i+j]+=x*y
 return r

def prod(fs):
 r=[1]
 for f in fs:r=mul(r,f)
 return r

def add(p,q,c=1):
 if len(p)<len(q):p=p+[0]*(len(q)-len(p))
 for i,a in enumerate(q):p[i]+=c*a
 return p

@lru_cache(None)
def bern_matrix(d):
 f=factorial(d)
 return [[comb(j,i)*(f//comb(d,i)) if i<=j else 0 for i in range(d+1)] for j in range(d+1)]

def to_bern(p,d):
 return [sum(x*y for x,y in zip(row,p)) for row in bern_matrix(d)]

def initial(n):
 # u=alpha-1, common denominator (alpha)_n. c_j numerator = alpha A_j.
 R=[prod([[i+1,1] for i in range(n-j)]) for j in range(1,n+1)]
 A=[[-n*x for x in R[0]],mul([0,comb(n,2)],R[1])]
 # for j>=3, A_j=u(1-u) T_j
 T=[None,None]+[[comb(n,j)*x for x in mul(R[j-1],prod([[i,-1] for i in range(2,j-1)]))] for j in range(3,n+1)]
 A += [mul([0,1,-1],Tj) for Tj in T[2:]]
 # k>=2, j+k>=3, so beta_k * (alpha)_n^2 / (alpha^2 u(1-u)) = -sum A_j T_{j+k}.
 b={}
 for k in range(2,n):
  b[k]=[0]
  for j in range(1,n-k+1):b[k]=add(b[k],mul(A[j-1],T[j+k-1]),-k)
 d=n-3
 # endpoint difference divided by t, where x=2t-1.
 p=[]
 for i in range(1,n-1):
  q=[0]
  for k in range(i+1,n):q=add(q,b[k],(-1)**(k-1)*(-4)**i*comb(k+i,2*i+1))
  p.append(q)
 # transform first in u then in t.
 e=max(len(q) for q in p)-1
 cols=[to_bern(q,e) for q in p]
 return [to_bern(col,d) for col in zip(*cols)]

def split_vec(v):
 # midpoint de Casteljau with common integer scaling 2^degree.
 d=len(v)-1
 a=[v[0]<<d]; b=[v[-1]<<d]
 for k in range(1,d+1):
  v=[x+y for x,y in zip(v,v[1:])]
  a.append(v[0]<<(d-k));b.append(v[-1]<<(d-k))
 return a,b[::-1]

def split(B,axis):
 if axis==0:
  a,b=split(list(map(list,zip(*B))),1)
  return list(map(list,zip(*a))),list(map(list,zip(*b)))
 out=[split_vec(v) for v in B]
 return [a for a,b in out],[b for a,b in out]

def certify(n,maxdepth=22):
 assert n>=3 and n%2==1
 B=initial(n); stack=[(B,0,0)]; leaves=0; maxu=maxt=0
 while stack:
  B,u,t=stack.pop()
  if all(v>0 for row in B for v in row):
   leaves+=1; maxu=max(maxu,u);maxt=max(maxt,t);continue
  # fail if a corner is nonpositive (for strict claim)
  if min(B[0][0],B[0][-1],B[-1][0],B[-1][-1])<=0:
   return False,('nonpositive corner',u,t)
  if u+t>=maxdepth:return False,('depth limit',u,t)
  # first split in t unless persistent alpha issue; choose the split which has fewer negatives
  opts=[]
  for axis in (1,0):
   if axis==0 and len(B)==1 or axis==1 and len(B[0])==1:continue
   a,b=split(B,axis)
   score=sum(v<=0 for C in (a,b) for row in C for v in row)
   opts.append((score,axis,a,b))
  _,axis,a,b=min(opts,key=lambda x:(x[0],x[1]==0))
  stack.extend([(a,u+(axis==0),t+(axis==1)),(b,u+(axis==0),t+(axis==1))])
 return True,(leaves,maxu,maxt)

if __name__=='__main__':
 ap=argparse.ArgumentParser();ap.add_argument('--max-n',type=int,default=83);ap.add_argument('--min-n',type=int,default=3);args=ap.parse_args()
 assert args.min_n>=3 and args.min_n%2==1 and args.max_n>=args.min_n
 for n in range(args.min_n,args.max_n+1,2):
  s=time.monotonic();result=certify(n);print(n,result,round(time.monotonic()-s,3),flush=True)
  if not result[0]:raise SystemExit(1)
