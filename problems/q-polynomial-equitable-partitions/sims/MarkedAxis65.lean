import Std

set_option warningAsError true

namespace MarkedAxis65

-- If every mask touching C is in C union U, and a mask touching U can
-- be enlarged to meet C, the union is closed under mask adjacency.
theorem marked_union_closed {A M : Type} (C U : A → Prop)
    (mem : A → M → Prop)
    (hc : ∀ B : M, (∃ p : A, C p ∧ mem p B) →
      ∀ q : A, mem q B → C q ∨ U q)
    (hu : ∀ q : A, U q → ∀ B : M, mem q B →
      ∃ D : M, (∃ p : A, C p ∧ mem p D) ∧
        (∀ x : A, mem x B → mem x D)) :
    ∀ B : M, (∃ p : A, (C p ∨ U p) ∧ mem p B) →
      ∀ q : A, mem q B → C q ∨ U q := by
  intro B h q hq
  obtain ⟨p,hp,hpB⟩ := h
  cases hp with
  | inl hpC => exact hc B ⟨p,hpC,hpB⟩ q hq
  | inr hpU =>
    obtain ⟨D,hD,hsub⟩ := hu p hpU B hpB
    exact hc D hD q (hsub q hq)

-- CRT arithmetic with explicit Bezout witness; no number-theory axiom.
theorem coprime_product_divides (p q d a b u v : Int)
    (hbez : a*p+b*q=1) (hp : d=p*u) (hq : d=q*v) :
    p*q ∣ d := by
  refine ⟨a*v+b*u, ?_⟩
  grind

-- A nonzero integer multiple of n cannot lie strictly between -n and n.
theorem full_divisor_zero (n delta k : Int)
    (hn : 0<n) (hd : delta=n*k) (hlo : -n<delta) (hhi : delta<n) : delta=0 := by
  by_cases hk : k=0
  · simp [hd,hk]
  · have hn' : 0 ≤ n := by omega
    by_cases hpos : 1 ≤ k
    · have h := Int.mul_le_mul_of_nonneg_left hpos hn'
      rw [Int.mul_one, ←hd] at h
      omega
    · have hneg : k ≤ -1 := by omega
      have h := Int.mul_le_mul_of_nonneg_left hneg hn'
      rw [Int.mul_neg_one, ←hd] at h
      omega

-- Product-enhanced marginal bound, in the nonzero contrast case.
theorem product_marginal_gate (p D Q delta : Int)
    (hp : 1<p) (hD : 0<D) (hdelta : D≤delta)
    (hbound : (p-1)*delta ≤ D*Q-p) : p≤Q := by
  by_cases h : p≤Q
  · exact h
  · have hq : Q≤p-1 := by omega
    have h1 := Int.mul_le_mul_of_nonneg_left hdelta (show 0≤p-1 by omega)
    have h2 := Int.mul_le_mul_of_nonneg_left hq (show 0≤D by omega)
    rw [Int.mul_comm (p-1) D] at h1
    omega

#print axioms marked_union_closed
#print axioms coprime_product_divides
#print axioms full_divisor_zero
#print axioms product_marginal_gate

end MarkedAxis65
