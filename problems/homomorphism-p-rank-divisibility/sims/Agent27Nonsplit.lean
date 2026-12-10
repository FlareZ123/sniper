import Std

/- Finite arithmetic certificates for the nonsplit cancellation theorem.
   The module and group reductions are analytic. All finite checks use decide. -/
namespace Agent27Nonsplit
set_option maxRecDepth 100000
set_option maxHeartbeats 0
abbrev Exp := Nat × Nat × Nat
abbrev Mat := List Nat
abbrev Row := List Nat
abbrev Cert := Nat × List Nat × Nat

def exps : List Exp := (List.range 3).flatMap fun i =>
  (List.range 3).flatMap fun j => (List.range 3).map fun k => (i,j,k)
def mons (d : Nat) : List Exp := exps.filter fun x => x.1+x.2.1+x.2.2 == d
def unit (i : Nat) : Exp := if i==0 then (1,0,0) else if i==1 then (0,1,0) else (0,0,1)
def add (a b : Exp) : Exp := (a.1+b.1,a.2.1+b.2.1,a.2.2+b.2.2)
def pairs : List (Nat × Nat) := [(0,1),(0,2),(1,2)]
def comm (F : Mat) (i j : Nat) (a : Exp) : Nat :=
  ((List.range 3).map fun k =>
    (if add (unit i) (unit k) == a then F[k*3+j]! else 0)+
    (if add (unit j) (unit k) == a then 2*F[k*3+i]! else 0)).sum %3
def commTimes (F : Mat) (i j k : Nat) (a : Exp) : Nat :=
  ((mons 2).map fun b => if add b (unit k)==a then comm F i j b else 0).sum %3
def powerRel (F : Mat) (i : Nat) (a : Exp) : Nat :=
  ((List.range 3).map fun k => if add (add (unit i) (unit i)) (unit k)==a then F[3*k+i]! else 0).sum %3
def rows (F : Mat) (d : Nat) : List Row :=
  if d==2 then pairs.map fun (i,j) => (mons 2).map (comm F i j)
  else (pairs.flatMap fun (i,j) => (List.range 3).map fun k => (mons 3).map (commTimes F i j k)) ++
    (List.range 3).map (fun i => (mons 3).map (powerRel F i))
def combo (F : Mat) (d : Nat) (k : List Nat) (j : Nat) : Nat :=
  ((List.range k.length).map fun i => k[i]! * ((rows F d)[i]!)[j]!).sum %3
def syzygy (F : Mat) (c : Cert) : Bool :=
  (List.range (mons c.1).length).all fun j => combo F c.1 c.2.1 j == 0
def elementary (i : Nat) : Mat := (List.range 9).map fun j => if i==j then 1 else 0
def constraint (c : Cert) : Row := (List.range 9).map fun i => combo (elementary i) c.1 c.2.1 c.2.2

def J2 : Mat := [0,0,0,1,0,0,0,0,0]
def J21 : Mat := [0,0,0,1,0,0,0,0,1]
def J3 : Mat := [0,0,0,1,0,0,0,1,0]
def c2 : List Cert :=
 [(2,[0,0,1],0),(2,[0,0,1],1),(2,[0,0,1],2),(2,[0,0,1],3),(2,[0,0,1],4),
  (3,[0,1,0,0,0,0,0,0,0,0,0,0],1),(3,[0,1,0,0,0,0,0,0,0,0,0,0],4)]
def c21 : List Cert :=
 [(3,[0,1,0,0,0,0,0,0,0,0,0,0],1),(3,[0,1,0,0,0,0,0,0,0,0,0,0],3),
  (3,[0,1,0,0,0,0,0,0,0,0,0,0],4),(3,[0,1,0,0,0,0,0,0,0,0,0,0],6),
  (3,[0,0,1,0,0,0,0,0,1,0,0,0],1),(3,[0,0,1,0,0,0,0,1,0,0,0,0],4),
  (3,[0,0,0,0,0,0,0,0,0,0,0,1],0)]
def c3 : List Cert :=
 [(3,[0,1,0,1,0,0,0,0,0,0,0,0],1),(3,[0,1,0,1,0,0,0,0,0,0,0,0],3),
  (3,[0,1,0,1,0,0,0,0,0,0,0,0],4),(3,[0,1,0,1,0,0,0,0,0,0,0,0],5),
  (3,[0,1,0,1,0,0,0,0,0,0,0,0],6),(3,[0,0,0,0,0,2,0,1,0,0,0,0],4),
  (3,[0,0,0,0,0,0,0,0,1,0,0,0],1)]
def minor (cs : List Cert) (cols : List Nat) : List Row := cs.map fun c => cols.map fun j => (constraint c)[j]!
def matmul (A B : List Row) : List Row := A.map fun r =>
  (List.range 7).map fun j => ((List.range 7).map fun k => r[k]! * B[k]![j]!).sum %3
def ident7 : List Row := (List.range 7).map fun i => (List.range 7).map fun j => if i==j then 1 else 0

def inv2 : List Row := [[0,2,0,0,0,0,2],[0,0,0,2,0,0,0],[0,0,0,0,1,0,0],
 [0,2,0,0,0,0,0],[0,0,1,0,0,0,0],[0,0,0,0,0,2,0],[2,0,0,0,0,0,0]]
def inv21 : List Row := [[0,0,2,0,0,0,0],[0,0,0,1,0,0,0],[0,0,0,0,0,1,0],
 [0,0,0,0,2,0,0],[0,0,0,0,0,0,1],[2,0,0,0,0,0,0],[0,1,0,0,0,0,0]]
def inv3 : List Row := [[0,0,0,2,0,0,0],[0,0,0,0,1,0,2],[0,0,0,0,0,1,0],
 [0,2,0,0,0,0,0],[0,0,1,2,0,0,0],[0,0,0,0,0,0,1],[2,0,0,0,0,0,0]]

theorem J2_syzygies : c2.all (syzygy J2) = true := by decide
theorem J21_syzygies : c21.all (syzygy J21) = true := by decide
theorem J3_syzygies : c3.all (syzygy J3) = true := by decide
theorem J2_independent : matmul (minor c2 [0,1,2,4,5,6,7]) inv2 = ident7 := by decide
theorem J21_independent : matmul (minor c21 [0,1,2,3,5,6,7]) inv21 = ident7 := by decide
theorem J3_independent : matmul (minor c3 [0,1,2,3,4,5,6]) inv3 = ident7 := by decide

-- Degree-three row-space lower bounds, invariant under extension of scalars.
def submatrix (A : List Row) (rs cs : List Nat) : List Row := rs.map fun i => cs.map fun j => A[i]![j]!
def mulN (n : Nat) (A B : List Row) : List Row := A.map fun r =>
  (List.range n).map fun j => ((List.range n).map fun k => r[k]! * B[k]![j]!).sum %3
def ident (n : Nat) : List Row := (List.range n).map fun i => (List.range n).map fun j => if i==j then 1 else 0
theorem J2_deg3 : mulN 5 (submatrix (rows J2 3) [0,2,3,5,9] [0,1,3,4,6])
  [[0,0,0,2,0],[0,2,0,0,0],[0,0,2,0,0],[2,0,0,0,0],[0,0,0,0,1]] = ident 5 := by decide
theorem J21_deg3 : mulN 7 (submatrix (rows J21 3) [0,2,3,4,5,8,9] [0,1,2,3,4,5,6])
  [[0,0,0,0,0,1,0],[0,2,0,0,0,0,0],[0,0,0,0,1,1,0],[0,2,0,1,0,0,0],[2,0,0,0,0,0,0],[0,2,1,1,0,0,0],[0,0,0,0,0,0,1]] = ident 7 := by decide
theorem J3_deg3 : mulN 6 (submatrix (rows J3 3) [0,1,2,4,5,9] [0,1,2,3,4,6])
  [[0,0,0,0,2,0],[0,0,0,2,0,0],[0,0,1,2,0,0],[0,1,0,0,0,0],[2,0,0,0,0,0],[0,0,0,0,0,1]] = ident 6 := by decide

-- All 12 projective root lines e_i +/- e_j; a is an arbitrary nonzero direction.
def vec4 : List (List Nat) := (List.range 3).flatMap fun a =>
  (List.range 3).flatMap fun b => (List.range 3).flatMap fun c => (List.range 3).map fun d => [a,b,c,d]
def roots : List (List Nat) := vec4.filter fun a => (a.filter (· != 0)).length == 2 &&
  (a.filter (· != 0)).head! == 1
def dot (a b : List Nat) : Nat := ((List.range 4).map fun i => a[i]! * b[i]!).sum %3
theorem root_count : roots.length = 12 := by decide
theorem root_cancellation : vec4.all (fun a => (roots.filter fun k => dot k a != 0).length % 3 == 0) = true := by decide

-- D > 27*v and a Mobius term h + choose(l,2) <= v leave only (l,h,v)=(1,0,0),(2,0,1).
def Fbound (h : Nat) : Nat := (h/3)*26 + 3^(h%3) - 1
def casesCheck : Bool := (List.range 4).all fun l => (List.range 10).all fun h =>
  (List.range 4).all fun v =>
    if h+l*(l-1)/2 <= v && 27*v < 25*l+Fbound h then
      (l==1 && h==0 && v==0)||(l==2 && h==0 && v==1)
    else true
theorem mobius_cases : casesCheck = true := by decide
theorem radical_window_zero (s : Nat) (hs : s ≤ 26) : 54-s-6 ≥ 22 := by omega
theorem radical_window_one (s : Nat) (hs : s ≤ 26) : 81-s-25 ≥ 30 := by omega

#print axioms J2_syzygies
#print axioms J21_syzygies
#print axioms J3_syzygies
#print axioms J2_independent
#print axioms J21_independent
#print axioms J3_independent
#print axioms J2_deg3
#print axioms J21_deg3
#print axioms J3_deg3
#print axioms root_count
#print axioms root_cancellation
#print axioms mobius_cases
#print axioms radical_window_zero
#print axioms radical_window_one
end Agent27Nonsplit
