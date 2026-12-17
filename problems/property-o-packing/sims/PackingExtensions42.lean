import Std

/-! Exact scalar and local gadget certificate. The analytic probability argument
and all-size lifting are in the accompanying manuscript, not asserted here. -/
namespace Packing42

def choose : Nat → Nat → Nat
  | _, 0 => 1
  | 0, _+1 => 0
  | n+1, r+1 => choose n r + choose n (r+1)

def fact : Nat → Nat
  | 0 => 1
  | n+1 => (n+1)*fact n

theorem choose_positive (n r : Nat) (h : r ≤ n) : 0 < choose n r := by
  induction n generalizing r with
  | zero =>
    have : r = 0 := by omega
    subst r
    decide
  | succ n ih =>
    cases r with
    | zero => simp [choose]
    | succ r =>
      have hp := ih r (by omega)
      simp only [choose]
      omega

theorem factorial_moment_dominates_tail (L : List (Nat × Rat)) (r : Nat)
    (h : ∀ p ∈ L, 0 ≤ p.2 ∧ r ≤ p.1) :
    (L.map Prod.snd).sum ≤ (L.map fun p => (choose p.1 r : Rat) * p.2).sum := by
  induction L with
  | nil => simp
  | cons p ps ih =>
    have hp := h p (by simp)
    have hc : (1 : Rat) ≤ (choose p.1 r : Rat) := by
      exact Rat.natCast_le_natCast.mpr (choose_positive p.1 r hp.2)
    have h1 := Rat.mul_le_mul_of_nonneg_right hc hp.1
    simp only [Rat.one_mul] at h1
    have h2 := ih (fun q hq => h q (by simp [hq]))
    simp only [List.map_cons, List.sum_cons]
    exact Rat.le_trans (Rat.add_le_add_right.mpr h1) (Rat.add_le_add_left.mpr h2)

def moment (k j : Nat) : Rat :=
  ((2^j : Nat) : Rat) / (fact j : Rat) *
    ((List.range j).map fun i => ((k-j+1+2*i : Nat) : Rat) / (k+1+i : Nat)).prod

def mass (k h : Nat) : Rat :=
  ((List.range (k+1-h)).map fun d =>
    (if d%2==0 then (1:Rat) else -1) * (choose (h+d) h : Rat) * moment k (h+d)).sum

def tailMass (k r : Nat) : Rat :=
  ((List.range (k+1-r)).map fun d => mass k (r+d)).sum

def reconstructedMoment (k r : Nat) : Rat :=
  ((List.range (k+1-r)).map fun d => (choose (r+d) r : Rat)*mass k (r+d)).sum

def checkMass (k : Nat) : Bool :=
  (tailMass k 0 == 1) && (List.range (k+1)).all fun r =>
    decide (0 ≤ mass k r) &&
    (reconstructedMoment k r == moment k r) &&
    decide (tailMass k r ≤ moment k r) &&
    decide (moment k r ≤ ((2^r : Nat) : Rat)/(fact r : Rat))

set_option maxHeartbeats 0 in
set_option maxRecDepth 10000 in
theorem finite_mass_certificate : ((List.range 7).all fun j => checkMass (j+2)) = true := by
  decide +kernel

theorem five_uniform_overlap_bounds :
    103 ≤ (fact 5 : Rat)*tailMass 5 1 ∧ (fact 5 : Rat)*tailMass 5 1 < 104 ∧
    63 ≤ (fact 5 : Rat)*tailMass 5 2 ∧ (fact 5 : Rat)*tailMass 5 2 < 64 ∧
    25 ≤ (fact 5 : Rat)*tailMass 5 3 ∧ (fact 5 : Rat)*tailMass 5 3 < 26 := by
  decide +kernel

abbrev Edge := List Nat

def insertAt (x : Nat) (i : Nat) (xs : Edge) : Edge := xs.take i ++ [x] ++ xs.drop i

def line (i : Nat) (p : Edge) : List Edge := (List.range (p.length+1)).map fun j => insertAt i j p

def lines : List Edge := [[1,2,3], [0,3,2], [1,0,3], [0,1,2]]

def unionRegion : List Edge := ((lines.zipIdx).flatMap fun (p,i) => line i p).eraseDups

def label (x : Nat) : Nat := ([2,3,1,0] : List Nat)[x]!

def region2 : List Edge := unionRegion.map (List.map label)

def group1 : List Edge := [[4,1,2,3],[4,0,3,2],[4,1,0,3],[4,0,1,2]]
def group2 : List Edge := [[1,4,2,3],[0,4,3,2],[1,0,4,3],[0,1,4,2]]
def group3 : List Edge := [[1,2,3,4],[0,3,2,4],[1,0,3,4],[0,1,2,4]]

def clash (p q : Edge) : Bool :=
  (p.filter fun x => q.contains x) != (q.filter fun x => p.contains x)

def crossClash (P Q : List Edge) : Bool := P.all fun p => Q.all fun q => clash p q

def groupProjection (P : List Edge) : Bool := (P.map fun p => p.filter (· != 4)) == lines

theorem four_line_local_certificate :
    unionRegion.length = 10 ∧ region2.length = 10 ∧
    (unionRegion.all fun p => !(region2.contains p)) = true ∧
    groupProjection group1 = true ∧ groupProjection group2 = true ∧ groupProjection group3 = true ∧
    crossClash group1 group2 = true ∧ crossClash group1 group3 = true ∧
    crossClash group2 group3 = true := by
  decide +kernel

-- Literal pairwise collision test for the two local rows of the triple gadget.
theorem triple_rows_clash :
    crossClash [[1,3,2],[3,0,2],[3,0,1]] [[1,2,3],[0,2,3],[0,3,1]] = true := by
  decide +kernel

#print axioms choose_positive
#print axioms factorial_moment_dominates_tail
#print axioms finite_mass_certificate
#print axioms five_uniform_overlap_bounds
#print axioms four_line_local_certificate
#print axioms triple_rows_clash
end Packing42
