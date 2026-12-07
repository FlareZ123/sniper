import Std
namespace QConn55Core23

theorem equal_rank_of_exponent_bounds (r m : Nat) (hr : 1 ≤ r) (hm : 1 ≤ m)
    (h1 : r * (m-1) ≤ m * (r-1))
    (h2 : m * (r-1) ≤ r * (m-1)) : r = m := by
  have h3 : r * (m-1) + r = r*m := by
    rw [← Nat.mul_succ]
    congr 1
    omega
  have h4 : m * (r-1) + m = m*r := by
    rw [← Nat.mul_succ]
    congr 1
    omega
  rw [Nat.mul_comm m r] at h4
  omega

theorem sparse_paving_rank_bound (q r m : Nat) (hq : 2 ≤ q) (hr : 1 ≤ r) (hm : 1 ≤ m)
    (h1 : q^(r*(m-1)) ≤ q^(m*(r-1)))
    (h2 : q^(m*(r-1)) ≤ q^(r*(m-1)))
    (packing : q^(r*(r-1)) ≤ q^r + 1) : r = m ∧ r ≤ 2 := by
  have hq' : 1 < q := by omega
  have e := equal_rank_of_exponent_bounds r m hr hm
    ((Nat.pow_le_pow_iff_right hq').mp h1) ((Nat.pow_le_pow_iff_right hq').mp h2)
  refine ⟨e, ?_⟩
  by_cases h : r ≤ 2
  · exact h
  · exfalso
    have h3 : 3 ≤ r := by omega
    have h4 : r*2 ≤ r*(r-1) := Nat.mul_le_mul_left r (by omega)
    have h5 : q^(r*2) ≤ q^(r*(r-1)) := Nat.pow_le_pow_right (by omega) h4
    rw [Nat.pow_mul, Nat.pow_succ, Nat.pow_succ, Nat.pow_zero, Nat.one_mul] at h5
    have h6 : q^2 ≤ q^r := Nat.pow_le_pow_right (by omega) (by omega)
    have h7 : 4 ≤ q^2 := by
      rw [Nat.pow_succ, Nat.pow_succ, Nat.pow_zero, Nat.one_mul]
      calc 4 = 2*2 := rfl
        _ ≤ q*2 := Nat.mul_le_mul_right 2 hq
        _ ≤ q*q := Nat.mul_le_mul_left q hq
    have h8 : 2 * q^r ≤ q^r*q^r := Nat.mul_le_mul_right _ (by omega)
    omega

def NoOne (C D : α → Prop) (i : α → α → Nat) : Prop :=
  ∀ c d, C c → D d → i c d ≠ 1

theorem symmetric_no_one (C D : α → Prop) (i : α → α → Nat)
    (symm : ∀ a b, i a b = i b a) (h : NoOne C D i) : NoOne D C i := by
  intro d c hd hc
  rw [symm d c]
  exact h c d hc hd

def Related (C : σ → Prop) (member : α → σ → Prop) (a b : α) : Prop :=
  a=b ∨ ∃ c, C c ∧ member a c ∧ member b c

theorem partition_transitive (C : σ → Prop) (member : α → σ → Prop) (block : α → β)
    (h1 : ∀ a b c, C c → member a c → member b c → block a = block b)
    (h2 : ∀ a b, a ≠ b → block a = block b → ∃ c, C c ∧ member a c ∧ member b c)
    (a b c : α) (hab : Related C member a b) (hbc : Related C member b c) :
    Related C member a c := by
  have h (u v : α) (hrel : Related C member u v) : block u = block v := by
    rcases hrel with e | ⟨d,hd,hu,hv⟩
    · rw [e]
    · exact h1 u v d hd hu hv
  by_cases e : a=c
  · exact Or.inl e
  · exact Or.inr (h2 a c e ((h a b hab).trans (h b c hbc)))

#print axioms equal_rank_of_exponent_bounds
#print axioms sparse_paving_rank_bound
#print axioms symmetric_no_one
#print axioms partition_transitive
end QConn55Core23
