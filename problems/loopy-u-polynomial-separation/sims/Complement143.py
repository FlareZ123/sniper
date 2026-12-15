from itertools import combinations, product, permutations
from collections import defaultdict
from math import prod
import time
D=list(map(frozenset,combinations(range(4),2)))
Z=(0,0,0,0)

def parity(x):return sum(x[i]>x[j] for i in range(len(x)) for j in range(i+1,len(x)))%2

def poly_add(A,B,p,sign=1):
 C=defaultdict(int,A)
 for x,b in B.items():C[x]=(C[x]+sign*b)%p
 return {x:v for x,v in C.items() if v}

def mul(A,B,p):
 C=defaultdict(int)
 for a,x in A.items():
  for b,y in B.items():C[tuple(u+v for u,v in zip(a,b))]=(C[tuple(u+v for u,v in zip(a,b))]+x*y)%p
 return {x:v for x,v in C.items() if v}

def comp_poly(vs,edges,rootcolors,b,p):
 C=defaultdict(int); inv=[pow(x,-1,p) for x in b]
 for cols in product(range(4),repeat=len(vs)):
  c=dict(rootcolors);c.update(zip(vs,cols))
  n=tuple(cols.count(i) for i in range(4))
  w=prod(inv[c[u]] for u,v in edges if c[u]==c[v])%p
  C[n]=(C[n]+w)%p
 return {n:w for n,w in C.items() if w}

def make_base(s,mode='original'):
 E=[]
 for i,d in enumerate(D):
  E += [(j,4+i) for j in d]
  if mode=='original': E += [(j,10+i) for j in d]
  if mode=='original':
   for j,e in enumerate(D):
    if i<j and not d&e:E.append((4+i,4+j))
 for i,d in enumerate(D):
  for j,e in enumerate(D):
   if mode=='new' and d==e:E.append((4+i,10+j))
   elif len(d&e)==1:
    x=[next(iter(d&e)),next(iter(d-e)),next(iter(e-d)),next(iter(set(range(4))-(d|e)))];
    if parity(x)==s:E.append((4+i,10+j))
 return E

def basepoly(s,b,p):
 E=make_base(s); unseen=set(range(4,16)); P={Z:1}
 while unseen:
  stack=[unseen.pop()];vs=set(stack)
  for x in stack:
   for u,v in E:
    if u==x and v in unseen:unseen.remove(v);vs.add(v);stack.append(v)
    if v==x and u in unseen:unseen.remove(u);vs.add(u);stack.append(u)
  P=mul(P,comp_poly(sorted(vs),[(u,v) for u,v in E if u in vs or v in vs],dict(enumerate(range(4))),b,p),p)
 return P

def decdet(b,p):
 es=[[],[(0,1),(1,2)],[(0,1),(1,2),(2,0)],[(0,1),(0,2),(0,3)]]; sizes=[0,2,2,3]
 F=[[comp_poly(list(range(1,n+1)),e,{0:c},b,p) for n,e in zip(sizes,es)] for c in range(4)]
 D={}
 for pi in permutations(range(4)):
  A={Z:1}
  for i,j in enumerate(pi):A=mul(A,F[i][j],p)
  D=poly_add(D,A,p,(-1)**parity(pi))
 return D

def complement_diff(p,b):
 start=time.time(); D=decdet(b,p);A=basepoly(0,b,p);B=basepoly(1,b,p)
 H=poly_add(A,B,p,-1);Q=mul(D,H,p)
 d=[x*pow(x-1,-1,p)%p for x in b]
 out=0
 for n,c in Q.items():
  n=[x+1 for x in n]
  out=(out+c*prod(pow(di,ni,p)*pow(bi,ni*(ni-1)//2,p) for di,bi,ni in zip(d,b,n)))%p
 print('p',p,'b',b,'det terms',len(D),'hub diff terms',len(H),'Q diff terms',len(Q),'complement diff',out,'secs',time.time()-start,flush=True)
 return out
for p in [7,11,13,17,1000003]:complement_diff(p,[2,3,4,5])
