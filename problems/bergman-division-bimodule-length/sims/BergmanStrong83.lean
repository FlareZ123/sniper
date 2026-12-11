import Std

/-! Independent formal cores for Bergman's recursive strength problem.
   No mathlib dependency. The incidence argument is parameterized by
   the elementary subspace-quotient identities stated in the paper.
   The finite F_3 and F_2 examples are checked by kernel reduction. -/
namespace Bergman83

universe u v

def Three {X : Type u} (p : X → Prop) : Prop :=
  ∃ a b c, p a ∧ p b ∧ p c ∧ a ≠ b ∧ a ≠ c ∧ b ≠ c

theorem three_avoid_two {X : Type u} (p : X → Prop) (x y : X)
    (h : Three p) : ∃ z, p z ∧ z ≠ x ∧ z ≠ y := by
  classical
  obtain ⟨a,b,c,ha,hb,hc,hab,hac,hbc⟩ := h
  by_cases hax : a = x
  · by_cases hby : b = y
    · exact ⟨c,hc,fun h => hac (hax.trans h.symm),fun h => hbc (hby.trans h.symm)⟩
    · exact ⟨b,hb,fun h => hab (hax.trans h.symm),hby⟩
  · by_cases hay : a = y
    · by_cases hbx : b = x
      · exact ⟨c,hc,fun h => hbc (hbx.trans h.symm),fun h => hac (hay.trans h.symm)⟩
      · exact ⟨b,hb,hbx,fun h => hab (hay.trans h.symm)⟩
    · exact ⟨a,ha,hax,hay⟩

theorem three_map {X : Type u} {Y : Type v} {p : X → Prop} {r : Y → Prop}
    (f : X → Y) (h : Three p)
    (map : ∀ x, p x → r (f x))
    (inj : ∀ x y, p x → p y → f x = f y → x = y) : Three r := by
  obtain ⟨a,b,c,ha,hb,hc,hab,hac,hbc⟩ := h
  exact ⟨f a,f b,f c,map a ha,map b hb,map c hc,
    fun e => hab (inj a b ha hb e),fun e => hac (inj a c ha hc e),
    fun e => hbc (inj b c hb hc e)⟩

-- P d is the type of d-dimensional subspaces. Incidence is containment.
abbrev Inc (P : Nat → Type u) := (i j : Nat) → P i → P j → Prop

-- The zero-indexed parameter is dimension minus one. The recursion
-- is exactly the source's >2 good intermediate subspaces condition.
def good {P : Nat → Type u} (inc : Inc P) (wit : P 1 → Prop) :
    (n : Nat) → P (n+1) → Prop
  | 0, U => wit U
  | n+1, U => ∀ K : P n, inc n (n+2) K U →
      Three (fun H : P (n+1) => inc n (n+1) K H ∧ inc (n+1) (n+2) H U ∧ good inc wit n H)

-- The projection data are the usual elementary identities for
-- subspaces containing L under V → V/L. The rank-two assumptions
-- say that the only disallowed witness lines are L and U∩H0.
structure QuotientData {P : Nat → Type u} {Q : Nat → Type v}
    (ip : Inc P) (iq : Inc Q) (w : P 1 → Prop) (wq : Q 1 → Prop) where
  q : (d : Nat) → P (d+1) → Q d
  containsL : (d : Nat) → P d → Prop
  L : P 1
  zero : P 0
  zeroBelow : ∀ U : P 2, ip 0 2 zero U
  cut : P 2 → P 1
  baseWitness : ∀ (U : P 2) (v : P 1), containsL 2 U → ip 1 2 v U →
    w v → v ≠ L → v ≠ cut U → wq (q 1 U)
  liftTest : ∀ (n : Nat) (U : P (n+3)), containsL (n+3) U →
    ∀ K : Q n, iq n (n+2) K (q (n+2) U) →
      ∃ T : P (n+1), ip (n+1) (n+3) T U ∧
        ∀ H : P (n+2), ip (n+1) (n+2) T H → ip (n+2) (n+3) H U →
          containsL (n+2) H ∧ iq n (n+1) K (q (n+1) H) ∧ iq (n+1) (n+2) (q (n+1) H) (q (n+2) U)
  injective : ∀ (d : Nat) (X Y : P (d+1)), containsL (d+1) X → containsL (d+1) Y →
    q d X = q d Y → X = Y

-- Actual recursive preservation theorem: project only witness lines
-- outside H0 and L, where L is not contained in H0. The mathematical
-- interpretation of the interface is proved separately by quotient
-- linear algebra, for left or right vector spaces over division rings.
theorem good_project {P : Nat → Type u} {Q : Nat → Type v}
    {ip : Inc P} {iq : Inc Q} {w : P 1 → Prop} {wq : Q 1 → Prop}
    (D : QuotientData ip iq w wq) :
    ∀ (n : Nat) (U : P (n+2)), D.containsL (n+2) U → good ip w (n+1) U →
      good iq wq n (D.q (n+1) U) := by
  intro n
  induction n with
  | zero =>
    intro U hL h
    have H := h D.zero (D.zeroBelow U)
    obtain ⟨v,hv,hnL,hnCut⟩ := three_avoid_two _ D.L (D.cut U) H
    exact D.baseWitness U v hL hv.2.1 hv.2.2 hnL hnCut
  | succ n ih =>
    intro U hL h
    intro K hK
    obtain ⟨T,hTU,lift⟩ := D.liftTest n U hL K hK
    have hthree := h T hTU
    apply three_map (fun H : P (n+2) => D.q (n+1) H) hthree
    · intro H hh
      obtain ⟨hHL,hKH,hHU⟩ := lift H hh.1 hh.2.1
      exact ⟨hKH,hHU,ih H hHL hh.2.2⟩
    · intro X Y hx hy e
      exact D.injective (n+1) X Y (lift X hx.1 hx.2.1).1 (lift Y hy.1 hy.2.1).1 e

-- Abstract composition-length induction. P records the two witness
-- conditions for a bimodule of length a with the indicated dimensions.
-- The direct branch is the restriction to a line; the reduction branch
-- has complementary restriction/quotient and a length-two kernel.
theorem length_bound (P : Nat → Nat → Nat → Prop)
    (baseL : ∀ n a, P 1 (n+1) a → n+1 ≤ a)
    (baseR : ∀ m a, P (m+1) 1 a → m+1 ≤ a)
    (step : ∀ m n a, P (m+2) (n+2) a →
      m+n+3 ≤ a ∨ ∃ b, P (m+1) (n+1) b ∧ b+2 ≤ a) :
    ∀ m n a, P (m+1) (n+1) a → m+n+1 ≤ a := by
  intro m
  induction m with
  | zero =>
    intro n a h
    simpa using baseL n a h
  | succ m ih =>
    intro n a h
    cases n with
    | zero => simpa using baseR (m+1) a h
    | succ n =>
      rcases step m n a h with hd | ⟨b,hb,hba⟩
      · omega
      · have hbnd := ih n b hb
        omega

-- Finite F3 tensor checks. Vector digits are field elements 0,1,2.
def digit3 (v i : Nat) := v / (3^i) % 3

def outer3 (v w i j : Nat) := (digit3 v i * digit3 w j) % 3

def diagWitness (v : Fin 9) : Prop :=
  v.val ≠ 0 ∧ ∃ w : Fin 9, w.val ≠ 0 ∧
    outer3 v.val w.val 0 1 = 0 ∧ outer3 v.val w.val 1 0 = 0

instance (v : Fin 9) : Decidable (diagWitness v) := by
  unfold diagWitness
  infer_instance

-- Exactly two projective lines among the four in F3^2 are witnesses.
def projective2 (p : Fin 4) : Fin 9 :=
  if p.val = 0 then 1 else if p.val = 1 then 3 else
  if p.val = 2 then 4 else 7

theorem diag_witness_exact : ∀ v : Fin 9,
    diagWitness v ↔ v.val = 1 ∨ v.val = 2 ∨ v.val = 3 ∨ v.val = 6 := by decide

theorem diagonal_recursive_one_counterexample :
    (∀ p : Fin 4, diagWitness (projective2 p) ↔ p.val < 2) ∧
    1 < 2 ∧ ¬ (2+2-1 ≤ 2) := by decide

-- For Sym_3(F3), nonzero rank-one tensors are symmetric iff the
-- two factor vectors are proportional. Check all 26^2 nonzero pairs.
def symmetric3 (v w : Fin 27) : Prop :=
  ∀ i j : Fin 3, outer3 v.val w.val i.val j.val =
    outer3 v.val w.val j.val i.val

def scalarTwice3 (v w : Fin 27) : Prop :=
  ∀ i : Fin 3, digit3 w.val i.val = (2 * digit3 v.val i.val) % 3

instance (v w : Fin 27) : Decidable (symmetric3 v w) := by
  unfold symmetric3
  infer_instance

instance (v w : Fin 27) : Decidable (scalarTwice3 v w) := by
  unfold scalarTwice3
  infer_instance

set_option maxHeartbeats 0 in
set_option maxRecDepth 10000 in
theorem symmetric_rank_one_exact : ∀ v w : Fin 27,
    v.val ≠ 0 → w.val ≠ 0 → (symmetric3 v w ↔ (v = w ∨ scalarTwice3 v w)) := by decide

-- Fano plane lines are the kernels of nonzero F2-linear forms. Points
-- and forms are the seven nonzero bit vectors, numbered 1,...,7.
def bit (v i : Nat) := v / 2^i % 2

def dot2 (a b : Nat) : Nat :=
  (bit a 0 * bit b 0 + bit a 1 * bit b 1 + bit a 2 * bit b 2) % 2

def incident (l p : Fin 7) : Bool := dot2 (l.val+1) (p.val+1) == 0

def allPoints : Fin 7 → Bool := fun _ => true

def colorA (p : Fin 7) : Bool := [2,3,4,6].contains (p.val+1)
def colorB (p : Fin 7) : Bool := !colorA p

def lineCount (W : Fin 7 → Bool) (l : Fin 7) : Nat :=
  (List.ofFn (fun p : Fin 7 => W p && incident l p)).count true

def goodLinesThrough (N : Nat) (W : Fin 7 → Bool) (p : Fin 7) : Nat :=
  (List.ofFn (fun l : Fin 7 => incident l p && (lineCount W l > N))).count true

def fanoStrong (N : Nat) (W : Fin 7 → Bool) : Prop :=
  ∀ p : Fin 7, goodLinesThrough N W p > N

instance (N : Nat) (W : Fin 7 → Bool) : Decidable (fanoStrong N W) := by
  unfold fanoStrong
  infer_instance

theorem fano_incidence : (∀ l : Fin 7, lineCount allPoints l = 3) ∧
    (∀ p : Fin 7, goodLinesThrough 2 allPoints p = 3) := by decide

theorem fano_union_counterexample :
    (∀ p : Fin 7, allPoints p = (colorA p || colorB p)) ∧
    fanoStrong 2 allPoints ∧ ¬ fanoStrong 1 colorA ∧ ¬ fanoStrong 1 colorB := by decide

theorem fano_bad_points : goodLinesThrough 1 colorA 0 = 1 ∧
    goodLinesThrough 1 colorB 1 = 1 := by decide

#print axioms three_avoid_two
#print axioms three_map
#print axioms good_project
#print axioms length_bound
#print axioms diag_witness_exact
#print axioms diagonal_recursive_one_counterexample
#print axioms symmetric_rank_one_exact
#print axioms fano_incidence
#print axioms fano_union_counterexample
#print axioms fano_bad_points

end Bergman83
