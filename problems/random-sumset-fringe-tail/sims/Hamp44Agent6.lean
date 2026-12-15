import Std

set_option maxRecDepth 100000
set_option maxHeartbeats 0

namespace Hamp44Agent6

-- All fields exact rational. The recurrence follows the paper review, not a
-- floating-point evaluation. `good` records every legal denominator.
structure State where
  a : Rat
  b : Rat
  z : Rat
  q : Rat
  good : Bool
  deriving Repr

def start : State := ⟨1/2, 1/2, 2, 1, true⟩

def step (s : State) : State :=
  let c := s.b + (1-s.b)*s.z
  let d := 1 - (1-s.a)*c
  let bp := s.b/c
  let q := s.q*s.a/d
  let good := s.good && decide (0 < d) && decide (0 < c) &&
    decide (0 < bp) && decide (bp < 1) && decide (1 ≤ c)
  if bp < s.a then ⟨bp,s.a,c,q,good⟩ else ⟨s.a,bp,c,q,good⟩

def iterate : Nat → State → State
  | 0, s => s
  | n+1, s => iterate n (step s)

def finish : State := iterate 20 start

def terminal (s : State) : Rat :=
  s.q * (1+(s.z-1)*(1-s.a)*(1-s.b)/(s.a*s.b*(1-s.z*(1-s.a*s.b))))

theorem all_denominators : finish.good = true := by decide +kernel

theorem final_values : finish.a = 230553625567232/786913667555123 ∧
  finish.b = 163028646368000/556360041987891 ∧
  finish.z = 786913667555123/786662791239782 := by decide +kernel

theorem legal_terminal : 0 < finish.a * finish.b ∧
  0 < 1 - finish.z * (1 - finish.a * finish.b) := by decide +kernel

theorem moment_bound : terminal finish < 12 := by decide +kernel

theorem threshold : (12 : Rat) < 256 * (5355/100000) := by decide +kernel

theorem initial_order :
  (18713 : Rat)/100000 > 18614/100000 ∧
  (18434 : Rat)/100000 > 16019/100000 ∧
  (15728 : Rat)/100000 > 12255/100000 ∧
  (12165 : Rat)/100000 > 12119/100000 ∧
  (11801 : Rat)/100000 > 8523/100000 ∧
  (8188 : Rat)/100000 > 5700/100000 := by decide +kernel

-- Source bridge for finite positive differences. Nat subtraction has no
-- wraparound because s<n and all witnesses lie in [0,n).
def hasDiff (S : Nat → Prop) (n d : Nat) : Prop :=
  ∃ i j : Nat, i < n ∧ j < n ∧ S i ∧ S j ∧ i + d = j

def hasCross (S : Nat → Prop) (n s : Nat) : Prop :=
  ∃ i r : Nat, i < n ∧ r < n ∧ S i ∧ S (n-1-r) ∧ i+r = s

theorem fringe_equivalence (S : Nat → Prop) (n s : Nat) (hs : s < n) :
    hasDiff S n (n-1-s) ↔ hasCross S n s := by
  constructor
  · rintro ⟨i,j,hi,hj,hSi,hSj,hij⟩
    refine ⟨i,n-1-j,hi,by omega,hSi,?_,by omega⟩
    have he : n-1-(n-1-j) = j := by omega
    simpa [he] using hSj
  · rintro ⟨i,r,hi,hr,hSi,hSr,hir⟩
    exact ⟨i,n-1-r,hi,by omega,hSi,hSr,by omega⟩

-- If s is in the disjoint half-fringe, all cross-sum witnesses use
-- disjoint blocks of the original set, permitting independence.
theorem fringe_disjoint (n s i r : Nat) (hs : 2*s+1 < n) (h : i+r=s) :
    i < n-1-r := by omega

-- First-positive decomposition is an exact logical equivalence.
-- A consists of {0} union l+D. At s=l+t the zero representation is
-- B(l+t); all other representations are precisely D+B at t.
def cross (A B : Nat → Prop) (s : Nat) : Prop :=
  ∃ i j : Nat, A i ∧ B j ∧ i+j=s

def anchoredShift (D : Nat → Prop) (l i : Nat) : Prop :=
  i=0 ∨ ∃ t : Nat, D t ∧ i=l+t

theorem shifted_cross (D B : Nat → Prop) (l t : Nat) :
    cross (anchoredShift D l) B (l+t) ↔ B (l+t) ∨ cross D B t := by
  constructor
  · rintro ⟨i,j,hi,hj,hij⟩
    rcases hi with h0 | ⟨u,hu,heu⟩
    · left
      have he : j = l+t := by omega
      simpa [he] using hj
    · right
      exact ⟨u,j,hu,hj,by omega⟩
  · intro h
    rcases h with hB | ⟨i,j,hDi,hBj,hij⟩
    · exact ⟨0,l+t,Or.inl rfl,hB,by omega⟩
    · exact ⟨l+i,j,Or.inr ⟨i,hDi,rfl⟩,hBj,by omega⟩

theorem initial_cross (D B : Nat → Prop) (l s : Nat) (hs : s < l) :
    cross (anchoredShift D l) B s ↔ B s := by
  constructor
  · rintro ⟨i,j,hi,hBj,hij⟩
    rcases hi with h0 | ⟨u,hu,heu⟩
    · have h : j=s := by omega
      simpa [h] using hBj
    · omega
  · intro h
    exact ⟨0,s,Or.inl rfl,h,by omega⟩

-- Predictability: the mark at depth l+t is measurable using only right
-- bits through t, strictly before l+t whenever l>0.
theorem cross_prefix (D B B' : Nat → Prop) (t : Nat)
    (h : ∀ j, j ≤ t → (B j ↔ B' j)) : cross D B t ↔ cross D B' t := by
  constructor
  · rintro ⟨i,j,hi,hj,hij⟩
    exact ⟨i,j,hi,(h j (by omega)).mp hj,hij⟩
  · rintro ⟨i,j,hi,hj,hij⟩
    exact ⟨i,j,hi,(h j (by omega)).mpr hj,hij⟩

theorem missing_shift (D B : Nat → Prop) (l t : Nat) :
    (¬ cross (anchoredShift D l) B (l+t)) ↔
    (¬ B (l+t)) ∧ (¬ cross D B t) := by
  rw [shifted_cross]
  exact not_or

-- The all-k step is an abstract consequence of the exact renewal recurrence.
-- We formulate it over rational U,W (the analytic proof uses real values).
theorem tail_comparison (U W : Nat → Rat)
    (hmono : ∀ k, U k ≤ U (k+1)) (hW : ∀ k, W k < 12)
    (h6 : 12 < U 6) (k : Nat) (hk : 6 ≤ k) : W (k+1) < U k := by
  have hU : U 6 ≤ U (6 + (k-6)) := by
    induction (k-6) with
    | zero => simp
    | succ j ih => exact Rat.le_trans ih (hmono (6+j))
  have he : 6 + (k-6) = k := by omega
  rw [he] at hU
  grind

#print axioms all_denominators
#print axioms final_values
#print axioms legal_terminal
#print axioms moment_bound
#print axioms threshold
#print axioms initial_order
#print axioms fringe_equivalence
#print axioms fringe_disjoint
#print axioms shifted_cross
#print axioms initial_cross
#print axioms cross_prefix
#print axioms missing_shift
#print axioms tail_comparison

end Hamp44Agent6
