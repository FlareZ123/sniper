import Std

namespace ParityMask108

/-- An exterior endpoint of a displacement at most D has rank below D. -/
theorem short_endpoint (n j b D : Nat) (hj : j<n) (hb : n≤b)
    (hd : b-j≤D) : b<n+D := by omega

/-- On a full initial state, complementary exterior and internal parity counts coincide. -/
theorem full_parity_balance (n ie io ee eo : Nat)
    (h0 : ie+ee=n) (h1 : io+eo=n) (he : ee+eo=n) : io=ee ∧ ie=eo := by omega

/-- Pure state after deleting idle coordinates: each multi-zero gap uses an
    additional zero beyond its baseline single zero. -/
theorem cluster_geometry (t e g adj R K : Nat)
    (hg : g+e=t) (hgap : t+K≤g+adj+2) (hpair : adj≤2*R) :
    K+e≤2*R+2 := by omega

/-- Shifted odd internal count, with at most one even endpoint beyond n. -/
theorem shifted_internal (p t g k eInside eOutside : Nat)
    (hg : g+t=p) (he : eInside+eOutside=t) (ho : eOutside≤1)
    (hk : k+eInside≤p+1) : k≤g+2 := by omega

/-- The gap in factorial indices used in the small-b, large-carry case. -/
theorem factorial_slack (t e g h : Nat) (he : 8≤e) (hg : g+e=t)
    (hh : h+e/2=t) : g+2≤h ∧ e≤4*(h-(g+2)) := by omega

def fact : Nat → Nat
  | 0 => 1
  | k+1 => (k+1)*fact k

/-- Pascal binomial indexed by the two complementary subset sizes. -/
def binom : Nat → Nat → Nat
  | 0, _ => 1
  | _, 0 => 1
  | m+1, k+1 => binom m (k+1) + binom (m+1) k
termination_by m k => m+k

/-- The exact factorial weight after choosing exterior positions and
    permuting the unassigned internal labels. -/
theorem binom_factorial (m k : Nat) : binom m k * fact m * fact k = fact (m+k) := by
  induction m, k using binom.induct with
  | case1 k => simp [binom,fact]
  | case2 m => simp [binom,fact]
  | case3 m k ih1 ih2 =>
    rw [binom]
    calc
      (binom m (k+1) + binom (m+1) k) * fact (m+1) * fact (k+1)
          = (binom m (k+1) * fact m * fact (k+1))*(m+1) +
            (binom (m+1) k * fact (m+1) * fact k)*(k+1) := by
              simp only [Nat.add_mul]
              congr 1 <;> simp only [fact] <;> ac_rfl
      _ = fact (m+(k+1))*(m+1) + fact (m+1+k)*(k+1) := by rw [ih1,ih2]
      _ = fact (m+k+1)*((m+1)+(k+1)) := by
            have e1 : m+(k+1)=m+k+1 := by omega
            have e2 : m+1+k=m+k+1 := by omega
            simp only [e1,e2, Nat.mul_add]
      _ = fact (m+1+(k+1)) := by
            have e : m+1+(k+1)=(m+k+1)+1 := by omega
            rw [e]
            change fact (m+k+1)*((m+k+1)+1) = ((m+k+1)+1)*fact (m+k+1)
            exact Nat.mul_comm _ _

/-- Upper and lower factorial ratio estimates, all sizes. -/
theorem factorial_ratio_upper (a k : Nat) : fact (a+k) ≤ fact a * (a+k)^k := by
  induction k with
  | zero => simp [fact]
  | succ k ih =>
    have he : a+(k+1)=(a+k)+1 := by omega
    rw [he,fact,Nat.pow_succ]
    have hp : (a+k)^k≤(a+k+1)^k := Nat.pow_le_pow_left (by omega) k
    have hh := Nat.mul_le_mul_right (a+k+1) (Nat.le_trans ih (Nat.mul_le_mul_left (fact a) hp))
    simpa [Nat.mul_comm, Nat.mul_left_comm, Nat.mul_assoc] using hh

theorem factorial_ratio_lower (a k : Nat) : fact a * (a+1)^k ≤ fact (a+k) := by
  induction k with
  | zero => simp [fact]
  | succ k ih =>
    have he : a+(k+1)=(a+k)+1 := by omega
    rw [he,fact,Nat.pow_succ,←Nat.mul_assoc]
    have hh := Nat.mul_le_mul ih (show a+1≤a+k+1 by omega)
    simpa [Nat.mul_comm] using hh

/-- Each nonempty positive-even cluster of size b supplies at least 2^(b-1)
    order saving. The empty cluster contributes one. -/
theorem factorial_two_power (b : Nat) : 2^(b-1) ≤ fact b := by
  cases b with
  | zero => decide
  | succ b =>
    induction b with
    | zero => decide
    | succ k ih =>
      have hi : 2^k≤fact (k+1) := by simpa using ih
      simp only [Nat.add_sub_cancel]
      rw [Nat.pow_succ,fact]
      have hh := Nat.mul_le_mul hi (show 2≤k+1+1 by omega)
      simpa [Nat.mul_comm] using hh

theorem cluster_factorial_saving (xs : List Nat) :
    2^(xs.sum-xs.length) ≤ (xs.map fact).prod := by
  induction xs with
  | nil => decide
  | cons x xs ih =>
    simp only [List.sum_cons,List.length_cons,List.map_cons,List.prod_cons]
    have he : x+xs.sum-(xs.length+1)≤(x-1)+(xs.sum-xs.length) := by omega
    apply Nat.le_trans (Nat.pow_le_pow_right (by decide : 2>0) he)
    rw [Nat.pow_add]
    exact Nat.mul_le_mul (factorial_two_power x) ih

#print axioms short_endpoint
#print axioms full_parity_balance
#print axioms cluster_geometry
#print axioms shifted_internal
#print axioms factorial_slack
#print axioms binom_factorial
#print axioms factorial_ratio_upper
#print axioms factorial_ratio_lower
#print axioms factorial_two_power
#print axioms cluster_factorial_saving
end ParityMask108
