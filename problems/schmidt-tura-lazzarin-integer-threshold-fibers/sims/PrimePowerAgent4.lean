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
      have hpd : r^(2*j) ∣ K := pow_dvd_of_power_dvd r N (2*j) K (by omega) hdiv
      have hqd : r^(2*j+1) ∣ K := pow_dvd_of_power_dvd r N (2*j+1) K (by omega) hdiv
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

def scaledPowerSteps (C r j : Nat) : Nat → List (Nat × Nat)
  | 0 => []
  | m+1 => (C*r^(2*j+1), C*r^(2*j+2)) :: scaledPowerSteps C r (j+1) m

theorem scaledPowDvd (C r N e K : Nat) (he : e ≤ N)
    (hdiv : C*r^N ∣ K) : C*r^e ∣ K := by
  have h : r^e ∣ r^N := Nat.pow_dvd_pow r he
  rcases h with ⟨d, hd⟩
  have hm : C*r^e ∣ C*r^N := by
    refine ⟨d, ?_⟩
    rw [hd]
    simp [Nat.mul_assoc]
  rcases hm with ⟨u, hu⟩
  rcases hdiv with ⟨v, hv⟩
  refine ⟨u*v, ?_⟩
  rw [hv, hu, Nat.mul_assoc]

theorem scaledPowerPlanFrom (C r N j m K k : Nat) (hC : 0 < C) (hr : 1 < r)
    (hdiv : C*r^N ∣ K) (hk : C*r^N ≤ k) (hbound : 2*(j+m) ≤ N) :
    Plan K k (C*r^(2*j)) (scaledPowerSteps C r j m) := by
  induction m generalizing j with
  | zero =>
      apply Plan.done
      · exact Nat.mul_pos hC (Nat.pow_pos (by omega))
      · exact Nat.le_trans (Nat.mul_le_mul_left C (Nat.pow_le_pow_right (by omega) (by omega))) hk
      · exact scaledPowDvd C r N (2*j) K (by omega) hdiv
  | succ m ih =>
      have htail : 2*((j+1)+m) ≤ N := by omega
      have hp : 0 < C*r^(2*j) := Nat.mul_pos hC (Nat.pow_pos (by omega))
      have hpowpq : r^(2*j) < r^(2*j+1) := by
        apply Nat.pow_lt_pow_right hr
        omega
      have hpowqs : r^(2*j+1) < r^(2*j+2) := by
        apply Nat.pow_lt_pow_right hr
        omega
      have hpq : C*r^(2*j) < C*r^(2*j+1) := Nat.mul_lt_mul_of_pos_left hpowpq hC
      have hqs : C*r^(2*j+1) < C*r^(2*j+2) := Nat.mul_lt_mul_of_pos_left hpowqs hC
      have hsk : C*r^(2*j+2) ≤ k :=
        Nat.le_trans (Nat.mul_le_mul_left C (Nat.pow_le_pow_right (by omega) (by omega))) hk
      have hpd : C*r^(2*j) ∣ K := scaledPowDvd C r N (2*j) K (by omega) hdiv
      have hqd : C*r^(2*j+1) ∣ K := scaledPowDvd C r N (2*j+1) K (by omega) hdiv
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
      have hp1 : C*r^(2*j+1) = (C*r^(2*j))*r := by
        rw [show 2*j+1 = (2*j)+1 by omega, Nat.pow_succ, Nat.mul_assoc]
      have hp2 : C*r^(2*j+2) = (C*r^(2*j))*r*r := by
        rw [show 2*j+2 = (2*j)+2 by omega, Nat.pow_succ, Nat.pow_succ]
        simp [Nat.mul_assoc]
      have hmid : 2*(C*r^(2*j+1)) ≤ C*r^(2*j)+C*r^(2*j+2) := by
        rw [hp1, hp2]
        calc
          2*((C*r^(2*j))*r) = (C*r^(2*j))*(2*r) := by
            simp [Nat.mul_assoc, Nat.mul_left_comm, Nat.mul_comm]
          _ ≤ (C*r^(2*j))*(1+r*r) := Nat.mul_le_mul_left _ hmid0
          _ = C*r^(2*j)+(C*r^(2*j))*r*r := by
            simp [Nat.mul_add, Nat.mul_assoc]
      change Plan K k (C*r^(2*j))
        ((C*r^(2*j+1), C*r^(2*j+2)) :: scaledPowerSteps C r (j+1) m)
      apply Plan.jump hp hpq hqs hsk hpd hqd hmid
      exact ih (j+1) htail

def endState (p : Nat) : List (Nat × Nat) → Nat
  | [] => p
  | (_,s)::rest => endState s rest

theorem planAppend {K k p q : Nat} {xs ys : List (Nat × Nat)}
    (h₁ : Plan K k p xs) (h₂ : Plan K k q ys)
    (hend : endState p xs = q) : Plan K k p (xs ++ ys) := by
  induction h₁ with
  | done hp hpk hd =>
      simp [endState] at hend
      subst q
      simpa using h₂
  | @jump p r s rest hp hpr hrs hsk hpd hrd hmid htail ih =>
      have hjoin : endState s rest = q := hend
      have hnew := ih hjoin
      simpa [endState, List.cons_append] using
        (Plan.jump hp hpr hrs hsk hpd hrd hmid hnew)

theorem scaledPowerEndState (C r j m : Nat) :
    endState (C*r^(2*j)) (scaledPowerSteps C r j m) = C*r^(2*(j+m)) := by
  induction m generalizing j with
  | zero => simp [endState, scaledPowerSteps]
  | succ m ih =>
      simp only [scaledPowerSteps, endState]
      rw [show 2*j+2 = 2*(j+1) by omega]
      have htail := ih (j+1)
      rw [show 2*(j+1+m) = 2*(j+(m+1)) by omega] at htail
      exact htail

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

#print axioms planAppend
#print axioms scaledPowerEndState
#print axioms scaledPowerPlanFrom
#print axioms powerDivisorPlan
#print axioms powerPlanFrom
#print axioms powerSteps_length
#print axioms powerGap
#print axioms powerRatioCross

end PrimePowerThreshold
