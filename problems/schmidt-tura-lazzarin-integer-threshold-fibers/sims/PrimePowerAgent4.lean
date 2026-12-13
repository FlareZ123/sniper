import Std

namespace PrimePowerThreshold

inductive Plan (K k : Nat) : Nat → List (Nat × Nat) → Prop
  | done {p : Nat} : 0 < p → p ≤ k → p ∣ K → Plan K k p []
  | jump {p q s : Nat} {rest : List (Nat × Nat)} :
      0 < p → p < q → q < s → s ≤ k → p ∣ K → q ∣ K →
      2*q ≤ p+s → Plan K k s rest → Plan K k p ((q,s)::rest)

def powerSteps (r j : Nat) : Nat → List (Nat × Nat)
  | 0 => []
  | m+1 => (r^(2*j+1), r^(2*j+2)) :: powerSteps r (j+1) m

theorem pow_dvd_of_power_dvd (r N e K : Nat) (he : e ≤ N)
    (hdiv : r^N ∣ K) : r^e ∣ K := by
  have h : r^e ∣ r^N := Nat.pow_dvd_pow r he
  rcases h with ⟨d, hd⟩
  rcases hdiv with ⟨u, hu⟩
  refine ⟨d*u, ?_⟩
  rw [hu, hd, Nat.mul_assoc]

theorem powerPlanFrom (r N j m K k : Nat) (hr : 1 < r)
    (hdiv : r^N ∣ K) (hk : r^N ≤ k) (hbound : 2*(j+m) ≤ N) :
    Plan K k (r^(2*j)) (powerSteps r j m) := by
  induction m generalizing j with
  | zero =>
      apply Plan.done
      · exact Nat.pow_pos (by omega)
      · exact Nat.le_trans (Nat.pow_le_pow_right (by omega) (by omega)) hk
      · exact pow_dvd_of_power_dvd r N (2*j) K (by omega) hdiv
  | succ m ih =>
      have htail : 2*((j+1)+m) ≤ N := by omega
      have hp : 0 < r^(2*j) := Nat.pow_pos (by omega)
      have hpq : r^(2*j) < r^(2*j+1) := by
        apply Nat.pow_lt_pow_right hr
        omega
      have hqs : r^(2*j+1) < r^(2*j+2) := by
        apply Nat.pow_lt_pow_right hr
        omega
      have hsk : r^(2*j+2) ≤ k :=
        Nat.le_trans (Nat.pow_le_pow_right (by omega) (by omega)) hk
      have hpd : r^(2*j) ∣ K :=
        pow_dvd_of_power_dvd r N (2*j) K (by omega) hdiv
      have hqd : r^(2*j+1) ∣ K :=
        pow_dvd_of_power_dvd r N (2*j+1) K (by omega) hdiv
      have hmul : r-1 ≤ r*(r-1) := by
        have hh := Nat.mul_le_mul_right (r-1) (by omega : 1 ≤ r)
        simpa using hh
      have hrr : r ≤ r*r := by
        have hh := Nat.mul_le_mul_right r (by omega : 1 ≤ r)
        simpa using hh
      have hmulid : r*(r-1)+r = r*r := by
        rw [Nat.mul_sub_left_distrib]
        omega
      have hmid0 : 2*r ≤ 1+r*r := by omega
      have hp1 : r^(2*j+1) = r^(2*j)*r := by
        rw [show 2*j+1 = (2*j)+1 by omega, Nat.pow_succ]
      have hp2 : r^(2*j+2) = r^(2*j)*r*r := by
        rw [show 2*j+2 = (2*j)+2 by omega, Nat.pow_succ, Nat.pow_succ]
      have hmid : 2*r^(2*j+1) ≤ r^(2*j)+r^(2*j+2) := by
        rw [hp1, hp2]
        calc
          2*(r^(2*j)*r) = r^(2*j)*(2*r) := by
            simp [Nat.mul_assoc, Nat.mul_left_comm, Nat.mul_comm]
          _ ≤ r^(2*j)*(1+r*r) := Nat.mul_le_mul_left _ hmid0
          _ = r^(2*j)+r^(2*j)*r*r := by
            simp [Nat.mul_add, Nat.mul_assoc]
      change Plan K k (r^(2*j))
        ((r^(2*j+1), r^(2*j+2)) :: powerSteps r (j+1) m)
      apply Plan.jump hp hpq hqs hsk hpd hqd hmid
      exact ih (j+1) htail

theorem powerDivisorPlan (r N K k : Nat) (hr : 1 < r)
    (hdiv : r^N ∣ K) (hk : r^N ≤ k) :
    Plan K k 1 (powerSteps r 0 (N/2)) := by
  have h := powerPlanFrom r N 0 (N/2) K k hr hdiv hk (by omega)
  simpa using h

theorem powerSteps_length (r j m : Nat) : (powerSteps r j m).length = m := by
  induction m generalizing j with
  | zero => rfl
  | succ m ih => simp [powerSteps, ih]

theorem powerGap (r j : Nat) :
    r^(2*j+1)-r^(2*j) = r^(2*j)*(r-1) := by
  rw [show 2*j+1 = (2*j)+1 by omega, Nat.pow_succ]
  rw [Nat.mul_sub_left_distrib]
  omega

theorem powerRatioCross (r j : Nat) :
    r*(r^(2*j+1)-r^(2*j)) = (r-1)*r^(2*j+1) := by
  rw [powerGap, show 2*j+1 = (2*j)+1 by omega, Nat.pow_succ]
  simp [Nat.mul_comm, Nat.mul_left_comm]

#print axioms powerDivisorPlan
#print axioms powerPlanFrom
#print axioms powerSteps_length
#print axioms powerGap
#print axioms powerRatioCross

end PrimePowerThreshold
