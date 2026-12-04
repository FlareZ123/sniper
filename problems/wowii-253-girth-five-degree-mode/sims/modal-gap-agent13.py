from fractions import Fraction as F
from math import comb, isqrt
T,D,L=F(49,50),F(659,1000),F(811,1000)
assert L*L < D
phi=(1-T/2)*(D-1)+T*D*L/3
n0=T*(1-D/2)
loss=F(5,3)-T*(2-D/2)
u0=F(5,3)-2*n0
margin=F(49,10368)-(F(1,12)+u0/6)*loss
assert phi==F(101501,150000000)>0
assert n0>F(1,2) and F(5,3)-F(10,7)>loss>0
assert margin==F(424273613,810000000000)>0
G=lambda n:n**3/3-n*n/8-F(25,384)
psi=lambda u:u*u/12+u/12-F(1,96)
for i in range(101):
 n=F(i,100); v=n-F(2,3)
 assert G(n)+psi(F(5,3)-2*n)==F(49,10368)+F(7,8)*v*v+v**3/3
for k in range(9,100001):
 s=(isqrt(8*k-7)-1)//2+1
 while s*(s+1)<=2*k-2:s+=1
 while (s-1)*s>2*k-2:s-=1
 a,b=s-1,k-s-1
 assert b>a>=1 and b<a*(a+1)//2
 assert (s-1)*s<=2*k-2<s*(s+1)
# Check a small base partition construction before voltage lifting.
from itertools import combinations
from collections import Counter, defaultdict
from math import lcm
for a,b in [(3,4),(3,5),(4,5),(4,9),(5,7)]:
 q0=2*lcm(*(comb(a,r) for r in range(1,a+1)))
 M=q0*a*(a+1)//2
 U=[('U',i,h) for i in range(a) for h in range(M//a)]
 adj=defaultdict(set)
 for j in range(b):
  per_label=[[] for _ in range(a)]
  for r in range(1,a+1):
   for A in combinations(range(a),r):
    for z in range(q0//comb(a,r)):
     v=('V',j,A,z)
     for i in A:per_label[i].append(v)
  for i,vs in enumerate(per_label):
   assert len(vs)==M//a
   for h,v in enumerate(vs):
    u=('U',i,h);adj[u].add(v);adj[v].add(u)
 assert all(len(adj[u])==b and len({v[1] for v in adj[u]})==b for u in U)
 assert all(len(ns)==len(v[2]) and len({u[1] for u in ns})==len(ns) for v,ns in adj.items() if v[0]=='V')
 counts=Counter(len(ns) for v,ns in adj.items() if v[0]=='V')
 assert counts==Counter({r:b*q0 for r in range(1,a+1)})
 assert b*q0<M
print('PASS: exact rational margins, 99,992 parameter values, 5 base graph partitions')
