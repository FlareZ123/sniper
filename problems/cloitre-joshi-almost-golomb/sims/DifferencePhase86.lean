import Std

namespace DifferencePhase86

/-- The signed boundary displacement and phase give an exact inverse error. -/
theorem inverse_error (m x h e A : Int)
    (_hm : 0<=m) (hx : x=m*h+e+A)
    (hA : 0<=A ∧ A<=m) (he : -h<=e ∧ e<=h) :
    -(h+m)<=x-m*h ∧ x-m*h<=h+m := by omega

theorem inverse_error_negative (m x h e A : Int)
    (_hm : 0<=m) (hx : x=m*h+e+A)
    (hA : 0<=A ∧ A<=m) (he : h<=e ∧ e<= -h) :
    -(-h+m)<=x-m*h ∧ x-m*h<= -h+m := by omega

/-- Each low-phase period is exactly r-s+j+1. -/
theorem period_identity (g m s r j delta P : Int)
    (hr : r=g*m+s) (hd : delta=m-j-1)
    (hp : P=g*delta+(g+1)*(m-delta)) : P=r-s+j+1 := by
  rw [Int.add_mul,Int.one_mul,Int.mul_sub] at hp
  rw [hr]
  omega

theorem period_margin (r s j P : Int)
    (hp : P=r-s+j+1) (hs : j+2<s) : P<r-1 := by omega

/-- A unique marker in a periodic word forbids a nontrivial cyclic rotation. -/
theorem marker_rotation (P k t : Int) (f : Int → Bool)
    (hp : 0<P) (_ht : 0<=t ∧ t<P)
    (hf : f t=true)
    (hu : ∀ x : Int, 0<=x → x<P → f x=true → x=t)
    (hrot : f ((t+k)%P)=f t) : k%P=0 := by
  have hnon := Int.emod_nonneg (t+k) (by omega : P≠0)
  have hlt := Int.emod_lt_of_pos (t+k) hp
  have hEq := hu ((t+k)%P) hnon hlt (hrot.trans hf)
  have hsum := Int.emod_add_mul_ediv (t+k) P
  have hdiv : k=P*((t+k)/P) := by omega
  rw [hdiv]
  simp

/-- Two distinct multiples of a large divisor cannot be in a short interval. -/
theorem divisor_separation (D x y a b : Int)
    (hD : 0<D) (hx : x=D*a) (hy : y=D*b) (hxy : x<y) :
    D<=y-x := by
  have hab : a<b := by
    by_cases h : a<b
    · exact h
    · have hp := Int.mul_le_mul_of_nonneg_left (show b<=a by omega) (by omega : 0<=D)
      omega
  have hp := Int.mul_le_mul_of_nonneg_left (show a+1<=b by omega) (by omega : 0<=D)
  rw [Int.mul_add,Int.one_mul] at hp
  omega

/-- Equal shifted corrections from same-parity lengths recover the bits. -/
theorem shifted_collision (x y t t' u : Int)
    (hx : 0<=x ∧ x<=1) (hy : 0<=y ∧ y<=1)
    (hu : u≠0) (hpar : t%2=t'%2)
    (heq : x-t*u=y-t'*u) : t=t' ∧ x=y := by
  have hprod : (t-t')*u=x-y := by rw [Int.sub_mul]; omega
  have hdiff : t-t'=2*(t/2-t'/2) := by
    have h1 := Int.emod_add_mul_ediv t 2
    have h2 := Int.emod_add_mul_ediv t' 2
    omega
  have hsmall : -1<= (t-t')*u ∧ (t-t')*u<=1 := by omega
  have ht : t=t' := by
    by_cases h : t=t'
    · exact h
    · have hn : t/2-t'/2≠0 := by omega
      have hp : (t/2-t'/2)*u≠0 := Int.mul_ne_zero hn hu
      rw [hdiff,Int.mul_assoc] at hsmall
      omega
  rw [ht] at heq
  exact ⟨ht,by omega⟩

#print axioms inverse_error
#print axioms inverse_error_negative
#print axioms period_identity
#print axioms period_margin
#print axioms marker_rotation
#print axioms divisor_separation
#print axioms shifted_collision

end DifferencePhase86
