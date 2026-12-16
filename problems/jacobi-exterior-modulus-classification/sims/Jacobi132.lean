import Lean
namespace Jacobi132

def num (k s : Rat) := k*(k+s)*(2*k+s+1)*(2*k+s+2)
def den (k s : Rat) := (k+1)*(k+s+1)*(2*k+s-1)*(2*k+s)
def diff (k s : Rat) := 2*k*k+(-2*s*s+2*s+2)*k-s*s*s+s

theorem leading_identity (k s : Rat) : num k s-den k s=diff k s := by
  unfold num den diff
  grind

theorem denominator_pos (k s : Rat) (hk : 2 ≤ k) (hs : -2 < s) : 0 < den k s := by
  have p1 : 0 < k+1 := by grind
  have p2 : 0 < k+s+1 := by grind
  have p3 : 0 < 2*k+s-1 := by grind
  have p4 : 0 < 2*k+s := by grind
  unfold den
  exact Rat.mul_pos (Rat.mul_pos (Rat.mul_pos p1 p2) p3) p4

theorem sq_nonneg (s : Rat) : 0 ≤ s*s := by
  rcases Rat.nonneg_total s with h|h
  · exact Rat.mul_nonneg h h
  · have hh := Rat.mul_nonneg (show 0 ≤ -s by grind) (show 0 ≤ -s by grind)
    grind

theorem explicit_degree_diff_pos (k s : Rat) (hs : -2 < s) (hk : s*s+2 ≤ k) : 0 < diff k s := by
  have hh : 0 ≤ s*s := sq_nonneg s
  have h1 : 0 ≤ k := by grind
  have h2 : 0 ≤ s+3 := by grind
  have h3 : s+3 ≤ k-s*s+s+1 := by grind
  have h4 := Rat.mul_le_mul_of_nonneg_left h3 h1
  have h5 := Rat.mul_le_mul_of_nonneg_right hk h2
  have hp : 0 < s*s*s+6*s*s+5*s+12 := by
    by_cases h : 0 ≤ s
    · have h6 := Rat.mul_nonneg hh h
      grind
    · have h6 := Rat.mul_nonneg hh (show 0 ≤ s+6 by grind)
      grind
  unfold diff
  grind

theorem leading_ratio_gt_one (k s : Rat) (hs : -2 < s) (hk : s*s+2 ≤ k) : 1 < num k s / den k s := by
  have hd := denominator_pos k s (by have := sq_nonneg s; grind) hs
  have hi := leading_identity k s
  have hp := explicit_degree_diff_pos k s hs hk
  have hne : den k s ≠ 0 := by grind
  have hmul := Rat.div_mul_cancel (a := num k s) hne
  by_cases hn : 1 < num k s / den k s
  · exact hn
  · have hh := Rat.mul_le_mul_of_nonneg_right (show num k s / den k s ≤ 1 by grind) (show 0 ≤ den k s by grind)
    grind

def power (a : Rat) : Nat → Rat
  | 0 => 1
  | n+1 => power a n*a

theorem power_nonneg (a : Rat) (ha : 0 ≤ a) (n : Nat) : 0 ≤ power a n := by
  induction n with
  | zero => simp [power]; decide
  | succ n ih => exact Rat.mul_nonneg ih ha

theorem bernoulli (u : Rat) (_hu : 0 ≤ u) (hu' : u ≤ 1) (n : Nat) :
    1-(n : Rat)*u ≤ power (1-u) n := by
  induction n with
  | zero => simp [power]; grind
  | succ n ih =>
    have hp : 0 ≤ 1-u := by grind
    have hmul := Rat.mul_le_mul_of_nonneg_right ih hp
    have hn : 0 ≤ (n : Rat) := Rat.natCast_nonneg
    have hquad := Rat.mul_nonneg hn (sq_nonneg u)
    simp [power, Rat.natCast_add] at *
    grind

theorem point_witness (k R x inv : Rat) (hk : 1 ≤ k) (hR : 1 < R)
    (hx : x*(R-1)=4*k*R) (hi : inv*(x+1)=1) (hinv : 0 ≤ inv) :
    1 < x ∧ 1 < R*(1-4*k*inv) := by
  have hprod := Rat.mul_pos (show 0 < k by grind) (show 0 < R by grind)
  have hxd : 1 < x := by
    by_cases h : 1 < x
    · exact h
    · have hb := Rat.mul_le_mul_of_nonneg_right (show x ≤ 1 by grind) (show 0 ≤ R-1 by grind)
      have hr := Rat.mul_le_mul_of_nonneg_right hk (show 0 ≤ R by grind)
      grind
  refine ⟨hxd,?_⟩
  have hinvp : 0 < inv := by grind
  have hrel : (4*k*R)*inv=(R-1)*x*inv := by grind
  have hlt : 0 < (R-1)*inv := Rat.mul_pos (show 0 < R-1 by grind) hinvp
  have he := congrArg (fun q : Rat => (R-1)*q) hi
  have he2 : (R-1)*x*inv+(R-1)*inv=R-1 := by grind
  grind

#print axioms leading_identity
#print axioms denominator_pos
#print axioms explicit_degree_diff_pos
#print axioms leading_ratio_gt_one
#print axioms bernoulli
#print axioms point_witness
end Jacobi132
