import Std
namespace RankTwoFrontier74

/-- The two deficit-range widths agree. -/
theorem deficit_width (m a b : Nat) (ha : a ≤ m) (hb : b ≤ m) :
    min a (m-b) + min b (m-a) + 1 = 1 + min (a+b) (2*m-a-b) := by
  omega

/-- Integer feasibility of a nonnegative 2-by-2 matrix with prescribed margins. -/
theorem margins (n r c : Nat) (hr : r ≤ n) (hc : c ≤ n) :
    ∃ a b d e : Nat, a+b=r ∧ d+e=n-r ∧ a+d=c ∧ b+e=n-c := by
  refine ⟨min r c, r-min r c, c-min r c, n-max r c, ?_, ?_, ?_, ?_⟩ <;> omega

/-- The common deficit interval has the indicated endpoints. -/
theorem deficit_bounds (m a b : Int) :
    min b (m-a) - max (-a) (b-m) + 1 = 1 + min (a+b) (2*m-a-b) := by
  omega

/-- The five Jordan multiplicities reconstruct the vertex count. -/
theorem jordan_total (n a b : Int) :
    (n-2*a+b) + 2*(a-2*b+2) + 3*(b-3) + 5 = n := by omega

/-- And they reconstruct the rank of the first power. -/
theorem jordan_rank_one (a b : Int) :
    (a-2*b+2) + 2*(b-3) + 4 = a := by omega

/-- And the rank of the second power. -/
theorem jordan_rank_two (b : Int) : (b-3)+3=b := by omega

end RankTwoFrontier74
#print axioms RankTwoFrontier74.deficit_width
#print axioms RankTwoFrontier74.margins
#print axioms RankTwoFrontier74.deficit_bounds
#print axioms RankTwoFrontier74.jordan_total
#print axioms RankTwoFrontier74.jordan_rank_one
#print axioms RankTwoFrontier74.jordan_rank_two
