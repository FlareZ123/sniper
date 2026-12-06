# Generate exact literal certificate inputs from the independent Python checker.
import contextlib, io
with contextlib.redirect_stdout(io.StringIO()):
 from ratio_certificate46 import *
import json
from pathlib import Path

def lit(x):
 if isinstance(x,list):return '['+','.join(lit(y) for y in x)+']'
 if isinstance(x,tuple):return '('+','.join(lit(y) for y in x)+')'
 return str(x)

# Keep the elementary arithmetic definitions and the first five kernel checks.
s=Path('RatioWitness46.lean').read_text(); s=s[:s.index('\n#print axioms frobenius11')]
s=s.replace('namespace RatioWitness46','namespace RatioWitnessKernel46',1)
s=s.replace('def mul (a b : Nat) : Nat := mulAux 11 a b','def mul (a b : Nat) : Nat := mulAux 11 a b')
# Avoid direct pow for inverse products; validate literal inverses individually.
s+='''
-- Chunked exact certificate: a separate kernel reduction for every quotient row,
-- then for each of 27 value buckets. No native compiler axiom is used.
def quotientRow (x : Nat) (ysInv : List Nat) : List Nat :=
  ysInv.map (fun y => rep (mul x y))
def quotientRows (xs ysInv : List Nat) : List (List Nat) :=
  xs.map (fun x => quotientRow x ysInv)
def inverseCheck (xs ys : List Nat) : Bool :=
  xs.length == ys.length && (List.zipWith mul xs ys).all (· == 1)
def bucket (k : Nat) (xs : List Nat) : List Nat :=
  sortedUnique (xs.filter (fun x => x/6561 == k))
'''

# Data and individual row equalities.
for key,A0,B0,r in [('C',AC,BC,c),('D',AD,BD,d)]:
 X=project(A0);Y=project(B0);Yinv=[inv(y) for y in Y]
 s+=f'\ndef num{key} : List Nat := {lit(X)}\ndef den{key} : List Nat := {lit(Y)}\ndef inv{key} : List Nat := {lit(Yinv)}\n'
 s+=f'theorem num{key}_correct : project (productSpace a {key.lower()}) = num{key} := by decide +kernel\n'
 s+=f'theorem den{key}_correct : project (productSpace b {key.lower()}) = den{key} := by decide +kernel\n'
 # test each reciprocal separately (or chunks) to reduce memory
 s+=f'theorem inv{key}_correct : inverseCheck den{key} inv{key} = true := by decide +kernel\n'
 rownames=[]
 for i,x in enumerate(X):
  row=[rep(mul(x,y)) for y in Yinv];name=f'row{key}{i:02}';rownames.append(name)
  s+=f'def {name} : List Nat := {lit(row)}\n'
  s+=f'theorem {name}_correct : quotientRow {x} inv{key} = {name} := by decide +kernel\n'
 s+=f'def rows{key} : List (List Nat) := [{",".join(rownames)}]\n'
 s+=f'theorem rows{key}_correct : quotientRows num{key} inv{key} = rows{key} := by\n'
 s+='  simp only [quotientRows, num'+key+', rows'+key+', List.map_cons, List.map_nil, '+', '.join(z+'_correct' for z in rownames)+']\n'

for i in range(27):
 Tsub=sorted(t for t in T if t//6561==i)
 s+=f'theorem bucket{i:02} : intersect (bucket {i} rowsC.flatten) (bucket {i} rowsD.flatten) = {lit(Tsub)} := by decide +kernel\n'

s+='''
-- Echelon projection for the sixteen rank-three configurations.
def digit (x p : Nat) : Nat := x / 3^p % 3
def reduce (E : List (Nat × Nat)) (x : Nat) : Nat :=
  E.foldl (fun u (p,w) => add u (smul ((3-digit u p)%3) w)) x
def quotientKey (E : List (Nat × Nat)) (x : Nat) : Nat := rep (reduce E x)
def validEchelon (E : List (Nat × Nat)) : Bool :=
  E.length == 3 && E.all (fun (p,w) => p<11 && w < 3^(p+1) && digit w p == 1) &&
  (List.zipWith (fun x y => decide (x.1 > y.1)) E E.tail).all id
def extKeys (W : List Nat) (E : List (Nat × Nat)) (s : List Nat) : List Nat :=
  sortedUnique ((project W).flatMap (fun w => s.map (fun x => quotientKey E (mul w x))))
def extCheck (W : List Nat) (E : List (Nat × Nat)) (sC sD : List Nat) : Bool :=
  let C := extKeys W E sC
  let D := extKeys W E sD
  W.length == 27 && validEchelon E && span (E.map Prod.snd) == W &&
  !(project W).any (fun w => reduce E (mul w c) == 0) &&
  !(project W).any (fun w => reduce E (mul w d) == 0) &&
  !(C.contains 0) && !(D.contains 0) && (intersect C D).isEmpty
'''
# slopes computed by same canonical complement rule, small check direct pow.
for key,r in [('C',c),('D',d)]:
 v=project(span([1,r]));slopes=[mul(r if x==1 else 1,inv(x)) for x in v]
 s+=f'def slopes{key} : List Nat := {lit(slopes)}\n'
 s+=f'theorem slopes{key}_correct : slopes {key.lower()} = slopes{key} := by decide +kernel\n'

def echelon(xs):
 E=[]
 for x in xs:
  for p,w in E:x=add(x,neg(w) if vec(x)[p]==1 else w if vec(x)[p]==2 else 0)
  if x:
   p=max(i for i,v in enumerate(vec(x)) if v)
   if vec(x)[p]==2:x=neg(x)
   E.append((p,x));E.sort(reverse=True)
 return E
for i,t in enumerate(sorted(T)):
 W=sorted(span([1,a,t,mul(t,b)]));E=echelon([1,a,t,mul(t,b)]);assert span([w for p,w in E])==set(W)
 s+=f'def W{i:02} : List Nat := {lit(W)}\ndef E{i:02} : List (Nat × Nat) := {lit(E)}\n'
 s+=f'theorem W{i:02}_correct : sumSpace {t} = W{i:02} := by decide +kernel\n'
 s+=f'theorem exc{i:02} : extCheck W{i:02} E{i:02} slopesC slopesD = true := by decide +kernel\n'

s+='\n#print axioms frobenius11\n#print axioms noBaseRoots\n#print axioms eachPlane\n#print axioms pairProductDims\n#print axioms exceptionalList\n'
for key in 'CD':
 for n in [f'num{key}_correct',f'den{key}_correct',f'inv{key}_correct',f'rows{key}_correct',f'slopes{key}_correct']:s+=f'#print axioms {n}\n'
 for i in range(40):s+=f'#print axioms row{key}{i:02}_correct\n'
for i in range(27):s+=f'#print axioms bucket{i:02}\n'
for i in range(16):s+=f'#print axioms W{i:02}_correct\n#print axioms exc{i:02}\n'
s+='end RatioWitnessKernel46\n'
Path('RatioWitnessKernel46.lean').write_text(s)
