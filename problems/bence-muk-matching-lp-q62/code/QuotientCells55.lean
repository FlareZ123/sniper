import Std

namespace QuotientCells55

-- A positive cut followed by positive earliest weight forces certain drop.
theorem positive_cut_next_impossible (e H d : Int)
    (he : 0 < e) (hd : d < H)
    (feasible : e + H - 1 ≤ d) : False := by omega

theorem isolated_excess_one (e : Int) (he : 0 < e)
    (nextNoDrop : e - 1 ≤ 0) : e = 1 := by omega

-- The two terminal-hole drop events, each of mass at least 1/2,
-- cover the equal-mass antitone grid.
theorem antitone_grid_cover (L u : Int) :
    ¬ (L ≤ 2*u ∧ L ≤ 2*(L-1-u)) := by omega

-- Exact integer redistribution of a coefficient b=qW+a,
-- given the monotone lex-prefix inequality W*P <= a*S.
theorem disaggregate (W q a b S P : Int)
    (hb : b = q*W+a) (hp : W*P ≤ a*S) :
    W*(q*S+P) ≤ b*S := by
  calc
    W*(q*S+P) = (q*W)*S + W*P := by
      grind
    _ ≤ (q*W)*S + a*S := Int.add_le_add_left hp _
    _ = b*S := by rw [hb, Int.add_mul]

-- A useful algebraic identity for the lexicographic induction step.
theorem block_prefix_identity (W a l r A M B P : Int) :
    (W*l+a)*(A+M+B) - W*(l+1+r)*(A+P) =
    (W*l+a)*(B-r*M) + (l+1+r)*(a*M-W*P) +
    (W*(1+r)-a)*(l*M-A) := by
  grind

-- Prefix of equally sized monotone blocks: A is the sum of l completed
-- blocks, M the current block, B the sum of r later blocks, P its prefix.
-- The three local inequalities imply the full prefix inequality.
theorem block_prefix (W a l r A M B P : Int)
    (hW : 0 ≤ W) (ha : 0 ≤ a) (haW : a ≤ W)
    (hl : 0 ≤ l) (hr : 0 ≤ r)
    (hA : A ≤ l*M) (hB : r*M ≤ B) (hP : W*P ≤ a*M) :
    W*(l+1+r)*(A+P) ≤ (W*l+a)*(A+M+B) := by
  have h1 : 0 ≤ (W*l+a)*(B-r*M) :=
    Int.mul_nonneg (Int.add_nonneg (Int.mul_nonneg hW hl) ha) (by omega)
  have h2 : 0 ≤ (l+1+r)*(a*M-W*P) :=
    Int.mul_nonneg (by omega) (by omega)
  have h3a : 0 ≤ W*(1+r)-a := by
    have hw : 0 ≤ W*r := Int.mul_nonneg hW hr
    rw [Int.mul_add, Int.mul_one]
    omega
  have h3 : 0 ≤ (W*(1+r)-a)*(l*M-A) :=
    Int.mul_nonneg h3a (by omega)
  have h := block_prefix_identity W a l r A M B P
  omega

#print axioms positive_cut_next_impossible
#print axioms isolated_excess_one
#print axioms antitone_grid_cover
#print axioms disaggregate
#print axioms block_prefix
end QuotientCells55
