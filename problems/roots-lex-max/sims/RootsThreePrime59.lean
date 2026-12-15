import Std

namespace RootsThreePrime59

abbrev Z2 := Int × Int

def add (a b : Z2) : Z2 := (a.1+b.1, a.2+b.2)
def mulEta (a : Z2) : Z2 := (-a.2, a.1+a.2)
def etaPow (j : Nat) : Z2 :=
  match j % 6 with
  | 0 => (1,0) | 1 => (0,1) | 2 => (-1,1)
  | 3 => (-1,0) | 4 => (0,-1) | _ => (1,-1)
def rot (a : Z2) (j : Nat) : Z2 :=
  (List.range (j % 6)).foldl (fun x _ => mulEta x) a

def norm (a : Z2) : Int := a.1*a.1+a.1*a.2+a.2*a.2

def bits (b : Nat) : List Nat := (List.range 6).filter (fun j => b.testBit j)
def val (b : Nat) : Z2 := (bits b).foldl (fun a j => add a (etaPow j)) (0,0)
def wt (b : Nat) : Nat := (bits b).length

def unitCost1 (a : Fin 6) : Nat :=
  match a.val with | 0 => 1 | 1 => 2 | 2 => 3 | 3 => 4 | 4 => 3 | _ => 2

def unitCost2 (a : Fin 6) : Nat :=
  match a.val with | 0 => 3 | 1 => 3 | 2 => 5 | 3 => 7 | 4 => 7 | _ => 5

def allowed2 (a : Fin 6) : Bool := a.val != 3 && a.val != 4

theorem local_norm : ∀ b : Fin 64, norm (val b.val) = 0 ∨ norm (val b.val) = 1 ∨ norm (val b.val) = 3 ∨ norm (val b.val) = 4 := by decide

theorem local_base : ∀ b : Fin 64,
  (norm (val b.val) = 1 → wt b.val ≥ 1) ∧
  (norm (val b.val) ≥ 3 → wt b.val ≥ 2) := by decide

theorem unit_phase : ∀ b : Fin 64, norm (val b.val) = 1 → ∃ a : Fin 6, val b.val = etaPow a.val := by decide

theorem first_column_cost : ∀ (b : Fin 64) (a : Fin 6),
  val b.val = etaPow a.val → b.val.testBit 0 = true → wt b.val ≥ unitCost1 a := by decide

theorem two_column_cost : ∀ (b : Fin 64) (a : Fin 6),
  val b.val = etaPow a.val → b.val.testBit 0 = true → b.val.testBit 1 = true →
  allowed2 a = true ∧ wt b.val ≥ unitCost2 a := by decide

theorem nonunit_orbit_obstruction : ∀ b : Fin 64, norm (val b.val) ≥ 3 →
  ∃ j : Fin 6, ∀ c : Fin 64, c.val.testBit 0 = true → val c.val ≠ rot (val b.val) j.val := by decide

theorem zero_mask_decomposable : ∀ b : Fin 64, val b.val = (0,0) →
  ((b.val.testBit 0 = b.val.testBit 3 ∧ b.val.testBit 1 = b.val.testBit 4 ∧ b.val.testBit 2 = b.val.testBit 5) ∨ b.val = 21 ∨ b.val = 42) := by decide

-- A finite cyclic phase, in either direction.
def step (a : Fin 6) (d : Bool) : Fin 6 := ⟨(a.val + if d then 1 else 5) % 6, Nat.mod_lt _ (by decide)⟩
def shift (a : Fin 6) (d : Bool) : Nat → Fin 6
  | 0 => a
  | n+1 => shift (step a d) d n

def penalty1 (a : Fin 6) : Int := (unitCost1 a : Int) - 3

def penalty2 (a : Fin 6) : Int := (unitCost2 a : Int) - (unitCost1 a : Int) - 2

def sumPenalty (f : Fin 6 → Int) (a : Fin 6) (d : Bool) : Nat → Int
  | 0 => 0
  | n+1 => f a + sumPenalty f (step a d) d n

def allSecond (a : Fin 6) (d : Bool) : Nat → Bool
  | 0 => true
  | n+1 => allowed2 a && allSecond (step a d) d n

theorem phase_cycle : ∀ a : Fin 6, ∀ d : Bool, shift a d 6 = a := by decide

theorem first_cycle : ∀ a : Fin 6, ∀ d : Bool, sumPenalty penalty1 a d 6 = -3 := by decide

theorem first_remainder : ∀ (a : Fin 6) (d : Bool) (k : Fin 6),
  2 * sumPenalty penalty1 a d k.val ≥ -(k.val : Int)-5 := by decide

theorem sumPenalty_add (f : Fin 6 → Int) (a : Fin 6) (d : Bool) (k l : Nat) :
  sumPenalty f a d (k+l) = sumPenalty f a d k + sumPenalty f (shift a d k) d l := by
  induction k generalizing a with
  | zero => simp [sumPenalty, shift]
  | succ k ih =>
    rw [Nat.succ_add, sumPenalty, sumPenalty, shift, ih]
    omega

theorem first_all_lengths (a : Fin 6) (d : Bool) (k : Nat) :
  2 * sumPenalty penalty1 a d k ≥ -(k : Int)-5 := by
  induction k using Nat.strongRecOn with
  | ind k ih =>
    by_cases h : k < 6
    · exact first_remainder a d ⟨k,h⟩
    · have hlt : k-6 < k := by omega
      have heq : k = 6 + (k-6) := by omega
      have hh := sumPenalty_add penalty1 a d 6 (k-6)
      rw [first_cycle, phase_cycle] at hh
      have hprev := ih (k-6) hlt
      have hx : sumPenalty penalty1 a d k = -3 + sumPenalty penalty1 a d (k-6) := by
        calc
          sumPenalty penalty1 a d k = sumPenalty penalty1 a d (6+(k-6)) := congrArg (sumPenalty penalty1 a d) heq
          _ = -3 + sumPenalty penalty1 a d (k-6) := hh
      rw [hx]
      omega

theorem no_second_five : ∀ a : Fin 6, ∀ d : Bool, allSecond a d 5 = false := by decide

theorem second_short : ∀ (a : Fin 6) (d : Bool) (k : Fin 5),
  allSecond a d k.val = true → sumPenalty penalty2 a d k.val ≥ -1 := by decide

theorem second_prefix (a : Fin 6) (d : Bool) (k l : Nat) :
  allSecond a d (k+l) = true → allSecond a d k = true := by
  induction k generalizing a with
  | zero => simp [allSecond]
  | succ k ih =>
    rw [Nat.succ_add, allSecond, allSecond]
    simp only [Bool.and_eq_true]
    intro h
    exact ⟨h.1, ih (step a d) h.2⟩

theorem second_all_lengths (a : Fin 6) (d : Bool) (k : Nat) (h : allSecond a d k = true) :
  k ≤ 4 ∧ sumPenalty penalty2 a d k ≥ -1 := by
  have hk : k < 5 := by
    by_cases hn : k < 5
    · exact hn
    · have heq : k = 5+(k-5) := by omega
      have hp := second_prefix a d 5 (k-5) (heq ▸ h)
      rw [no_second_five] at hp
      contradiction
  exact ⟨by omega, second_short a d ⟨k,hk⟩ h⟩

-- The two inequalities used by the unbounded odd-weight argument.
theorem one_column_budget (p k : Nat) (a : Fin 6) (d : Bool) (hp : p ≥ 11) (hk : k ≤ p) :
  (p : Int) + 2*(k : Int) + sumPenalty penalty1 a d k > 2*(k : Int)+1 := by
  have h := first_all_lengths a d k
  omega

theorem two_column_budget (p j : Nat) (a : Fin 6) (d : Bool) (hp : p ≥ 11)
    (h : allSecond a d j = true) :
  (p : Int) + 2*(p : Int) + sumPenalty penalty1 a d p + 2*(j : Int) + sumPenalty penalty2 a d j > 2*((p : Int)+(j : Int))+1 := by
  have h1 := first_all_lengths a d p
  have h2 := (second_all_lengths a d j h).2
  omega

theorem one_column_budget7 : ∀ (a : Fin 6) (d : Bool) (k : Fin 8),
  (7 : Int) + 2*(k.val : Int) + sumPenalty penalty1 a d k.val > 2*(k.val : Int)+1 := by decide

theorem two_column_budget7 : ∀ (a : Fin 6) (j : Fin 5),
  allSecond a false j.val = true →
  (7 : Int) + 14 + sumPenalty penalty1 a false 7 + 2*(j.val : Int) + sumPenalty penalty2 a false j.val > 2*(7+(j.val : Int))+1 := by decide

-- Finite exact first-difference certificate for p=5.
def triangle (p m : Nat) : List Nat :=
  let k := min ((m-1)/2) (2*p-1) - p
  [k,k+2*p,k+4*p]
def candidate (p m : Nat) : List Nat :=
  let T := triangle p m
  let eligible := (List.range (3*p)).filter (fun i => !(T.contains i || T.contains (i+3*p)))
  T ++ ((eligible.take ((m-3)/2)).flatMap (fun i => [i,i+3*p]))
def invMod6 (p : Nat) : Nat := if p % 6 == 1 then 1 else 5

def masksFor (r : Z2) : List Nat :=
  if r == (-2,0) then [28] else
  if r == (-2,1) then [12, 30] else
  if r == (-2,2) then [14] else
  if r == (-1,-1) then [24, 60] else
  if r == (-1,0) then [8, 20, 26, 29, 44, 62] else
  if r == (-1,1) then [4, 10, 13, 22, 31, 46] else
  if r == (-1,2) then [6, 15] else
  if r == (0,-2) then [56] else
  if r == (0,-1) then [16, 25, 40, 52, 58, 61] else
  if r == (0,0) then [0, 9, 18, 21, 27, 36, 42, 45, 54, 63] else
  if r == (0,1) then [2, 5, 11, 23, 38, 47] else
  if r == (0,2) then [7] else
  if r == (1,-2) then [48, 57] else
  if r == (1,-1) then [17, 32, 41, 50, 53, 59] else
  if r == (1,0) then [1, 19, 34, 37, 43, 55] else
  if r == (1,1) then [3, 39] else
  if r == (2,-2) then [49] else
  if r == (2,-1) then [33, 51] else
  if r == (2,0) then [35] else
  []

theorem mask_lookup : ∀ b : Fin 64, (masksFor (val b.val)).contains b.val = true := by decide

def localAllowed (p i j : Nat) (c : List Nat) (b : Nat) : Bool :=
  (List.range 6).all (fun k =>
    let x := i+k*p
    if x > j then true else if x == j then b.testBit k else b.testBit k == c.contains x)

def groupWeights (p i j : Nat) (c : List Nat) (r : Z2) : List Nat :=
  ((masksFor (rot r (6-(invMod6 p*i)%6))).filter (localAllowed p i j c)).map wt

def ruled (p m j : Nat) (c : List Nat) (r : Z2) : Bool :=
  if c.contains j then true else
    let ws := (List.range p).map (fun i => groupWeights p i j c r)
    ws.any List.isEmpty ||
    (ws.map (fun x => x.foldl min 6)).sum > m ||
    (ws.map (fun x => x.foldl max 0)).sum < m

def residuals : List Z2 := [(-2,0),(-2,1),(-2,2),(-1,-1),(-1,0),(-1,1),(-1,2),(0,-2),(0,-1),(0,1),(0,2),(1,-2),(1,-1),(1,0),(1,1),(2,-2),(2,-1),(2,0)]

theorem residual_lookup : ∀ b : Fin 64, val b.val ≠ (0,0) → residuals.contains (val b.val) = true := by decide

def smallWeightCheck (p m : Nat) : Bool :=
  let c := candidate p m
  residuals.all (fun r => (List.range (6*p)).all (fun j => ruled p m j c r))

-- Split by weights to keep kernel reduction bounded and transparent.
set_option maxRecDepth 100000
set_option maxHeartbeats 0
theorem p5_m3 : smallWeightCheck 5 3 = true := by decide
theorem p5_m5 : smallWeightCheck 5 5 = true := by decide
theorem p5_m7 : smallWeightCheck 5 7 = true := by decide
theorem p5_m9 : smallWeightCheck 5 9 = true := by decide
theorem p5_m11 : smallWeightCheck 5 11 = true := by decide
theorem p5_m13 : smallWeightCheck 5 13 = true := by decide
theorem p5_m15 : smallWeightCheck 5 15 = true := by decide
theorem p5_m17 : smallWeightCheck 5 17 = true := by decide
theorem p5_m19 : smallWeightCheck 5 19 = true := by decide
theorem p5_m21 : smallWeightCheck 5 21 = true := by decide
theorem p5_m23 : smallWeightCheck 5 23 = true := by decide
theorem p5_m25 : smallWeightCheck 5 25 = true := by decide
theorem p5_m27 : smallWeightCheck 5 27 = true := by decide

#print axioms local_norm
#print axioms local_base
#print axioms unit_phase
#print axioms first_column_cost
#print axioms two_column_cost
#print axioms nonunit_orbit_obstruction
#print axioms zero_mask_decomposable
#print axioms phase_cycle
#print axioms first_cycle
#print axioms first_remainder
#print axioms first_all_lengths
#print axioms no_second_five
#print axioms second_short
#print axioms second_all_lengths
#print axioms one_column_budget
#print axioms two_column_budget
#print axioms one_column_budget7
#print axioms two_column_budget7
#print axioms mask_lookup
#print axioms residual_lookup
#print axioms p5_m3
#print axioms p5_m5
#print axioms p5_m7
#print axioms p5_m9
#print axioms p5_m11
#print axioms p5_m13
#print axioms p5_m15
#print axioms p5_m17
#print axioms p5_m19
#print axioms p5_m21
#print axioms p5_m23
#print axioms p5_m25
#print axioms p5_m27

end RootsThreePrime59
