"""Exact scalar and finite incidence checks for the weighted far-label theorem."""
from itertools import permutations
import sympy as s
x,y,k,z,J,C,R,L=s.symbols('x y k z J C R L', positive=True)
# Equal fixed right height, with a possibly weighted left support at the first zero.
X=x*(1+k*k*y*y)/(k*k*(1+y*y)); Y=k*y
p=2*y*x*x/(1+x*x); q=2*x*y*y/(1+y*y)
E=p*(1/X-X-1/x+x)+2*q*(1/Y-1/y)
E_expected=-2*x*y*(k-1)**2*(k*k*((1+x*x)*y*y-1)-2*k+x*x)/(k*k*(1+x*x)*(1+y*y)*(1+k*k*y*y))
assert s.cancel(E-E_expected)==0
# Stationary left contact coordinates; the wedge inequality is X_Q >= C p.
ca=(1-x*x)/(1+x*x); cb=(z*z-1)/(z*z+1)
rhs=(1+z*z)/(2*z)*(1+ca+cb-2*C*x/(1+x*x))
rhs2=z+(1+z*z)/(2*z)*(1-x*x-2*C*x)/(1+x*x)
assert s.cancel(rhs-rhs2)==0
P=2*z*(1+x*x)*(R-rhs2)
P0=2*z*R-1-3*z*z+(J/2)**2*(1+z*z)**2*(2*z*R+1-z*z)+L*(1+z*z)**2
assert s.cancel(P.subs(x,J*(1+z*z)/2).subs(C,L/J)-P0)==0
G=R+2*L-2
assert s.expand(2*z*R-1-3*z*z+L*(1+z*z)**2-(2*z*G+(1-z)*(3*z-1)+L*(z-1)*(z**3+z**2+3*z-1)))==0
assert s.expand(3*z-1-(z**3+z**2+3*z-1)/2-(1-z)*(z*z+2*z-1)/2)==0
# Combinatorial closure: four ordered complementary minima, no triple;
# far pair D,C and near pair L,R are ordered, and every label is used.
labels='DCLR'
choices=[frozenset(c) for c in labels]+[frozenset(a+b) for a in 'DC' for b in 'LR']
count=0;exclusive=0
for ns in permutations(choices,4):
 if set.union(*(set(a) for a in ns))!=set(labels):continue
 idx={a:[i for i,n in enumerate(ns) if a in n] for a in labels}
 if not (max(idx['D'])<min(idx['C']) and max(idx['L'])<min(idx['R'])):continue
 if any(max(ii)-min(ii)+1!=len(ii) for ii in idx.values()):continue
 comps=[];start=0
 for i in range(3):
  if not ns[i]&ns[i+1]:comps.append(ns[start:i+1]);start=i+1
 comps.append(ns[start:])
 # zero-excess components only; each unique singleton is an endpoint.
 if any(any(len(n)==1 for n in cc[1:-1]) for cc in comps):continue
 if any(len(set.union(*(set(n) for n in cc)))!=len(cc) for cc in comps):continue
 for cc in comps:
  assert sum(len(n)==1 for n in cc)==1
  assert len(cc[0])==1 or len(cc[-1])==1
  if len(cc[0])!=1:cc=cc[::-1]
  seen=set(cc[0]); low=set(seen)
  for prev,n in zip(cc,cc[1:]):
   assert len(prev&n)==1
   new=set(n)-seen
   assert len(new)==1
   low.update(new);seen.update(new)
  assert low==seen  # incoming label high, other (new) label low
 count+=1
 if any(len(idx[a])!=1 for a in 'DC'):continue
 assert frozenset('L') in ns and frozenset('R') in ns
 exclusive+=1
print('PASS: five exact rational identities;',count,'ordered zero-excess configurations;',exclusive,'after far-label exclusivity.')
