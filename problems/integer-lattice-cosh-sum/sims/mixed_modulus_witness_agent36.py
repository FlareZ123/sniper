from itertools import product
from collections import Counter

def mul(a,b,q):return tuple((a*x)%q for x in b)
def add(a,b,q):return tuple((x+y)%q for x,y in zip(a,b))
def subgroup(gens,q,n):
 H={(0,)*n}
 for g in gens:H={add(h,mul(a,g,q),q) for h in H for a in range(q)}
 return H
def bvec(x,n):return tuple((x>>i)&1 for i in range(n))
def mod4(U,C,n):
 W=[w for w in range(1<<n) if all((w&c).bit_count()%2==0 for c in C)]
 return subgroup([bvec(u,n) for u in U]+[mul(2,bvec(w,n),4) for w in W],4,n)
def flip(x,q,d=1):return tuple((-v if (d>>i)&1 else v)%q for i,v in enumerate(x))
def hist(H,q):return Counter(tuple(min(x,q-x) for x in a) for a in H)
def crt(A,B,m,n):
 return {tuple((a+4*((b-a)*pow(4,-1,m)%m))%(4*m) for a,b in zip(x,y)) for x in A for y in B}
for m,n,U,C,Vgen in [(3,4,[15],[15],[(1,0,1,1),(0,1,1,2)]),(5,5,[26,5],[18,29],[(1,0,0,0,1),(0,1,1,0,0)]),(7,5,[26,5],[18,29],[(1,0,0,0,1),(0,1,1,0,0)])]:
 A=mod4(U,C,n);B=subgroup(Vgen,m,n);B1={flip(x,m) for x in B}
 H=crt(A,B,m,n);K=crt(A,B1,m,n);q=4*m
 assert hist(H,q)==hist(K,q)
 assert all({flip(x,q,d) for x in H}!=K for d in range(1<<n))
 print('q=',q,'n=',n,'size=',len(H),'hist labels=',len(hist(H,q)),'PASS')
