#!/usr/bin/env python3
"""Generate independent concrete proof for lower-polynomial positivity via integer Horner jets."""
from fractions import Fraction as Q
from math import lcm
from rigorous_ml69 import S, N, ALO, AHI, lowerpoly, coeffs, ceildiv
import sys

def lowerjet(p,m,r,s):
    v=w=u=b=0;scale=1
    for a in reversed(p):
        v,w,u,b,scale=a*s*scale+m*v,r*v+m*w,r*w+m*u,abs(r*u)+(abs(m)+abs(r))*b,s*scale
    return v-abs(w)+min(0,u)-b

def cover(p,B):
    def go(a,b,d):
        mid=(a+b)/2;rad=(b-a)/2
        s=lcm(mid.denominator,rad.denominator);m=int(mid*s);r=int(rad*s)
        if lowerjet(p,m,r,s)>0:return ('leaf',m,r,s)
        assert d<60
        return ('node',mid,go(a,mid,d+1),go(mid,b,d+1))
    return go(Q(0),Q(B),0)

def count(t):return 1 if t[0]=='leaf' else count(t[2])+count(t[3])

def depth(t):return 0 if t[0]=='leaf' else 1+max(depth(t[2]),depth(t[3]))

cases=[('critical_old',Q('1.59911520630'),32,Q(7,10**12)),('critical_lo',ALO,32,Q(1,10**20)),('at_16',Q(8,5),11,Q(1,1000))]
for name,a,B,t in cases:
 original=[v.l for v in lowerpoly(a,a)];target=ceildiv(t.numerator*S,t.denominator);p=original.copy();p[0]-=target
 tree=cover(p,B)
 print(name,count(tree),depth(tree),file=sys.stderr)
 if '--stats' in sys.argv:continue
 # explicit syntax: one local decidable leaf check at a time; branch uses total order.
 if name==cases[0][0]:print('import MLJet69\nnamespace MLJet69\nopen MLPoly69 CDH69\nset_option maxHeartbeats 0\nset_option maxRecDepth 100000')
 print(f'def {name} : List Int := ['+',\n  '.join(map(str,original))+']')
 print(f'def {name}_target : Int := {target}')
 print(f'def {name}Shift : List Int := addConst (-{name}_target) {name}')
 # use exact endpoint comparisons in each leaf/branch with normalized rational fractions
 def fmt(q):return f'({q.numerator}/{q.denominator} : Rat)'
 def emit(node,lo,hi):
  idx=emit.counter;emit.counter+=1
  nm=f'{name}_cell{idx}'
  if node[0]=='leaf':
   _,m,r,s=node
   print(f'theorem {nm} (x : Rat) (hx : {fmt(lo)} ≤ x) (hb : x ≤ {fmt(hi)}) : 0 < eval {name}Shift x := by')
   print(f'  have h := positive_leaf {name}Shift ({m}) ({r}) ({s}) (by decide +kernel) (by decide +kernel) (by decide +kernel) x')
   print(f'  exact h (Rat.le_trans (by decide +kernel) hx) (Rat.le_trans hb (by decide +kernel))')
  else:
   _,mid,lft,rgt=node
   left=emit(lft,lo,mid);right=emit(rgt,mid,hi)
   print(f'theorem {nm} (x : Rat) (hx : {fmt(lo)} ≤ x) (hb : x ≤ {fmt(hi)}) : 0 < eval {name}Shift x := by')
   print(f'  by_cases hm : x ≤ {fmt(mid)}\n  · exact {left} x hx hm\n  · exact {right} x (by grind) hb')
  return nm
 emit.counter=0
 root=emit(tree,Q(0),Q(B))
 print(f'theorem {name}_positive (x : Rat) (hx : 0 ≤ x) (hb : x ≤ {B}) : ({name}_target : Rat) < eval {name} x := by')
 print(f'  have h := {root} x (Rat.le_trans (by decide +kernel) hx) (Rat.le_trans hb (by decide +kernel))')
 print(f'  unfold {name}Shift at h\n  rw [eval_addConst,Rat.intCast_neg] at h\n  grind')
 print(f'#print axioms {name}_positive')
if '--stats' not in sys.argv:
 for name,a,x,t in [('critical_hi',AHI,Q('14.00869902555538'),Q(1,10**20)),('negative_16',Q(8,5),Q(14),Q(1,10000)),('negative_18',Q(9,5),Q(49,5),Q(1,100))]:
  cs=coeffs(a);vals=[cs[k][0].h if k%2==0 else -cs[k][0].l for k in range(N+2)]
  print('def '+name+' : List Int := ['+',\n  '.join(map(str,vals))+']')
  T=ceildiv(t.numerator*S,t.denominator)
  print(f'theorem {name}_checked : eval {name} ({x.numerator}/{x.denominator} : Rat) < (-{T} : Rat) := by decide +kernel')
  print(f'#print axioms {name}_checked')
 print('end MLJet69')
