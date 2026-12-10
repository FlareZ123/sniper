import Std

namespace PresentableOracle36

/-- An abstract collection of admissible queries evaluated at an infinite
    sequence of distinct points. Separation is oriented, as on a set algebra. -/
structure QueryAlgebra (Q : Type) where
  mem : Q → Nat → Bool
  empty : Q
  union : Q → Q → Q
  inter : Q → Q → Q
  mem_empty : ∀ n, mem empty n = false
  mem_union : ∀ a b n, mem (union a b) n = (mem a n || mem b n)
  mem_inter : ∀ a b n, mem (inter a b) n = (mem a n && mem b n)
  separates : ∀ x y : Nat, x ≠ y → ∃ a, mem a x = false ∧ mem a y = true

def Unbounded (P : Nat → Prop) : Prop := ∀ n, ∃ k, n ≤ k ∧ P k

/-- A finite Boolean partition of an unbounded set has an unbounded cell. -/
theorem split_unbounded (P : Nat → Prop) (b : Nat → Bool) (h : Unbounded P) :
    Unbounded (fun n => P n ∧ b n = true) ∨
    Unbounded (fun n => P n ∧ b n = false) := by
  classical
  by_cases ht : Unbounded (fun n => P n ∧ b n = true)
  · exact Or.inl ht
  · right
    unfold Unbounded at ht ⊢
    obtain ⟨N, hN⟩ := Classical.not_forall.mp ht
    intro n
    obtain ⟨k, hk, hp⟩ := h (max N n)
    refine ⟨k, by omega, hp, ?_⟩
    cases hb : b k with
    | false => rfl
    | true => exact False.elim (hN ⟨k, by omega, hp, hb⟩)

/-- Every finite list of point queries has two distinct indistinguishable points. -/
theorem finite_twins (qs : List (Nat → Bool)) (P : Nat → Prop) (h : Unbounded P) :
    ∃ x y, x < y ∧ P x ∧ P y ∧ ∀ q ∈ qs, q x = q y := by
  induction qs generalizing P with
  | nil =>
    obtain ⟨x, _, hx⟩ := h 0
    obtain ⟨y, hy, hpy⟩ := h (x+1)
    exact ⟨x,y,by omega,hx,hpy,by simp⟩
  | cons b bs ih =>
    rcases split_unbounded P b h with ht | hf
    · obtain ⟨x,y,hxy,⟨hx,hbx⟩,⟨hy,hby⟩,he⟩ := ih _ ht
      refine ⟨x,y,hxy,hx,hy,?_⟩
      intro q hq
      simp only [List.mem_cons] at hq
      rcases hq with hq | hq
      · subst q; rw [hbx,hby]
      · exact he q hq
    · obtain ⟨x,y,hxy,⟨hx,hbx⟩,⟨hy,hby⟩,he⟩ := ih _ hf
      refine ⟨x,y,hxy,hx,hy,?_⟩
      intro q hq
      simp only [List.mem_cons] at hq
      rcases hq with hq | hq
      · subst q; rw [hbx,hby]
      · exact he q hq

def bitInt (b : Bool) : Int := if b then 1 else 0

def pairOracle {Q : Type} (A : QueryAlgebra Q) (x y : Nat) (q : Q) : Int :=
  bitInt (A.mem q x) - bitInt (A.mem q y)

def Admissible {Q : Type} (A : QueryAlgebra Q) (f : Q → Int) : Prop :=
  f A.empty = 0 ∧
  (∀ a, -1 ≤ f a ∧ f a ≤ 1) ∧
  (∀ a b, f (A.union a b) + f (A.inter a b) = f a + f b)

theorem pairOracle_admissible {Q : Type} (A : QueryAlgebra Q) (x y : Nat) :
    Admissible A (pairOracle A x y) := by
  refine ⟨?_, ?_, ?_⟩
  · simp [pairOracle, A.mem_empty]
  · intro a; unfold pairOracle bitInt
    cases A.mem a x <;> cases A.mem a y <;> decide
  · intro a b
    unfold pairOracle bitInt
    rw [A.mem_union, A.mem_union, A.mem_inter, A.mem_inter]
    cases A.mem a x <;> cases A.mem a y <;>
      cases A.mem b x <;> cases A.mem b y <;> decide

theorem zeroOracle_admissible {Q : Type} (A : QueryAlgebra Q) :
    Admissible A (fun _ => 0) := by
  simp [Admissible]

/-- An arbitrary deterministic adaptive value-oracle machine. Its state can
    encode unbounded internal computation and the accuracy request. We assume
    only a finite execution on the zero oracle, not a uniform query bound. -/
structure Machine (Q S : Type) where
  action : S → Sum Q Q  -- query on the left, halt with answer on the right
  advance : S → Int → S

inductive Run {Q S : Type} (M : Machine Q S) (f : Q → Int) :
    S → List Q → Q → Prop
  | halt {s a} : M.action s = Sum.inr a → Run M f s [] a
  | query {s a qs out} : M.action s = Sum.inl a →
      Run M f (M.advance s (f a)) qs out → Run M f s (a :: qs) out

/-- Oracle indistinguishability for the actual finite adaptive execution. -/
theorem run_transfer {Q S : Type} {M : Machine Q S} {f g : Q → Int}
    {s : S} {qs : List Q} {out : Q} (h : Run M f s qs out)
    (agree : ∀ q ∈ qs, f q = g q) : Run M g s qs out := by
  induction h with
  | halt ha => exact Run.halt ha
  | @query s a qs out ha hr ih =>
    have he := agree a (by simp)
    apply Run.query ha
    rw [← he]
    exact ih (fun q hq => agree q (by simp [hq]))

/-- Complete adversarial theorem: if the machine terminates on the zero oracle,
    some bounded modular oracle has exactly that execution and output value 0,
    but has an attained minimum -1. -/
theorem adversary {Q S : Type} (A : QueryAlgebra Q) (M : Machine Q S)
    (s : S) (qs : List Q) (out : Q) (h : Run M (fun _ => 0) s qs out) :
    ∃ f : Q → Int, Admissible A f ∧ Run M f s qs out ∧
      f out = 0 ∧ (∃ q, f q = -1) := by
  have hu : Unbounded (fun _ => True) := fun n => ⟨n, Nat.le_refl _, trivial⟩
  obtain ⟨x,y,hxy,_,_,he⟩ := finite_twins ((out :: qs).map A.mem) _ hu
  have hz : ∀ q ∈ out :: qs, pairOracle A x y q = 0 := by
    intro q hq
    have hb := he (A.mem q) (List.mem_map.mpr ⟨q,hq,rfl⟩)
    simp [pairOracle, hb]
  refine ⟨pairOracle A x y, pairOracle_admissible A x y, ?_, hz out (by simp), ?_⟩
  · apply run_transfer h
    intro q hq; symm; exact hz q (by simp [hq])
  · obtain ⟨q,hx,hy⟩ := A.separates x y (by omega)
    exact ⟨q, by simp [pairOracle, bitInt, hx, hy]⟩

/-- No deterministic algorithm with finite zero-oracle execution can guarantee
    any error strictly below 1 on this normalized bounded modular subclass. -/
theorem no_approximation {Q S : Type} (A : QueryAlgebra Q) (M : Machine Q S)
    (s : S) (eps : Rat) (he : eps < 1)
    (ht : ∃ qs out, Run M (fun _ => 0) s qs out) :
    ¬ (∀ f, Admissible A f → ∀ qs out, Run M f s qs out →
      ∀ q, (f out : Rat) ≤ (f q : Rat) + eps) := by
  intro hc
  obtain ⟨qs,out,hr⟩ := ht
  obtain ⟨f,hf,hr',hz,q,hq⟩ := adversary A M s qs out hr
  have hbad := hc f hf qs out hr' q
  rw [hz,hq] at hbad
  grind

/-- Finite weighted pair version of the balancing-density construction. A cell
    of weight w contributes +w on its first half and -w on its second. -/
def balancedValue (cells : List (Rat × Bool × Bool)) : Rat :=
  (cells.map fun (w,b,c) => w * ((if b then 1 else 0) - (if c then 1 else 0))).sum

def totalWeight (cells : List (Rat × Bool × Bool)) : Rat := (cells.map Prod.fst).sum

theorem balanced_zero (cells : List (Rat × Bool × Bool))
    (h : ∀ c ∈ cells, c.2.1 = c.2.2) : balancedValue cells = 0 := by
  induction cells with
  | nil => rfl
  | cons c cs ih =>
    have he := h c (by simp)
    have ht := ih (fun x hx => h x (by simp [hx]))
    simp [balancedValue] at ht ⊢
    rcases c with ⟨w,b,d⟩
    dsimp at he ⊢
    subst d
    cases b <;> simp [ht] <;> grind

theorem balanced_negative (cells : List (Rat × Bool × Bool))
    (h : ∀ c ∈ cells, c.2.1 = false ∧ c.2.2 = true) :
    balancedValue cells = -totalWeight cells := by
  induction cells with
  | nil => rfl
  | cons c cs ih =>
    obtain ⟨hb,hd⟩ := h c (by simp)
    have ht := ih (fun x hx => h x (by simp [hx]))
    rcases c with ⟨w,b,d⟩
    dsimp at hb hd
    subst b; subst d
    simp [balancedValue, totalWeight] at ht ⊢
    grind

#print axioms split_unbounded
#print axioms finite_twins
#print axioms pairOracle_admissible
#print axioms run_transfer
#print axioms adversary
#print axioms no_approximation
#print axioms balanced_zero
#print axioms balanced_negative

end PresentableOracle36
