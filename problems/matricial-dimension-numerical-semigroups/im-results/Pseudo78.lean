import Std

namespace Sniper.Agent78.Pseudo

def AddMonoid (S : Nat → Prop) : Prop := S 0 ∧ ∀ a b, S a → S b → S (a+b)
def Multiplicity (S : Nat → Prop) (m : Nat) : Prop :=
  0 < m ∧ S m ∧ ∀ n, 0<n → n<m → ¬ S n
def FrobeniusAt (S : Nat → Prop) (F : Nat) : Prop :=
  ¬ S F ∧ ∀ n, F<n → S n
def Pseudosymmetric (S : Nat → Prop) (F : Nat) : Prop :=
  F%2=0 ∧ ∀ x, x≤F → ¬ S x → x=F/2 ∨ S (F-x)
def MiddleFamily (m n : Nat) : Prop :=
  n=0 ∨ (m≤n ∧ n≤2*m-3) ∨ 2*m-1≤n

/-- Source range m<c<=2m, with c=F+1; no extra assumption on the genus. -/
theorem exact_family {S : Nat → Prop} {m F : Nat}
    (hs : AddMonoid S) (hm : Multiplicity S m) (hf : FrobeniusAt S F)
    (hp : Pseudosymmetric S F) (hr : m<F+1 ∧ F+1≤2*m) :
    F=2*m-2 ∧ 3≤m ∧ ∀ n, S n ↔ MiddleFamily m n := by
  have hmpos := hm.1
  have hr1 := hr.1
  have hr2 := hr.2
  have hmf : m<F := by
    have hne : m≠F := fun e => hf.1 (e ▸ hm.2.1)
    omega
  let h := F/2
  have hF : F=2*h := by
    dsimp [h]
    have he := hp.1
    omega
  have hpos : 2≤h := by
    by_cases hn : 2≤h
    · exact hn
    · exfalso
      have hh : h≤1 := by omega
      have he : F=2 := by omega
      have hm1 : m=1 := by omega
      have h1 : S 1 := by simpa [hm1] using hm.2.1
      have h2 : S 2 := hs.2 1 1 h1 h1
      exact hf.1 (by simpa [he] using h2)
  have hlt : h<m := by omega
  have hprev : ¬ S (h-1) := hm.2.2 _ (by omega) (by omega)
  have hcomp := hp.2 (h-1) (by omega) hprev
  have hneq : h-1 ≠ F/2 := by dsimp [h] at *; omega
  have hplus : S (h+1) := by
    have he : F-(h-1)=h+1 := by omega
    rw [←he]
    exact hcomp.resolve_left hneq
  have hme : m=h+1 := by
    by_cases hlt' : h+1<m
    · exact False.elim (hm.2.2 _ (by omega) hlt' hplus)
    · omega
  refine ⟨by omega, by omega, ?_⟩
  intro n
  constructor
  · intro hn
    by_cases hz : n=0
    · exact Or.inl hz
    · have hmn : m≤n := by
        by_cases hlt' : n<m
        · exact False.elim (hm.2.2 n (by omega) hlt' hn)
        · omega
      have hne : n≠F := fun e => hf.1 (e ▸ hn)
      unfold MiddleFamily
      omega
  · intro hmem
    rcases hmem with hz | ⟨hl,hu⟩ | ht
    · simpa [hz] using hs.1
    · have hg : ¬ S (F-n) := hm.2.2 _ (by omega) (by omega)
      have hc := hp.2 (F-n) (by omega) hg
      have hneq' : F-n ≠ F/2 := by dsimp [h] at *; omega
      have he : F-(F-n)=n := by omega
      rw [←he]
      exact hc.resolve_left hneq'
    · exact hf.2 n (by omega)

/-- Diagonal order basis exponents in Z[z]/(1+z+...+z^(m-1)). -/
def Weight (m i : Nat) : Nat :=
  if i=0 then 0 else if i=m-2 then 2*m-1 else m+i

/-- A nonzero entry of multiplication by z^n in the power basis:
    the residue m-1 expands to minus the sum of all m-1 basis vectors. -/
def Support (m n i j : Nat) : Prop :=
  (j+n)%m=i ∨ (j+n)%m=m-1

def AllIntegralWeights (m n : Nat) : Prop :=
  ∀ i j, i<m-1 → j<m-1 → Support m n i j → Weight m i≤n+Weight m j

theorem weight_bound {m i : Nat} (hm : 3≤m) (hi : i<m-1) : Weight m i≤2*m-1 := by
  unfold Weight
  split
  · omega
  · split <;> omega

theorem positive_weight {m i : Nat} (hm : 3≤m) (hi : 0<i) (hj : i<m-1) : m+1≤Weight m i := by
  unfold Weight
  split
  · omega
  · split <;> omega

theorem literal_matrix_weights {m n : Nat} (hm : 3≤m) :
    AllIntegralWeights m n ↔ MiddleFamily m n := by
  constructor
  · intro h
    by_cases hz : n=0
    · exact Or.inl hz
    · have hn : m≤n := by
        by_cases hlt : n<m
        · have hres : (0+n)%m=n := by simpa using Nat.mod_eq_of_lt hlt
          by_cases hlast : n=m-1
          · have hs : Support m n (m-2) 0 := Or.inr (hres.trans hlast)
            have hw := h (m-2) 0 (by omega) (by omega) hs
            unfold Weight at hw
            simp [show m-2≠0 by omega] at hw
            omega
          · have hs : Support m n n 0 := Or.inl hres
            have hw := h n 0 (by omega) (by omega) hs
            simp [Weight,hz] at hw
            split at hw <;> omega
        · omega
      have hne : n≠2*m-2 := by
        intro he
        have hres : (0+n)%m=m-2 := by
          rw [he, Nat.zero_add, Nat.mod_eq_sub_mod (by omega), show 2*m-2-m=m-2 by omega, Nat.mod_eq_of_lt (by omega)]
        have hw := h (m-2) 0 (by omega) (by omega) (Or.inl hres)
        simp [Weight,show m-2≠0 by omega] at hw
        omega
      unfold MiddleFamily
      omega
  · intro hn i j hi hj hs
    rcases hn with hz | ⟨hl,hu⟩ | ht
    · subst n
      unfold Support at hs
      rw [Nat.add_zero, Nat.mod_eq_of_lt (by omega)] at hs
      rcases hs with he | he
      · simp [he]
      · omega
    · by_cases hjz : j=0
      · subst j
        have hres : (0+n)%m=n-m := by
          rw [Nat.zero_add, Nat.mod_eq_sub_mod hl, Nat.mod_eq_of_lt (by omega)]
        unfold Support at hs
        rw [hres] at hs
        rcases hs with he | he
        · have hne : i≠m-2 := by omega
          simp [Weight,hne]
          split <;> omega
        · omega
      · have hb := weight_bound hm hi
        have hjb := positive_weight hm (by omega : 0<j) hj
        omega
    · have hb := weight_bound hm hi
      omega

/-- Compose exact source hypotheses with the literal exponent test for the explicit
    (m-1)-dimensional diagonal-basis cyclotomic construction. -/
theorem source_iff_weighted_entries {S : Nat → Prop} {m F : Nat}
    (hs : AddMonoid S) (hm : Multiplicity S m) (hf : FrobeniusAt S F)
    (hp : Pseudosymmetric S F) (hr : m<F+1 ∧ F+1≤2*m) :
    ∀ n, S n ↔ AllIntegralWeights m n := by
  have ⟨_,h3,hfam⟩ := exact_family hs hm hf hp hr
  intro n
  exact (hfam n).trans (literal_matrix_weights h3).symm

/-- The arithmetic lower-bound bridge: a realization of dimension d with the
    Cayley-Hamilton consecutive-run property must have d >= m-1. -/
theorem lower_from_run {m d : Nat} (hm : 3≤m) (hd : 0<d)
    (hrun : ∀ a, (∀ k, k<d → MiddleFamily m (a+k)) → MiddleFamily m (a+d)) :
    m-1≤d := by
  by_cases hb : m-1≤d
  · exact hb
  · have hs : ∀ k, k<d → MiddleFamily m ((2*m-2-d)+k) := by
      intro k hk
      exact Or.inr (Or.inl ⟨by omega,by omega⟩)
    have ht := hrun (2*m-2-d) hs
    unfold MiddleFamily at ht
    omega

/-- The explicit family itself satisfies the defining additive and
    pseudosymmetry conditions. -/
theorem family_properties {m : Nat} (hm : 3≤m) :
    AddMonoid (MiddleFamily m) ∧ Multiplicity (MiddleFamily m) m ∧
    FrobeniusAt (MiddleFamily m) (2*m-2) ∧
    Pseudosymmetric (MiddleFamily m) (2*m-2) := by
  refine ⟨?_,?_,?_,?_⟩
  · refine ⟨Or.inl rfl,?_⟩
    intro a b ha hb
    rcases ha with hz | ha | ha
    · simpa [hz] using hb
    · rcases hb with hz | hb | hb
      · rw [hz, Nat.add_zero]; exact Or.inr (Or.inl ha)
      · exact Or.inr (Or.inr (by omega))
      · exact Or.inr (Or.inr (by omega))
    · exact Or.inr (Or.inr (by omega))
  · refine ⟨by omega,Or.inr (Or.inl ⟨by omega,by omega⟩),?_⟩
    intro n hp hn hmem
    unfold MiddleFamily at hmem
    omega
  · refine ⟨?_,?_⟩
    · intro hmem
      unfold MiddleFamily at hmem
      omega
    · intro n hn
      exact Or.inr (Or.inr (by omega))
  · refine ⟨by omega,?_⟩
    intro x hx hgap
    by_cases hz : x=2*m-2
    · exact Or.inr (Or.inl (by omega))
    · by_cases hh : x=m-1
      · exact Or.inl (by omega)
      · have hx' : 0<x ∧ x<m-1 := by
          unfold MiddleFamily at hgap
          omega
        exact Or.inr (Or.inr (Or.inl ⟨by omega,by omega⟩))

#print axioms lower_from_run
#print axioms family_properties
#print axioms exact_family
#print axioms literal_matrix_weights
#print axioms source_iff_weighted_entries
end Sniper.Agent78.Pseudo
