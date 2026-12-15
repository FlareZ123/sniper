import CriticalResidual36

namespace BinaryResidualRigidity36
open CriticalResidual36

-- A convex, nonincreasing cost is bounded below by the affine line through
-- two consecutive integer degree values. The user of this lemma supplies
-- this affine-minorant fact, which follows from the greedy box costs and
-- A105's bounded inflation. All values may be scaled to common-denominator
-- integers; no floating-point Jensen step is used here.
theorem affine_minorant_sum (ds : List Int) (g : Int → Int) (g0 slope j : Int)
    (h : ∀ d ∈ ds, g0+slope*(d-j) ≤ g d) :
    (ds.length : Int)*g0+slope*(total ds id-(ds.length : Int)*j) ≤ total ds g := by
  have he := total_le ds (fun d => g0+slope*(d-j)) g h
  have hh : total ds (fun d => g0+slope*(d-j)) =
      (ds.length : Int)*g0+slope*(total ds id-(ds.length : Int)*j) := by
    clear he h
    induction ds with
    | nil => simp
    | cons d ds ih =>
      simp only [total_cons, ih, List.length_cons, Int.natCast_succ, id_eq]
      grind
  omega

-- q is 2^j, u = |Y|-q, and b = 2 e(Y)-j |Y|. The cube edge chord
-- says b <= 2u. Strictness of this bound at an interior cardinality
-- makes the two consecutive equal endpoint case (r=2) rigorous.
theorem chord_charge (q u b g0 g1 C W : Int)
    (hq : 0 < q) (hu : 0 ≤ u) (huq : u ≤ q) (hb : b ≤ 2*u)
    (hg : g1 ≤ g0) (h0 : C ≤ q*g0) (h1 : C ≤ 2*q*g1)
    (hw : (q+u)*g0+(g1-g0)*b ≤ W) :
    C ≤ W ∧ (W = C →
      (u < q → q*g0 = C) ∧ (0 < u → 2*q*g1 = C) ∧ (g1 < g0 → b = 2*u)) := by
  have hm := Int.mul_le_mul_of_nonneg_left hb (show 0 ≤ g0-g1 by omega)
  have he : (q+u)*g0+(g1-g0)*b - ((q-u)*g0+2*u*g1) =
      (g0-g1)*(2*u-b) := by grind
  have hdiff : 0 ≤ (g0-g1)*(2*u-b) := Int.mul_nonneg (by omega) (by omega)
  have hmid : (q-u)*g0+2*u*g1 ≤ W := by omega
  have hm0 := Int.mul_le_mul_of_nonneg_left h0 (show 0 ≤ q-u by omega)
  have hm1 := Int.mul_le_mul_of_nonneg_left h1 hu
  have he' : (q-u)*(q*g0)+u*(2*q*g1) = q*((q-u)*g0+2*u*g1) := by grind
  have hC : (q-u)*C+u*C = q*C := by grind
  have hmid' := Int.mul_le_mul_of_nonneg_left hmid (Int.le_of_lt hq)
  have hprod : q*C ≤ q*W := by omega
  have hCW : C ≤ W := by
    apply Classical.byContradiction
    intro hn
    have hlt : W < C := by omega
    have hh := Int.mul_lt_mul_of_pos_left hlt hq
    omega
  refine ⟨hCW, ?_⟩
  intro hEq
  have hprodEq : q*C = q*W := by rw [hEq]
  have h0eq : (q-u)*C = (q-u)*(q*g0) := by omega
  have h1eq : u*C = u*(2*q*g1) := by omega
  have hme : q*((q-u)*g0+2*u*g1) = q*W := by omega
  have hmide : (q-u)*g0+2*u*g1 = W := by
    apply Classical.byContradiction
    intro hn
    have hlt : (q-u)*g0+2*u*g1 < W := by omega
    have hh := Int.mul_lt_mul_of_pos_left hlt hq
    omega
  refine ⟨?_, ?_, ?_⟩
  · intro hu'
    apply Classical.byContradiction
    intro hn
    have hlt : C < q*g0 := by omega
    have hh := Int.mul_lt_mul_of_pos_left hlt (show 0 < q-u by omega)
    omega
  · intro hu'
    apply Classical.byContradiction
    intro hn
    have hlt : C < 2*q*g1 := by omega
    have hh := Int.mul_lt_mul_of_pos_left hlt hu'
    omega
  · intro hg'
    apply Classical.byContradiction
    intro hn
    have hp := Int.mul_pos (show 0 < g0-g1 by omega) (show 0 < 2*u-b by omega)
    omega

-- Strict inflated endpoint comparison on 0 < j < a. For the cube take
-- P=2^j and N=2^a; the same inequality also applies to the critical
-- degree case of arbitrary short-axis products. This avoids real powers.
theorem interior_inflated_endpoint (a j P N r : Int)
    (hj : 0 < j) (hja : j < a) (hP : j+1 ≤ P)
    (hN : 1 ≤ N) (hr : 0 < r) :
    a*r*N < P*(a*r+r*(N-1)*(a-j)) := by
  have hja' : 0 ≤ a-j-1 := by omega
  have hprod := Int.mul_nonneg (Int.le_of_lt hj) hja'
  have he : (j+1)*(a-j) = a+j*(a-j-1) := by grind
  have hP' := Int.mul_le_mul_of_nonneg_right hP (show 0 ≤ a-j by omega)
  have hPa : a ≤ P*(a-j) := by omega
  have hm := Int.mul_le_mul_of_nonneg_left hPa
    (Int.mul_nonneg (Int.le_of_lt hr) (show 0 ≤ N-1 by omega))
  have har := Int.mul_pos (show 0 < a by omega) hr
  have hP2 : 1 < P := by omega
  have hm' := Int.mul_lt_mul_of_pos_left hP2 har
  have he' : r*(N-1)*a + a*r = a*r*N := by grind
  have he'' : P*(a*r+r*(N-1)*(a-j)) = a*r*P+r*(N-1)*(P*(a-j)) := by grind
  rw [Int.mul_one] at hm'
  omega

-- On each decreasing greedy factor block, doubling the support size and
-- decrementing the active side length increases the cost, with equality
-- only for the final 2 -> 1 step. This identifies the sole r=2 exception.
theorem doubling_block_step (base scale side : Int)
    (hb : 0 < base) (hs : 0 < scale) (hside : 2 ≤ side) :
    base*scale*side ≤ (2*base)*scale*(side-1) ∧
      (base*scale*side = (2*base)*scale*(side-1) ↔ side=2) := by
  have hp := Int.mul_pos hb hs
  have he : (2*base)*scale*(side-1)-base*scale*side = base*scale*(side-2) := by grind
  have hn := Int.mul_nonneg (Int.le_of_lt hp) (show 0 ≤ side-2 by omega)
  refine ⟨by omega, ?_⟩
  constructor
  · intro h
    apply Classical.byContradiction
    intro hne
    have hpos := Int.mul_pos hp (show 0 < side-2 by omega)
    omega
  · intro h
    rw [h] at he ⊢
    simp at he
    omega

-- The strict row/layer equality argument for arbitrary binary-short
-- dimension. The layer premise is exactly A105.inflated_budget with the
-- integer weights scaled by |A|. The row premise is the cube chord proof
-- above. If each tight row uses only weights <= R, the original budget
-- forces every integral local-color loss to vanish.
theorem exact_matrix_no_loss (xs : List α) (ys : List β)
    (w : α → β → Int) (I : Int → Int) (loss : β → Int)
    (H R C gain : Int) (hR : 0 < R) (hH : R < H) (hC : H < C)
    (hgain : R*(ys.length : Int)=C*gain)
    (hloss : ∀ y ∈ ys, 0 ≤ loss y)
    (hraw : ∀ y ∈ ys, total xs (fun x => w x y) ≤ R+H*loss y)
    (hcol : ∀ y ∈ ys, total xs (fun x => I (w x y)) ≤ (H-R)*(R+C*loss y))
    (hrow : ∀ x ∈ xs, (H-R)*C ≤ total ys (fun y => I (w x y)))
    (hsmall : ∀ x ∈ xs, total ys (fun y => I (w x y)) = (H-R)*C →
      ∀ y ∈ ys, w x y ≤ R)
    (hI : ∀ v, v ≤ R → I v = (H-R)*v) :
    (xs.length : Int) ≤ gain+total ys loss ∧
    ((xs.length : Int) = gain+total ys loss →
      (xs.length : Int)=gain ∧ (∀ y ∈ ys, loss y = 0) ∧
      (∀ x ∈ xs, total ys (fun y => I (w x y)) = (H-R)*C) ∧
      (∀ y ∈ ys, total xs (fun x => w x y) = R)) := by
  let rf : α → Int := fun x => total ys (fun y => I (w x y))
  let cf : β → Int := fun y => total xs (fun x => I (w x y))
  let cb : β → Int := fun y => (H-R)*(R+C*loss y)
  have hswap : total xs rf = total ys cf := total_swap xs ys (fun x y => I (w x y))
  have hlow := total_le xs (fun _ => (H-R)*C) rf hrow
  have hupp := total_le ys cf cb hcol
  have hconst := total_const xs ((H-R)*C)
  have hbound : total ys cb = (H-R)*C*(gain+total ys loss) := by
    have he : total ys cb = (H-R)*(R*(ys.length : Int)+C*total ys loss) := by
      dsimp [cb]
      rw [total_mul, total_add, total_const, total_mul]
    rw [he, hgain]
    grind
  have hmul : (H-R)*C*(xs.length : Int) ≤ (H-R)*C*(gain+total ys loss) := by omega
  have hpos := Int.mul_pos (show 0 < H-R by omega) (show 0 < C by omega)
  have hmain : (xs.length : Int) ≤ gain+total ys loss := by
    apply Classical.byContradiction
    intro hn
    have hh := Int.mul_lt_mul_of_pos_left (show gain+total ys loss < (xs.length : Int) by omega) hpos
    omega
  refine ⟨hmain, ?_⟩
  intro he
  have he' : (H-R)*C*(xs.length : Int) = (H-R)*C*(gain+total ys loss) := by rw [he]
  have hrex : total xs (fun _ => (H-R)*C) = total xs rf := by omega
  have hcex : total ys cf = total ys cb := by omega
  have hre := total_eq_pointwise xs (fun _ => (H-R)*C) rf hrow hrex
  have hce := total_eq_pointwise ys cf cb hcol hcex
  have hrows : ∀ x ∈ xs, rf x = (H-R)*C := fun x hx => (hre x hx).symm
  have hsmall' : ∀ x ∈ xs, ∀ y ∈ ys, w x y ≤ R := fun x hx => hsmall x hx (hrows x hx)
  have hcol_raw : ∀ y ∈ ys, cf y = (H-R)*total xs (fun x => w x y) := by
    intro y hy
    have hh : total xs (fun x => I (w x y)) = total xs (fun x => (H-R)*w x y) := by
      have hh1 := total_le xs (fun x => I (w x y)) (fun x => (H-R)*w x y)
        (fun x hx => Int.le_of_eq (hI _ (hsmall' x hx y hy)))
      have hh2 := total_le xs (fun x => (H-R)*w x y) (fun x => I (w x y))
        (fun x hx => Int.le_of_eq (hI _ (hsmall' x hx y hy)).symm)
      omega
    rw [total_mul] at hh
    exact hh
  have hcol_eq : ∀ y ∈ ys, total xs (fun x => w x y) = R+C*loss y := by
    intro y hy
    have hh := hce y hy
    have hi := hcol_raw y hy
    change cf y = (H-R)*(R+C*loss y) at hh
    apply Classical.byContradiction
    intro hn
    rcases Int.lt_trichotomy (total xs (fun x => w x y)) (R+C*loss y) with hlt | heq | hgt
    · have hp := Int.mul_lt_mul_of_pos_left hlt (show 0 < H-R by omega)
      omega
    · exact hn heq
    · have hp := Int.mul_lt_mul_of_pos_left hgt (show 0 < H-R by omega)
      omega
  have hnoloss : ∀ y ∈ ys, loss y = 0 := by
    intro y hy
    have hb := hraw y hy
    have hh := hcol_eq y hy
    have hl := hloss y hy
    apply Classical.byContradiction
    intro hn
    have hp := Int.mul_lt_mul_of_pos_right hC (show 0 < loss y by omega)
    omega
  have hzero := total_zero ys loss hnoloss
  exact ⟨by omega, hnoloss, hrows, fun y hy => by rw [hcol_eq y hy, hnoloss y hy]; simp⟩

#print axioms affine_minorant_sum
#print axioms chord_charge
#print axioms interior_inflated_endpoint
#print axioms doubling_block_step
#print axioms exact_matrix_no_loss

end BinaryResidualRigidity36
