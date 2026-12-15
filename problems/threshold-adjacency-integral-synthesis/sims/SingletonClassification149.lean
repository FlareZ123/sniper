import Std

namespace SingletonClassification149

-- A direct determinant of tI-(J+ell*C) on block sizes k,1,d.
theorem weighted_cubic (t k d ell : Int) :
    (t-k)*((t-1)*(t-d)-d) -
      (-(1+ell)) * ( (-(1+ell)*k)*(t-d)-d*k ) +
      (-d) * ( (1+ell)*k + (t-1)*k )
      = t^3-(k+d+1)*t^2-ell*(ell+2)*k*t+ell^2*k*d := by
  grind

-- The distance gap-one Vieta elimination, conditional only on the integer equations.
theorem gap_one_square (k d r L : Int)
    (htrace : r = k+d+2) (hpair : L+r=3*k) (hprod : L*r=k*d) :
    (2*k-2*L-1)^2 = 2*(L+1)^2-1 := by
  grind

theorem gap_two_square (k d r L : Int)
    (htrace : r = k+d+3) (hpair : L+2*r=3*k) (hprod : L*r=k*d) :
    (k-2*L-3)^2 = 3*(L+1)*(L+3) := by
  grind

theorem quartic_to_curve (q z : Int)
    (h : z^2=2*(q*(q+1)+1)^2-1) :
    (8*(2*q+1)*z)^2 = (2*(2*q+1)^2)^3 +
      12*(2*(2*q+1)^2)^2 + 4*(2*(2*q+1)^2) := by
  grind

theorem gap_two_to_pell (x v : Int)
    (h : v^2=3*(x^2-1+1)*(x^2-1+3)) :
    v^2=x^2*(3*x^2+6) := by
  grind

theorem pell_squareclass (x y k : Int)
    (hp : y^2=3*x^2+6) (hk : k=2*x^2+x*y+1) :
    (3*x+y)^2=6*k := by
  grind

theorem dq_discriminant (k d : Int) :
    (2*k+d+2)^2 - 4*((k-1)^2+(k+1)*d)=d^2+16*k := by
  grind

theorem dq_lower_gap (x y k d : Int)
    (hk : k=2*x^2+x*y+1) (hd : 2*d=x^2+x*y-4) :
    d^2+16*k-(d+20)^2=4*x*(3*x-y)-304 := by
  grind

theorem dq_upper_gap (x y k d : Int)
    (hk : k=2*x^2+x*y+1) (hd : 2*d=x^2+x*y-4) :
    d^2+16*k-(d+22)^2=2*x*(5*x-3*y)-380 := by
  grind

theorem seidel_diag (k d : Int) (h : (k+d)^2=4*k*d) : k=d := by
  have he : (k-d)*(k-d)=0 := by grind
  rcases Int.mul_eq_zero.mp he with h0 | h0 <;> omega

-- All primitive residue classes of the d=-1 2-isogeny cover modulo 16.
-- This is finite kernel reduction, not native_decide.
theorem no_negative_squareclass_residues :
    ∀ u v z : Fin 16, (u.val % 2 = 1 ∨ v.val % 2 = 1) →
      (z.val^2 + u.val^4 + 4*v.val^4) % 16 ≠ (12*u.val^2*v.val^2) % 16 := by
  decide

#print axioms weighted_cubic
#print axioms gap_one_square
#print axioms gap_two_square
#print axioms quartic_to_curve
#print axioms gap_two_to_pell
#print axioms pell_squareclass
#print axioms dq_discriminant
#print axioms dq_lower_gap
#print axioms dq_upper_gap
#print axioms seidel_diag
#print axioms no_negative_squareclass_residues
end SingletonClassification149
