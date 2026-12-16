from math import comb
import sys
D={};B={};m=0
expected={2:(2,1,2),3:(5,13,15),4:(14,142,110),5:(42,1491,885),6:(132,15698,7897),7:(429,168819,76569),8:(1430,1866054,788598)}
seen=set()
for line in sys.stdin:
 p=line.split()
 if not p: continue
 if p[0]=='Q':
  q,k,pos,zero,neg=map(int,p[1:])
  assert (k,pos,zero)==expected[q] and neg==0
  seen.add(q)
 elif p[0]=='M':m=int(p[1]);D[m]={}
 elif p[0]=='D':D[m][int(p[1])]=list(map(int,p[2:]))
 elif p[0]=='B':B[m]=dict(enumerate(map(int,p[1:]),9))
 else: raise ValueError(line)
assert seen==set(expected)
def mul(a,b):
 c=[0]*(len(a)+len(b)-1)
 for i,x in enumerate(a):
  for j,y in enumerate(b):c[i+j]+=x*y
 return c
def pf(r,N):
 if r==0:return [1]
 assert N>=r-1
 return mul([N-r+1,1],[comb(r-1,i)*(N+1)**(r-1-i) for i in range(r)])
def diff(m,n):
 c=[0]*(m-1)
 for q,dl in D[m].items():
  for l,d in enumerate(dl,1):
   for i,x in enumerate(pf(m-q,n-l-1)):c[i]+=d*x
 for q,b in B[m].items():
  for i,x in enumerate(pf(m-q,n-3)):c[i]-=b*(q+1)**(q-1)*x
 return c
threshold={16:30,17:37,18:43,19:49,20:54,21:60,22:65}
for m in D:
 assert set(D[m])==set(range(2,9))
 assert set(B[m])==set(range(9,m+1))
 for q,dl in D[m].items():assert len(dl)==q-1 and min(dl)>=0
 for n in range(m-1,200):
  c=diff(m,n)
  if c[0]>0 and min(c)>=0:
   if m in threshold:assert n==threshold[m]
   print(m,n,'mincoeff',min(c),'constant',c[0], 'allcoeff',c);break
 else:raise AssertionError(m)
assert set(threshold)<=set(D)
