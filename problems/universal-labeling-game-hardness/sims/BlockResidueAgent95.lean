import Std

/- Local arithmetic certificates for the linear block-graph game theorem.
   No graph-theoretic induction or cardinality result is claimed here. -/
namespace Agent95

theorem base_budget (p d : Nat) (hp : p < d) :
    2*p+3 < 2*d+2 := by omega

theorem base_high (k L b : Nat) (h : 3*L ≤ k) (hb : k < b+L) :
    k < 2*b := by omega

theorem shift_above_palette (k L b t : Nat)
    (hb : k < b+L) (ht : L ≤ t) : k < b+t := by omega

theorem multiple_preserves_residue (s j L : Nat) :
    (s+j*L)%L = s%L := by
  rw [Nat.add_mod]
  simp

-- Nonzero-residue center: at most two parent exclusions.
theorem transfer_two (q i f g : Nat) (hq : 3 ≤ q)
    (hi : 1 ≤ i ∧ i ≤ q) (_hs : i ≠ f ∧ i ≠ g)
    (hmax : ∀ z, i < z → z ≤ q → z = f ∨ z = g) :
    ∃ j, 1 ≤ j ∧ j ≤ q ∧ q < i+j ∧ i+j ≠ f ∧ i+j ≠ g := by
  have hnear : q ≤ i+2 := by
    by_cases hn : q ≤ i+2
    · exact hn
    · have h1 := hmax (i+1) (by omega) (by omega)
      have h2 := hmax (i+2) (by omega) (by omega)
      have h3 := hmax (i+3) (by omega) (by omega)
      omega
  by_cases h0 : i=q
  · by_cases h1 : i+1 ≠ f ∧ i+1 ≠ g
    · exact ⟨1,by omega,by omega,by omega,h1.1,h1.2⟩
    · by_cases h2 : i+2 ≠ f ∧ i+2 ≠ g
      · exact ⟨2,by omega,by omega,by omega,h2.1,h2.2⟩
      · exact ⟨3,by omega,by omega,by omega,by omega,by omega⟩
  · by_cases h1 : i+1=q
    · have hqf := hmax q (by omega) (by omega)
      by_cases h2 : i+2 ≠ f ∧ i+2 ≠ g
      · exact ⟨2,by omega,by omega,by omega,h2.1,h2.2⟩
      · exact ⟨3,by omega,by omega,by omega,by omega,by omega⟩
    · have hf := hmax (i+1) (by omega) (by omega)
      have hg := hmax (i+2) (by omega) (by omega)
      exact ⟨3,by omega,by omega,by omega,by omega,by omega⟩

-- Zero-residue center: one parent exclusion plus one self-equality tag.
theorem transfer_one_plus (q i f e : Nat) (hq : 3 ≤ q)
    (hi : 1 ≤ i ∧ i ≤ q) (_hs : i ≠ f)
    (hmax : ∀ z, i < z → z ≤ q → z = f) :
    ∃ j, 1 ≤ j ∧ j ≤ q ∧ q < i+j ∧ i+j ≠ f ∧ j ≠ e := by
  have hnear : q ≤ i+1 := by
    by_cases hn : q ≤ i+1
    · exact hn
    · have h1 := hmax (i+1) (by omega) (by omega)
      have h2 := hmax (i+2) (by omega) (by omega)
      omega
  by_cases h0 : i=q
  · by_cases h1 : i+1 ≠ f ∧ 1 ≠ e
    · exact ⟨1,by omega,by omega,by omega,h1.1,h1.2⟩
    · by_cases h2 : i+2 ≠ f ∧ 2 ≠ e
      · exact ⟨2,by omega,by omega,by omega,h2.1,h2.2⟩
      · exact ⟨3,by omega,by omega,by omega,by omega,by omega⟩
  · have hf := hmax q (by omega) (by omega)
    by_cases h2 : 2 ≠ e
    · exact ⟨2,by omega,by omega,by omega,by omega,h2⟩
    · exact ⟨3,by omega,by omega,by omega,by omega,by omega⟩

theorem scaled_jump (k L q i j A : Nat) (_hL : 0 < L)
    (hq : k < (q+1)*L) (hij : q < i+j) :
    k < A+i*L+j*L := by
  have h := Nat.mul_le_mul_right L (show q+1 ≤ i+j by omega)
  simp only [Nat.add_mul, Nat.one_mul] at h hq
  omega

theorem zero_phase_invariant (S t old : Nat) (ht : 0 < t)
    (hS : 0 < S) (hold : old < S ∨ old=t) : old < S+t := by omega

#print axioms base_budget
#print axioms base_high
#print axioms shift_above_palette
#print axioms multiple_preserves_residue
#print axioms transfer_two
#print axioms transfer_one_plus
#print axioms scaled_jump
#print axioms zero_phase_invariant
end Agent95
