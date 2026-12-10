import Std

/-! Supporting exact algebra and arbitrary-alphabet edit argument. The real
binary-series / absolute-convergence bridge is proved in the manuscript. -/
namespace SectionNotPSums7

def UnitInterval (u : Rat) : Prop := 0 ≤ u ∧ u ≤ 1

def Section (x : Rat) : Prop :=
  ∃ (b : Bool) (u v : Rat), UnitInterval u ∧ UnitInterval v ∧
    u+v = (if b then 1 else 0) ∧ x = (if b then 1 else 0)+2*u+v

theorem exact_section (x : Rat) : Section x ↔ x=0 ∨ (2≤x ∧ x≤3) := by
  constructor
  · rintro ⟨b,u,v,⟨hu0,hu1⟩,⟨hv0,hv1⟩,hy,hx⟩
    cases b <;> simp at hy hx <;> grind
  · rintro (rfl | ⟨h0,h1⟩)
    · refine ⟨false,0,0,?_,?_,?_,?_⟩ <;> simp [UnitInterval] <;> grind
    · refine ⟨true,x-2,3-x,?_,?_,?_,?_⟩ <;> simp [UnitInterval] <;> grind

theorem isolated_zero : Section 0 ∧ ∀ x : Rat, Section x → -1 < x → x < 1 → x=0 := by
  constructor
  · exact (exact_section 0).2 (Or.inl rfl)
  · intro x hx hlo hhi
    have h := (exact_section x).1 hx
    grind

theorem non_singleton : Section 0 ∧ Section 2 ∧ (0 : Rat) ≠ 2 := by
  exact ⟨(exact_section 0).2 (Or.inl rfl),(exact_section 2).2 (Or.inr (by decide)),by decide⟩

-- A late edit is an actual stream, not a perturbation outside the alphabet.
def edit (s : Nat → P) (n : Nat) (p : P) : Nat → P :=
  fun k => if k=n then p else s k

theorem edit_at (s : Nat → P) (n : Nat) (p : P) : edit s n p n = p := by simp [edit]
theorem edit_elsewhere (s : Nat → P) (n k : Nat) (p : P) (h : k≠n) :
    edit s n p k = s k := by simp [edit,h]

theorem alternative (p q : P) (h : p ≠ q) (c : P) : ∃ d : P, d ≠ c := by
  classical
  by_cases hp : p=c
  · exact ⟨q,by intro hq; exact h (hp.trans hq.symm)⟩
  · exact ⟨p,hp⟩

-- Abstract exact statement for all streams and every neighborhood scale.
-- The single-edit equation for an absolutely convergent real P-sum gives
-- 'separates', and its uniform finite-alphabet tail bound gives 'shrinks'.
theorem no_isolated {P X : Type} (eval : (Nat → P) → X)
    (near : X → X → Nat → Prop) (p q : P) (hpq : p ≠ q)
    (separates : ∀ s n c, c ≠ s n → eval (edit s n c) ≠ eval s)
    (shrinks : ∀ s k, ∃ N : Nat, ∀ n : Nat, N ≤ n → ∀ c : P,
      near (eval (edit s n c)) (eval s) k) :
    ∀ x : X, (∃ s, eval s=x) → ∀ k : Nat,
      ∃ y : X, (∃ t, eval t=y) ∧ y≠x ∧ near y x k := by
  rintro x ⟨s,rfl⟩ k
  obtain ⟨N,hN⟩ := shrinks s k
  obtain ⟨c,hc⟩ := alternative p q hpq (s N)
  exact ⟨eval (edit s N c),⟨edit s N c,rfl⟩,separates s N c hc,hN N (Nat.le_refl N) c⟩

-- In a singleton alphabet, the entire range of the evaluation is a singleton.
theorem singleton_alphabet {P X : Type} (eval : (Nat → P) → X)
    (h : ∀ p q : P, p=q) (s t : Nat → P) : eval s=eval t := by
  congr
  funext n
  exact h (s n) (t n)

-- The actual rational section cannot equal the range of any such evaluation
-- with the stated late-edit properties. The choice of radius 1 is exact.
theorem section_obstruction {P : Type} (eval : (Nat → P) → Rat)
    (p q : P) (hpq : p≠q)
    (separates : ∀ s n c, c≠s n → eval (edit s n c)≠eval s)
    (shrinks : ∀ s : Nat → P, ∃ N : Nat, ∀ n : Nat, N≤n → ∀ c : P,
      eval s - 1 < eval (edit s n c) ∧ eval (edit s n c) < eval s + 1)
    (same : ∀ x : Rat, Section x ↔ ∃ s, eval s=x) : False := by
  have h := no_isolated eval (fun y x _ => x-1<y ∧ y<x+1) p q hpq separates
    (fun s _ => shrinks s)
  obtain ⟨y,hy,hne,hnear⟩ := h 0 ((same 0).1 isolated_zero.1) 0
  have he := isolated_zero.2 y ((same y).2 hy) (by grind) (by grind)
  exact hne he

#print axioms exact_section
#print axioms isolated_zero
#print axioms non_singleton
#print axioms edit_at
#print axioms edit_elsewhere
#print axioms alternative
#print axioms no_isolated
#print axioms singleton_alphabet
#print axioms section_obstruction
end SectionNotPSums7
