#!/usr/bin/env python3
"""Generate exact integer-polynomial Lean certificate; optionally split for
short local tool deadlines. The generated theorems use kernel decide only."""
from separable_safe_enum83 import *
from pathlib import Path
import re,sys
S,C,U,G,F,A=derive()
D=next(iter(F.values())).denom
for f in list(F.values())+list(G.values()):D=D.lcm(f.denom)
D=D/D.get((0,),0)
def coeff(p):
    return [int(p.get((i,),0)) for i in range(p.degree()+1)]
def poly(f):
    n=f*D
    assert n.denom.degree()==0 and all(c.denominator==1 for c in n.numer.values())
    return str(coeff(n.numer))
P=[]
P.append('''import Std

/-! Finite-state and exact integer-polynomial certificate for the rational
    enumeration of the six-double-avoiding separable permutation class.
    No native decision procedure or added axioms.
    The reduced signed tree interpretation of the state recurrence is in the
    accompanying mathematical proof. -/
namespace SeparableSafeEnum83
set_option maxHeartbeats 0
set_option maxRecDepth 100000
abbrev Poly := List Int

def add : Poly → Poly → Poly
  | [], b => b
  | a, [] => a
  | a::as, b::bs => (a+b)::add as bs

def mul : Poly → Poly → Poly
  | [], _ => []
  | a::as, b => add (b.map (a * ·)) (0 :: mul as b)

def trim (a : Poly) : Poly := (a.reverse.dropWhile (· == 0)).reverse

def eqPoly (a b : Poly) : Bool := trim a == trim b

def neg (a : Poly) : Poly := a.map (-·)

def complement (s : Nat) : Nat :=
  ([0,2,1,8,7,6,5,4,3] : List Nat).zipIdx.foldl
    (fun m (j,i) => if s.testBit i then m ||| (1 <<< j) else m) 0

def plus (s t : Nat) : Option Nat :=
  if s &&& t &&& 448 != 0 then none else
  some (s ||| t ||| 2 |||
        (if (s ||| t) &&& 2 != 0 then 8 else 0) |||
        (if s &&& 4 != 0 then 32 else 0) |||
        (if t &&& 4 != 0 then 16 else 0))
''')
P.append('def positive : List Nat := '+str(sorted(S)))
P.append('def childStates : List Nat := '+str(sorted(C)))
P.append('def states : List Nat := '+str(sorted(U)))
P.append('def denominator : Poly := '+str(coeff(D)))
P.append('def num : Poly := '+str(EXPECTED_NUM))
P.append('def den : Poly := '+str(EXPECTED_DEN))
P.append('def ftable : List (Nat × Poly) := [\n'+',\n'.join(f'  ({u}, {poly(F[u])})' for u in sorted(U))+'\n]')
P.append('def gtable : List (Nat × Poly) := [\n'+',\n'.join(f'  ({u}, {poly(G[u])})' for u in sorted(S))+'\n]')
P.append('def transitionTable : List (Nat × List (Nat × Nat)) := [\n'+',\n'.join(f'  ({u}, ['+', '.join(f'({v},{t})' for v in sorted(U) for t in sorted(C) if plus(v,t)==u)+'])' for u in sorted(U))+'\n]')
P.append('''def f (u : Nat) : Poly := (ftable.lookup u).getD []
def g (u : Nat) : Poly := (gtable.lookup u).getD []
def child (u : Nat) : Poly := if u == 1 then 0 :: denominator else g (complement u)

def closedStates : Bool :=
  childStates.contains 1 &&
  positive.all (fun s => childStates.contains (complement s)) &&
  childStates.all states.contains && positive.all states.contains

theorem state_closure : closedStates = true := by decide

/-- The numerators all use denominator D with D(0)=1 and zero constants. -/
def zeroConstant : Bool :=
  denominator.head? == some 1 && den.head? == some 1 &&
  states.all (fun u => (f u).headD 0 == 0) &&
  positive.all (fun u => (g u).headD 0 == 0)

theorem regular_at_zero : zeroConstant = true := by decide

def transitions (u : Nat) : List (Nat × Nat) := (transitionTable.lookup u).getD []

def checkRow (s : Nat) : Bool := childStates.all (fun t =>
  match plus s t with
  | none => true
  | some u => positive.contains u && (transitions u).contains (s,t))

def checkTable (u : Nat) : Bool := (transitions u).all (fun (s,t) =>
  states.contains s && childStates.contains t && plus s t == some u)

def checkF (u : Nat) : Bool :=
  let rhs := (transitions u).foldl (fun acc (s,t) => add acc (mul (f s) (child t))) (mul (child u) denominator)
  eqPoly (mul (f u) denominator) rhs

def checkG (u : Nat) : Bool :=
  eqPoly (f u) (add (g u) (child u))
''')
for u in sorted(U):
    P.append(f'theorem row_{u} : checkRow {u} = true := by decide\ntheorem table_{u} : checkTable {u} = true := by decide\ntheorem f_{u} : checkF {u} = true := by decide')
P.append('''theorem all_g : states.all checkG = true := by decide

def distinctTables : Bool :=
  positive.eraseDups == positive &&
  childStates.eraseDups == childStates &&
  states.eraseDups == states &&
  childStates.all (fun u => u == 1 || positive.contains (complement u)) &&
  states.all (fun u => positive.contains u || childStates.contains u) &&
  states.all (fun u => (transitions u).eraseDups == transitions u)

theorem distinct_exact_states : distinctTables = true := by decide

def combined : Poly := positive.foldl (fun acc u => add acc ((g u).map (2 * ·))) (0 :: denominator)

theorem rational_identity : eqPoly (mul combined den) (mul num denominator) = true := by decide

theorem denominator_factors : eqPoly den
  (mul (mul (mul (mul [1,-1] [1,-1]) (mul [1,-1] [1,-1]))
            (mul [1,-1,-1] [1,-1,-1]))
       (mul [1,-2,-3,-1] [1,-4,-2,4,2])) = true := by decide

#print axioms state_closure
#print axioms regular_at_zero
#print axioms f_511
#print axioms all_g
#print axioms distinct_exact_states
#print axioms rational_identity
#print axioms denominator_factors
end SeparableSafeEnum83
''')
s='\n\n'.join(P)
Path('SeparableSafeEnum83.lean').write_text(s,encoding='utf-8')
if '--split' in sys.argv:
    prefix='import EnumBase83\nnamespace SeparableSafeEnum83\nset_option maxHeartbeats 0\nset_option maxRecDepth 100000\n'
    Path('EnumBase83.lean').write_text(s.split('\ntheorem row_1 :',1)[0]+'\nend SeparableSafeEnum83\n',encoding='utf-8')
    rows=re.findall(r'^theorem (?:row|table|f)_\d+.*$',s,flags=re.M)
    for i in range(0,len(rows),15):
        Path(f'EnumCheck83_{i//15:02}.lean').write_text(prefix+'\n'.join(rows[i:i+15])+'\nend SeparableSafeEnum83\n',encoding='utf-8')
    tail=s.split('\ntheorem all_g',1)[1]
    Path('EnumFinal83.lean').write_text(prefix+'theorem all_g'+tail.replace('#print axioms f_511\n',''),encoding='utf-8')
