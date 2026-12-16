# Independent exact certificate check. Python integer monomial tuples only.
import json,sys
from collections import Counter
from itertools import product
j=json.load(open(sys.argv[1]))
one={(0,0,0)};l={(1,0,0)};s={(0,1,0)};d={(0,0,1)}
def add(*ps):
 out=set()
 for p in ps:out.symmetric_difference_update(p)
 return out
def mul(*ps):
 out=one
 for p in ps:
  cnt=Counter(tuple(a+b for a,b in zip(x,y)) for x,y in product(out,p))
  out={x for x,c in cnt.items() if c%2}
 return out
def powr(p,k):
 out=one
 for _ in range(k):out=mul(out,p)
 return out
r=add(d,mul(s,s));z=add(r,mul(l,s));c=add(l,s)
h=[one,set(),set(),one,set()]
for k in range(5,32):h.append(add(mul(l,h[k-2]),h[k-3],mul(z,h[k-4]),mul(c,h[k-5])))
G,H,K,M,N,T,R=[h[k] for k in [9,11,13,17,19,21,25]];F=add(H,mul(r,K));J=add(mul(s,N),mul(F,R));U=add(powr(r,4),mul(r,r,s),mul(s,s))
C=add(mul(K,K,s),mul(r,F,K),mul(F,F),mul(r,r,G,s))
D=add(mul(add(one,powr(s,3),G,mul(s,r),mul(add(mul(r,r),s),K),h[15]),s),mul(add(one,mul(r,s)),F))
L=add(mul(F,T,s,G),mul(U,add(mul(r,R,s,s,G),mul(K,J,s))),mul(powr(r,3),F,J,s))
Q=add(mul(R,R,s,s,G),mul(F,J,R),mul(J,J),mul(F,F,M,G))
def convert(p):
 e=min(i+j+2*k for i,j,k in p)
 assert all((i+j+2*k-e)%3==0 for i,j,k in p)
 return {(i,k,(i+j+2*k-e)//3) for i,j,k in p},e
I=[convert(p) for p in (C,D,L,Q)]; print('s factors',[e for _,e in I]);I=[p for p,_ in I]
assert [set(map(tuple,p)) for p in j['inputs']]==I
verified=[]
for i,(p,uses) in enumerate(j['nodes']):
 p0=set(map(tuple,p)); assert len(p0)==len(p)
 if not uses:assert p0 in I
 else:
  assert all(0<=a<i for a,q in uses)
  comb=add(*(mul(verified[a],set(map(tuple,q))) for a,q in uses))
  assert comb==p0,(i,len(comb),len(p0))
 verified.append(p0)
T=[{(1,0,0)}|{(0,0,k) for k in [9,8,6,3]}, {(0,1,0)}|{(0,0,k) for k in [8,7,5,2,1,0]}, {(0,0,k) for k in [10,9,8,7,6,4,3,2,0]}]
assert [verified[i] for i in j['targets']]==T
print('PASS',len(verified),'nodes, independent GF(2) XOR convolution')
