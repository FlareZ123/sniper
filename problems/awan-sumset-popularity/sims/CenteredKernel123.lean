import Std

namespace CenteredKernel123

-- The rank-one discriminant is integral on the admissible base fibres.
theorem discriminant_scaled (T a b P d p : Int) (hp : P = T*p) :
    T*(b*b-4*a*(p+d)) = T*b*b-4*a*(P+T*d) := by grind

-- Divisor tests on the divided discriminant lift to the full modulus T*r.
theorem discriminant_divisor (T r a b P d p : Int) (hp : P = T*p)
    (hr : r ∣ b*b-4*a*(p+d)) :
    T*r ∣ T*b*b-4*a*(P+T*d) := by
  obtain ⟨j,hj⟩ := hr
  exact ⟨j, by grind⟩

-- The ordinary resultant argument for a linear variable.
theorem remainder_cubic (A B p q r s t : Int) :
    A*A*A*(p*t*t*t+q*t*t+r*t+s) -
      (-p*B*B*B+q*A*B*B-r*A*A*B+s*A*A*A) =
      (A*t+B)*(p*(A*A*t*t-A*B*t+B*B)+q*(A*A*t-A*B)+r*A*A) := by grind

-- A square with a linear term modulo an affine parameter.
theorem linear_square_content (g T a B b : Int)
    (ha : g ∣ T*a) (hb : g ∣ T*B+b) : g ∣ a*b := by
  obtain ⟨x,hx⟩ := ha
  obtain ⟨y,hy⟩ := hb
  exact ⟨a*y-B*x, by grind⟩

-- Centered even quartic expansion, without division by 2.
theorem centered_quartic (T L : Int) :
    (T-L-3)*(T-L-1)*(T-L+1)*(T-L+3) =
    (T-L)*(T-L)*(T-L)*(T-L)-10*(T-L)*(T-L)+9 := by grind

-- Centered even sextic has nonzero quadratic coefficient as well.
theorem centered_sextic (X : Int) :
    (X-5)*(X-3)*(X-1)*(X+1)*(X+3)*(X+5) =
    X*X*X*X*X*X-35*X*X*X*X+259*X*X-225 := by grind

-- The low-degree piece in the symbolic factorization is a product of linears.
theorem linear_pair_expansion (T a b x y : Int) :
    (x+a*T)*(y+b*T)=x*y+T*(a*y+b*x)+a*b*T*T := by grind

#print axioms discriminant_scaled
#print axioms discriminant_divisor
#print axioms remainder_cubic
#print axioms linear_square_content
#print axioms centered_quartic
#print axioms centered_sextic
#print axioms linear_pair_expansion
end CenteredKernel123
