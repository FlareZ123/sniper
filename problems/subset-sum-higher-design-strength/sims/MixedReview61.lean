import Std

namespace MixedReview61

/-- Congruence of an arbitrary integer pair with a specified modulus. -/
def Cong (p x y : Int) : Prop := ∃ z : Int, x-y = p*z

theorem cong_mod (p x y : Int) : Cong p x y ↔ x%p = y%p := by
  rw [Int.emod_eq_emod_iff_emod_sub_eq_zero, ← Int.dvd_iff_emod_eq_zero]
  rfl

/-- Reflection of the deletion exponent in the midpoint quotient, valid
for every modulus and arbitrary deletion coordinate b, without any size bound. -/
theorem midpoint_reflect (p b v T J h i : Int)
    (hv : Cong p (2*v) b) (hc : Cong p (J*b) (2*T)) :
    Cong p (h*v+i*b) T ↔ Cong p (h*v+(J-h-i)*b) T := by
  obtain ⟨a, ha⟩ := hv
  obtain ⟨s, hs⟩ := hc
  constructor <;> intro H <;> obtain ⟨z,hz⟩ := H
  · refine ⟨s+h*a-z, ?_⟩
    grind
  · refine ⟨s+h*a-z, ?_⟩
    grind

/-- In a signed forced exponent, reflection reverses parity. -/
theorem midpoint_parity (J h i : Nat) (hJ : J%2=0) (hh : h%2=1)
    (hi : h+i≤J) : (J-h-i)%2 = 1-i%2 := by omega

def sgn (i : Nat) : Int := if i%2=0 then 1 else -1

theorem midpoint_sign (J h i : Nat) (hJ : J%2=0) (hh : h%2=1)
    (hi : h+i≤J) : sgn (J-h-i) = -sgn i := by
  have H := midpoint_parity J h i hJ hh hi
  unfold sgn
  split <;> split <;> omega

theorem sum_map_neg (xs : List Nat) (f : Nat → Int) :
    (xs.map (fun x => -f x)).sum = -(xs.map f).sum := by
  induction xs with
  | nil => simp
  | cons x xs ih => simp [ih, Int.neg_add]

/-- Any integer-valued antisymmetric function on a closed finite interval
has sum zero. This applies to actual indicator-weighted terms, not just
formal polynomials. -/
theorem reflect_sum_zero (n : Nat) (f : Nat → Int)
    (H : ∀ i, i≤n → f (n-i) = -f i) :
    ((List.range (n+1)).map f).sum = 0 := by
  let xs := (List.range (n+1)).map f
  have hrev : xs.reverse = (List.range (n+1)).map (fun i => -f i) := by
    apply List.ext_getElem
    · simp [xs]
    · intro i hi hj
      have hil : i<n+1 := by simpa [xs] using hi
      rw [List.getElem_reverse]
      simp only [xs,List.length_map,List.length_range,List.getElem_map,List.getElem_range]
      rw [show n+1-1-i=n-i by omega, H i (by omega)]
  have heq : xs.sum = -xs.sum := by
    calc
      xs.sum = xs.reverse.sum := (List.sum_reverse xs).symm
      _ = ((List.range (n+1)).map (fun i => -f i)).sum := by rw [hrev]
      _ = -xs.sum := sum_map_neg _ _
  change xs.sum = 0
  omega

/-- Exact signed term in the raw character orthogonality count.
Here h is the forced-point multiplicity and i the deletion multiplicity. -/
def rawTerm (p b v T : Int) (h i : Nat) : Int :=
  if ((h:Int)*v + (i:Int)*b)%p = T%p then sgn i else 0

theorem rawTerm_reflect (p b v T : Int) (J h i : Nat)
    (hv : Cong p (2*v) b) (hc : Cong p ((J:Int)*b) (2*T))
    (hJ : J%2=0) (hh : h%2=1) (hi : h+i≤J) :
    rawTerm p b v T h (J-h-i) = -rawTerm p b v T h i := by
  have H := midpoint_reflect p b v T (J:Int) (h:Int) (i:Int) hv hc
  rw [cong_mod, cong_mod] at H
  have hcast : ((J-h-i:Nat):Int) = (J:Int)-(h:Int)-(i:Int) := by omega
  have Hp := midpoint_sign J h i hJ hh hi
  unfold rawTerm
  rw [hcast]
  by_cases C : ((h:Int)*v+(i:Int)*b)%p=T%p
  · rw [if_pos C, if_pos (H.mp C), Hp]
  · rw [if_neg C, if_neg (fun x => C (H.mpr x))]
    decide

/-- The actual signed triangular row is zero for every odd h at a centered
midpoint in the quotient. -/
theorem centered_row_zero (p b v T : Int) (J h : Nat)
    (hv : Cong p (2*v) b) (hc : Cong p ((J:Int)*b) (2*T))
    (hJ : J%2=0) (hh : h%2=1) (hle : h≤J) :
    ((List.range (J-h+1)).map (rawTerm p b v T h)).sum = 0 := by
  apply reflect_sum_zero
  intro i hi
  exact rawTerm_reflect p b v T J h i hv hc hJ hh (by omega)

def signedRaw (p b v T : Int) (J : Nat) : Int :=
  ((List.range (J+1)).map (fun h =>
    if h%2=1 then ((List.range (J-h+1)).map (rawTerm p b v T h)).sum else 0)).sum

theorem sum_all_zero (xs : List Nat) (f : Nat → Int)
    (H : ∀ x, x∈xs → f x=0) : (xs.map f).sum=0 := by
  induction xs with
  | nil => simp
  | cons x xs ih =>
    have hx : f x = 0 := H x (by simp)
    have ht : ∀ y, y∈xs → f y=0 := fun y hy => H y (by simp [hy])
    simp [hx, ih ht]

/-- Full signed raw cancellation, not merely a pointwise test. -/
theorem centered_signed_zero (p b v T : Int) (J : Nat)
    (hv : Cong p (2*v) b) (hc : Cong p ((J:Int)*b) (2*T))
    (hJ : J%2=0) : signedRaw p b v T J = 0 := by
  unfold signedRaw
  apply sum_all_zero
  intro h hm
  have hle : h≤J := by have H := List.mem_range.mp hm; omega
  split
  · rename_i hh
    exact centered_row_zero p b v T J h hv hc hJ hh hle
  · rfl

/-- Algebraic simultaneous-resonance obstruction in the high band.
The two zero-moment equations cannot both hold in the nonmiddle case. -/
theorem nonresonance (P Q r S : Int) (hP : 0<P) (hQ : 0<Q)
    (hr : r<P) (hS : 0<S) (lin : Q*r=P*S)
    (quad : Q*(r*(r+1)*(2*Q+1-S)+(P-r)*(P-r-1)*S)
      =(P+1)*P*S*(2*Q+1-S)) : False := by
  have hfactor : (P-r)*S*(Q*(P-r-1)-P*(2*Q+1-S))=0 := by grind
  have hprod : (P-r)*S ≠ 0 := by
    have H : 0 < (P-r)*S := Int.mul_pos (by omega) hS
    omega
  have hlin : Q*(P-r-1)-P*(2*Q+1-S)=0 := by
    rcases Int.mul_eq_zero.mp hfactor with H|H
    · contradiction
    · exact H
  have hsum : P*Q+P+Q=0 := by grind
  have hPQ : 0<P*Q := Int.mul_pos hP hQ
  omega

end MixedReview61
#print axioms MixedReview61.midpoint_reflect
#print axioms MixedReview61.midpoint_parity
#print axioms MixedReview61.reflect_sum_zero
#print axioms MixedReview61.rawTerm_reflect
#print axioms MixedReview61.centered_row_zero
#print axioms MixedReview61.centered_signed_zero
#print axioms MixedReview61.nonresonance
