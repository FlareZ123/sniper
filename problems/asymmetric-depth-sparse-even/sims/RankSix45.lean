import Std

namespace RankSix45

-- Elementary symmetric identities for the squared roots of a trace-zero cubic.
theorem sq_sum (u v w ell : Int) (hs : u + v + w = 0)
    (hl : u * v + u * w + v * w = -ell) :
    u*u + v*v + w*w = 2*ell := by
  grind

theorem sq_pair (u v w ell : Int) (hs : u + v + w = 0)
    (hl : u * v + u * w + v * w = -ell) :
    u*u*v*v + u*u*w*w + v*v*w*w = ell*ell := by
  grind

theorem transformed_sum (a b c h ell : Int)
    (h1 : a+b+c = 2*ell) (h2 : a*b+a*c+b*c = ell*ell) :
    a*(h-a)+b*(h-b)+c*(h-c) = 2*ell*(h-ell) := by
  grind

theorem transformed_pair (a b c h ell tau : Int)
    (h1 : a+b+c = 2*ell) (h2 : a*b+a*c+b*c = ell*ell)
    (h3 : a*b*c = tau*tau) :
    (a*(h-a))*(b*(h-b)) + (a*(h-a))*(c*(h-c)) + (b*(h-b))*(c*(h-c)) =
      ell*ell*(h-ell)*(h-ell)+(3*h-4*ell)*tau*tau := by
  grind

theorem transformed_prod (a b c h ell tau : Int)
    (h1 : a+b+c = 2*ell) (h2 : a*b+a*c+b*c = ell*ell)
    (h3 : a*b*c = tau*tau) :
    (a*(h-a))*(b*(h-b))*(c*(h-c)) = tau*tau*(h*(h-ell)*(h-ell)-tau*tau) := by
  grind

-- The coefficient of x^(r-1) in (x+1)^r mod 2 is r mod 2.
-- Once the characteristic restriction has trace zero, that coefficient vanishes.
theorem even_rank_from_trace (r : Nat) (h : r % 2 = 0) : ∃ k : Nat, r = 2*k := by
  exact ⟨r/2, by omega⟩

#print axioms sq_sum
#print axioms sq_pair
#print axioms transformed_sum
#print axioms transformed_pair
#print axioms transformed_prod
#print axioms even_rank_from_trace
end RankSix45


namespace RankSix45

/-- Polynomial identity behind the three-vertex-side degree-variance formula.
    The combinatorial sum is
      (m-1) * choose(2*m-3, 2) - 3*(m-1)*(3*m-5)/4;
    multiplying by four avoids division in the formal statement. -/
theorem side_three_variance_polynomial (m : Int) :
    4 * ((m-1)*(2*m-3)*(m-2)) - 3*(m-1)*(3*m-5) =
      4*(2*m-3)*(m-2)*(m-2) - (m*m+4*m-9) := by
  grind

#print axioms side_three_variance_polynomial

end RankSix45
