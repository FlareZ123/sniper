import Std

namespace ThreePairComponents100

def EqMod (m a b : Int) : Prop := m ∣ a - b

theorem eqMod_trans {m a b c : Int} (h1 : EqMod m a b) (h2 : EqMod m b c) :
    EqMod m a c := by
  obtain ⟨x, hx⟩ := h1
  obtain ⟨y, hy⟩ := h2
  exact ⟨x+y, by rw [Int.mul_add]; omega⟩

theorem eqMod_symm {m a b : Int} (h : EqMod m a b) : EqMod m b a := by
  obtain ⟨x,hx⟩ := h
  exact ⟨-x, by rw [Int.mul_neg]; omega⟩

theorem shifted_trace_cancel {m a b c d : Int}
    (ht : EqMod m (a+b) (c+d)) (hg : EqMod m b d) :
    EqMod m a c := by
  obtain ⟨x,hx⟩ := ht
  obtain ⟨y,hy⟩ := hg
  exact ⟨x-y, by rw [Int.mul_sub]; omega⟩

theorem scalar_mixed_bridge {m a b c d : Int}
    (h1 : EqMod m (a+b) (c+c))
    (h2 : EqMod m (b+c) (d+d))
    (h3 : EqMod m b d) : EqMod m a c := by
  obtain ⟨x,hx⟩ := h1
  obtain ⟨y,hy⟩ := h2
  obtain ⟨z,hz⟩ := h3
  exact ⟨x+y-z-z, by simp only [Int.mul_sub,Int.mul_add]; omega⟩

def PairMatch (m a b c d : Int) : Prop :=
  (EqMod m a c ∧ EqMod m b d) ∨ (EqMod m a d ∧ EqMod m b c)

theorem shifted_pair_overlap {m a b c d e : Int}
    (h1 : PairMatch m a b c d) (h2 : PairMatch m b c d e) :
    EqMod m a c ∧ EqMod m b d := by
  rcases h1 with h | h
  · exact h
  · rcases h2 with k | k
    · exact ⟨eqMod_trans h.1 (eqMod_trans (eqMod_symm k.1) h.2), k.1⟩
    · exact ⟨eqMod_trans h.1 (eqMod_symm k.2), eqMod_trans h.2 k.2⟩

theorem energy_gap_bound {n a b : Int} (hn : 0 < n)
    (henergy : 4*a*a+2*b*b ≤ n*n) (hdiv : EqMod n a b) :
    a = b := by
  obtain ⟨k,hk⟩ := hdiv
  by_cases he : a = b
  · exact he
  exfalso
  have hne := he
  have hkne : k ≠ 0 := by
    intro hz
    subst k
    simp at hk
    omega
  have hk2 : 1 ≤ k*k := by
    by_cases h : k > 0
    · have h' := Int.mul_le_mul_of_nonneg_right (show 1 ≤ k by omega) (show 0 ≤ k by omega)
      omega
    · have h' := Int.mul_le_mul_of_nonpos_right (show k ≤ -1 by omega) (show k ≤ 0 by omega)
      simp at h'
      omega
  have hs : 0 ≤ (2*a+b)*(2*a+b) := by
    by_cases h : 0 ≤ 2*a+b
    · exact Int.mul_nonneg h h
    · exact Int.mul_nonneg_of_nonpos_of_nonpos (by omega) (by omega)
  have hn2 : 0 < n*n := Int.mul_pos hn hn
  have hks : n*n ≤ (n*k)*(n*k) := by
    have h' := Int.mul_le_mul_of_nonneg_left hk2 (show 0 ≤ n*n by omega)
    simp only [Int.mul_one] at h'
    calc
      n*n ≤ (n*n)*(k*k) := h'
      _ = (n*k)*(n*k) := by grind
  have hd : n*n ≤ (a-b)*(a-b) := by rw [hk]; exact hks
  have hid : 3*(4*a*a+2*b*b)-4*((a-b)*(a-b)) = 2*((2*a+b)*(2*a+b)) := by grind
  omega

theorem adjacent_gaps {m a b c : Int}
    (h1 : EqMod m a b) (h2 : EqMod m b c) :
    EqMod m a c := eqMod_trans h1 h2

theorem scalar_trace_cancel {m t a b : Int}
    (hodd : m = 2*t+1)
    (h : EqMod m (a+a) (b+b)) : EqMod m a b := by
  obtain ⟨k,hk⟩ := h
  refine ⟨a-b-t*k, ?_⟩
  have h1 : 2*(a-b) = m*k := by omega
  calc
    a-b = m*(a-b)-t*(2*(a-b)) := by rw [hodd]; grind
    _ = m*(a-b)-t*(m*k) := by rw [h1]
    _ = m*(a-b-t*k) := by grind

theorem short_primitive_component {u v w b : Nat}
    (hu : 0 < u) (hb : b ≤ u) (hv : u ≤ v) (hw : 16 < w) :
    16*b < v*w := by
  calc
    16*b ≤ 16*u := Nat.mul_le_mul_left 16 hb
    _ < w*u := Nat.mul_lt_mul_of_pos_right hw hu
    _ ≤ w*v := Nat.mul_le_mul_left w hv
    _ = v*w := Nat.mul_comm _ _

theorem short_product_contradiction {u v w b a : Nat}
    (hu : 0 < u) (hb : b ≤ u) (hv : u ≤ v) (hw : 16 < w)
    (ha : 0 < a) (hdiv : u*v*w ∣ a)
    (hbound : a ≤ 16*(u*b)) : False := by
  have hshort := short_primitive_component hu hb hv hw
  have hlt : 16*(u*b) < u*v*w := by
    calc
      16*(u*b) = u*(16*b) := by grind
      _ < u*(v*w) := Nat.mul_lt_mul_of_pos_left hshort hu
      _ = u*v*w := by grind
  have hle := Nat.le_of_dvd ha hdiv
  omega

theorem single_exception_short {M Q a : Nat}
    (hM : 4 < M) (hQ : 0 < Q) (ha : 0 < a)
    (hdiv : M*Q ∣ a) (hbound : a ≤ 4*Q) : False := by
  have hle := Nat.le_of_dvd ha hdiv
  have hlt := Nat.mul_lt_mul_of_pos_right hM hQ
  omega

end ThreePairComponents100

#print axioms ThreePairComponents100.shifted_trace_cancel
#print axioms ThreePairComponents100.scalar_mixed_bridge
#print axioms ThreePairComponents100.shifted_pair_overlap
#print axioms ThreePairComponents100.energy_gap_bound
#print axioms ThreePairComponents100.scalar_trace_cancel
#print axioms ThreePairComponents100.short_product_contradiction
#print axioms ThreePairComponents100.single_exception_short
