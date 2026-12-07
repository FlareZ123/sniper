import Std

namespace PillaiJointAgent59

-- A difference between two solutions on the same product residue determines
-- exactly the difference of the transformed products.
theorem joint_step (a b m Q T Q0 T0 j : Int)
    (hb : b ≠ 0) (h : a*Q = b*T + 1) (h0 : a*Q0 = b*T0 + 1)
    (hq : Q = Q0 + m*b*j) : T = T0 + m*a*j := by
  subst Q
  have h1 : b * (T - (T0 + m*a*j)) = 0 := by
    grind
  have h2 := ((Int.mul_eq_zero.mp h1).resolve_left hb)
  omega

-- Recover a modular restriction on the progression parameter from a
-- divisibility condition on an affine progression, using a supplied inverse.
theorem inverse_restriction (x d j q u k l : Int)
    (hd : d*u = 1 + q*l) (hx : x+d*j=q*k) :
    ∃ z : Int, j+x*u=q*z := by
  refine ⟨u*k-l*j, ?_⟩
  grind

theorem inverse_restriction_converse (x d j q u k l : Int)
    (hd : d*u = 1 + q*l) (hx : j+x*u=q*k) :
    ∃ z : Int, x+d*j=q*z := by
  refine ⟨d*k-l*x, ?_⟩
  grind

-- CRT is particularly simple for t=2q-1, since 2q=1+t.
theorem next_prime_crt (q t j a b u v : Int)
    (ht : t=2*q-1) (hq : j-a=q*u) (hr : j-b=t*v) :
    j-(a+2*q*(b-a))=q*t*(2*v-u) := by
  grind

theorem next_prime_crt_converse (q t j a b w : Int)
    (ht : t=2*q-1) (hj : j=a+2*q*(b-a)+q*t*w) :
    j-a=q*(2*(b-a)+t*w) ∧ j-b=t*(b-a+q*w) := by
  constructor <;> grind

-- An odd coefficient cannot hide a missing factor 4.
theorem odd_cancel_four (x u v w : Int)
    (hu : u=2*v+1) (h : u*x=4*w) : ∃ z : Int, x=4*z := by
  refine ⟨u*w-v*(v+1)*x, ?_⟩
  grind

-- If a is divisible by 4, B is odd and both transform congruences hold,
-- the two product values differ by a multiple of four.
theorem even_product_four (a b Q T Q0 T0 k l w : Int)
    (ha : a=4*k) (hb : b=2*l+1)
    (h : a*Q=b*T+1) (h0 : a*Q0=b*T0+1)
    (ht : T-T0=2*(Q-Q0)+8*w) : ∃ z : Int, Q-Q0=4*z := by
  have hu : (2*k-2*l-1)*(Q-Q0)=4*(b*w) := by grind
  exact odd_cancel_four (Q-Q0) (2*k-2*l-1) (k-l-1) (b*w) (by omega) hu

-- Bezout certificate combines the product congruence mod B with the
-- even-prefix mod-4 restriction, establishing the whole joint step.
theorem even_joint_lattice (a b Q T Q0 T0 k l w u v : Int)
    (ha : a=4*k) (hb : b=2*l+1)
    (h : a*Q=b*T+1) (h0 : a*Q0=b*T0+1)
    (ht : T-T0=2*(Q-Q0)+8*w) (hbez : u*a+v*b=1) :
    ∃ j : Int, Q=Q0+4*b*j ∧ T=T0+4*a*j := by
  obtain ⟨z,hz⟩ := even_product_four a b Q T Q0 T0 k l w ha hb h h0 ht
  let x := u*(T-T0)+v*(Q-Q0)
  have hx : Q-Q0=b*x := by
    dsimp [x]
    grind
  have hbx : b*x=4*z := by omega
  obtain ⟨j,hj⟩ := odd_cancel_four x b l z hb hbx
  have hq : Q=Q0+4*b*j := by grind
  have hb0 : b≠0 := by omega
  exact ⟨j,hq,joint_step a b 4 Q T Q0 T0 j hb0 h h0 hq⟩

-- The sorted-prefix shortcut replaces a divisibility test by equality:
-- for p<q and q|2p-1, the quotient is positive and less than two.
theorem sorted_transform_divisor (p q z : Nat)
    (hp : 0<p) (hpq : p<q) (h : 2*p-1=q*z) : 2*p-1=q := by
  have ht : 0<2*p-1 := by omega
  have hz : z≠0 := by intro h0; subst z; simp at h; omega
  have hz1 : 1≤z := by omega
  have hz2 : z<2 := by
    by_cases hz2 : z<2
    · exact hz2
    · have ht2 : 2≤z := by omega
      have hm := Nat.mul_le_mul_left q ht2
      omega
  have : z=1 := by omega
  subst z
  simpa using h

#print axioms joint_step
#print axioms inverse_restriction
#print axioms inverse_restriction_converse
#print axioms next_prime_crt
#print axioms next_prime_crt_converse
#print axioms odd_cancel_four
#print axioms even_product_four
#print axioms even_joint_lattice
#print axioms sorted_transform_divisor

end PillaiJointAgent59
