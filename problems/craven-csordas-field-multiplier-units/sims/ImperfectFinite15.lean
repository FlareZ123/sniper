import Std

namespace ImperfectFinite15
open Lean.Grind

section Field
variable {K : Type} [Field K]

-- Determinant-zero transfers across a nonzero pivot.
theorem cross_trans (a b c d e f : K) (hp : c ≠ 0 ∨ d ≠ 0)
    (h₁ : a*d = b*c) (h₂ : c*f = d*e) : a*f = b*e := by
  rcases hp with hc | hd
  · have hh := Field.mul_inv_cancel hc
    grind
  · have hh := Field.mul_inv_cancel hd
    grind

-- All determinant equations for different residues imply all determinant equations,
-- if two distinct residue classes have a nonzero pair.
theorem all_cross (a b : Nat → K) (r : Nat → Nat) (m u v : Nat)
    (hu : u ≤ m) (hv : v ≤ m) (hr : r u ≠ r v)
    (hpu : a u ≠ 0 ∨ b u ≠ 0) (hpv : a v ≠ 0 ∨ b v ≠ 0)
    (hc : ∀ i j, i ≤ m → j ≤ m → r i ≠ r j → a i * b j = b i * a j) :
    ∀ i j, i ≤ m → j ≤ m → a i * b j = b i * a j := by
  intro i j hi hj
  by_cases hij : r i ≠ r j
  · exact hc i j hi hj hij
  · have heq : r i = r j := by simpa using hij
    by_cases hiu : r i ≠ r u
    · have hju : r u ≠ r j := by omega
      exact cross_trans (a i) (b i) (a u) (b u) (a j) (b j) hpu
        (hc i u hi hu hiu) (hc u j hu hj hju)
    · have hiu' : r i = r u := by simpa using hiu
      have hiv : r i ≠ r v := by omega
      have hvj : r v ≠ r j := by omega
      exact cross_trans (a i) (b i) (a v) (b v) (a j) (b j) hpv
        (hc i v hi hv hiv) (hc v j hv hj hvj)

-- A nonzero first and second coordinate somewhere imply a common nonzero ratio.
theorem common_ratio (a b : Nat → K) (m u v : Nat)
    (hu : u ≤ m) (hv : v ≤ m) (hau : a u ≠ 0) (hbv : b v ≠ 0)
    (hc : ∀ i j, i ≤ m → j ≤ m → a i * b j = b i * a j) :
    ∃ c : K, c ≠ 0 ∧ ∀ j, j ≤ m → b j = c * a j := by
  have huv := hc u v hu hv
  have hia := Field.mul_inv_cancel hau
  have hib := Field.mul_inv_cancel hbv
  have hbu : b u ≠ 0 := by
    intro h
    grind
  have hratio : b u * (a u)⁻¹ ≠ 0 := by
    intro h
    grind
  refine ⟨b u * (a u)⁻¹, hratio, ?_⟩
  intro j hj
  have h := hc u j hu hj
  grind

-- Support status is constant along each residue chain.
theorem support_step (g : Nat → K) (p n : Nat) (c : K) (hc : c ≠ 0)
    (h : ∀ j, j+p ≤ n → g (j+p) = c * g j) :
    ∀ j, j+p ≤ n → (g (j+p) ≠ 0 ↔ g j ≠ 0) := by
  intro j hj
  have hh := h j hj
  have hi := Field.mul_inv_cancel hc
  grind

end Field

section Nat

-- A Boolean predicate constant on the available p-step pairs is constant on residues.
theorem residue_iff (S : Nat → Prop) (p n : Nat) (hp : 0 < p)
    (h : ∀ j, j+p ≤ n → (S (j+p) ↔ S j)) :
    ∀ j, j ≤ n → (S j ↔ S (j % p)) := by
  intro j
  induction j using Nat.strongRecOn with
  | ind j ih =>
    intro hj
    by_cases hs : j < p
    · rw [Nat.mod_eq_of_lt hs]
    · have hsub : j-p < j := by omega
      have hsum : j-p+p=j := Nat.sub_add_cancel (by omega)
      have hmod : j % p = (j-p) % p := Nat.mod_eq_sub_mod (by omega)
      rw [hmod]
      have hh := h (j-p) (by omega)
      rw [hsum] at hh
      exact hh.trans (ih (j-p) hsub (by omega))

-- If every residue is represented and each p-step preserves nonvanishing, no holes occur.
theorem full_support (S : Nat → Prop) (p n : Nat) (hp : 0 < p)
    (h : ∀ j, j+p ≤ n → (S (j+p) ↔ S j))
    (hrep : ∀ r, r < p → ∃ j, j ≤ n ∧ j % p = r ∧ S j) :
    ∀ j, j ≤ n → S j := by
  intro j hj
  obtain ⟨i, hi, hmod, hsi⟩ := hrep (j%p) (Nat.mod_lt j hp)
  have hs := (residue_iff S p n hp h i hi).mp hsi
  rw [hmod] at hs
  exact (residue_iff S p n hp h j hj).mpr hs

-- A represented residue with two or more available positions has a nonzero pair.
theorem represented_pair (S : Nat → Prop) (p n r j : Nat)
    (hroom : r+p ≤ n)
    (hj : j ≤ n) (hmod : j % p = r) (hs : S j) :
    ∃ i, i+p ≤ n ∧ i % p = r ∧ (S i ∨ S (i+p)) := by
  by_cases h : j+p ≤ n
  · exact ⟨j,h,hmod,Or.inl hs⟩
  · have hjp : p ≤ j := by
      by_cases hlt : j < p
      · rw [Nat.mod_eq_of_lt hlt] at hmod
        omega
      · omega
    refine ⟨j-p,by omega,?_,Or.inr ?_⟩
    · rw [← Nat.mod_eq_sub_mod hjp, hmod]
    · simpa only [Nat.sub_add_cancel hjp] using hs

-- In the nontrivial range n>p, residue 0 and 1 supply the two nonzero pivots.
theorem two_pivots (S : Nat → Prop) (p n : Nat) (hp : 2 ≤ p) (hn : p < n)
    (hrep : ∀ r, r < p → ∃ j, j ≤ n ∧ j % p = r ∧ S j) :
    ∃ u v, u+p ≤ n ∧ v+p ≤ n ∧ u%p ≠ v%p ∧
      (S u ∨ S (u+p)) ∧ (S v ∨ S (v+p)) := by
  obtain ⟨a,ha,ham,has⟩ := hrep 0 (by omega)
  obtain ⟨b,hb,hbm,hbs⟩ := hrep 1 (by omega)
  obtain ⟨u,hu,hum,hus⟩ := represented_pair S p n 0 a (by omega) ha ham has
  obtain ⟨v,hv,hvm,hvs⟩ := represented_pair S p n 1 b (by omega) hb hbm hbs
  exact ⟨u,v,hu,hv,by omega,hus,hvs⟩

end Nat

section Combine
variable {K : Type} [Field K]

-- This is the exact combinatorial/algebraic conclusion of the generic wedge argument.
theorem wedge_rigidity (g : Nat → K) (p n : Nat) (hp : 2 ≤ p) (hn : p < n)
    (hrep : ∀ r, r < p → ∃ j, j ≤ n ∧ j % p = r ∧ g j ≠ 0)
    (hfirst : ∃ j, j+p ≤ n ∧ g j ≠ 0)
    (hsecond : ∃ j, j+p ≤ n ∧ g (j+p) ≠ 0)
    (hwedge : ∀ i j, i+p ≤ n → j+p ≤ n → i%p ≠ j%p →
      g i * g (j+p) = g (i+p) * g j) :
    ∃ c : K, c ≠ 0 ∧ (∀ j, j+p ≤ n → g (j+p) = c * g j) ∧
      (∀ j, j ≤ n → g j ≠ 0) := by
  obtain ⟨u,v,hu,hv,hr,hu',hv'⟩ := two_pivots (fun j => g j ≠ 0) p n hp hn hrep
  obtain ⟨a,ha,ha'⟩ := hfirst
  obtain ⟨b,hb,hb'⟩ := hsecond
  have hcross := all_cross g (fun j => g (j+p)) (fun j => j%p) (n-p) u v
    (by omega) (by omega) hr hu' hv'
    (fun i j hi hj hr => hwedge i j (by omega) (by omega) hr)
  obtain ⟨c,hc,hrec⟩ := common_ratio g (fun j => g (j+p)) (n-p) a b
    (by omega) (by omega) ha' hb' hcross
  have hrec' : ∀ j, j+p ≤ n → g (j+p) = c * g j := fun j hj => hrec j (by omega)
  exact ⟨c,hc,hrec',full_support (fun j => g j ≠ 0) p n (by omega) (support_step g p n c hc hrec') hrep⟩

end Combine

#print axioms cross_trans
#print axioms all_cross
#print axioms common_ratio
#print axioms support_step
#print axioms residue_iff
#print axioms full_support
#print axioms represented_pair
#print axioms two_pivots
#print axioms wedge_rigidity

end ImperfectFinite15
