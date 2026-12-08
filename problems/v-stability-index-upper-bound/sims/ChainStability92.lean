import Std
namespace ChainStability92

-- Geometric Bezout certificate: q-1 is invertible modulo q^m.
theorem geom_bezout (q : Int) (m : Nat) : ∃ S : Int, (q-1)*S=q^m-1 := by
  induction m with
  | zero => exact ⟨0, by simp⟩
  | succ m ih =>
    obtain ⟨S,hS⟩ := ih
    refine ⟨q*S+1, ?_⟩
    calc
      (q-1)*(q*S+1) = q*((q-1)*S)+(q-1) := by
        rw [Int.mul_add, Int.mul_one]
        congr 1
        ac_rfl
      _ = q*(q^m-1)+(q-1) := by rw [hS]
      _ = q^(m+1)-1 := by
        rw [Int.pow_succ, Int.mul_sub, Int.mul_one, Int.mul_comm (q^m) q]
        omega

-- An explicit factorization, without invoking a gcd or a cancellation oracle.
theorem factor_through (t Q S h c : Int)
    (hS : t*S=Q-1) (hh : t*h=Q*c) : h=Q*(h-S*c) := by
  calc
    h = Q*h-(Q-1)*h := by rw [Int.sub_mul, Int.one_mul]; omega
    _ = Q*h-(t*S)*h := by rw [hS]
    _ = Q*h-S*(t*h) := by simp [Int.mul_comm, Int.mul_left_comm, Int.mul_assoc]
    _ = Q*(h-S*c) := by rw [hh, Int.mul_sub]; simp [Int.mul_comm, Int.mul_left_comm, Int.mul_assoc]

theorem odd_half_inverse (r : Int) : (2*r-1)*r=1+(2*r+1)*(r-1) := by
  simp [Int.sub_mul, Int.add_mul, Int.mul_sub, Int.mul_one, Int.one_mul, Int.mul_assoc]
  omega

theorem signed_unit_residue (r s z sign : Int)
    (hs : (2*r-1)*s=sign+(2*r+1)*z) :
    ∃ l : Int, s=sign*r+(2*r+1)*l := by
  refine ⟨z*r-(r-1)*s, ?_⟩
  have he : ((2*r-1)*r)*s=(sign+(2*r+1)*z)*r := calc
    _ = ((2*r-1)*s)*r := by ac_rfl
    _ = _ := by rw [hs]
  have hh1 : ((2*r-1)*r)*s=s+(2*r+1)*((r-1)*s) := by
    rw [odd_half_inverse, Int.add_mul, Int.one_mul, Int.mul_assoc]
  have hh2 : (sign+(2*r+1)*z)*r=sign*r+(2*r+1)*(z*r) := by
    rw [Int.add_mul, Int.mul_assoc]
  rw [hh1, hh2] at he
  rw [Int.mul_sub]
  omega

theorem signed_residue_no_small (r s l sign : Int) (hr : 0<r)
    (hsg : sign=1 ∨ sign= -1) (hs : s=sign*r+(2*r+1)*l)
    (hlo : -r<s) (hhi : s<r) : False := by
  have hd : 0≤2*r+1 := by omega
  by_cases hl : 0≤l
  · have hpos : 0≤(2*r+1)*l := Int.mul_nonneg hd hl
    rcases hsg with hsg | hsg
    · rw [hsg, Int.one_mul] at hs; omega
    · rw [hsg, Int.neg_mul, Int.one_mul] at hs
      by_cases hz : l=0
      · simp [hz] at hs; omega
      · have hb := Int.mul_le_mul_of_nonneg_left (show 1≤l by omega) hd
        rw [Int.mul_one] at hb
        omega
  · have hb := Int.mul_le_mul_of_nonneg_left (show l≤ -1 by omega) hd
    rw [Int.mul_neg, Int.mul_one] at hb
    rcases hsg with hsg | hsg
    · rw [hsg, Int.one_mul] at hs; omega
    · rw [hsg, Int.neg_mul, Int.one_mul] at hs; omega

-- The root x_m-z forces a distinguished generator count of magnitude at
-- least r * (2r)^m, where m is the number of chain links before x_m.
theorem root_budget (r h z sign : Int) (m : Nat) (hr : 0<r)
    (hsg : sign=1 ∨ sign= -1)
    (hh : (2*r-1)*h=sign*(2*r)^m+(2*r+1)*(2*r)^m*z) :
    ¬(-r*(2*r)^m<h ∧ h<r*(2*r)^m) := by
  let Q : Int := (2*r)^m
  have hQ : 0<Q := Int.pow_pos (by omega : 0<2*r)
  obtain ⟨S,hS⟩ := geom_bezout (2*r) m
  change (2*r-1)*S=Q-1 at hS
  change (2*r-1)*h=sign*Q+(2*r+1)*Q*z at hh
  have hf : (2*r-1)*h=Q*(sign+(2*r+1)*z) := by
    rw [hh, Int.mul_add]
    simp [Int.mul_comm, Int.mul_left_comm, Int.mul_assoc]
  obtain ⟨s,hs⟩ : ∃ s : Int, h=Q*s := ⟨h-S*(sign+(2*r+1)*z),factor_through _ _ _ _ _ hS hf⟩
  have hm : Q*((2*r-1)*s)=Q*(sign+(2*r+1)*z) := by
    rw [← hf, hs]
    simp [Int.mul_comm, Int.mul_left_comm, Int.mul_assoc]
  have he : (2*r-1)*s=sign+(2*r+1)*z := Int.eq_of_mul_eq_mul_left (by omega : Q≠0) hm
  obtain ⟨l,hl⟩ := signed_unit_residue r s z sign he
  intro hsmall
  change -r*Q<h ∧ h<r*Q at hsmall
  have hlo : -r<s := by
    by_cases hn : -r<s
    · exact hn
    · have hb := Int.mul_le_mul_of_nonneg_left (show s≤ -r by omega) (by omega : 0≤Q)
      rw [← hs, Int.mul_comm Q (-r)] at hb
      omega
  have hhi : s<r := by
    by_cases hn : s<r
    · exact hn
    · have hb := Int.mul_le_mul_of_nonneg_left (show r≤s by omega) (by omega : 0≤Q)
      rw [← hs, Int.mul_comm Q r] at hb
      omega
  exact signed_residue_no_small r s l sign hr hsg hl hlo hhi

-- All natural cubic representatives have absolute value <= Q. A distinct
-- lift changes the count by a nonzero multiple of 3Q and cannot lie strictly
-- between -2Q and 2Q. This is the exact-onset uniqueness step.
theorem cubic_unique_lift (Q u h l : Int) (hQ : 0<Q)
    (hu : -Q≤u ∧ u≤Q) (hh : h=u+3*Q*l)
    (hb : -2*Q<h ∧ h<2*Q) : l=0 := by
  by_cases hl : 0<l
  · have hmul := Int.mul_le_mul_of_nonneg_left (show 1≤l by omega) (show 0≤3*Q by omega)
    rw [Int.mul_one] at hmul
    omega
  · by_cases hn : l<0
    · have hmul := Int.mul_le_mul_of_nonneg_left (show l≤ -1 by omega) (show 0≤3*Q by omega)
      rw [Int.mul_neg, Int.mul_one] at hmul
      omega
    · omega

#print axioms geom_bezout
#print axioms factor_through
#print axioms odd_half_inverse
#print axioms signed_unit_residue
#print axioms signed_residue_no_small
#print axioms root_budget
#print axioms cubic_unique_lift
end ChainStability92
