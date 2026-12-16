#!/usr/bin/env python3
"""Emit standalone semantic Lean checks for the 28 new all-order duals."""
import argparse,hashlib,importlib.util,json,itertools
from pathlib import Path
HERE=Path(__file__).resolve().parent
ROOT=HERE.parent
ap=argparse.ArgumentParser(description=__doc__)
ap.add_argument('--source',type=Path,default=ROOT/'formal/CheegerFourSharpDirector.lean')
ap.add_argument('--prior-duals',type=Path,default=ROOT/'sims/cheeger-equality-duals-agent57.json')
ap.add_argument('--certificate',type=Path,default=HERE/'general-quotient120.json')
ap.add_argument('--output',type=Path,default=ROOT/'formal/CheegerAllOrder120.lean')
a=ap.parse_args()
spec=importlib.util.spec_from_file_location('q',ROOT/'sims/check-equality-quotient-order30-director.py');q=importlib.util.module_from_spec(spec);spec.loader.exec_module(q)
source=a.source.read_bytes();prior=a.prior_duals.read_bytes();p=q.parsed(source,prior);data=json.loads(a.certificate.read_text())

def fcoef(f,v):
 if f[0]=='cut':return q.row(f[1],f[2])[q.V.index(v)]
 if f[0]=='tight':return q.tight(f[1])[q.V.index(v)]
 if f[0]=='balance':return 5*q.m(v)-2*q.n(v)
 if f[0]=='coord':return int(tuple(f[1:])==v)
 raise ValueError(f)

def face_desc(leaf):
 cuts,packed,paths,prior_data=p
 z=packed[leaf];d=[64*q.ABC.index(x)+q.ABC.index(y) for x,y in zip(z[::2],z[1::2])]
 den,B,*rest=d;z=rest[:4];terms=[(t%3,cuts[t//3],w) for t,w in zip(rest[4::2],rest[5::2])]
 tr=[q.tight(j) for j in range(4)];rr=[q.row(t,s) for t,s,w in terms]
 slack=[2*den*q.m(v)-B*q.n(v)-sum(w*r[k] for r,(t,s,w) in zip(rr,terms))+2*sum(w*r[k] for r,w in zip(tr,z)) for k,v in enumerate(q.V)]
 E=tr+rr+[[5*q.m(v)-2*q.n(v) for v in q.V]];rawE=E[:]
 fs=[['tight',j] for j in range(4)]+[['cut',t,s] for t,s,w in terms]+[['balance']]
 fs += [['coord',*v] for v,x in zip(q.V,slack) if x>0]
 for j,(dd,A,Q) in enumerate(prior_data[leaf][2:]):
  target=[(1 if j==0 else -1)*(15*int(v==(0,1))-2*q.n(v)) for v in q.V]
  ar=[q.row(t,s) for t,s,w in A]
  extra=[dd*target[k]-sum(w*r[k] for r,(t,s,w) in zip(ar,A))-sum(w*rawE[l][k] for l,w in Q) for k in range(len(q.V))]
  fs += [['cut',t,s] for t,s,w in A]
  fs += [['coord',*v] for k,(v,x) in enumerate(zip(q.V,extra)) if slack[k]==0 and x>0]
 actual=[[fcoef(f,v) for v in q.V] for f in fs]
 assert actual==q.face(leaf,p),'descriptor drift'
 return fs
faces={leaf:face_desc(leaf) for leaf in q.LEAVES}

def lv(v):
 k,*xs=v
 return '.size '+str(xs[0]) if k==0 else '.mass '+str(xs[0]) if k==1 else '.edge '+str(xs[0])+' '+str(xs[1])
def lf(f):
 if f[0]=='coord':return '.coord ('+lv(f[1:])+')'
 return '.'+f[0]+''.join(' '+str(x) for x in f[1:])
def lc(c):return '.balanced' if c=='balanced' else '(.heavy '+str(c)+')'
def term_desc(desc):return ['cut',*desc] if isinstance(desc[0],int) else desc

def dualdef(name,cert):
 terms=',\n    '.join('⟨'+lf(term_desc(desc))+', '+str(w)+'⟩' for desc,w in cert['inequalities'])
 eqs=', '.join('('+str(j)+', '+str(w)+')' for j,w in cert['equalities'])
 return 'def '+name+' : Dual :=\n  ⟨'+str(cert['denominator'])+', [\n    '+terms+'\n  ], ['+eqs+']⟩\n\n'

head=r'''import Std

/-!
Semantic finite certificate for the ALL-ORDER physical Cheeger equality quotient.

This file recomputes the 135 coefficient columns from actual membership-mask
cut forms; it does not accept precomputed residual arrays.  It checks the 28
NEW exact integer duals, row admissibility in the six continuous chambers,
positive multiplier signs, equality index ranges, and exact RHS signs.

Scope is conditional on the explicitly named inherited zero-face equations.
Their semantic descriptors below are copied in exact order from the pinned
original source and A57 opposite-sign equality-face extraction; the generator
checks equality of every descriptor coefficient in every column.  This file
does NOT assert that an arbitrary graph satisfies the face premises.  The
manuscript proves the graph normalization, equality reduction, admissibility
and empty-cell implications; the original source proves its own old identities.

Original source Git blob: d8262a3e4f0303c0fe4d90a3f17ef4f6ebbcac42.
Original source SHA256: b09ca09fd06ab47733f90bfaf7d8f81cd7733d5fab60d04554a6c152abf2cd14.
Prior A57 dual Git blob: 3da789427826b7a31d63d3bda24fbfc5c7dc1a2f.
- /

namespace CheegerAllOrder120
set_option maxHeartbeats 0
set_option maxRecDepth 100000

inductive Var where
  | size (a : Nat) | mass (a : Nat) | edge (a b : Nat)
  deriving DecidableEq, BEq, Repr

def masks : List Nat := (List.range 15).map (· + 1)
def vars : List Var :=
  masks.map Var.size ++ masks.map Var.mass ++
  masks.flatMap (fun a => (masks.filter (a < ·)).map (Var.edge a))
def full : Nat := 32767
def highMasks : List Nat := [7,11,13,14,15]
def tripleMasks : List Nat := [7,11,13,14]
def pop (a : Nat) : Nat := (List.range 4).countP (fun i => a.testBit i)
def has (s a : Nat) : Bool := s.testBit (a-1)
def maskOf (p : Nat → Bool) : Nat :=
  (masks.filter p).foldl (fun s a => s + 2^(a-1)) 0
def tightSet (i : Nat) : Nat := maskOf (fun a => a.testBit i)
def knownCuts : List Nat :=
  let ids := List.range 4
  let pairs := ids.flatMap fun i => (ids.filter (i < ·)).map fun j => (i,j)
  (ids.map tightSet) ++
  (pairs.map fun (i,j) => full - (tightSet i ||| tightSet j)) ++
  (ids.flatMap fun i => (pairs.filter fun (j,k) => i != j && i != k).map
    fun (j,k) => tightSet i ||| (tightSet j &&& tightSet k)) ++
  [maskOf (fun a => decide (3 ≤ pop a))]

def ind (b : Bool) : Int := if b then 1 else 0
def nCoef : Var → Int | .size _ => 1 | _ => 0
def mCoef : Var → Int | .mass _ => 1 | _ => 0
def sizeCut (s : Nat) : Var → Int
  | .size a => ind (has s a) | _ => 0
def massCut (s : Nat) : Var → Int
  | .mass a => ind (has s a) | _ => 0
def edgeCut (s : Nat) : Var → Int
  | .edge a b => ind (has s a != has s b) | _ => 0

inductive Form where
  | cut (kind mask : Nat) | tight (i : Nat) | balance | coord (v : Var)
  | highSize | tripleSize | heavy (a : Nat) | light (a : Nat)
  deriving DecidableEq, BEq, Repr

def coef (f : Form) (v : Var) : Int :=
  match f with
  | .cut kind s =>
      if kind==0 then 2*edgeCut s v-2*sizeCut s v
      else if kind==1 then 2*edgeCut s v-2*massCut s v
      else nCoef v-2*sizeCut s v
  | .tight i => edgeCut (tightSet i) v-massCut (tightSet i) v
  | .balance => 5*mCoef v-2*nCoef v
  | .coord a => ind (v==a)
  | .highSize => match v with | .size a => ind (highMasks.contains a) | _ => 0
  | .tripleSize => match v with | .size a => ind (tripleMasks.contains a) | _ => 0
  | .heavy a => 30*ind (v == .size a)-nCoef v
  | .light a => nCoef v-30*ind (v == .size a)

inductive Chamber where
  | balanced | heavy (a : Nat)
  deriving DecidableEq, BEq, Repr

def chamberValid : Chamber → Bool
  | .balanced => true
  | .heavy a => highMasks.contains a

'''.replace('- /','-/')
parts=[head]
parts.append('def inheritedPath (leaf : Nat) : List Nat :=\n  match leaf with\n')
for leaf in q.LEAVES:parts.append('  | '+str(leaf)+' => '+str(p[2][leaf])+'\n')
parts.append('  | _ => []\n\n')
for leaf,forms in faces.items():
 parts.append('/-- Inherited zero face for leaf '+str(leaf)+', exact original descriptor order. -/\n')
 parts.append('def face'+str(leaf)+' : List Form := [\n  '+',\n  '.join(lf(f) for f in forms)+'\n]\n\n')
parts.append(r'''def inheritedFace (leaf : Nat) : List Form :=
  match leaf with
  | 41 => face41 | 44 => face44 | 46 => face46 | 48 => face48
  | _ => []

structure Equation where
  form : Form
  rhs : Int
  deriving Repr

def normalizedEquations : List Equation :=
  ((masks.filter (fun a => decide (pop a ≤ 2))).map fun a =>
    ⟨.coord (.size a), if pop a==1 then 4 else 2⟩) ++ [⟨.highSize,2⟩]

def touchesH : Var → Bool
  | .size a => a==15
  | .mass a => a==15
  | .edge a b => a==15 || b==15

/-- `emptyH=true` adds only coordinates forced zero by the physical empty cell.
Its legitimacy is conditional on the separate checked zero-H bound and the
actual graph's zero-cardinality implies zero-mass/edge property. -/
def equations (leaf : Nat) (emptyH : Bool) : List Equation :=
  ((inheritedFace leaf).map fun f => ⟨f,0⟩) ++ normalizedEquations ++
  (if emptyH then ((vars.filter touchesH).map fun v => ⟨.coord v,0⟩) else [])

def lowSize (s : Nat) : Nat :=
  ((masks.filter (has s)).map fun a =>
    if pop a==1 then 4 else if pop a==2 then 2 else 0).sum

def admissible (leaf : Nat) (ch : Chamber) (s : Nat) : Bool :=
  decide (0<s ∧ s<full) &&
  (((knownCuts ++ inheritedPath leaf).any fun t => s &&& t == s) ||
    decide (lowSize s ≤ 12) ||
    (lowSize s==14 &&
      match ch with
      | .balanced => decide ((highMasks.filter (has s)).length ≤ 1)
      | .heavy a => !(has s a)))

def inequalityValid (leaf : Nat) (ch : Chamber) (f : Form) : Bool :=
  match f with
  | .cut kind s => decide (kind<3) && admissible leaf ch s
  | .heavy a => highMasks.contains a && ch == .heavy a
  | .light a => highMasks.contains a && ch == .balanced
  | _ => false

structure Term where
  form : Form
  weight : Int
  deriving Repr
structure Dual where
  den : Nat
  terms : List Term
  eqs : List (Nat × Int)
  deriving Repr

def eqAt (E : List Equation) (j : Nat) : Equation := E[j]?.getD ⟨.balance,0⟩
def combination (d : Dual) (E : List Equation) (v : Var) : Int :=
  (d.terms.map fun t => t.weight*coef t.form v).sum +
  (d.eqs.map fun (j,w) => w*coef (eqAt E j).form v).sum

def rightSide (d : Dual) (E : List Equation) : Int :=
  (d.eqs.map fun (j,w) => w*(eqAt E j).rhs).sum

def commonOK (leaf : Nat) (ch : Chamber) (d : Dual) (E : List Equation) : Bool :=
  [41,44,46,48].contains leaf && chamberValid ch && decide (0<d.den) &&
  (d.terms.all fun t => decide (0<t.weight) && inequalityValid leaf ch t.form) &&
  (d.eqs.all fun (j,_) => decide (j<E.length))

/-- Exact Farkas contradiction: nonpositive coefficient vector, positive RHS. -/
def infeasibleOK (leaf : Nat) (ch : Chamber) (emptyH : Bool) (d : Dual) : Bool :=
  let E := equations leaf emptyH
  commonOK leaf ch d E &&
  (vars.all fun v => decide (combination d E v ≤ 0)) &&
  decide (0<rightSide d E)

/-- Exact lower bound `sign * target >= 0` with no rounded quantities. -/
def zeroBoundOK (leaf : Nat) (ch : Chamber) (d : Dual)
    (target : Form) (sign : Int) : Bool :=
  let E := equations leaf false
  commonOK leaf ch d E &&
  (vars.all fun v => decide (0 ≤ (d.den : Int)*sign*coef target v-combination d E v)) &&
  decide (rightSide d E=0)

''')
names=[]
casekeys=[]
for case in data['cases']:
 leaf,chamber=case['leaf'],case['chamber'];ch=lc(chamber);tag=str(leaf)+'_'+('balanced' if chamber=='balanced' else 'heavy'+str(chamber))
 casekeys.append('('+str(leaf)+', '+ch+')')
 for key in ('certificate','zero_h','physical_exclusion','zero_triples'):
  if key not in case:continue
  name='cert_'+tag+'_'+key
  parts.append(dualdef(name,case[key]));theorem='checked_'+tag+'_'+key;names.append(theorem)
  if key in ('certificate','physical_exclusion'):
   statement='infeasibleOK '+str(leaf)+' '+ch+' '+('true' if key=='physical_exclusion' else 'false')+' '+name+' = true'
  else:
   target='(.coord (.size 15))' if key=='zero_h' else '.tripleSize'
   statement='zeroBoundOK '+str(leaf)+' '+ch+' '+name+' '+target+' (-1) = true'
  parts.append('theorem '+theorem+' : '+statement+' := by decide\n\n')
parts.append('def chamberCases : List (Nat × Chamber) := [\n  '+',\n  '.join(casekeys)+'\n]\n\n')
parts.append('def allChambers : List Chamber := [.balanced, .heavy 7, .heavy 11, .heavy 13, .heavy 14, .heavy 15]\n')
parts.append('theorem exact_chamber_coverage : chamberCases = ([41,44,46,48].flatMap fun leaf => allChambers.map fun ch => (leaf,ch)) := by decide\n')
parts.append('theorem exact_variable_count : vars.length=135 := by decide\n')
parts.append('theorem exact_normalized_equation_count : normalizedEquations.length=11 := by decide\n\n')
for name in names+['exact_chamber_coverage','exact_variable_count','exact_normalized_equation_count']:parts.append('#print axioms '+name+'\n')
parts.append('end CheegerAllOrder120\n')
a.output.write_text(''.join(parts))
manifest={'source_sha256':hashlib.sha256(source).hexdigest(),'prior_duals_sha256':hashlib.sha256(prior).hexdigest(),'certificate_sha256':hashlib.sha256(a.certificate.read_bytes()).hexdigest(),'lean_sha256':hashlib.sha256(a.output.read_bytes()).hexdigest(),'face_descriptors':faces,'new_dual_theorems':names,'scope':'New exact integer coefficient identities and chamber admissibility only. Graph and inherited zero-face premises conditional.'}
a.output.with_suffix('.manifest.json').write_text(json.dumps(manifest,separators=(',',':'))+'\n')
print('GENERATED',str(a.output),'bytes',a.output.stat().st_size,'new_duals',len(names),'face_lengths',{k:len(v) for k,v in faces.items()})
