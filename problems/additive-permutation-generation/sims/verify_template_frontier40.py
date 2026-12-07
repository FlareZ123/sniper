#!/usr/bin/env python3
"""Symbolic all-radix obstruction to cheaper three-tail ambiguity masks.
All affine arithmetic is exact integer elimination. The radius is symbolic;
there is no cutoff on R. Three terminal implications are checked by
linear reduction, with their contradictions also proved by Lean.
"""
from itertools import permutations, product
from math import gcd
from fractions import Fraction as Q
from collections import Counter
from functools import reduce

N=5
Z=(0,)*N
R=(1,0,0,0,0); z=(0,1,0,0,0); X=(0,0,1,0,0); Y=(0,0,0,1,0); one=(0,0,0,0,1)
P=tuple(permutations(range(3)))
def add(a,b):return tuple(x+y for x,y in zip(a,b))
def mul(k,a):return tuple(k*x for x in a)
def sub(a,b):return add(a,mul(-1,b))
def sum3(a,b,c):return add(add(a,b),c)
def norm(a):
 g=reduce(gcd,a)
 return tuple(x//g for x in a) if g>1 else a

def red(a,basis):
 for p,b in basis:
  if a[p]:a=norm(sub(mul(b[p],a),mul(a[p],b)))
 return a

def extend(basis,eqs):
 for a in eqs:
  a=red(a,basis)
  p=next((i for i in range(4) if a[i]),4)
  if p==4:
   if a[4]:return None
  else:
   if a[p]<0:a=mul(-1,a)
   basis=tuple(sorted(basis+((p,a),)))
 return basis

def necessary(basis,ineqs,distinct):
 # Test necessary integer bounds after elimination; no disequality allowed to vanish.
 if any(red(d,basis)==Z for d in distinct):return False
 for a in ineqs:
  b=red(a,basis)
  if not any(b[:4]) and b[4]<0:return False
 return True

def pvec(vec,p):return tuple(vec[i] for i in p)
def roweq(a,b,c):return [sum3(x,y,z) for x,y,z in zip(a,b,c)]
def kept(p,q,d):return sum(i!=d and p[i]!=q[i] for i in range(3))

stats=Counter(); terminal=Counter()
A2=(mul(-1,R),z,R)
C2=(R,sub(z,one),sub(R,one))
D2=(mul(-1,R),add(mul(-1,R),one),add(z,one))
I=(0,1,2)
for i,j in product((0,1),(1,2)):
 a0=tuple(R if k==i else (X if k==(i+1)%3 else Y) for k in range(3))
 a1=tuple(mul(-1,add(a0[k],A2[k])) for k in range(3))
 basis=extend((),[add(a1[j],R)])
 if basis is None:continue
 # B,C share the carry-1 projection 0, B,D carry--1 projection 1.
 b0=tuple(mul(-1,R) if k==i else add(a0[k],one) for k in range(3))
 b1=tuple(R if k==j else sub(a1[k],one) for k in range(3))
 ineq=[sub(R,mul(2,one)),sub(sub(R,z),one),sub(add(R,z),one)]
 for k in range(3):
  if k!=i:ineq += [add(R,a0[k]),sub(sub(R,a0[k]),one)]
  if k!=j:ineq += [sub(add(R,a1[k]),one),sub(R,a1[k])]
 # Distinctness of the remaining entries; boundary entries excluded by inequalities.
 u,v=[k for k in range(3) if k!=i];s,t=[k for k in range(3) if k!=j]
 dis=[sub(a0[u],a0[v]),sub(a1[s],a1[t])]
 if not necessary(basis,ineq,dis):continue
 for bp0,bp1,bp2 in product(P,repeat=3):
  opts=[(d,3 if kept(bp2,I,d)==0 else 1) for d in range(3) if kept(bp2,I,d)<=1]
  if not opts:continue
  bb=extend(basis,roweq(pvec(b0,bp0),pvec(b1,bp1),pvec(A2,bp2)))
  stats['B_test']+=1
  if bb is None or not necessary(bb,ineq,dis):continue
  stats['B_pass']+=1
  for cp0,cp1,cp2 in product(P,repeat=3):
   opts2=[(d,lim-kept(cp0,bp0,d)-kept(cp1,I,d)) for d,lim in opts if kept(cp0,bp0,d)+kept(cp1,I,d)<=lim]
   if not opts2:continue
   cb=extend(bb,roweq(pvec(b0,cp0),pvec(a1,cp1),pvec(C2,cp2)))
   stats['C_test']+=1
   if cb is None or not necessary(cb,ineq,dis):continue
   stats['C_pass']+=1
   for dp0,dp1,dp2 in product(P,repeat=3):
    if not any(kept(dp0,I,d)+kept(dp1,bp1,d)<=lim for d,lim in opts2):continue
    db=extend(cb,roweq(pvec(a0,dp0),pvec(b1,dp1),pvec(D2,dp2)))
    stats['D_test']+=1
    if db is None or not necessary(db,ineq,dis):continue
    stats['D_pass']+=1
    # All remaining branches imply one of three explicit contradictions.
    candidates = {
      (0,1): [('Y=-3R-1',add(add(Y,mul(3,R)),one))],
      (0,2): [('X=-2R-1',add(add(X,mul(2,R)),one))],
      (1,1): [],
      (1,2): [('Y=-2R-1',add(add(Y,mul(2,R)),one))],
    }[i,j]
    hits=[name for name,expr in candidates if red(expr,db)==Z]
    assert hits, (i,j,bp0,bp1,bp2,cp0,cp1,cp2,dp0,dp1,dp2,db)
    terminal[hits[0]]+=1
 print('A placements',i,j,'stats',dict(stats),'terminal',dict(terminal),flush=True)
assert terminal=={'Y=-3R-1':10,'X=-2R-1':4,'Y=-2R-1':10},terminal
print('PASS: all symbolic low-charge branches excluded:',dict(stats),dict(terminal))
assert stats=={'B_test':576,'B_pass':48,'C_test':3816,'C_pass':120,'D_test':2736,'D_pass':24}

# Exact rational log enclosures for the continuous minimization of the bound.
# V enclosure was certified independently in verify_shell_entropy40.py.
def log_unit(y):
 assert Q(1,2)<=y<=1
 z=(1-y)/(1+y); t=20
 h=2*sum((z**(2*i+1)/(2*i+1) for i in range(t)), Q(0))
 tail=2*z**(2*t+1)/((2*t+1)*(1-z*z))
 return -h-tail,-h
L2,U2=log_unit(Q(1,2))
def log_pos(n):
 y=Q(1,n); k=0
 while y<Q(1,2):y*=2;k+=1
 lo,hi=log_unit(y)
 return -hi-k*U2,-lo-k*L2
v0,v1=Q('0.0962091148365'),Q('0.0962091148367')
l2,u2=-U2,-L2
k0=Q(5,8)+l2/4+v0/3;k1=Q(5,8)+u2/4+v1/3
b0=Q(9,8)+3*l2/4-v1;b1=Q(9,8)+3*u2/4-v0
l11,u11=log_pos(11);l13,u13=log_pos(13)
# Unique continuous critical point for l=3 is strictly between 11 and 13.
assert 8-3*l11-b0<0
assert 10-3*u13-b1>0
c11_lo=Q(8,3)+(11*l11+b0)/8
c13_hi=Q(8,3)+(13*u13+b1)/10
assert c11_lo-c13_hi>Q('0.0013881171')
# Monotonicity in l; l>=4 has minimum beyond q=13 even with zero type charge.
assert k1<Q(3,2)
assert 9-4*l13-(4*(Q(3,2)-k1)-Q(3,2))<0
assert Q(11,3)+l13>c13_hi
assert 2**5>3**3 and 2**4<3**3 and 2<3
print('PASS: exact logarithmic comparisons; q=13 strictly optimal for the stated bound')

# Existing radix-13 witness attains the minimal mask charge.
O=[(4,-3,-1),(5,-2,-3),(-5,2,3),(2,3,-5),(1,-5,4),(-3,5,-2),(-6,4,2),(3,-4,1),(-4,-1,5),(-2,6,-4)]
types=[(0,0,0),(1,-1,0),(1,0,-1),(0,-1,1)]
tails=[[(6,0,-6),(-1,1,0),(0,-6,6)],[(-6,0,6),(0,6,-6),(1,-1,0)],[(-6,0,6),(0,1,-1),(1,-6,5)],[(6,0,-6),(-1,6,-5),(0,-1,1)]]
Qmat=[[tuple(a+b for a,b in zip(o,t)) for o in O]+tail for t,tail in zip(types,tails)]
assert all(all(sum(row)==0 for row in q) and all(sorted(row[j] for row in q)==list(range(-6,7)) for j in range(3)) for q in Qmat)
pairs=[(0,3,0),(1,2,0),(0,2,1),(1,3,1),(0,1,2)]
masks=[sum(1<<i for i in range(3) if tails[a][i][j]!=tails[b][i][j]) for a,b,j in pairs]
assert masks==[0,0,0,0,7]
print('PASS: radix-13 witness has ambiguity masks',masks)
