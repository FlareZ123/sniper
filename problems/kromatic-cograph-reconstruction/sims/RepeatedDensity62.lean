import Std

namespace RepeatedDensity62

/-- The density of a selected subrectangle in a complete bipartite block.
    Here p/q is an upper bound on the block density. -/
theorem density_identity (p q a b x y : Int) :
    (a+b)*(p*(x+y)-q*x*y) =
      (p*(a+b)-q*a*b)*(x+y) + q*(a*x*(b-y)+b*y*(a-x)) := by
  grind

/-- The selected subrectangle has nonnegative density deficit. -/
theorem density_nonneg (p q a b x y : Int)
    (hq : 0 < q) (ha : 0 < a) (hb : 0 < b)
    (hx : 0 ≤ x) (hxa : x ≤ a) (hy : 0 ≤ y) (hyb : y ≤ b)
    (hmax : q*a*b ≤ p*(a+b)) : 0 ≤ p*(x+y)-q*x*y := by
  have hfirst : 0 ≤ (p*(a+b)-q*a*b)*(x+y) := Int.mul_nonneg (by omega) (by omega)
  have hleft : 0 ≤ a*x*(b-y) := Int.mul_nonneg (Int.mul_nonneg (by omega) hx) (by omega)
  have hright : 0 ≤ b*y*(a-x) := Int.mul_nonneg (Int.mul_nonneg (by omega) hy) (by omega)
  have hsecond : 0 ≤ q*(a*x*(b-y)+b*y*(a-x)) := Int.mul_nonneg (by omega) (by omega)
  have hi := density_identity p q a b x y
  by_cases hn : 0 ≤ p*(x+y)-q*x*y
  · exact hn
  · have hh : (a+b)*(p*(x+y)-q*x*y)<0 := Int.mul_neg_of_pos_of_neg (by omega) (by omega)
    omega

/-- Exactly the empty selection, or the full block at a tied density,
    has zero deficit.  This verifies the support of the initial face. -/
theorem density_zero_iff (p q a b x y : Int)
    (_hp : 0 < p) (hq : 0 < q) (ha : 0 < a) (hb : 0 < b)
    (hx : 0 ≤ x) (hxa : x ≤ a) (hy : 0 ≤ y) (hyb : y ≤ b)
    (hmax : q*a*b ≤ p*(a+b)) :
    p*(x+y)-q*x*y = 0 ↔
       (x=0 ∧ y=0) ∨ (p*(a+b)=q*a*b ∧ x=a ∧ y=b) := by
  constructor
  · intro h
    have hsum : (p*(a+b)-q*a*b)*(x+y) + q*(a*x*(b-y)+b*y*(a-x)) = 0 := by
      rw [← density_identity, h, Int.mul_zero]
    have hfirst : 0 ≤ (p*(a+b)-q*a*b)*(x+y) := Int.mul_nonneg (by omega) (by omega)
    have hleft : 0 ≤ a*x*(b-y) := Int.mul_nonneg (Int.mul_nonneg (by omega) hx) (by omega)
    have hright : 0 ≤ b*y*(a-x) := Int.mul_nonneg (Int.mul_nonneg (by omega) hy) (by omega)
    have hsecond : 0 ≤ q*(a*x*(b-y)+b*y*(a-x)) := Int.mul_nonneg (by omega) (by omega)
    have hfirst0 : (p*(a+b)-q*a*b)*(x+y)=0 := by omega
    have hsecond0 : q*(a*x*(b-y)+b*y*(a-x))=0 := by omega
    have hrest0 : a*x*(b-y)+b*y*(a-x)=0 := by
      rcases Int.mul_eq_zero.mp hsecond0 with hh | hh
      · omega
      · exact hh
    have hleft0 : a*x*(b-y)=0 := by omega
    have hright0 : b*y*(a-x)=0 := by omega
    have hL : x=0 ∨ y=b := by
      rcases Int.mul_eq_zero.mp hleft0 with h1 | h2
      · rcases Int.mul_eq_zero.mp h1 with h1 | h1
        · omega
        · exact Or.inl h1
      · exact Or.inr (by omega)
    have hR : y=0 ∨ x=a := by
      rcases Int.mul_eq_zero.mp hright0 with h1 | h2
      · rcases Int.mul_eq_zero.mp h1 with h1 | h1
        · omega
        · exact Or.inl h1
      · exact Or.inr (by omega)
    rcases hL with hL | hL <;> rcases hR with hR | hR
    · exact Or.inl ⟨hL,hR⟩
    · omega
    · omega
    · right
      refine ⟨?_,hR,hL⟩
      rcases Int.mul_eq_zero.mp hfirst0 with h0 | h0 <;> omega
  · intro h
    rcases h with ⟨rfl,rfl⟩ | ⟨h,rfl,rfl⟩
    · simp
    · omega

theorem sum_nonneg (L : List Int) (h : ∀ a ∈ L, 0 ≤ a) : 0 ≤ L.sum := by
  induction L with
  | nil => simp
  | cons a L ih =>
    have ha := h a (by simp)
    have hL : ∀ b ∈ L, 0 ≤ b := by intro b hb; exact h b (by simp [hb])
    have hs := ih hL
    rw [List.sum_cons]
    omega

/-- Nonnegative density deficits sum to zero only when all vanish. -/
theorem sum_zero_iff (L : List Int) (h : ∀ a ∈ L, 0 ≤ a) :
    L.sum = 0 ↔ ∀ a ∈ L, a=0 := by
  induction L with
  | nil => simp
  | cons a L ih =>
    have ha := h a (by simp)
    have hL : ∀ b ∈ L, 0 ≤ b := by intro b hb; exact h b (by simp [hb])
    have hsum := sum_nonneg L hL
    rw [List.sum_cons]
    constructor
    · intro hz
      have haz : a=0 := by omega
      have htz : L.sum=0 := by omega
      intro b hb
      simp only [List.mem_cons] at hb
      rcases hb with rfl | hb
      · exact haz
      · exact (ih hL).mp htz b hb
    · intro hz
      have haz := hz a (by simp)
      have ht : ∀ b ∈ L, b=0 := by intro b hb; exact hz b (by simp [hb])
      have htz := (ih hL).mpr ht
      omega

/-- The initial supporting functional, multiplied by q*s^2, evaluated
    on the actual three-variable profile T_j(k,m). -/
theorem profile_weight_identity (p q s j k m : Int) :
    -(p*s)*(m+j*k)+(q*s+p)*j*m =
      -(p*(s-j)*m) - s*j*(p*k-q*m) := by
  grind

/-- Exactly the lower zero-edge profiles, upper maximum-density profiles,
    and padding-only intermediate profiles maximize the initial weight. -/
theorem profile_weight_zero_iff (p q s j k m : Int)
    (hp : 0<p) (hs : 0<s) (hj : 0≤j) (hjs : j≤s)
    (_hk : 0≤k) (hm : 0≤m) (hd : q*m≤p*k) :
    -(p*s)*(m+j*k)+(q*s+p)*j*m=0 ↔
      (j=0 ∧ m=0) ∨ (j=s ∧ q*m=p*k) ∨ (k=0 ∧ m=0) := by
  rw [profile_weight_identity]
  constructor
  · intro h
    have h1 : 0≤p*(s-j)*m := Int.mul_nonneg (Int.mul_nonneg (by omega) (by omega)) hm
    have h2 : 0≤s*j*(p*k-q*m) := Int.mul_nonneg (Int.mul_nonneg (by omega) hj) (by omega)
    have hz1 : p*(s-j)*m=0 := by omega
    have hz2 : s*j*(p*k-q*m)=0 := by omega
    have hA : j=s ∨ m=0 := by
      rcases Int.mul_eq_zero.mp hz1 with h | h
      · rcases Int.mul_eq_zero.mp h with h | h <;> omega
      · exact Or.inr h
    have hB : j=0 ∨ q*m=p*k := by
      rcases Int.mul_eq_zero.mp hz2 with h | h
      · rcases Int.mul_eq_zero.mp h with h | h <;> omega
      · exact Or.inr (by omega)
    rcases hA with hA | hA <;> rcases hB with hB | hB
    · omega
    · exact Or.inr (Or.inl ⟨hA,hB⟩)
    · exact Or.inl ⟨hB,hA⟩
    · right; right
      rw [hA, Int.mul_zero] at hB
      rcases Int.mul_eq_zero.mp hB.symm with h | h <;> omega
  · intro h
    rcases h with ⟨rfl,rfl⟩ | ⟨rfl,h⟩ | ⟨rfl,rfl⟩
    · simp
    · have h' : p*k-q*m=0 := by omega
      simp [h']
    · simp

/-- A reduced rational density p/q forces every block order to be a
    multiple of q and its edge count to be the matching multiple of p. -/
theorem primitive_profile (p q k m : Nat) (hq : 0 < q)
    (hc : Nat.Coprime p q) (h : q*m=p*k) :
    ∃ e, k=q*e ∧ m=p*e := by
  have hd : q ∣ p*k := ⟨m,h.symm⟩
  have hcp : Nat.Coprime q p := by
    unfold Nat.Coprime at *
    rwa [Nat.gcd_comm]
  have hk : q ∣ k := hcp.dvd_of_dvd_mul_left hd
  obtain ⟨e,he⟩ := hk
  refine ⟨e,he,?_⟩
  rw [he] at h
  have h' : q*m=q*(p*e) := by calc
    q*m=p*(q*e) := h
    _=q*(p*e) := by ac_rfl
  exact Nat.eq_of_mul_eq_mul_left hq h'

/-- Normalized ramification and pole order are coprime. -/
theorem normalized_ramification (r s : Nat) (hr : 0 < r) :
    Nat.Coprime (r/(r.gcd s)) (s/(r.gcd s)) := by
  unfold Nat.Coprime
  rw [Nat.gcd_div (Nat.gcd_dvd_left r s) (Nat.gcd_dvd_right r s)]
  exact Nat.div_self (Nat.gcd_pos_of_pos_left s hr)

/-- The valuation integrality constraints at two poles force full degree
    when the residual degree is coprime to their gcd. -/
theorem pole_degree (D m0 m1 d : Nat)
    (hc : Nat.Coprime D (m0.gcd m1))
    (h0 : D ∣ m0*d) (h1 : D ∣ m1*d) : D ∣ d := by
  have h := Nat.dvd_gcd h0 h1
  rw [Nat.gcd_mul_right] at h
  exact hc.dvd_of_dvd_mul_left h

/-- Hence there is no nonconstant proper factor with both pole-degree
    divisibilities.  The second pole may be absent, encoded as m1=0. -/
theorem no_proper_degree (D m0 m1 d : Nat)
    (hc : Nat.Coprime D (m0.gcd m1))
    (h0 : D ∣ m0*d) (h1 : D ∣ m1*d) (hd : d<D) : d=0 :=
  Nat.eq_zero_of_dvd_of_lt (pole_degree D m0 m1 d hc h0 h1) hd

/-- Cross-multiplied slope comparison at the odd-padding crossing.
    P'*(x-a) ≥ P and R'*x ≤ R, at P=R>0, imply P'>R'.
    The integer presentation is exact for rational data after clearing
    a common positive denominator. -/
theorem crossing_slope (P Pd R Rd x a : Int)
    (hP : 0 < P) (hEq : P=R) (ha : 0 < a) (hax : a<x)
    (hp : P ≤ Pd*(x-a)) (hr : Rd*x ≤ R) : Rd<Pd := by
  by_cases hn : Rd<Pd
  · exact hn
  · have hle : Pd ≤ Rd := by omega
    have hpos : 0 < Pd := by
      by_cases hneg : 0 < Pd
      · exact hneg
      · have hnon : Pd ≤ 0 := by omega
        have hm := Int.mul_nonpos_of_nonpos_of_nonneg hnon (show 0≤x-a by omega)
        omega
    have hstep : Pd*(x-a) < Pd*x := Int.mul_lt_mul_of_pos_left (by omega) hpos
    have hmul := Int.mul_le_mul_of_nonneg_right hle (show 0≤x by omega)
    omega

/-- Common scaling of all block sizes does not change the normalized
    order exponents. -/
theorem common_scale (c d k : Nat) (hc : 0 < c) (hd : d ∣ k) :
    (c*k)/(c*d) = k/d := by
  by_cases h : d=0
  · simp [h]
  obtain ⟨e,he⟩ := hd
  rw [he]
  have hcd : 0 < c*d := Nat.mul_pos hc (by omega)
  rw [← Nat.mul_assoc]
  rw [Nat.mul_div_cancel_left e hcd, Nat.mul_div_cancel_left e (by omega)]

#print axioms density_identity
#print axioms density_nonneg
#print axioms density_zero_iff
#print axioms sum_zero_iff
#print axioms profile_weight_identity
#print axioms profile_weight_zero_iff
#print axioms primitive_profile
#print axioms normalized_ramification
#print axioms pole_degree
#print axioms no_proper_degree
#print axioms crossing_slope
#print axioms common_scale
end RepeatedDensity62
