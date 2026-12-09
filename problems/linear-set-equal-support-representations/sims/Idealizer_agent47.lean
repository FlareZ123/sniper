import Std

/-! Abstract finite-field coefficient lemmas for extensions of an adjacent
Gabidulin pencil. The manuscript proves the coefficient model and uses the
finite-field fixed-subfield theorem for the cyclic Galois group. -/
namespace Sniper47Idealizer
open Lean.Grind
variable {F : Type} [Field F]

def TailRel (n : Nat) (c : Nat → F) (s : F → F) (a b : F) : Prop :=
  ∀ i, 3 ≤ i → i < n → a * c i + b * s (c (i-1)) = 0

def LeftEndpoint (n : Nat) (c : Nat → F) : Prop :=
  c 2 ≠ 0 ∧ ∀ i, 3 ≤ i → i < n → c i = 0

def RightEndpoint (n : Nat) (c : Nat → F) : Prop :=
  c (n-1) ≠ 0 ∧ ∀ i, 2 ≤ i → i+1 < n → c i = 0

def Progression (n : Nat) (c : Nat → F) (s : F → F) : Prop :=
  (∀ i, 2 ≤ i → i < n → c i ≠ 0) ∧
  ∃ t, t ≠ 0 ∧ ∀ i, 3 ≤ i → i < n → c i = t * s (c (i-1))

theorem tail_overlap_classification (n : Nat) (hn : 4 ≤ n)
    (c : Nat → F) (s : F → F) (s0 : s 0 = 0)
    (si : ∀ {x y}, s x = s y → x = y)
    (hc : ∃ i, 2 ≤ i ∧ i < n ∧ c i ≠ 0) :
    (∃ a b, (a ≠ 0 ∨ b ≠ 0) ∧ TailRel n c s a b) ↔
    LeftEndpoint n c ∨ RightEndpoint n c ∨ Progression n c s := by
  constructor
  · intro ⟨a,b,hnz,h⟩
    by_cases ha : a=0
    · have hb : b ≠ 0 := hnz.resolve_left (by simp [ha])
      have hz : ∀ i, 2 ≤ i → i+1 < n → c i=0 := by
        intro i hi hin
        have he := h (i+1) (by omega) hin
        have he' : b * s (c i)=0 := by
          have hidx : i+1-1=i := by omega
          rw [hidx] at he
          grind
        have hs : s (c i)=0 := (Field.of_mul_eq_zero he').resolve_left hb
        exact si (hs.trans s0.symm)
      right;left;refine ⟨?_,hz⟩
      obtain ⟨i,hi,hin,hne⟩ := hc
      have heq : i=n-1 := by
        apply Classical.byContradiction
        intro hn'
        exact hne (hz i hi (by omega))
      simpa [heq] using hne
    · by_cases hb : b=0
      · have hz : ∀ i, 3 ≤ i → i<n → c i=0 := by
          intro i hi hin
          have he := h i hi hin
          have he' : a*c i=0 := by grind
          exact (Field.of_mul_eq_zero he').resolve_left ha
        left;refine ⟨?_,hz⟩
        obtain ⟨i,hi,hin,hne⟩ := hc
        have heq : i=2 := by
          apply Classical.byContradiction
          intro hn'
          exact hne (hz i (by omega) hin)
        simpa [heq] using hne
      · let t := -b/a
        have ht : t ≠ 0 := by dsimp [t];grind
        have hr : ∀ i, 3 ≤ i → i<n → c i=t*s (c (i-1)) := by
          intro i hi hin
          have he := h i hi hin
          dsimp [t];grind
        have he : ∀ i, 3 ≤ i → i<n → (c i=0 ↔ c (i-1)=0) := by
          intro i hi hin
          rw [hr i hi hin]
          constructor
          · intro hz
            have hs := (Field.of_mul_eq_zero hz).resolve_left ht
            exact si (hs.trans s0.symm)
          · intro hz; rw [hz,s0];grind
        have heall : ∀ i, 2 ≤ i → i<n → (c i=0 ↔ c 2=0) := by
          intro i
          induction i using Nat.strongRecOn with
          | ind i ih =>
            intro hi hin
            by_cases h2 : i=2
            · subst i;exact Iff.rfl
            · exact (he i (by omega) hin).trans (ih (i-1) (by omega) (by omega) (by omega))
        obtain ⟨i,hi,hin,hne⟩ := hc
        have h2 : c 2 ≠ 0 := fun h0 => hne ((heall i hi hin).mpr h0)
        right;right;exact ⟨fun j hj hjn h0 => h2 ((heall j hj hjn).mp h0), t,ht,hr⟩
  · intro h
    rcases h with h|h|h
    · exact ⟨1,0,Or.inl (by grind), fun i hi hin => by rw [h.2 i hi hin];grind⟩
    · exact ⟨0,1,Or.inr (by grind), fun i hi hin => by
        rw [h.2 (i-1) (by omega) (by omega),s0];grind⟩
    · obtain ⟨_,t,ht,hr⟩ := h
      exact ⟨1,-t,Or.inl (by grind),fun i hi hin => by rw [hr i hi hin];grind⟩

-- A scalar belongs to the right idealizer iff all its Frobenius values
-- on the nonzero support agree. This checks exact coefficient cancellation.
theorem scalar_support_iff (n : Nat) (c a : Nat → F) (j : Nat)
    (hj : 2 ≤ j) (hjn : j < n) (hcj : c j ≠ 0) :
    (∃ m, ∀ i, 2 ≤ i → i < n → c i*a i=m*c i) ↔
    (∀ i, 2 ≤ i → i < n → c i≠0 → a i=a j) := by
  constructor
  · intro ⟨m,hm⟩ i hi hin hci
    have he := hm j hj hjn
    have h1 := hm i hi hin
    have he' : c j*(a j-m)=0 := by grind
    have h1' : c i*(a i-m)=0 := by grind
    have h2 := (Field.of_mul_eq_zero he').resolve_left hcj
    have h3 := (Field.of_mul_eq_zero h1').resolve_left hci
    grind
  · intro h
    refine ⟨a j,fun i hi hin => ?_⟩
    by_cases hc : c i=0
    · rw [hc];grind
    · rw [h i hi hin hc];grind

-- The interpolation contradiction used to show that the full left idealizer
-- of an MRD extension with an adjacent pencil contains only invertible maps.
-- This is the numerical kernel/rank part, after three-point interpolation.
theorem left_nonunit_contradiction (n rL kL rg : Nat)
    (hn : 5 ≤ n) (hr : n-2 ≤ rL) (hnull : rL+kL=n)
    (hgr : n-2 ≤ rg) (him : rg ≤ kL) : False := by omega

-- Nonzero equation s(T(x))-lambda*T(x)=gamma*x forces injectivity,
-- including all characteristics, no finite enumeration.
theorem progression_injective (s T : F → F) (l g : F) (hg : g≠0)
    (h : ∀ x, s (T x)-l*T x=g*x) : Function.Injective T := by
  intro x y he
  have hx := h x
  have hy := h y
  rw [he] at hx
  have he' : g*(x-y)=0 := by grind
  have hxy := (Field.of_mul_eq_zero he').resolve_left hg
  grind

-- Once two consecutive output shifts of the constructed map remain in the
-- code and the norm obstruction is nonzero, its three Moore vectors span
-- the original extension. This identity gives the required scalar x.
theorem progression_residual (a l N : F) (hN : N ≠ 0) (ha : a ≠ 0)
    (hl : l ≠ 0) : l*a/N-l*a=0 ↔ N=1 := by
  constructor
  · intro h
    have hx : (l*a)*(1-N)=0 := by grind
    have hn : l*a≠0 := by grind
    have he := (Field.of_mul_eq_zero hx).resolve_left hn
    grind
  · intro h;subst N;grind

#print axioms tail_overlap_classification
#print axioms scalar_support_iff
#print axioms left_nonunit_contradiction
#print axioms progression_injective
#print axioms progression_residual
end Sniper47Idealizer
