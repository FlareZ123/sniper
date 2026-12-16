import Std

set_option maxHeartbeats 1000000

private theorem rat_sq_nonneg (x : Rat) : 0 ≤ x*x := by
  rcases Rat.le_total (a := 0) (b := x) with h | h
  · exact Rat.mul_nonneg h h
  · have h' : 0 ≤ -x := by grind
    have hs := Rat.mul_nonneg h' h'
    have he : (-x)*(-x)=x*x := by grind
    rw [he] at hs
    exact hs

-- The two spectral bounds and nonnegative Euclidean overlap imply the angle.
theorem cone_angle (m M qplus qminus t : Rat)
    (hm : 0 < m) (hM : 0 < M) (hq : qminus ≤ qplus)
    (hlo : m*qplus ≤ 2+2*t) (hhi : 2-2*t ≤ M*qminus) :
    -(M-m) ≤ (M+m)*t := by
  have hM0 : 0 ≤ M := Rat.le_of_lt hM
  have hm0 : 0 ≤ m := Rat.le_of_lt hm
  have h1 := Rat.mul_le_mul_of_nonneg_left hlo hM0
  have h2 := Rat.mul_le_mul_of_nonneg_left hhi hm0
  have h3 := Rat.mul_le_mul_of_nonneg_left hq (Rat.mul_nonneg hM0 hm0)
  have he1 : M*(m*qplus) = (M*m)*qplus := by grind
  have he2 : m*(M*qminus) = (M*m)*qminus := by grind
  have he3 : M*(2+2*t)-m*(2-2*t)=2*((M+m)*t+(M-m)) := by grind
  rw [he1] at h1
  rw [he2] at h2
  have h4 : m*(2-2*t) ≤ M*(2+2*t) := by grind
  grind

-- General rank-one positive semidefinite quadratic form.
theorem rank_one_psd (A B C U V : Rat) (hA : 0 < A) (hdet : A*B=C*C) :
    0 ≤ A*U*U+B*V*V-2*C*U*V := by
  have hsq := rat_sq_nonneg (A*U-C*V)
  have he : A*(A*U*U+B*V*V-2*C*U*V) = (A*U-C*V)*(A*U-C*V) := by grind
  have h : A*0 ≤ A*(A*U*U+B*V*V-2*C*U*V) := by grind
  exact Rat.le_of_mul_le_mul_left h hA

-- Algebraic form of the comparison once the two-cone angle is bounded.
theorem cone_bound_sq (u v ip r k a : Rat)
    (ha1 : a ≤ 1) (hk : 1 < k)
    (hip : -(r*u*v) ≤ ip)
    (hdet : (k-1)*(k-a*a) = r*r*(k-a)*(k-a)) :
    0 ≤ k*(u*u+v*v+2*ip) - (u*u+a*a*v*v+2*a*ip) := by
  have hA : 0 < k-1 := by grind
  have hdet' : (k-1)*(k-a*a) = (r*(k-a))*(r*(k-a)) := by grind
  have hq := rank_one_psd (k-1) (k-a*a) (r*(k-a)) u v hA hdet'
  have hka : 0 ≤ 2*(k-a) := by grind
  have hp : 0 ≤ ip+r*u*v := by grind
  have hc := Rat.mul_nonneg hka hp
  have he : k*(u*u+v*v+2*ip) - (u*u+a*a*v*v+2*a*ip) =
    ((k-1)*u*u+(k-a*a)*v*v-2*(r*(k-a))*u*v)+2*(k-a)*(ip+r*u*v) := by grind
  grind

-- Sharpness certificate: the determinant equation gives a null direction.
theorem extremal_null (A B C U V : Rat) (hA : 0 < A)
    (hdet : A*B=C*C) (hnull : A*U=C*V) :
    A*U*U+B*V*V-2*C*U*V=0 := by
  have he : A*(A*U*U+B*V*V-2*C*U*V)=0 := by grind
  have he' : A*(A*U*U+B*V*V-2*C*U*V)=A*0 := by grind
  apply Rat.le_antisymm
  · apply Rat.le_of_mul_le_mul_left (c := A) _ hA
    grind
  · apply Rat.le_of_mul_le_mul_left (c := A) _ hA
    grind

#print axioms cone_angle
#print axioms rank_one_psd
#print axioms cone_bound_sq
#print axioms extremal_null
