import Std

namespace CyclicFourTernary104

theorem scale_square (k x : Nat) : (k*x)*(k*x)=(k*k)*(x*x) := calc
  (k*x)*(k*x) = k*(x*(k*x)) := Nat.mul_assoc k x (k*x)
  _ = k*(k*(x*x)) := congrArg (fun z => k*z) (Nat.mul_left_comm x k x)
  _ = (k*k)*(x*x) := (Nat.mul_assoc k k (x*x)).symm

def F (n : Nat) : Nat := 1 + (n+1)*(n+1)/4

theorem threshold_bounds (n : Nat) :
    (n+1)*(n+1) < 4*F n ∧ 4*F n ≤ (n+1)*(n+1)+4 := by
  unfold F
  omega

theorem threshold_mono {a b : Nat} (h : a ≤ b) : F a ≤ F b := by
  unfold F
  have h' : a+1 ≤ b+1 := by omega
  have h'' := Nat.mul_le_mul h' h'
  omega

theorem index_three_cap {a m : Nat} (h : 3*F a < F m) : 5*a < 3*m := by
  by_cases hn : 5*a < 3*m
  · exact hn
  have h1 : 3*m ≤ 5*a := by omega
  have h2 := Nat.mul_le_mul h1 h1
  rw [scale_square 3 m, scale_square 5 a] at h2
  change 9*(m*m) ≤ 25*(a*a) at h2
  have hs := h2
  have hsa : m*m ≤ 3*(a*a) := by omega
  have ha := (threshold_bounds a).1
  have hm := (threshold_bounds m).2
  simp only [Nat.add_mul, Nat.mul_add, Nat.mul_one, Nat.one_mul] at ha hm
  omega

theorem square_compare {x y : Nat} (h : 2*y ≤ 3*x) : y*y ≤ 3*(x*x) := by
  have hs := Nat.mul_le_mul h h
  rw [scale_square 2 y, scale_square 3 x] at hs
  change 4*(y*y) ≤ 9*(x*x) at hs
  omega

theorem square_budget {x y P : Nat} (h : 1+x*x ≤ 2*P)
    (hy : y*y ≤ 3*(x*x)) : 1+y*y ≤ 2*(P*3) := by omega

theorem density_tail_step (d : Nat) (hd : 8 ≤ d)
    (h : 1+(10*d+9)*(10*d+9) ≤ 2*3^d) :
    1+(10*(d+1)+9)*(10*(d+1)+9) ≤ 2*3^(d+1) := by
  have hy : 2*(10*(d+1)+9) ≤ 3*(10*d+9) := by omega
  rw [Nat.pow_succ]
  exact square_budget h (square_compare hy)

theorem density_tail_aux (n : Nat) :
    1+(10*(8+n)+9)*(10*(8+n)+9) ≤ 2*3^(8+n) := by
  induction n with
  | zero => decide
  | succ n ih =>
    have h := density_tail_step (8+n) (by omega) ih
    simpa [Nat.add_assoc] using h

theorem density_tail (d : Nat) (hd : 8 ≤ d) :
    1+(10*d+9)*(10*d+9) ≤ 2*3^d := by
  have h := density_tail_aux (d-8)
  have he : 8+(d-8)=d := by omega
  rwa [he] at h

theorem large_rank_cardinality {d m : Nat} (hd : 8 ≤ d)
    (hm : 2*3^d < F m) : 20*d+18 ≤ m := by
  by_cases hn : 20*d+18 ≤ m
  · exact hn
  have hl : m ≤ 20*d+17 := by omega
  have hb := (threshold_bounds (20*d+17)).2
  have he : 20*d+17+1 = 2*(10*d+9) := by omega
  rw [he] at hb
  rw [scale_square 2 (10*d+9)] at hb
  change 4*F (20*d+17) ≤ 4*((10*d+9)*(10*d+9))+4 at hb
  have htail := density_tail d hd
  have hmono := threshold_mono hl
  omega

theorem large_rank_block_budget {d m a j : Nat}
    (hm : 20*d+18 ≤ m) (ha : 5*a < 3*m) (hj : j < 2*d) :
    a+3+4*j+8 < m := by omega

theorem one_removed_factor {b : Nat} (h : 3 ≤ 2*b) : 2 ≤ b := by omega

theorem two_removed_factors {h b : Nat} (hh : h=3 ∨ h=9)
    (hc : h ≤ 4*b) : h ≤ 3*b := by omega

end CyclicFourTernary104

#print axioms CyclicFourTernary104.threshold_bounds
#print axioms CyclicFourTernary104.threshold_mono
#print axioms CyclicFourTernary104.index_three_cap
#print axioms CyclicFourTernary104.density_tail
#print axioms CyclicFourTernary104.large_rank_cardinality
#print axioms CyclicFourTernary104.large_rank_block_budget
#print axioms CyclicFourTernary104.one_removed_factor
#print axioms CyclicFourTernary104.two_removed_factors
