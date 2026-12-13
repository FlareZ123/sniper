import Std

namespace PalGridMoment43

-- The exact b^2 phase cells on a complete block with a fixed leading digit.
-- The cells are rotated by a constant depending on q; no floating point.
def grid (b s r : Nat) : Nat := r*b + (b-1-s)

theorem grid_lt {b s r : Nat} (hs : s < b) (hr : r < b) : grid b s r < b*b := by
  have h : (r+1)*b ≤ b*b := Nat.mul_le_mul_right b (by omega)
  rw [Nat.add_mul, Nat.one_mul] at h
  unfold grid
  omega

theorem grid_div {b s r : Nat} (hs : s < b) : grid b s r / b = r := by
  have hp : 0 < b := by omega
  have hs' : b-1-s < b := by omega
  unfold grid
  rw [Nat.add_comm, Nat.add_mul_div_right _ _ hp, Nat.div_eq_of_lt hs']
  simp

theorem grid_mod {b s r : Nat} (hs : s < b) : grid b s r % b = b-1-s := by
  have h : b-1-s < b := by omega
  unfold grid
  rw [Nat.add_comm, Nat.add_mul_mod_self_right, Nat.mod_eq_of_lt h]

theorem grid_injective {b s r s' r' : Nat} (hs : s < b) (_hr : r < b)
    (hs' : s' < b) (_hr' : r' < b) (h : grid b s r = grid b s' r') : s = s' ∧ r = r' := by
  have hd := congrArg (fun z : Nat => z/b) h
  rw [grid_div hs,grid_div hs'] at hd
  have hm := congrArg (fun z : Nat => z%b) h
  rw [grid_mod hs,grid_mod hs'] at hm
  exact ⟨by omega, hd⟩

theorem grid_surjective {b j : Nat} (hb : 0 < b) (hj : j < b*b) :
    ∃ s r : Nat, s < b ∧ r < b ∧ grid b s r = j := by
  have hm := Nat.mod_lt j hb
  have hd := (Nat.div_lt_iff_lt_mul hb).mpr hj
  refine ⟨b-1-j%b, j/b, by omega, hd, ?_⟩
  unfold grid
  have he : b-1-(b-1-j%b) = j%b := by omega
  rw [he, Nat.mul_comm]
  exact Nat.div_add_mod j b

-- Algebraic numerator of the exact phase n(b^2-1)/b^3.
def phaseResidual (b q s r : Int) : Int := (r-q)*b*b-s*b-r

theorem phase_identity (b q s r : Int) :
    (q*b*b+s*b+r)*(b*b-1) = (q*b+s)*(b*b*b) + phaseResidual b q s r := by
  unfold phaseResidual
  grind

theorem phase_grid_cell {b q s r : Nat} (hb : 0 < b) (hs : s < b) (hr : r < b) :
    let j := grid b s r
    let upper : Int := (↑b : Int)*((↑j : Int)-(↑q : Int)*(↑b : Int)-((↑b : Int)-1))
    upper-(↑b : Int) < phaseResidual b q s r ∧ phaseResidual b q s r ≤ upper := by
  have hsub : b-1-s = b-(s+1) := by omega
  have hnon : s+1 ≤ b := by omega
  have hj : (grid b s r : Int) = (↑r : Int)*(↑b : Int)+((↑b : Int)-1-(↑s : Int)) := by
    unfold grid
    rw [Int.natCast_add, Int.natCast_mul, Int.ofNat_sub (by omega : s ≤ b-1), Int.ofNat_sub (by omega : 1 ≤ b)]
    rfl
  dsimp
  rw [hj]
  unfold phaseResidual
  grind

-- Exact signed square estimates behind the majorant/minorant argument.
theorem square_nonneg (a : Int) : 0 ≤ a*a := by
  by_cases ha : 0 ≤ a
  · exact Int.mul_nonneg ha ha
  · have hn : 0 ≤ -a := by omega
    have h := Int.mul_nonneg hn hn
    simpa only [Int.neg_mul_neg] using h

theorem sq_add_le (a b : Int) : (a+b)*(a+b) ≤ 2*(a*a)+2*(b*b) := by
  have h := square_nonneg (a-b)
  grind

theorem square_sandwich (x mu d lo hi : Int) (hlo : lo ≤ x) (hhi : x ≤ hi) :
    (x-mu)*(x-mu) ≤ 2*(d*d)+2*((lo-(mu-d))*(lo-(mu-d))+(hi-(mu+d))*(hi-(mu+d))) := by
  let eL := lo-(mu-d)
  let eU := hi-(mu+d)
  have heL : 0 ≤ eL*eL := square_nonneg eL
  have heU : 0 ≤ eU*eU := square_nonneg eU
  change (x-mu)*(x-mu) ≤ 2*(d*d)+2*(eL*eL+eU*eU)
  by_cases hx : 0 ≤ x-mu
  · have hb : x-mu ≤ d+eU := by dsimp [eU]; omega
    have h1 := Int.mul_self_le_mul_self hx hb
    have h2 := sq_add_le d eU
    omega
  · have hx' : 0 ≤ mu-x := by omega
    have hb : mu-x ≤ d + -eL := by dsimp [eL]; omega
    have h1 := Int.mul_self_le_mul_self hx' hb
    have h2 := sq_add_le d (-eL)
    have he : (-eL)*(-eL) = eL*eL := by exact Int.neg_mul_neg _ _
    have hx'' : (mu-x)*(mu-x) = (x-mu)*(x-mu) := by grind
    rw [he] at h2
    rw [hx''] at h1
    omega

structure Sample where
  x : Int
  lo : Int
  hi : Int
  lo_le : lo ≤ x
  le_hi : x ≤ hi

def dev (mu : Int) (a : Sample) : Int := (a.x-mu)*(a.x-mu)
def err (mu d : Int) (a : Sample) : Int := (a.lo-(mu-d))*(a.lo-(mu-d))+(a.hi-(mu+d))*(a.hi-(mu+d))

theorem sum_square_sandwich (mu d : Int) (samples : List Sample) :
    (samples.map (dev mu)).sum ≤ 2*(d*d)*(samples.length : Int)+2*(samples.map (err mu d)).sum := by
  induction samples with
  | nil => simp
  | cons a rest ih =>
    have h := square_sandwich a.x mu d a.lo a.hi a.lo_le a.le_hi
    change dev mu a ≤ 2*(d*d)+2*err mu d a at h
    simp only [List.map_cons, List.sum_cons, List.length_cons, Int.natCast_add_one, Int.mul_add, Int.mul_one]
    omega

-- The elementary two-sided error envelope used after the trig estimates.
-- All rational values are represented by a common positive denominator.
-- The following polynomial inequalities are precisely the two ranges of
-- min(1,1/(16 v^3)) <= 2/(1+v^2), for v=a/b>=0.
theorem small_tail {a b : Int} (ha : 0 ≤ a) (hab : a ≤ b) : a*a+b*b ≤ 2*(b*b) := by
  have h := Int.mul_self_le_mul_self ha hab
  omega

theorem large_tail {a b : Int} (hb : 0 ≤ b) (hba : b ≤ a) :
    (a*a+b*b)*b ≤ 32*(a*a*a) := by
  have h := Int.mul_self_le_mul_self hb hba
  have ha : 0 ≤ a := by omega
  have h1 := Int.mul_le_mul_of_nonneg_right (show a*a+b*b ≤ 2*(a*a) by omega) hb
  have h2 := Int.mul_le_mul_of_nonneg_left hba (show 0 ≤ 2*(a*a) by have := square_nonneg a; omega)
  have h3 := Int.mul_nonneg (square_nonneg a) ha
  simp only [Int.mul_assoc] at *
  grind

#print axioms grid_lt
#print axioms grid_div
#print axioms grid_mod
#print axioms grid_injective
#print axioms grid_surjective
#print axioms phase_identity
#print axioms phase_grid_cell
#print axioms square_sandwich
#print axioms sum_square_sandwich
#print axioms small_tail
#print axioms large_tail
end PalGridMoment43
