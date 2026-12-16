import Std
set_option warningAsError true
set_option maxHeartbeats 0
namespace PermutationReserve33

variable {X : Type} (x : Int → X) (a b : X → X)
variable (hx : ∀ i j : Int, -3 ≤ i → i ≤ 3 → -3 ≤ j → j ≤ 3 → x i = x j → i=j)
variable (ha : ∀ i : Int, a (x i) = x (i+1))
variable (hia : ∀ u v : X, a u=a v → u=v)
variable (hib : ∀ u v : X, b u=b v → u=v)

include hx ha hia hib in
theorem ab_conflicts (hab : b (x 1) = x 0) :
    b (x 2) ≠ x 0 ∧ b (x 1) ≠ x (-1) ∧
    b (b (x 1)) ≠ x 0 ∧ b (a (b (x 0))) ≠ x 0 := by
  refine ⟨?_,?_,?_,?_⟩
  · intro h
    have e := hib (x 2) (x 1) (h.trans hab.symm)
    have := hx 2 1 (by decide) (by decide) (by decide) (by decide) e
    omega
  · intro h
    have := hx 0 (-1) (by decide) (by decide) (by decide) (by decide) (hab.symm.trans h)
    omega
  · intro h
    rw [hab] at h
    have e := hib (x 0) (x 1) (h.trans hab.symm)
    have := hx 0 1 (by decide) (by decide) (by decide) (by decide) e
    omega
  · intro h
    have e := hib (a (b (x 0))) (x 1) (h.trans hab.symm)
    have ea : a (b (x 0)) = a (x 0) := by simpa [ha] using e
    have eb := hia (b (x 0)) (x 0) ea
    have e' := hib (x 0) (x 1) (eb.trans hab.symm)
    have := hx 0 1 (by decide) (by decide) (by decide) (by decide) e'
    omega

include hx ha hib in
theorem ba_conflicts (hba : b (x 0) = x (-1)) :
    b (x 0) ≠ x (-2) ∧ b (x 1) ≠ x (-1) ∧
    b (b (x 0)) ≠ x (-1) ∧ b (a (b (x 0))) ≠ x 0 := by
  refine ⟨?_,?_,?_,?_⟩
  · intro h
    have := hx (-1) (-2) (by decide) (by decide) (by decide) (by decide) (hba.symm.trans h)
    omega
  · intro h
    have e := hib (x 1) (x 0) (h.trans hba.symm)
    have := hx 1 0 (by decide) (by decide) (by decide) (by decide) e
    omega
  · intro h
    have e := hib (b (x 0)) (x 0) (h.trans hba.symm)
    have := hx (-1) 0 (by decide) (by decide) (by decide) (by decide) (hba.symm.trans e)
    omega
  · intro h
    rw [hba,ha] at h
    change b (x 0) = x 0 at h
    have := hx (-1) 0 (by decide) (by decide) (by decide) (by decide) (hba.symm.trans h)
    omega

include hx ha hib in
theorem three_one_b (h0 : b (x 0) = x (-2)) (h1 : b (x 1) = x (-1))
    (h2 : b (x 2) = x 0) :
    b (b (x 1)) ≠ x 0 ∧ b (a (b (x 0))) ≠ x 0 ∧ b (b (x 0)) ≠ x (-1) := by
  refine ⟨?_,?_,?_⟩
  · intro h
    rw [h1] at h
    have e := hib (x (-1)) (x 2) (h.trans h2.symm)
    have := hx (-1) 2 (by decide) (by decide) (by decide) (by decide) e
    omega
  · intro h
    rw [h0,ha] at h
    change b (x (-1)) = x 0 at h
    have e := hib (x (-1)) (x 2) (h.trans h2.symm)
    have := hx (-1) 2 (by decide) (by decide) (by decide) (by decide) e
    omega
  · intro h
    rw [h0] at h
    have e := hib (x (-2)) (x 1) (h.trans h1.symm)
    have := hx (-2) 1 (by decide) (by decide) (by decide) (by decide) e
    omega

include hx ha hia hib in
theorem three_two_b (h2 : b (b (x 1)) = x 0)
    (h1 : b (a (b (x 0))) = x 0) (h0 : b (b (x 0)) = x (-1)) :
    b (x 2) ≠ x 0 ∧ b (x 1) ≠ x (-1) ∧ b (x 0) ≠ x (-2) := by
  have hy := hib (b (x 1)) (a (b (x 0))) (h2.trans h1.symm)
  refine ⟨?_,?_,?_⟩
  · intro h
    have e := hib (b (x 1)) (x 2) (h2.trans h.symm)
    have ea : a (b (x 0)) = a (x 1) := by rw [← hy,e,ha]; rfl
    have eb := hia (b (x 0)) (x 1) ea
    rw [eb,e] at h0
    have := hx 2 (-1) (by decide) (by decide) (by decide) (by decide) h0
    omega
  · intro h
    have ea : a (b (x 0)) = a (x (-2)) := by rw [← hy,h,ha]; rfl
    have eb := hia (b (x 0)) (x (-2)) ea
    rw [eb] at h0
    have e := hib (x (-2)) (x 1) (h0.trans h.symm)
    have := hx (-2) 1 (by decide) (by decide) (by decide) (by decide) e
    omega
  · intro h
    rw [h,ha] at hy
    change b (x 1) = x (-1) at hy
    rw [h] at h0
    have e := hib (x (-2)) (x 1) (h0.trans hy.symm)
    have := hx (-2) 1 (by decide) (by decide) (by decide) (by decide) e
    omega

theorem depth_three_bound (n2 n31 n32 : Nat)
    (h2 : n2 ≤ 2) (h31 : n31 ≤ 3) (h32 : n32 ≤ 3)
    (hA : n2=2 → n31=0 ∧ n32=0)
    (hB : n2=1 → n31≤1 ∧ n32≤1)
    (hC : n31=3 → n32=0) (hD : n32=3 → n31=0) :
    6*n2+4*n31+2*n32≤12 := by
  by_cases hn : n2=2
  · obtain ⟨h,h'⟩ := hA hn; omega
  by_cases hm : n2=1
  · obtain ⟨h,h'⟩ := hB hm; omega
  by_cases ht : n31=3
  · have := hC ht; omega
  by_cases hu : n32=3
  · have := hD hu; omega
  omega

theorem enough_two_b (t : Nat) : 2^(t+2)+2^(t+1)+2*2^t=2^(t+3) := by
  simp only [Nat.pow_succ]
  omega

theorem candidate_bound (j v0 : Nat) (hj : 5 ≤ j) (hv : v0 < j) :
    2*(v0+(j-1)+2) ≤ j*(j-1) := by
  have h1 : j-1 ≥ 4 := by omega
  have h2 : (j-1)*j ≥ (j-1)*5 := Nat.mul_le_mul_left _ hj
  rw [Nat.mul_comm (j-1) j] at h2
  omega

#print axioms ab_conflicts
#print axioms ba_conflicts
#print axioms three_one_b
#print axioms three_two_b
#print axioms depth_three_bound
#print axioms enough_two_b
#print axioms candidate_bound
end PermutationReserve33
