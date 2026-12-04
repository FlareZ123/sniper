from collections import Counter
from itertools import combinations_with_replacement
import sys
q=23
V=(([2,4,6,8],[0,1,9,10]),([2,3,8,9],[0,4,7,11]),([0,5,8,13],[4,6,7,9]))
C={}
for t in range(3):
 for a in range(q):
  for s in (1,-1):
   v=[0]*q;b=[0]*q
   for tr,S in enumerate(V[t]):
    sign=s*(-1)**tr
    for x in S:
     z=a+x;r=z%q;v[r]+=sign;b[r]-=sign*(z//q)
   C[t,a,s]=(v,b)
def mod2(M,B):
 basis={};n=len(M)
 for r in range(q):
  x=sum((v[r]&1)<<i for i,v in enumerate(M))|((B[r]&1)<<n)
  while x:
   i=(x&-x).bit_length()-1
   if i==n:return False
   if i in basis:x^=basis[i]
   else:basis[i]=x;break
 return True
def modp(M,B,p):
 A=[[v[r]%p for v in M]+[B[r]%p] for r in range(q)];n=len(M);i=0
 for j in range(n):
  k=next((k for k in range(i,q)if A[k][j]),None)
  if k is None:continue
  A[i],A[k]=A[k],A[i];v=A[i];iv=pow(v[j],-1,p)
  for k in range(i+1,q):
   z=A[k][j]*iv%p
   if z:A[k]=[(x-z*y)%p for x,y in zip(A[k],v)]
  i+=1
  if i==q:return True
 return all(not A[k][-1] for k in range(i,q))
def test(rec):
 n=len(rec);M=[C[x][0]for x in rec];B=[sum(C[x][1][r]for x in rec)for r in range(q)]
 assert all(sum(v[r]for v in M)==0 for r in range(q))
 if not mod2(M,B):return 2
 for p in (3,5,7,11,23,101):
  if not modp(M,B,p):return p
 return 0
if __name__=='__main__':
 cnt=Counter();n=0
 for l in sys.stdin:
  if not l.startswith('RECORD '):continue
  a=l.split();e,m=map(int,a[1].split(','));rec=[tuple(map(int,x.split(',')))for x in a[2:]]
  h=len(rec)+2*m
  if len(sys.argv)>1 and h!=int(sys.argv[1]):continue
  for rs in combinations_with_replacement(range(q),m):
   R=rec+[(e,r,s)for r in rs for s in (1,-1)];p=test(R);cnt[h,p]+=1;n+=1
   if not p:print('RECORD',f'{e},0',*[','.join(map(str,x))for x in R])
 print('DONE',n,cnt,file=sys.stderr)
