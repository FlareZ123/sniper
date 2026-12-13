import Std

namespace CofiniteSpectrum65

/-- The nonzero relation in a truncated Schreier module lowers its
    logarithmic size by at least one, producing a strict one-level deficit. -/
theorem one_level_deficit (p d b h : Nat) (hp : 0 < p) (hd : 0 < d)
    (hh : h + 1 ≤ b + (p * (d-1))*b) :
    (p-1)*b+h < p*(d*b) := by
  have p' : p-1+1=p := by omega
  have d' : d-1+1=d := by omega
  have A : (p-1)*b+b=p*b := by
    calc
      (p-1)*b+b = (p-1)*b+1*b := by simp
      _ = p*b := by rw [← Nat.add_mul, p']
  have B : p*(d*b)= (p*(d-1))*b+p*b := by
    calc
      p*(d*b) = (p*d)*b := (Nat.mul_assoc p d b).symm
      _ = (p*(d-1+1))*b := by rw [d']
      _ = (p*(d-1))*b+p*b := by rw [Nat.mul_add, Nat.mul_one, Nat.add_mul]
  omega

/-- Once m exceeds the valuation of the minimum-slope coefficient, all
    strictly larger integral slopes contribute only to the next layer. -/
theorem larger_slope (m c t a b : Nat) (hm : c < m) (hab : a < b) :
    m*a+c+1 ≤ m*b+t := by
  have h : m*(a+1) ≤ m*b := Nat.mul_le_mul_left m (by omega)
  rw [Nat.mul_add, Nat.mul_one] at h
  omega

/-- A unit coefficient remains a unit after adding a higher p-layer. -/
theorem unit_after_add (p u r : Nat) (hu : ¬ p ∣ u) :
    ¬ p ∣ u+p*r := by
  intro h
  exact hu ((Nat.dvd_add_iff_left (m := u) (Nat.dvd_mul_right p r)).mpr h)

/-- Exact divisibility in a stabilized minimum-slope sum. -/
theorem exact_stable_layer (p k u r : Nat) (hp : 0 < p) (hu : ¬ p ∣ u) :
    p^k ∣ p^k*u+p^(k+1)*r ∧ ¬ p^(k+1) ∣ p^k*u+p^(k+1)*r := by
  have eq : p^k*u+p^(k+1)*r=p^k*(u+p*r) := by
    rw [Nat.pow_succ, Nat.mul_add, Nat.mul_assoc]
  rw [eq]
  constructor
  · exact Nat.dvd_mul_right _ _
  · intro h
    rw [Nat.pow_succ] at h
    have hc := (Nat.mul_dvd_mul_iff_left (Nat.pow_pos hp)).mp h
    exact unit_after_add p u r hu hc

/-- A threshold inequality persists as the regular multiplicity increases. -/
theorem interval_overlap (alpha beta k z M m : Nat) (ha : alpha ≤ beta)
    (hM : alpha+k ≤ z+(beta-alpha)*M) (hm : M ≤ m) :
    k+alpha*(m+1) ≤ z+beta*m := by
  have h : (beta-alpha)*M ≤ (beta-alpha)*m := Nat.mul_le_mul_left _ hm
  have he : beta-alpha+alpha=beta := Nat.sub_add_cancel ha
  have hb : (beta-alpha)*m+alpha*m=beta*m := by
    rw [← Nat.add_mul, he]
  rw [Nat.mul_succ]
  omega

/-- Consecutive affine intervals cover the entire ray, with shift bounded
    by alpha-1 independently of the desired valuation. -/
theorem bounded_shift (alpha beta k z M v : Nat) (ha : 0 < alpha)
    (hab : alpha ≤ beta) (hM : alpha+k ≤ z+(beta-alpha)*M)
    (hv : k+alpha*M ≤ v) :
    ∃ m s : Nat, M ≤ m ∧ s < alpha ∧ v=k+alpha*m+s ∧ v<z+beta*m := by
  let n := v-(k+alpha*M)
  let q := n/alpha
  let s := n%alpha
  let m := M+q
  have hs : s<alpha := Nat.mod_lt n ha
  have hn : n=s+alpha*q := (Nat.mod_add_div n alpha).symm
  have hvm : v=k+alpha*m+s := by
    dsimp [m]
    rw [Nat.mul_add]
    dsimp [n] at hn
    omega
  have hm : M≤m := Nat.le_add_right _ _
  have hh := interval_overlap alpha beta k z M m hab hM hm
  rw [Nat.mul_succ] at hh
  exact ⟨m,s,hm,hs,hvm,by omega⟩

end CofiniteSpectrum65

#print axioms CofiniteSpectrum65.one_level_deficit
#print axioms CofiniteSpectrum65.larger_slope
#print axioms CofiniteSpectrum65.unit_after_add
#print axioms CofiniteSpectrum65.exact_stable_layer
#print axioms CofiniteSpectrum65.interval_overlap
#print axioms CofiniteSpectrum65.bounded_shift
