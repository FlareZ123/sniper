import Std

/- Finite arithmetic certificate for the mixed-label witness.
   No axioms beyond those of Lean/Std, no native_decide. -/
namespace Agent27MixedWitness
set_option maxRecDepth 100000
set_option maxHeartbeats 0

abbrev Vec := Nat × Nat × Nat

def zero : Vec := (0,0,0)
def e1 : Vec := (1,0,0)
def e2 : Vec := (0,1,0)
def e3 : Vec := (0,0,1)
def vadd (a b : Vec) : Vec :=
  ((a.1+b.1)%3,(a.2.1+b.2.1)%3,(a.2.2+b.2.2)%3)
def smul (z : Nat) (a : Vec) : Vec :=
  (z*a.1%3,z*a.2.1%3,z*a.2.2%3)
def vecs : List Vec := (List.range 3).flatMap fun i =>
  (List.range 3).flatMap fun j => (List.range 3).map fun k => (i,j,k)
def lines : List Vec := vecs.filter fun a =>
  a.1 == 1 || (a.1 == 0 && a.2.1 == 1) ||
    (a.1 == 0 && a.2.1 == 0 && a.2.2 == 1)
def det (a b c : Vec) : Nat :=
  (a.1*b.2.1*c.2.2 + a.2.1*b.2.2*c.1 + a.2.2*b.1*c.2.1 +
   2*(a.2.2*b.2.1*c.1+a.2.1*b.1*c.2.2+a.1*b.2.2*c.2.1))%3

def weight (a : Vec) : Nat :=
  if a == zero then 1 else if a == e1 || a == e2 then 49
  else if a == e3 then 343 else 7

def S (u : Vec) : Nat := ((List.range 3).map fun z => weight (smul z u)).sum

def T (w : Vec) : Nat := (vecs.map fun x =>
  ((List.range 3).map fun z => weight (vadd x (smul z w)) * weight x).sum).sum

def coefficient : Nat := 8 * (lines.map fun u => (lines.map fun v =>
  (lines.map fun w => if det u v w != 0 then S u*S v*T w else 0).sum).sum).sum

-- All representatives (and their two nonzero scalings) give the same S,T.
theorem scale_S : lines.all (fun u => S u == S (smul 2 u)) = true := by decide
theorem scale_T : lines.all (fun u => T u == T (smul 2 u)) = true := by decide
theorem line_count : lines.length = 13 := by decide
theorem basis_count : (lines.map fun u => (lines.map fun v =>
  (lines.map fun w => if det u v w != 0 then 1 else 0).sum).sum).sum = 1404 := by decide

theorem coefficient_exact : coefficient = 2522879097120 := by decide
theorem coefficient_v3 : coefficient % 81 = 0 ∧ coefficient % 243 = 162 := by decide

/- Bivariate coefficient certificate, q = split field size, h = trivial-label weight.
   Each exponent pair denotes q^i h^j. The S and T blocks are aggregated
   before multiplication, so the kernel need not expand a million monomials. -/
abbrev Exp := Nat × Nat
abbrev Term := Exp × Nat

def exps (a : Vec) : Exp :=
  if a == zero then (0,1) else if a == e1 || a == e2 then (2,0)
  else if a == e3 then (3,0) else (1,0)
def expAdd (a b : Exp) : Exp := (a.1+b.1,a.2+b.2)
def sExps (u : Vec) : List Exp := (List.range 3).map fun z => exps (smul z u)
def tExps (w : Vec) : List Exp := vecs.flatMap fun x =>
  (List.range 3).map fun z => expAdd (exps x) (exps (vadd x (smul z w)))
def sClass (u : Vec) : Nat := if u == e1 || u == e2 then 1 else if u == e3 then 2 else 0
def tClass (w : Vec) : Nat := if w == e1 || w == e2 then 1 else if w == e3 then 2
  else if w == (1,2,0) then 3 else if w == (1,0,2) || w == (0,1,2) then 4 else 0

def sTerms (k : Nat) : List Term :=
  if k == 1 then [((0,1),1),((1,0),1),((2,0),1)]
  else if k == 2 then [((0,1),1),((1,0),1),((3,0),1)]
  else [((0,1),1),((1,0),2)]
def tTerms (k : Nat) : List Term :=
  if k == 1 then [((0,2),1),((1,1),2),((2,0),63),((2,1),2),((3,0),6),((4,0),6),((6,0),1)]
  else if k == 2 then [((0,2),1),((1,1),2),((2,0),63),((3,0),8),((3,1),2),((4,0),4),((6,0),1)]
  else if k == 3 then [((0,2),1),((1,1),4),((2,0),63),((3,0),4),((4,0),8),((6,0),1)]
  else if k == 4 then [((0,2),1),((1,1),4),((2,0),63),((3,0),6),((4,0),4),((5,0),2),((6,0),1)]
  else [((0,2),1),((1,1),4),((2,0),61),((3,0),8),((4,0),6),((6,0),1)]
def histogram (xs : List Exp) : List Term := (List.range 7).flatMap fun i =>
  (List.range 3).filterMap fun j =>
    let c := (xs.filter fun x => x == (i,j)).length
    if c == 0 then none else some ((i,j),c)
theorem s_class_exact : lines.all (fun u => histogram (sExps u) == sTerms (sClass u)) = true := by decide
theorem t_class_exact : lines.all (fun w => histogram (tExps w) == tTerms (tClass w)) = true := by decide
abbrev ClassTerm := (Nat × Nat × Nat) × Nat
def classTable : List ClassTerm :=
 [((0,0,0),414),((0,0,1),148),((0,0,2),74),((0,0,3),58),((0,0,4),116),
  ((0,1,0),204),((0,1,1),32),((0,1,2),32),((0,1,3),32),((0,1,4),60),
  ((0,2,0),102),((0,2,1),32),((0,2,3),14),((0,2,4),32),
  ((1,1,0),12),((1,1,2),2),((1,1,4),4),((1,2,0),24),((1,2,1),4),((1,2,3),4),((1,2,4),4)]
def actualClasses : List (Nat × Nat × Nat) := lines.flatMap fun u => lines.flatMap fun v =>
  lines.filterMap fun w => if det u v w != 0 then
    some (min (sClass u) (sClass v),max (sClass u) (sClass v),tClass w) else none
theorem class_counts : classTable.all (fun a => (actualClasses.filter fun x => x == a.1).length == a.2) = true := by decide
theorem class_complete : (classTable.map Prod.snd).sum = actualClasses.length := by decide

def products : List Term := classTable.flatMap fun ct =>
  (sTerms ct.1.1).flatMap fun a => (sTerms ct.1.2.1).flatMap fun b => (tTerms ct.1.2.2).map fun c =>
    (expAdd (expAdd a.1 b.1) c.1,8*ct.2*a.2*b.2*c.2)
def polyTable : List Term := (List.range 13).flatMap fun i =>
  (List.range 5).filterMap fun j =>
    let c := ((products.filter fun x => x.1 == (i,j)).map Prod.snd).sum
    if c == 0 then none else some ((i,j),c)
def expectedTable : List Term :=
  [((0,4),11232),((1,3),79488),((2,2),870480),((2,3),6912),
   ((3,1),2584128),((3,2),111168),((3,3),3456),((4,0),2167632),
   ((4,1),529536),((4,2),80496),((5,0),639232),((5,1),376704),
   ((5,2),4896),((6,0),449040),((6,1),47040),((6,2),11232),
   ((7,0),87392),((7,1),51072),((8,0),58352),((8,1),4032),
   ((9,0),9216),((9,1),1728),((10,0),3376),((11,0),288)]

theorem table_exact : polyTable = expectedTable := by decide

def choose : Nat → Nat → Nat
  | _,0 => 1
  | 0,_+1 => 0
  | n+1,k+1 => choose n k + choose n (k+1)
def taylor (i j : Nat) : Nat :=
  ((expectedTable.map fun x => x.2 * choose x.1.1 i * choose x.1.2 j * 3^(i+j)).sum)%243

theorem taylor_mod_243 : (List.range 5).all (fun i => (List.range (5-i)).all fun j =>
    taylor i j == if i == 4 && j == 0 then 162 else 0) = true := by decide

theorem padding_v3 : (1+26*13) % 3 = 0 ∧ (1+26*13) % 9 != 0 := by decide

-- Surplus-shifted lower bound and attainable mixed witness meet at residue 22.
theorem rank_arithmetic (a : Nat) : 1 + 27*a + 3*25 = 27*(a+2)+22 := by omega
theorem exponent_arithmetic (a : Nat) : 26*a + 3*24 + 4 = 26*a+76 := by omega
theorem rank_bound_one (a : Nat) : 9*(a+4)+1 ≤ 27*a+76 := by omega
theorem rank_bound_two (a : Nat) : 3*(a+4)+2 ≤ 27*a+76 := by omega
theorem rank_bound_three (a : Nat) : (a+4)+3 ≤ 27*a+76 := by omega

#print axioms scale_S
#print axioms scale_T
#print axioms line_count
#print axioms basis_count
#print axioms coefficient_exact
#print axioms coefficient_v3
#print axioms s_class_exact
#print axioms t_class_exact
#print axioms class_counts
#print axioms class_complete
#print axioms table_exact
#print axioms taylor_mod_243
#print axioms padding_v3
#print axioms rank_arithmetic
#print axioms exponent_arithmetic
#print axioms rank_bound_one
#print axioms rank_bound_two
#print axioms rank_bound_three
end Agent27MixedWitness
