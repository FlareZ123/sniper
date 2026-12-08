#!/usr/bin/env python3
"""Generate and replay independent Lean proofs of the seven-variable radical pattern.
Requires Python 3, numpy, scipy; no ISL, no mathlib. Tested Lean 4.36.0-rc2.
Usage: python3 SevenRadicalKernel16.py [--lean /path/to/lean] [--out build16]
All solver-suggested pruning is reconstructed over rationals and every
elimination implication is separately proved by the Lean kernel.
"""
import argparse, contextlib, hashlib, subprocess, os
from pathlib import Path
from itertools import combinations
from math import gcd
from functools import reduce
G=['235','145','136','246','456','127','347','157','267'];R=['3','12','14','15','16','17','24','25','26','27','47','56','57','67'];U=set('1234567');P=[U-set(r) for r in R];N=[set(t) for k in range(1,8) for t in combinations(sorted(U),k) if not any(set(t)<=p for p in P) and all(any(set(t)-{i}<=p for p in P) for i in t)]
# row >= 0, variables s,b1..7, counts x0..x8
D=17
def norm(row):
 g=reduce(gcd,row,0)
 return tuple(x//g for x in row) if g else tuple(row)
def initial(T,dominance=True):
 ed=[set(g)&T for g in G]
 if dominance: active=[i for i,e in enumerate(ed) if not any(e<f for f in ed) and not any(e==f for f in ed[:i])]
 else: active=list(range(9))
 rows=[]
 for i in active:
  row=[0]*D;row[8+i]=1;rows.append(tuple(row))
 for sign in [1,-1]:
  row=[0]*D;row[0]=sign
  for i in active:row[i+8]=-sign
  rows.append(tuple(row))
 for i in T:
  row=[0]*D;row[int(i)]=-1
  for j in active:
   if i in G[j]:row[8+j]=1
  rows.append(tuple(row))
 return set(rows),[i+8 for i in active]
def elim(rows,x):
 lo=[r for r in rows if r[x]>0];hi=[r for r in rows if r[x]<0];zero=[r for r in rows if not r[x]]
 if not (all(r[x]==1 for r in lo) or all(r[x]==-1 for r in hi)):return None
 comb={norm(tuple(-b[x]*p+a[x]*q for p,q in zip(a,b))) for a in lo for b in hi}
 return (set(zero)|comb)-{(0,)*D}
def step(rows,vs):
 out=[]
 for x in vs:
  rr=elim(rows,x)
  if rr is not None:out.append((len(rr),x,rr))
 return min(out,key=lambda a:a[:2]) if out else None
from scipy.optimize import linprog
from fractions import Fraction
import numpy as np
import os
box=[]
r=[0]*D;r[0]=1;box.append(tuple(r))
for j in range(1,8):
 r=[0]*D;r[j]=1;box.append(tuple(r));r=[0]*D;r[0]=1;r[j]=-1;box.append(tuple(r))

def cert(r,src):
 if not src:return None
 M=np.array(src,dtype=float).T
 sol=linprog(np.zeros(len(src)),A_eq=M,b_eq=np.array(r),bounds=(0,None),method='highs')
 if not sol.success:return None
 weights=[Fraction(float(x)).limit_denominator(100000) for x in sol.x]
 if any(x<0 for x in weights):return None
 if any(sum(w*v for w,v in zip(weights,col))!=a for col,a in zip(zip(*src),r)):return None
 return [(src[i],w) for i,w in enumerate(weights) if w]

def prune(rows):
 keep=[];drop={}
 for r in sorted(rows,key=lambda x:(sum(map(abs,x)),x)):
  c=cert(r,box+keep)
  if c is None:keep.append(r)
  else:drop[r]=c
 # reverse pass remove redundant kept, then reconstruct direct final certificates
 for i in range(len(keep)-1,-1,-1):
  r=keep[i];c=cert(r,box+keep[:i]+keep[i+1:]);
  if c is not None:keep.pop(i);drop[r]=c
 for r in list(drop):
  c=cert(r,box+keep)
  if c is None: raise RuntimeError('missing final cert')
  drop[r]=c
 return set(keep),drop

def compute_run(T):
 rows,vs=initial(T,False);counts=[len(rows)];order=[];stages=[]
 while vs:
  t=step(rows,vs)
  if t is None:break
  _,x,allrows=t;rr,drop=prune(allrows);stages.append((x,rows,rr,drop));rows=rr;vs.remove(x);counts.append(len(rows));order.append(x-8)
 return stages,rows,vs,order,counts

from copy import deepcopy
from functools import lru_cache
@lru_cache(None)
def cached_run(T): return compute_run(T)
def run(T): return deepcopy(cached_run(frozenset(T)))
names=['s']+['b'+str(i) for i in range(1,8)]+['x'+str(i) for i in range(9)]
params=' '.join(names[:8])
header='''import Lean
open Lean Elab Tactic Meta
set_option linter.unusedVariables false
set_option linter.unusedSimpArgs false
set_option maxHeartbeats 0
set_option maxRecDepth 10000
namespace SevenRadical16
elab "omega_using" "[" hs:ident,* "]" : tactic => do
  let ids ← hs.getElems.mapM getFVarId
  let g ← getMainGoal
  let g ← g.withContext do
    let lctx ← getLCtx
    let mut g := g
    for d in lctx do
      if !d.isImplementationDetail && !ids.contains d.fvarId && (← isProp d.type) then
        g ← g.tryClear d.fvarId
    return g
  replaceMainGoal [g]
  evalTactic (← `(tactic| omega))
'''
def expr(r,skip=None):
 return '('+' + '.join((names[i] if a==1 else f'({a} : Int) * {names[i]}') for i,a in enumerate(r) if a and i!=skip)+')' if any(a and i!=skip for i,a in enumerate(r)) else '(0 : Int)'
def prop(r):return '0 ≤ '+expr(r)
def conj(ps):return ' ∧ '.join('('+p+')' for p in ps) or 'True'
def tup(ps):return '⟨'+', '.join(ps)+'⟩' if len(ps)>1 else ps[0] if ps else 'True.intro'
def om(hs):return '(by omega_using ['+','.join(dict.fromkeys(hs))+'])'
def absv(x):return names[x]
def lb(r,x):return '(-'+expr(r,x)+' / 1)' if r[x]==1 else '(-('+expr(r,x)+' / '+str(r[x])+'))'
def ub(r,x):return expr(r,x) if r[x]==-1 else '('+expr(r,x)+' / '+str(-r[x])+')'
def cross(a,b,x):return norm(tuple(-b[x]*p+a[x]*q for p,q in zip(a,b)))
def maxexpr(ls):return ls[0] if len(ls)==1 else '(max '+ls[0]+' '+maxexpr(ls[1:])+')'
def maxlower(ls,i):
 if len(ls)==1:return '(Int.le_refl _)'
 if i==0:return '(Int.le_max_left _ _)'
 return '(Int.le_trans '+maxlower(ls[1:],i-1)+' (Int.le_max_right _ _))'
def maxupper(ps):return ps[0] if len(ps)==1 else '(Int.max_le.mpr ⟨'+ps[0]+', '+maxupper(ps[1:])+'⟩)'
def paramsv(vs):return ' '.join(names[i] for i in list(range(8))+sorted(vs))
def boxname(r):return 'z'+str(box.index(r))
def rcases(n,h,hs):return f'    rcases {h} with '+tup(hs) if len(hs)>1 else f'    rename_i {hs[0]}' if n==1 else ''
boxprops=['1 ≤ s']+[p for i in range(1,8) for p in [f'0 ≤ b{i}',f'b{i} ≤ s']]

def generate(labels,base=False):
 print(header) if base else print('import SevenRadical16Base\nnamespace SevenRadical16\nset_option maxHeartbeats 0\nset_option maxRecDepth 10000\nset_option linter.unusedVariables false\nset_option linter.unusedSimpArgs false')
 if base:
  print('def Box ('+params+' : Int) : Prop := '+conj(boxprops))
  
  # A formal local predicate with all nine counts and the literal seven masks.
  print('def Feasible (T : Nat) ('+params+' : Int) : Prop :=')
  print('  ∃ '+' '.join(names[8:])+' : Int,')
  base_rows=[]
  for i in range(8,17):
   r=[0]*D;r[i]=1;base_rows.append(tuple(r))
  base_props=[prop(r) for r in base_rows]+[' + '.join(names[8:])+' = s']
  for i in range(1,8):
   base_props.append(f'(if T.testBit {i-1} then b{i} ≤ '+' + '.join(names[8+j] for j,g in enumerate(G) if str(i) in g)+' else True)')
  print('    '+conj(base_props))
  
 finals={};final_preds={};results=[]
 for tag,sets in [('P',P),('N',N)]:
  for T in sets:
   label=''.join(sorted(T));mask=sum(1<<(int(i)-1) for i in T)
   if label not in labels:continue
   stages,rows,vs,order,counts=run(T)
   # Final hard elimination: keep rational constraints and exact rounded comparisons.
   if vs:
    assert len(vs)==1
    x=vs[0]
    lo=sorted(r for r in rows if r[x]>0);hi=sorted(r for r in rows if r[x]<0)
    zero={r for r in rows if not r[x]}
    linear=zero|{cross(a,b,x) for a in lo for b in hi if a[x]==1 or b[x]==-1}
    linear.discard((0,)*D)
    rr,drop=prune(linear)
    hard=sorted({(a,b) for a in lo for b in hi if a[x]>1 and b[x]<-1})
    stages.append((x,rows,rr,drop));rows=rr;order.append(x-8)
   else:hard=[]
   finals[label]=sorted(rows);final_preds[label]=[lb(a,x)+' ≤ '+ub(b,x) for a,b in hard]
   # Every stage theorem uses concrete row expressions, with a checked explicit interval witness.
   remaining=list(range(8,17))
   for k,(x,old,new,drop) in enumerate(stages):
    last=k==len(stages)-1;hardpairs=hard if last else []
    old=sorted(old);new=sorted(new);lo=[r for r in old if r[x]>0];hi=[r for r in old if r[x]<0]
    assert lo and hi
    rem=[v for v in remaining if v!=x]
    vnames=paramsv(rem);name=f'e{label}_{k}'
    oldp=[prop(r) for r in old];newp=[prop(r) for r in new]+[lb(a,x)+' ≤ '+ub(b,x) for a,b in hardpairs]
    oldh={r:'h'+str(i) for i,r in enumerate(old)};newh={r:'p'+str(i) for i,r in enumerate(new)};hardh={r:'p'+str(i+len(new)) for i,r in enumerate(hardpairs)}
    boxhs=['z'+str(i) for i in range(len(box))]
    def proofrow(r):
     if r in newh:return newh[r]
     if r==(0,)*D:return om([])
     if r in box:return om([boxname(r)])
     c=drop[r];return om([newh[q] if q in newh else boxname(q) for q,w in c])
    print(f'\ntheorem {name} ({vnames} : Int) (box : Box {params}) :')
    print(f'  (∃ {names[x]} : Int, {conj(oldp)}) ↔\n  {conj(newp)} := by')
    print('  rcases box with '+tup(boxhs));print('  constructor')
    print('  · rintro '+tup([names[x]]+list(oldh.values())))
    out=[]
    for r in new:
     if r in oldh and not r[x]:out.append(oldh[r]);continue
     cand=next(( (a,b) for a in lo for b in hi if cross(a,b,x)==r and (a[x]==1 or b[x]==-1)),None)
     assert cand is not None, (label,k,r)
     out.append(om([oldh[cand[0]],oldh[cand[1]]]))
    out += [om([oldh[a],oldh[b]]) for a,b in hardpairs]
    print('    exact '+tup(out))
    print('  · rintro '+tup(list(newh.values())+list(hardh.values())))
    ls=[lb(r,x) for r in lo];us=[ub(r,x) for r in hi]
    # For cross inequality directly use exact source certificate; division is constant.
    def pairproof(a,b):
     if (a,b) in hardh:return hardh[a,b]
     r=cross(a,b,x)
     if r in newh:return om([newh[r]])
     if r==(0,)*D:return om([])
     if r in box:return om([boxname(r)])
     return om([newh[q] if q in newh else boxname(q) for q,w in drop[r]])
    bprops=[l+' ≤ y' for l in ls]+['y ≤ '+u for u in us]
    print('    have hex : ∃ y : Int, '+conj(bprops)+' := by')
    print('      refine ⟨'+maxexpr(ls)+', ?_⟩')
    print('      exact '+tup([maxlower(ls,i) for i in range(len(ls))]+[maxupper([pairproof(a,b) for a in lo]) for b in hi]))
    lnames=['l'+str(i) for i in range(len(lo))];unames=['u'+str(i) for i in range(len(hi))]
    print('    rcases hex with '+tup([names[x]]+lnames+unames))
    oldproofs=[]
    for r in old:
     if r[x]>0:oldproofs.append(om([lnames[lo.index(r)]]))
     elif r[x]<0:oldproofs.append(om([unames[hi.index(r)]]))
     else:oldproofs.append(proofrow(r))
    print('    exact '+tup([names[x],tup(oldproofs)]))
    remaining=rem
   # Directly tie original literal count definition to stage-0 rows in the selected order.
   initialrows=sorted(stages[0][1]);initialp=[prop(r) for r in initialrows]
   finalp=[prop(r) for r in finals[label]]+final_preds[label]
   # inner variable eliminated first, outer last.
   exnames=['x'+str(i) for i in reversed(order)]
   print(f'\ntheorem literal{label} ({params} : Int) : Feasible {mask} {params} ↔ (∃ '+ ' '.join(exnames)+', '+conj(initialp)+') := by')
   print('  simp only [Feasible, '+', '.join(f'(show ({mask}:Nat).testBit {i-1} = {str(str(i) in T).lower()} by decide)' for i in range(1,8))+', Bool.true_eq, Bool.false_eq_true, ite_true, ite_false, and_true, true_and]')
   # simp unfolds true implications and false ones, but may also simplify arithmetic etc. Handle using omega.
   print('  constructor')
   # Need determine post-simp structure; use `rcases` with existential names and repeated conjunctions; use `omega` for each arithmetic goal.
   print('  · intro h\n    rcases h with ⟨'+', '.join(names[8:])+', h⟩\n    refine ⟨'+', '.join(exnames)+', ?_⟩\n    omega')
   print('  · intro h\n    rcases h with ⟨'+', '.join(exnames)+', h⟩\n    refine ⟨'+', '.join(names[8:])+', ?_⟩\n    omega')
   print(f'\ntheorem proj{label} ({params} : Int) (box : Box {params}) : Feasible {mask} {params} ↔ {conj(finalp)} := by')
   print('  rw [literal'+label+']')
   # rewriting innermost binder by theorem, supplying box and leaving remaining count params implicit via rw pattern
   for k,(x,old,new,drop) in enumerate(stages):
    print(f'  simp only [e{label}_{k} '+params+' '+ ' '.join('_' for _ in range(8-k)) + ' box]')
   print('  done')
   print(f'#print axioms proj{label}')
   results.append(label)
 print('end SevenRadical16')

def final(T):
 stages,rows,vs,order,counts=run(T);hard=[]
 if vs:
  x=vs[0];lo=sorted(r for r in rows if r[x]>0);hi=sorted(r for r in rows if r[x]<0)
  lin={r for r in rows if not r[x]}|{norm(tuple(-b[x]*p+a[x]*q for p,q in zip(a,b))) for a in lo for b in hi if a[x]==1 or b[x]==-1};lin.discard((0,)*D)
  rows,drop=prune(lin);hard=sorted((tuple(v if i!=x else 0 for i,v in enumerate(a)),a[x],tuple(v if i!=x else 0 for i,v in enumerate(b)),-b[x]) for a in lo for b in hi if a[x]>1 and b[x]<-1)
 return sorted(rows),hard

def generate_final():
 F={''.join(sorted(T)):final(T) for T in P+N}
 pc,drop=prune(set.union(*(set(F[''.join(sorted(T))][0]) for T in P)));pc=sorted(pc)
 # sorted positive/negative labels and masks
 Pnames=[''.join(sorted(T)) for T in P];Pnames.sort(key=lambda t:sum(2**(int(i)-1) for i in t));Nnames=['12357','12367','123456','134567','234567']
 mask=lambda t:sum(2**(int(i)-1) for i in t)
 strict=[next(r for r in F[label][0] if cert(r,box+pc) is None) for label in Nnames[:2]]
 six=[F[label][1] for label in Nnames[2:]]
 boxhs=['z'+str(i) for i in range(len(box))];phs=['p'+str(i) for i in range(len(pc))]
 Pmap={r:f'p{j}' for j,r in enumerate(pc)}
 def rowproof(r,known=pc):
  if r in known:return 'p'+str(known.index(r))
  if r in box:return om([boxname(r)])
  c=cert(r,box+known);assert c is not None, r
  return om(['p'+str(known.index(q)) if q in known else boxname(q) for q,w in c])
 def flo(h):
  a,c,b,d=h;assert c==d==2
  return '(-('+expr(a)+' / 2)) ≤ ('+expr(b)+' / 2)'
 def fprop(h):
  a,c,b,d=h;return expr(b)+' < (-'+expr(a)+') + (-'+expr(a)+') % 2'
 def fgroup(h):return ' ∨ '.join('('+fprop(a)+')' for a in h)
 def strictprop(r):return expr(r)+' < 0'
 print('import SevenRadical16Base')
 for j in range(5):print('import SevenRadical16P'+str(j))
 print('namespace SevenRadical16\nset_option linter.unusedVariables false\nset_option maxHeartbeats 0\nset_option maxRecDepth 10000')
 print('def PosAll ('+params+' : Int) : Prop := '+conj([f'Feasible {mask(t)} {params}' for t in Pnames]))
 print('def PosCommon ('+params+' : Int) : Prop := '+conj([prop(r) for r in pc]))
 print('def Pattern19 ('+params+' : Int) : Prop := '+conj([f'PosAll {params}']+[f'¬ Feasible {mask(t)} {params}' for t in Nnames]))
 print('def Reduced ('+params+' : Int) : Prop := '+conj([f'PosCommon {params}']+[strictprop(r) for r in strict]+[fgroup(h) for h in six]))
 Wlean=['2*b3 = s','s % 4 = 2','b4 = 3*b3-b1-b2','b5 = s-b2','b6 = s-b1','b7 = b1+b2-b3','8*b1+4*b2 ≥ 7*s+2','4*b1+8*b2 ≥ 7*s+2','4*b1+4*b2 ≤ 5*s']
 print('def Witness ('+params+' : Int) : Prop := '+conj(Wlean))
 print(f'\ntheorem posEquiv ({params} : Int) (box : Box {params}) : PosAll {params} ↔ PosCommon {params} := by')
 print('  simp only [PosAll, PosCommon, '+', '.join('proj'+t+' '+params+' box' for t in Pnames)+']')
 print('  rcases box with '+tup(boxhs));print('  constructor')
 ps=[[f'a{i}_{j}' for j in range(len(F[t][0]))] for i,t in enumerate(Pnames)]
 print('  · rintro '+tup([tup(h) for h in ps]));mapall={}
 for t,hs in zip(Pnames,ps):
  for r,h in zip(F[t][0],hs):mapall.setdefault(r,h)
 print('    exact '+tup([mapall[r] for r in pc]))
 print('  · rintro '+tup(phs));print('    exact '+tup([tup([rowproof(r) for r in F[t][0]]) for t in Pnames]))
 print('\ntheorem round_fail (a b : Int) : (¬ (-(a / 2) ≤ b / 2)) ↔ b < -a + (-a) % 2 := by omega')
 for i,t in enumerate(Nnames):
  rows,hard=F[t];hardp=[flo(h) for h in hard]
  rhs=strictprop(strict[i]) if i<2 else fgroup(hard)
  print(f'\ntheorem neg{t} ({params} : Int) (box : Box {params}) (pos : PosCommon {params}) : (¬ Feasible {mask(t)} {params}) ↔ ({rhs}) := by')
  print(f'  rw [proj{t} {params} box]');print('  rcases box with '+tup(boxhs));print('  rcases pos with '+tup(phs));print('  constructor')
  if i<2:
   r=strict[i];j=rows.index(r)
   print('  · intro hn');print(f'    by_cases h : {prop(r)}');print('    · exact False.elim (hn '+tup([('h' if q==r else rowproof(q)) for q in rows])+')');print('    · exact '+om(['h']))
   print('  · intro h hn');print('    rcases hn with '+tup(['q'+str(j) for j in range(len(rows))]));print('    exact '+om(['h','q'+str(j)]))
  else:
   print('  · intro hn')
   for j,h in enumerate(hard):
    indent='    '+'  '*j
    print(indent+f'by_cases h{j} : {flo(h)}')
    print(indent+'·')
   # last positive branch
   print('          exact False.elim (hn '+tup([rowproof(r) for r in rows]+['h0','h1','h2'])+')')
   for j in reversed(range(3)):
    h=hard[j];a,c,b,d=h;indent='    '+'  '*j
    proof=f'(round_fail {expr(a)} {expr(b)}).mp h{j}'
    term=('Or.inl ('+proof+')') if j==0 else ('Or.inr (Or.inl ('+proof+'))') if j==1 else ('Or.inr (Or.inr ('+proof+'))')
    print(indent+'· exact '+term)
   print('  · intro h hn');print('    rcases hn with '+tup(['q'+str(j) for j in range(len(rows))]+['h0','h1','h2']));print('    rcases h with f | f | f')
   for j,h in enumerate(hard):
    a,c,b,d=h;print(f'    · exact ((round_fail {expr(a)} {expr(b)}).mpr f) h{j}')
 print(f'\ntheorem patternReduced ({params} : Int) (box : Box {params}) : Pattern19 {params} ↔ Reduced {params} := by')
 print('  unfold Pattern19 Reduced\n  constructor\n  · rintro ⟨pos, n0,n1,n2,n3,n4⟩\n    have p := (posEquiv '+params+' box).mp pos')
 print('    exact '+tup(['p']+[f'(neg{t} {params} box p).mp n{i}' for i,t in enumerate(Nnames)]))
 print('  · rintro ⟨p, f0,f1,n0,n1,n2⟩')
 print('    exact '+tup([f'(posEquiv {params} box).mpr p']+[f'(neg{t} {params} box p).mpr {x}' for t,x in zip(Nnames,['f0','f1','n0','n1','n2'])]))
 print(f'\ntheorem reducedWitness ({params} : Int) (box : Box {params}) : Reduced {params} ↔ Witness {params} := by')
 print('  unfold Reduced Witness\n  rcases box with '+tup(boxhs)+'\n  constructor\n  · rintro ⟨pos, f0, f1, n0, n1, n2⟩\n    rcases pos with '+tup(phs))
 selected=[1,2,2];excluded=[[[0,10,14],[0,10,38]],[[0,10,22],[0,10,35]],[[0,10,29],[0,10,37]]]
 for i,j in enumerate(selected):
  print(f'    have g{i} : {fprop(six[i][j])} := by')
  print(f'      rcases n{i} with h | h | h')
  k=0
  for j2 in range(3):
   if j2==j:print('      · exact h')
   else:
    print('      · exact False.elim '+om(['p'+str(a) for a in excluded[i][k]]+['f'+str(int(i!=2)),'h']));k+=1
 for j,core in [(0,['p0','p1','g0']),(1,['p0','p1','g0']),(4,['p4','p10','g1']),(7,['p7','p10','g2']),(10,['p4','p10','g1'])]:
  print(f'    have tight{j} : {expr(pc[j])} = 0 := '+om(core))
 print('    have odd : (b1+b3+b6-s) % 2 = 1 := '+om(['p0','p1','g0']))
 print('    have h2 : 2*b3 = s := '+om(['tight'+str(j) for j in [0,1,4,7,10]]))
 print('    have h4 : b4 = 3*b3-b1-b2 := '+om(['tight0','h2']))
 print('    have h5 : b5 = s-b2 := '+om(['tight'+str(j) for j in [0,1,4,7,10]]))
 print('    have h6 : b6 = s-b1 := '+om(['tight'+str(j) for j in [0,1,4,7,10]]))
 print('    have h7 : b7 = b1+b2-b3 := '+om(['tight'+str(j) for j in [0,1,4,7,10]]))
 print('    exact '+tup(['h2',om(['h2','h6','odd']),'h4','h5','h6','h7',om(['f0','h2','h5','h7']),om(['f1','h2','h6','h7']),om(['p16','h2','h7'])]))
 print('  · rintro '+tup(['w'+str(i) for i in range(9)]))
 whs=['w'+str(i) for i in range(9)];print('    exact '+tup([tup([om(whs+boxhs) for r in pc])]+[om(whs) for r in strict]+['(Or.inr (Or.inl '+om(whs)+'))','(Or.inr (Or.inr '+om(whs)+'))','(Or.inr (Or.inr '+om(whs)+'))']))
 print(f'\ntheorem patternWitness ({params} : Int) (box : Box {params}) : Pattern19 {params} ↔ Witness {params} :=\n  (patternReduced {params} box).trans (reducedWitness {params} box)')
 print('#print axioms patternWitness')
 print('end SevenRadical16')

def generate_complete():
 from pathlib import Path
 R=['3','12','14','15','16','17','24','25','26','27','47','56','57','67'];mask=lambda t:sum(1<<(int(i)-1) for i in t)
 P=sorted(127^mask(r) for r in R);N=[87,103,63,125,126]
 p='s b1 b2 b3 b4 b5 b6 b7';xs='x0 x1 x2 x3 x4 x5 x6 x7 x8';tup=lambda l:'⟨'+', '.join(l)+'⟩'
 print('''import SevenRadical16Final
 namespace SevenRadical16
 set_option maxHeartbeats 0
 set_option maxRecDepth 10000
 set_option linter.unusedVariables false
 ''')
 print('def Sub (T U : Nat) : Prop := ∀ i : Fin 7, T.testBit i.val = true → U.testBit i.val = true')
 print('instance (T U : Nat) : Decidable (Sub T U) := by unfold Sub; infer_instance')
 print('def Wanted (T : Nat) : Bool := ('+str(list(map(mask,R)))+' : List Nat).any (fun r => (r &&& T) == 0)')
 print('def RadicalPattern ('+p+' : Int) : Prop := ∀ T : Fin 128, Feasible T.val '+p+' ↔ Wanted T.val = true')
 print('theorem feasibleMono (T U : Nat) ('+p+' : Int) (sub : Sub T U) (h : Feasible U '+p+') : Feasible T '+p+' := by')
 print('  unfold Feasible at h ⊢\n  rcases h with '+tup(xs.split()+['c'+str(i) for i in range(10)]+['q'+str(i) for i in range(7)]))
 print('  refine '+tup(xs.split()+['c'+str(i) for i in range(10)]+['?_' for i in range(7)]))
 for i in range(7):
  print(f'  · by_cases ht : T.testBit {i} = true\n    · have hu := sub ⟨{i}, by decide⟩ ht\n      simpa [ht, hu] using q{i}\n    · simp [ht]')
 print('theorem maskCover : ∀ T : Fin 128,\n  (Wanted T.val = true → ('+' ∨ '.join('Sub T.val '+str(x) for x in P)+')) ∧\n  (Wanted T.val = false → ('+' ∨ '.join('Sub '+str(x)+' T.val' for x in N)+')) := by\n  decide')
 print(f'theorem allPattern19 ({p} : Int) : RadicalPattern {p} ↔ Pattern19 {p} := by')
 print('  unfold RadicalPattern Pattern19 PosAll\n  constructor\n  · intro h')
 pp=[f'(h ⟨{x}, by decide⟩).mpr (by decide)' for x in P]
 np=[f'(by intro hn; have q := (h ⟨{x}, by decide⟩).mp hn; exact (by decide : ¬ Wanted {x} = true) q)' for x in N]
 print('    exact '+tup([tup(pp)]+np))
 print('  · rintro ⟨hp, '+', '.join('n'+str(j) for j in range(len(N)))+'⟩')
 print('    rcases hp with '+tup(['p'+str(j) for j in range(len(P))]))
 print('    intro T\n    constructor\n    · intro h\n      by_cases hw : Wanted T.val = true\n      · exact hw\n      · have hf : Wanted T.val = false := by cases hh : Wanted T.val <;> simp_all\n        have hc := (maskCover T).2 hf')
 print('        rcases hc with '+' | '.join('hsub' for _ in N))
 for i,x in enumerate(N):print(f'        · exact False.elim (n{i} (feasibleMono {x} T.val {p} hsub h))')
 print('    · intro hw\n      have hc := (maskCover T).1 hw\n      rcases hc with '+' | '.join('hsub' for _ in P))
 for i,x in enumerate(P):print(f'      · exact feasibleMono T.val {x} {p} hsub p{i}')
 print(f'''theorem allPatternWitness ({p} : Int) (box : Box {p}) : RadicalPattern {p} ↔ Witness {p} :=
   (allPattern19 {p}).trans (patternWitness {p} box)
 
 theorem demandsInterior ({p} : Int) (box : Box {p}) (w : Witness {p}) :
   '''+' ∧ '.join(f'(0 < b{i} ∧ b{i} < s)' for i in range(1,8))+''' := by
   unfold Box at box
   unfold Witness at w
   omega
 
 theorem powerExists (s : Int) :
   (∃ b1 b2 b3 b4 b5 b6 b7 : Int, Box s b1 b2 b3 b4 b5 b6 b7 ∧ RadicalPattern s b1 b2 b3 b4 b5 b6 b7) ↔
   (10 ≤ s ∧ s % 4 = 2) := by
   constructor
   · rintro ⟨b1,b2,b3,b4,b5,b6,b7,box,pat⟩
     have w := (allPatternWitness s b1 b2 b3 b4 b5 b6 b7 box).mp pat
     unfold Box at box
     unfold Witness at w
     omega
   · rintro ⟨hs,hm⟩
     let k := s / 4
     let t := 5*k+2
     let b1 := t/2
     let b2 := t-b1
     let b3 := s/2
     let b4 := 3*b3-b1-b2
     let b5 := s-b2
     let b6 := s-b1
     let b7 := b1+b2-b3
     have box : Box s b1 b2 b3 b4 b5 b6 b7 := by
       unfold Box
       dsimp [b1,b2,b3,b4,b5,b6,b7,t,k]
       omega
     have w : Witness s b1 b2 b3 b4 b5 b6 b7 := by
       unfold Witness
       dsimp [b1,b2,b3,b4,b5,b6,b7,t,k]
       omega
     exact ⟨b1,b2,b3,b4,b5,b6,b7,box,(allPatternWitness s b1 b2 b3 b4 b5 b6 b7 box).mpr w⟩
 
 theorem firstWitness : Box 10 6 6 5 3 4 4 7 ∧ RadicalPattern 10 6 6 5 3 4 4 7 := by
   have box : Box 10 6 6 5 3 4 4 7 := by unfold Box; decide
   have w : Witness 10 6 6 5 3 4 4 7 := by unfold Witness; decide
   exact ⟨box, (allPatternWitness 10 6 6 5 3 4 4 7 box).mpr w⟩
 #print axioms feasibleMono
 #print axioms maskCover
 #print axioms allPattern19
 #print axioms allPatternWitness
 #print axioms demandsInterior
 #print axioms powerExists
 #print axioms firstWitness
 end SevenRadical16
 ''')

def main():
 ap=argparse.ArgumentParser(description=__doc__)
 ap.add_argument('--lean',default='lean');ap.add_argument('--out',default='build16');ap.add_argument('--generate-only',action='store_true')
 args=ap.parse_args();out=Path(args.out).resolve();out.mkdir(parents=True,exist_ok=True)
 def emit(name,fn,*a):
  path=out/(name+'.lean')
  with path.open('w') as stream, contextlib.redirect_stdout(stream):fn(*a)
  print(name,hashlib.sha256(path.read_bytes()).hexdigest(),flush=True)
  return path
 labels=[''.join(sorted(t)) for t in P+N]
 paths=[emit('SevenRadical16Base',generate,[],True)]
 for i in range(5):paths.append(emit('SevenRadical16P'+str(i),generate,labels[i*4:(i+1)*4],False))
 paths.append(emit('SevenRadical16Final',generate_final));paths.append(emit('SevenRadical16Complete',generate_complete))
 if not args.generate_only:
  print(subprocess.check_output([args.lean,'--version'],text=True).strip(),flush=True)
  env=dict(os.environ);env['LEAN_PATH']=str(out)+(':'+env['LEAN_PATH'] if env.get('LEAN_PATH') else '')
  for path in paths:
   subprocess.run([args.lean,'-o',str(path.with_suffix('.olean')),str(path)],cwd=out,env=env,check=True)
if __name__=='__main__':main()
