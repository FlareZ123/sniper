import Std
set_option maxHeartbeats 0
set_option maxRecDepth 100000
namespace SparseDepth47Spectrum
def feasible (k mu r : Nat) : Bool := decide (0 < mu ∧ 2*mu < k ∧
  k*k % mu = 0 ∧ k = mu + r*(r+1) ∧ ((k*k/mu)*(r+1)-k) % (2*r+1) = 0)
def lowDegreePairs (k mu : Nat) : Bool := decide ((k=3 ∧ mu=1) ∨ (k=7 ∧ mu=1) ∨ (k=10 ∧ mu=4) ∨ (k=14 ∧ mu=2) ∨ (k=21 ∧ mu=9))
def lowDegreeSpectrumCheck : Bool := (List.finRange 22).all fun k =>
  (List.finRange 22).all fun mu => (List.finRange 22).all fun r =>
    !feasible k.val mu.val r.val || lowDegreePairs k.val mu.val
theorem low_degree_spectrum_check : lowDegreeSpectrumCheck = true := by decide
theorem spectral_low_degree (k mu r : Nat) (hk : k ≤ 21) (h : feasible k mu r = true) :
    (k=3 ∧ mu=1) ∨ (k=7 ∧ mu=1) ∨ (k=10 ∧ mu=4) ∨ (k=14 ∧ mu=2) ∨ (k=21 ∧ mu=9) := by
  have hh : 0 < mu ∧ 2*mu < k ∧ k*k % mu = 0 ∧ k = mu + r*(r+1) ∧
      ((k*k/mu)*(r+1)-k) % (2*r+1) = 0 := by simpa [feasible] using h
  have hr0 : r ≤ r*(r+1) := Nat.le_mul_of_pos_right r (by omega)
  have hr : r < 22 := by omega
  have hm : mu < 22 := by omega
  let K : Fin 22 := ⟨k, by omega⟩
  let M : Fin 22 := ⟨mu, hm⟩
  let R : Fin 22 := ⟨r, hr⟩
  have p := List.all_eq_true.mp (List.all_eq_true.mp (List.all_eq_true.mp low_degree_spectrum_check K (List.mem_finRange K)) M (List.mem_finRange M)) R (List.mem_finRange R)
  change (!feasible k mu r || lowDegreePairs k mu) = true at p
  simpa [h, lowDegreePairs] using p
#print axioms spectral_low_degree
end SparseDepth47Spectrum
