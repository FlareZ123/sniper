import Std

/-! Independent graph-structure and integer arithmetic certificate.
The analytic counting bijections are described in the companion manuscript. -/
namespace MaximalMatching24

variable {A B : Type}

-- Join an independent A-side to an arbitrary B-side graph.
def joinAdj (e : B → B → Prop) : A ⊕ B → A ⊕ B → Prop
  | .inl _, .inl _ => False
  | .inl _, .inr _ => True
  | .inr _, .inl _ => True
  | .inr x, .inr y => e x y

-- A matching is a partial symmetric partner map supported on edges.
structure Matching (e : B → B → Prop) where
  mate : A ⊕ B → Option (A ⊕ B)
  valid : ∀ {u v}, mate u = some v → joinAdj e u v
  symm : ∀ {u v}, mate u = some v → mate v = some u

variable {e : B → B → Prop}

def Covered (m : Matching (A := A) e) (u : A ⊕ B) : Prop :=
  m.mate u ≠ none

def Maximal (m : Matching (A := A) e) : Prop :=
  ∀ u v, joinAdj e u v → Covered m u ∨ Covered m v

def AllA (m : Matching (A := A) e) : Prop :=
  ∀ a : A, Covered m (.inl a)

def AllB (m : Matching (A := A) e) : Prop :=
  ∀ b : B, Covered m (.inr b)

def IndependentUncoveredB (m : Matching (A := A) e) : Prop :=
  ∀ x y : B, e x y → Covered m (.inr x) ∨ Covered m (.inr y)

theorem uncoveredA_forces_allB (m : Matching (A := A) e)
    (hm : Maximal m) (a : A) (ha : ¬ Covered m (.inl a)) : AllB m := by
  intro b
  exact (hm (.inl a) (.inr b) True.intro).resolve_left ha

theorem maximal_iff (m : Matching (A := A) e) :
    Maximal m ↔ AllB m ∨ (AllA m ∧ IndependentUncoveredB m) := by
  classical
  constructor
  · intro hm
    by_cases h : AllA m
    · exact Or.inr ⟨h, fun x y hxy => hm (.inr x) (.inr y) hxy⟩
    · apply Or.inl
      intro b
      apply Classical.byContradiction
      intro hb
      apply h
      intro a
      exact (hm (.inl a) (.inr b) True.intro).resolve_right hb
  · intro h u v huv
    cases u <;> cases v
    · exact False.elim huv
    · exact h.elim (fun hB => Or.inr (hB _)) (fun hA => Or.inl (hA.1 _))
    · exact h.elim (fun hB => Or.inl (hB _)) (fun hA => Or.inr (hA.1 _))
    · exact h.elim (fun hB => Or.inl (hB _)) (fun hA => hA.2 _ _ huv)

theorem coveredA_crosses (m : Matching (A := A) e) (a : A)
    (ha : Covered m (.inl a)) : ∃ b : B, m.mate (.inl a) = some (.inr b) := by
  cases h : m.mate (.inl a) with
  | none => exact False.elim (ha h)
  | some v =>
    cases v with
    | inl a' => exact False.elim (m.valid h)
    | inr b => exact ⟨b, rfl⟩

theorem partner_injective (m : Matching (A := A) e)
    {u v w : A ⊕ B} (hu : m.mate u = some w) (hv : m.mate v = some w) : u = v := by
  have h := (m.symm hu).symm.trans (m.symm hv)
  exact Option.some.inj h

theorem internalB_excludes_cross (m : Matching (A := A) e)
    {x y : B} {a : A} (h : m.mate (.inr x) = some (.inr y)) :
    m.mate (.inl a) ≠ some (.inr x) := by
  intro hc
  have hh := (m.symm hc).symm.trans h
  cases hh

-- Independent arithmetic via the gap-shift formula for k nonconsecutive edges
-- chosen from an e-edge path: C(e+1-k,k). A separate dynamic program below
-- computes all orders through k=4 by deletion of the last edge.
def choose (n : Nat) : Nat → Nat
  | 0 => 1
  | k+1 => choose n k * (n-k) / (k+1)

def pathFormula (e k : Nat) : Nat := choose (e+1-k) k

structure C4 where
  c0 : Nat
  c1 : Nat
  c2 : Nat
  c3 : Nat
  c4 : Nat
  deriving DecidableEq, Repr

def base0 : C4 := ⟨1,0,0,0,0⟩
def base1 : C4 := ⟨1,1,0,0,0⟩
def next (p q : C4) : C4 :=
  ⟨q.c0, q.c1+p.c0, q.c2+p.c1, q.c3+p.c2, q.c4+p.c3⟩

def pathDP : Nat → C4 × C4
  | 0 => (base0, base1)
  | n+1 => let (p,q) := pathDP n; (q, next p q)

set_option maxRecDepth 10000 in
set_option maxHeartbeats 0 in
theorem path_exact : (pathDP 129).1 = ⟨1,129,8128,333375,10009125⟩ := by decide

theorem gap_shift_values : pathFormula 129 2 = 8128 ∧
    pathFormula 129 3 = 333375 ∧ pathFormula 129 4 = 10009125 := by decide

-- B: 130-vertex path plus 12 isolates; A: independent 140 vertices.
-- h=141. For j=3,2,1 the A-uncovered counts scaled by 720/140!
-- are M4,30*M3,360*M2. For j=1 the B-uncovered case adds 720*I2.
def independentPairs : Nat := choose 142 2 - 129

def low : Nat := pathFormula 129 4
def middle : Nat := 30 * pathFormula 129 3
def high : Nat := 360 * pathFormula 129 2 + 720 * independentPairs

theorem order282_values : independentPairs = 9882 ∧
    low = 10009125 ∧ middle = 10001250 ∧ high = 10041120 := by decide

theorem order282_valley : low > middle ∧ high > middle := by decide

-- This is exactly the adjacent-triple obstruction for weak unimodality.
def Unimodal (f : Nat → Nat) (n : Nat) : Prop :=
  ∃ p ≤ n, (∀ i j, i ≤ j → j ≤ p → f i ≤ f j) ∧
    (∀ i j, p ≤ i → i ≤ j → j ≤ n → f j ≤ f i)

theorem strict_valley_not_unimodal {f : Nat → Nat} {n i : Nat}
    (hi : i+2 ≤ n) (hl : f (i+1) < f i) (hr : f (i+1) < f (i+2)) :
    ¬ Unimodal f n := by
  rintro ⟨p, hp, inc, dec⟩
  by_cases h : i+1 ≤ p
  · have := inc i (i+1) (by omega) h
    omega
  · have := dec (i+1) (i+2) (by omega) (by omega) hi
    omega

#print axioms uncoveredA_forces_allB
#print axioms maximal_iff
#print axioms coveredA_crosses
#print axioms partner_injective
#print axioms internalB_excludes_cross
#print axioms path_exact
#print axioms gap_shift_values
#print axioms order282_values
#print axioms order282_valley
#print axioms strict_valley_not_unimodal
end MaximalMatching24
