import Std

namespace DiagonalFork57

theorem diagonal_core_profile (a1 b1 a2 b2 c : Int)
    (ha1 : a1 = 1) (hb1 : b1 = 1) (ha2 : a2 = 1)
    (hb2 : b2 = 1) (hc : c = 1) :
    a1 + b1 = 2 /\ a2 + b2 = 2 /\ a1 + a2 = 2 := by omega

theorem diagonal_total_mass (L M a1 b1 a2 b2 c W : Nat)
    (ha1 : a1 = 1) (hb1 : b1 = 1) (ha2 : a2 = 1)
    (hb2 : b2 = 1) (hc : c = 1) (hW : W = L) :
    M = a1 + b1 + a2 + b2 + c + W -> M = L + 5 := by omega

theorem positive_suffix_sum (xs : List Nat)
    (hne : Not (xs = [])) (hpos : forall x, List.Mem x xs -> 0 < x) :
    0 < xs.sum := by
  cases xs with
  | nil => contradiction
  | cons a as =>
      have ha : 0 < a := hpos a (List.mem_cons.mpr (Or.inl rfl))
      rw [List.sum_cons]
      omega

theorem diagonal_initial_coefficient :
    (-1 : Int) + (-1) + 1 = -1 /\ Not ((-1 : Int) = 0) := by omega

theorem three_distinct_not_two_values (u v w x y : Int)
    (huv : Not (u = v)) (huw : Not (u = w)) (hvw : Not (v = w)) :
    Not ((u = x \/ u = y) /\ (v = x \/ v = y) /\ (w = x \/ w = y)) := by omega

#print axioms diagonal_core_profile
#print axioms diagonal_total_mass
#print axioms positive_suffix_sum
#print axioms diagonal_initial_coefficient
#print axioms three_distinct_not_two_values
end DiagonalFork57

namespace SmoothForkOrders57

theorem smoothOrderCases (f v t : Nat)
    (hf : 0 < f) (hv : 0 < v)
    (ht : t = 2 \/ t = 4 \/ t = 6)
    (hcop : Nat.Coprime t v)
    (hlo : f * v < t) (hhi : t < 2 * f * v) :
    (t = 4 /\ ((f = 1 /\ v = 3) \/ (f = 3 /\ v = 1))) \/
    (t = 6 /\ ((f = 1 /\ v = 5) \/ (f = 4 /\ v = 1) \/ (f = 5 /\ v = 1))) := by
  rcases ht with ht | ht | ht
  · subst t
    have hp : 0 < f * v := Nat.mul_pos hf hv
    have hprod : f * v = 1 := by omega
    have hhi1 : 2 < 2 * (f * v) := by simpa [Nat.mul_assoc] using hhi
    rw [hprod] at hhi1
    have hf1 : f = 1 := Nat.eq_one_of_mul_eq_one_right hprod
    have hv1 : v = 1 := Nat.eq_one_of_mul_eq_one_left hprod
    omega
  · subst t
    have hvle : v ≤ f * v := Nat.le_mul_of_pos_left v hf
    have hfLe : f ≤ f * v := Nat.le_mul_of_pos_right f hv
    have hvCases : v = 1 \/ v = 2 \/ v = 3 := by omega
    rcases hvCases with hv1 | hv2 | hv3
    · subst v
      have hf3 : f = 3 := by omega
      exact Or.inl ⟨rfl, Or.inr ⟨hf3, rfl⟩⟩
    · subst v
      have hbad : Not (Nat.Coprime 4 2) := by decide
      exact False.elim (hbad hcop)
    · subst v
      have hf1 : f = 1 := by omega
      exact Or.inl ⟨rfl, Or.inl ⟨hf1, rfl⟩⟩
  · subst t
    have hvle : v ≤ f * v := Nat.le_mul_of_pos_left v hf
    have hfLe : f ≤ f * v := Nat.le_mul_of_pos_right f hv
    have hvCases : v = 1 \/ v = 2 \/ v = 3 \/ v = 4 \/ v = 5 := by omega
    rcases hvCases with hv1 | hv2 | hv3 | hv4 | hv5
    · subst v
      have hfCases : f = 4 \/ f = 5 := by omega
      rcases hfCases with hf4 | hf5
      · exact Or.inr ⟨rfl, Or.inr (Or.inl ⟨hf4, rfl⟩)⟩
      · exact Or.inr ⟨rfl, Or.inr (Or.inr ⟨hf5, rfl⟩)⟩
    · subst v
      have hbad : Not (Nat.Coprime 6 2) := by decide
      exact False.elim (hbad hcop)
    · subst v
      have hbad : Not (Nat.Coprime 6 3) := by decide
      exact False.elim (hbad hcop)
    · subst v
      have hbad : Not (Nat.Coprime 6 4) := by decide
      exact False.elim (hbad hcop)
    · subst v
      have hf1 : f = 1 := by omega
      exact Or.inr ⟨rfl, Or.inl ⟨hf1, rfl⟩⟩

theorem smoothSuffixRatios (f v t g k M : Nat)
    (hf : 0 < f) (hv : 0 < v) (hg : 0 < g)
    (hM : M = f * (g * v)) (hk : k = g * t)
    (ht : t = 2 \/ t = 4 \/ t = 6)
    (hcop : Nat.Coprime t v)
    (hlo : M < k) (hhi : k < 2 * M) :
    (3 * k = 4 * M) \/ (5 * k = 6 * M) \/ (2 * k = 3 * M) := by
  have h1 : g * (f * v) < g * t := by
    calc
      g * (f * v) = f * (g * v) := by simp [Nat.mul_assoc, Nat.mul_left_comm, Nat.mul_comm]
      _ = M := hM.symm
      _ < k := hlo
      _ = g * t := hk
  have hlo' : f * v < t := (Nat.mul_lt_mul_left hg).mp h1
  have h2 : g * t < g * (2 * f * v) := by
    calc
      g * t = k := hk.symm
      _ < 2 * M := hhi
      _ = g * (2 * f * v) := by rw [hM]; simp [Nat.mul_assoc, Nat.mul_left_comm, Nat.mul_comm]
  have hhi' : t < 2 * f * v := (Nat.mul_lt_mul_left hg).mp h2
  have hc := smoothOrderCases f v t hf hv ht hcop hlo' hhi'
  rcases hc with ⟨ht4, hcases⟩ | ⟨ht6, hcases⟩
  · rcases hcases with ⟨hf1, hv3⟩ | ⟨hf3, hv1⟩
    · subst t; subst f; subst v; subst k; subst M
      omega
    · subst t; subst f; subst v; subst k; subst M
      omega
  · rcases hcases with ⟨hf1, hv5⟩ | ⟨hf4, hv1⟩ | ⟨hf5, hv1⟩
    · subst t; subst f; subst v; subst k; subst M
      omega
    · subst t; subst f; subst v; subst k; subst M
      omega
    · subst t; subst f; subst v; subst k; subst M
      omega

#print axioms smoothOrderCases
#print axioms smoothSuffixRatios
end SmoothForkOrders57

namespace ResiduePattern57

theorem coprime_two_three (H : Nat) (hc : Nat.Coprime H 6) :
    Nat.Coprime H 2 /\ Nat.Coprime H 3 := by
  have hG2 : H.gcd 2 ∣ H.gcd 6 := by
    apply Nat.dvd_gcd
    · exact Nat.gcd_dvd_left H 2
    · exact Nat.dvd_trans (Nat.gcd_dvd_right H 2) (by decide : 2 ∣ 6)
  have hG3 : H.gcd 3 ∣ H.gcd 6 := by
    apply Nat.dvd_gcd
    · exact Nat.gcd_dvd_left H 3
    · exact Nat.dvd_trans (Nat.gcd_dvd_right H 3) (by decide : 3 ∣ 6)
  have hG2one : H.gcd 2 ∣ 1 := by
    simpa [Nat.Coprime.gcd_eq_one hc] using hG2
  have hG3one : H.gcd 3 ∣ 1 := by
    simpa [Nat.Coprime.gcd_eq_one hc] using hG3
  constructor
  · unfold Nat.Coprime
    exact Nat.dvd_one.mp hG2one
  · unfold Nat.Coprime
    exact Nat.dvd_one.mp hG3one

theorem repeatedMinimumResidues (H r m n : Nat)
    (hc : Nat.Coprime H 6)
    (hr : H ∣ r)
    (hsum : 2*m+n = 2*r)
    (hmn : m < n)
    (hnlt : n < 2*m)
    (hmnot : Not (H ∣ m)) :
    Not (H ∣ n) /\ Not (H ∣ (n-m)) /\ n < 2*m := by
  have hcop := coprime_two_three H hc
  have h2r : H ∣ 2*r := by
    exact Nat.dvd_trans (Nat.dvd_mul_left H 2) (Nat.mul_dvd_mul_left 2 hr)
  have hsumdiv : H ∣ 2*m+n := by simpa [hsum] using h2r
  have hnnot : Not (H ∣ n) := by
    intro hn
    have h2m : H ∣ 2*m := by
      have h := Nat.dvd_sub hsumdiv hn
      simpa using h
    have hm : H ∣ m := Nat.Coprime.dvd_of_dvd_mul_left hcop.1 h2m
    exact hmnot hm
  have hdiffnot : Not (H ∣ (n-m)) := by
    intro hdiff
    have h3m : H ∣ 3*m := by
      have h := Nat.dvd_sub hsumdiv hdiff
      have heq : (2*m+n)-(n-m) = 3*m := by omega
      simpa [heq] using h
    have hm : H ∣ m := Nat.Coprime.dvd_of_dvd_mul_left hcop.2 h3m
    exact hmnot hm
  exact ⟨hnnot, hdiffnot, hnlt⟩

#print axioms coprime_two_three
#print axioms repeatedMinimumResidues
end ResiduePattern57
