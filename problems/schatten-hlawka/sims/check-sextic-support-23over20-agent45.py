#!/usr/bin/env python3
"""Exact trace-SOS at t=23/20; all identity and PSD checks rational."""
from fractions import Fraction as F
from itertools import product,permutations
from math import lcm

import sympy as sp
PIV=[4,15,19,30,31,3,33,8,28,24,14,12,37,1,42,26,13,25,23,35,43,18,29,27,16,36,41,11,0,22]

ROWS=[25,4,27,7,17,18,20,58,92,19,103,11,12,14,16,28,37,13,43,2,95,105,102,96,15,36,35,97,108,0]

def canon(w):
    return min(v[i:]+v[:i] for v in (w,w[::-1]) for i in range(len(w)))

def spd(M):
    # Fraction-free Bareiss: positive successive leading principal minors.
    a=[list(map(int,r)) for r in M]; n=len(a); prev=1
    for k in range(n):
        p=a[k][k]; assert p>0, ('nonpositive leading minor',k)
        for i in range(k+1,n):
            for j in range(i,n):
                q,r=divmod(p*a[i][j]-a[i][k]*a[j][k],prev)
                assert r==0
                a[i][j]=a[j][i]=q
        prev=p
W=list(product(range(3),repeat=3));idx={w:i for i,w in enumerate(W)};words=list(product(range(3),repeat=6));classes=sorted({canon(w) for w in words});cid={w:i for i,w in enumerate(classes)}
orbit=[];seen=set();perms=list(permutations(range(3)))
for i in range(27):
 for j in range(i,27):
  if (i,j) in seen:continue
  o=set()
  for p in perms:
   for rev in (False,True):
    a=tuple(p[k] for k in W[i]);b=tuple(p[k] for k in W[j])
    if rev:a,b=a[::-1],b[::-1]
    u,v=idx[a],idx[b];o.update(((u,v),(v,u)))
  assert not(o&seen);seen.update(o);orbit.append(o)
assert len(orbit)==44 and len(classes)==92 and len(seen)==729
mi=[[None]*27 for _ in range(27)];L0=[[0]*44 for _ in range(92)]
for k,o in enumerate(orbit):
 for i,j in o:mi[i][j]=k;L0[cid[canon(W[i][::-1]+W[j])]][k]+=1
free=sorted(set(range(44))-set(PIV));omit=[idx[(0,1,1)],idx[(1,2,2)],idx[(2,0,0)]];keep=[i for i in range(27) if i not in omit]
for ts,raw in [('23/20',[584156, 438254, 443167, 393084, 422216, 621053, 453674, 432150, 405254, 732767, 716844, 478985, 480486, 693997])]:
 t=sp.Rational(ts);params=sp.Matrix([sp.Rational(p,10000) for p in raw]);assert len(params)==14
 A=(32-(1-t)**5)/(1+t**5);V=(A*t**5+2*(1-t)**5)/(2-t)**5
 rhs=[0]*119
 for w in words:
  k=len(set(w));rhs[cid[canon(w)]]+=V+(A if k==1 else 0)-(3-k if k<3 else 0)
 vec=[(-t)**w.count(0) for w in W]
 L=sp.Matrix(L0+[[sum(vec[j] for u,j in o if u==i) for o in orbit] for i in range(27)]);rhs=sp.Matrix(rhs)
 g=[0]*44;z=L[ROWS,PIV].inv()*(rhs[ROWS,:]-L[ROWS,free]*params)
 for i,j in enumerate(PIV):g[j]=z[i]
 for i,j in enumerate(free):g[j]=params[i]
 assert L*sp.Matrix(g)==rhs
 G=sp.Matrix([[g[mi[i][j]] for j in range(27)] for i in range(27)])
 null=sp.Matrix([[(-t)**W[i].count(j) for j in range(3)] for i in range(27)])
 assert G*null==sp.zeros(27,3)
 assert null[omit,:].det()!=0
 den=lcm(*(int(sp.denom(x)) for x in g));v=[int(x*den) for x in g]
 spd([[v[mi[i][j]] for j in keep] for i in keep])
 print('PASS exact trace support',t,'A',A,'V',V,flush=True)
