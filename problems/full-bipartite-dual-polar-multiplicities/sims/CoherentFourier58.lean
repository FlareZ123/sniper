import Std

/-! Scalar arithmetic and extremal trace arguments for the joint spectrum.
The finite-field Fourier decomposition and graph kernel arguments are analytic. -/
namespace CoherentFourier58

/-- Factorization used in the Hermitian trace fraction. -/
theorem hermitian_factor (r : Int) :
    (r+1)*(r*r-1) = (r*r*r-1)+r*(r-1) := by
  simp only [Int.sub_eq_add_neg, Int.mul_add, Int.add_mul, Int.mul_neg,
    Int.one_mul, Int.mul_one, Int.mul_assoc]
  omega

/-- Rank-one trace cancellation after subtracting the lower support block. -/
theorem trace_subtraction (a b z c : Int) :
    (a*z+c)-(b*z+c)=(a-b)*z := by
  rw [Int.sub_mul]
  omega

/-- Elliptic second moment numerator, with the projective-line count cleared. -/
theorem elliptic_moment (q l Q : Int) (h : (q-1)*l=Q-1) :
    (q-1)*((q-1)*(q*q-1)*l)+(q*q-1)*(q*q-1)=
      (q*q-1)*((q-1)*Q+q*q-q) := by
  calc
    _ = (q*q-1)*((q-1)*((q-1)*l)+(q*q-1)) := by
      simp only [Int.mul_add]
      ac_rfl
    _ = _ := by
      rw [h]
      apply congrArg (fun x => (q*q-1)*x)
      rw [Int.mul_sub, Int.mul_one]
      omega

/-- First and second moments uniquely determine masses at +a, -a, and 0
    once divided by a and a^2. -/
theorem three_masses (p n z total first second : Int)
    (h0 : p+n+z=total) (h1 : p-n=first) (h2 : p+n=second) :
    2*p=second+first ∧ 2*n=second-first ∧ z=total-second := by omega

theorem sum_ge (xs : List Int) (lo : Int) (hlo : ∀ x ∈ xs, lo≤x) :
    (↑xs.length : Int)*lo ≤ xs.sum := by
  induction xs with
  | nil => simp
  | cons a xs ih =>
    have ha : lo≤a := hlo a (by simp)
    have ht : ∀ x ∈ xs, lo≤x := fun x hx => hlo x (by simp [hx])
    have hl := ih ht
    simp only [List.length_cons, List.sum_cons, Int.natCast_add, Int.natCast_one,
      Int.add_mul, Int.one_mul]
    omega

/-- An extreme mean in a finite spectrum forces every eigenvalue to be
    that extreme; this is the integer-scaled form of the argument. -/
theorem extreme_sum (xs : List Int) (lo : Int)
    (hlo : ∀ x ∈ xs, lo≤x) (hs : xs.sum=(↑xs.length : Int)*lo) :
    ∀ x ∈ xs, x=lo := by
  induction xs with
  | nil => simp
  | cons a xs ih =>
    have ha : lo≤a := hlo a (by simp)
    have ht : ∀ x ∈ xs, lo≤x := fun x hx => hlo x (by simp [hx])
    have lower := sum_ge xs lo ht
    simp only [List.length_cons, List.sum_cons, Int.natCast_add, Int.natCast_one,
      Int.add_mul, Int.one_mul] at hs
    have hae : a=lo := by omega
    have hse : xs.sum=(↑xs.length : Int)*lo := by omega
    intro x hx
    rcases List.mem_cons.mp hx with hx | hx
    · simpa [hx] using hae
    · exact ih ht hse x hx

end CoherentFourier58

#print axioms CoherentFourier58.hermitian_factor
#print axioms CoherentFourier58.trace_subtraction
#print axioms CoherentFourier58.elliptic_moment
#print axioms CoherentFourier58.three_masses
#print axioms CoherentFourier58.extreme_sum
