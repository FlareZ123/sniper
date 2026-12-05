from itertools import combinations_with_replacement
from collections import defaultdict

def gr(a,b):
 return all(sum(a[:k])<=sum(min(k,d) for d in b) for k in range(1,len(a)+1))
def eg(d):
 d=sorted(d,reverse=True)
 return sum(d)%2==0 and all(sum(d[:k])<=k*(k-1)+sum(min(k,x) for x in d[k:]) for k in range(1,len(d)+1))
def boundary(n,a,b):
 if a>=n//2 or a>=b or b<=1:return True
 u=min(b,n//2)-1;v=min(b,n-n//2)-1
 return u*v<=a*(n-a-2)
def witness(n,a,b):
 assert not boundary(n,a,b)
 if 2*b<=n: p=q=b; m=n-b;l=b
 else: m=n//2;l=n-m;p=l;q=m
 # maximize A's high-degree count while retaining at least one minimum-degree B vertex.
 x=min(m,((l-1)*q+a-m*a)//(p-a))
 assert a<x<=m
 A=(p,)*x+(a,)*(m-x)
 s=sum(A); rem=s-l*a
 assert 0<=rem<=(l-1)*(q-a)
 B=[a]*l
 for j in range(l-1):
  z=min(q-a,rem);B[j]+=z;rem-=z
 assert rem==0
 B=tuple(B)
 assert sum(B)==s and max(A)<=l and max(B)<=m
 assert not gr(A,B)
 return A,B

pairs=bad=0;graphic_exceptions=[]
for n in range(2,13):
 failures=set();gfailures=set()
 for m in range(1,n//2+1):
  l=n-m
  As=defaultdict(list); Bs=defaultdict(list)
  for a in combinations_with_replacement(range(l+1),m):As[sum(a)].append(a[::-1])
  for b in combinations_with_replacement(range(m+1),l):Bs[sum(b)].append(b[::-1])
  for S,aa in As.items():
   for A in aa:
    for B in Bs[S]:
     pairs+=1
     a=min(A[-1],B[-1]);p=A[0];q=B[0]
     if gr(A,B):continue
     bad+=1
     assert p>a and q>a
     assert (p-1)*(q-1)>a*(n-a-2)
     graphic=eg(A+B)
     for lo in range(a+1):
      for hi in range(max(p,q),n):
       failures.add((lo,hi))
       if graphic:gfailures.add((lo,hi))
 for a in range(n):
  for b in range(a,n):
   assert ((a,b) not in failures)==boundary(n,a,b),(n,a,b)
   if (a,b) in failures and (a,b) not in gfailures:graphic_exceptions.append((n,a,b))
 print(n,pairs,bad,flush=True)
for n in range(2,71):
 for a in range(n//2+1):
  for b in range(a,n):
   if not boundary(n,a,b):
    A,B=witness(n,a,b)
    if n>=5 and b>=3 and not eg(A+B):
     if n==5 and a==0:continue
     raise AssertionError((n,a,b,A,B))
print('PASS',pairs,bad,'graphic_exceptions',graphic_exceptions)
