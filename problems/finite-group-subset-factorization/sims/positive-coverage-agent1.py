"""Independent order-600 positive coverage; Agent 1, issue #2112."""
from itertools import product, permutations, combinations
from math import prod
P=5
I=(1,0,0,1)
i=(0,1,4,0);j=(0,2,2,0);s=(1,1,2,3)
def mm(a,b):
 return tuple(sum(a[2*r+k]*b[2*k+c] for k in range(2))%P for r,c in product(range(2),repeat=2))
def mv(a,v):return tuple((a[2*r]*v[0]+a[2*r+1]*v[1])%P for r in range(2))
def add(a,b):return tuple((x+y)%P for x,y in zip(a,b))
def neg(a):return tuple(-x%P for x in a)
Q={I,i,j,mm(i,j),neg(I),neg(i),neg(j),neg(mm(i,j))}
H=[I]+sorted({mm(q,r) for q in Q for r in (I,s,mm(s,s))}-{I})
assert len(H)==24
V=list(product(range(P),repeat=2));G={(v,h) for v in V for h in H};e=((0,0),I)
def gm(a,b):return add(a[0],mv(a[1],b[0])),mm(a[1],b[1])
def pp(F,op,start):
 R={start}
 for X in F:
  T={op(a,b) for a,b in product(R,X)};assert len(T)==len(R)*len(X);R=T
 return R
lines=[{(0,t) for t in range(P)}]+[{(t,t*d%P) for t in range(P)} for d in range(P)]
prime=set();checks=0
def accept(F):
 global checks
 w=tuple(len(X) for X in F)
 assert pp(F,gm,e)==G
 prime.update((w,w[::-1]));checks+=1
cases=[[(1,2,10,5,18),(1,19,2,5,6)],[(10,1,2,5,18)],[(1,2,10,5,18)],[(1,2,10,5,18)]]
for pos,options in enumerate(cases):
 for x,y,z,u,v in options:
  F=[{I,H[x]},{I,H[y]},{I,H[z]}];F.insert(pos,{I,H[u],H[v]})
  assert pp(F,mm,I)==set(H)
  for a in range(5):
   for b in range(a,5):
    M=pp(F[a:b],mm,I)
    for C,A in product(lines,repeat=2):
     if any({mv(h,c) for c in C}==A for h in M):continue
     B=[{((0,0),h) for h in X} for X in F]
     factors=B[:a]+[{(v,I) for v in A}]+B[a:b]+[{(v,I) for v in C}]+B[b:]
     if tuple(map(len,factors)) not in prime:accept(factors)
assert len(prime)==54
A={(v,I) for v in lines[0]}
B=[e,((0,0),neg(I))]
C=[e,((2,3),i)];D=[e,((4,3),j)]
E=[e,((3,1),s),((1,1),(3,4,3,1))]
F=[e,((0,0),(0,4,1,0)),((3,4),j),((1,1),(3,3,4,1)),((3,3),(2,4,3,4))]
accept([A,B,C,D,E,F]);assert len(prime)==56
B1=[e,((3,0),H[9])];B2=[e,((0,0),H[1])]
C=[e,((4,4),H[5]),((4,2),H[7])]
D1=[((0,1),H[9]),((0,0),H[7]),((4,2),H[2]),((2,1),H[8]),((0,0),H[4])]
D2=[e,((1,3),H[19])]
accept([A,B1,B2,C,D1,D2]);assert len(prime)==58
allprime=set(permutations((2,2,2,3,5,5)))
def merge(W,k):
 return {tuple(prod(w[a:b]) for a,b in zip((0,)+cuts,cuts+(6,))) for w in W for cuts in combinations(range(1,6),k-1)}
for k in (3,4,5,6):
 allw=merge(allprime,k);known=merge(prime,k);print(k,len(known),len(allw),'missing',sorted(allw-known))
 assert (len(known),len(allw))=={3:(111,111),4:(220,220),5:(187,190),6:(58,60)}[k]
print('exact positive checks',checks,'PASS')
