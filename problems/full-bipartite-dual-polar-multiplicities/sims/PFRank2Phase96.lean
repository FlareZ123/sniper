import Std

set_option maxHeartbeats 0
set_option maxRecDepth 10000

namespace PFRank2Phase96

-- v = E-1; coefficients of the rank-two reciprocal quartic.
def a (q v : Rat) := v*(q+1)
def b (q v : Rat) := q*(v^2+v+2)-v

theorem discriminant (q v : Rat) :
    a q v ^ 2 - 4*(b q v-2) = (q-1)*((q-1)*v^2-4*v-8) := by
  unfold a b; grind

theorem at_two (q v : Rat) :
    b q v + 2 - 2*a q v = (q-2)*(v^2-v+2)+2*(v-1)^2-v+4 := by
  unfold a b; grind

theorem square_nonneg (x : Rat) : 0 ≤ x^2 := by
  by_cases h : 0 ≤ x
  · exact Rat.pow_nonneg h
  · have h' : 0 ≤ -x := by grind
    have h2 : 0 ≤ (-x)^2 := Rat.pow_nonneg h'
    have he : (-x)^2 = x^2 := by grind
    rw [he] at h2
    exact h2

theorem at_two_pos (q v : Rat) (hq : 2 ≤ q) (_hv : 1 ≤ v) :
    0 < b q v + 2 - 2*a q v := by
  have h1 := square_nonneg (v-1)
  have he1 : v^2-v+2 = (v-1/2)^2+7/4 := by grind
  have h3 : 0 ≤ (q-2)*(v^2-v+2) := by
    have h := square_nonneg (v-1/2)
    exact Rat.mul_nonneg (by grind) (by grind)
  have h4 := square_nonneg (2*v-5)
  have he2 : b q v + 2 - 2*a q v = (q-2)*(v^2-v+2)+(2*v-5/2)^2/2+23/8 := by
    unfold a b; grind
  have h5 := square_nonneg (2*v-5/2)
  rw [he2]
  grind

theorem b_gt_six (q v : Rat) (hq : 2 ≤ q) (hv : 1 ≤ v) : 6 < b q v := by
  have h0 := square_nonneg v
  have h1 : 0 ≤ (q-2)*(v^2+v+2) := Rat.mul_nonneg (by grind) (by grind)
  have h2 := square_nonneg (v-1)
  have he : b q v = (q-2)*(v^2+v+2)+2*(v-1)^2+5*(v-1)+7 := by unfold b; grind
  rw [he]; grind

theorem mul_nonpos (x y : Rat) (hx : x ≤ 0) (hy : 0 ≤ y) : x*y ≤ 0 := by
  have h := Rat.mul_nonneg (show 0 ≤ -x by grind) hy
  have he : (-x)*y = -(x*y) := by grind
  rw [he] at h; grind

-- Two real roots of the quadratic must both exceed two in this range.
theorem real_roots_gt_two (q v l m : Rat) (hq : 2 ≤ q) (hv : 1 ≤ v)
    (hs : l+m = a q v) (hp : l*m = b q v-2) : 2 < l ∧ 2 < m := by
  have hb := b_gt_six q v hq hv
  have hf := at_two_pos q v hq hv
  have ha : 0 < a q v := by
    unfold a; exact Rat.mul_pos (by grind) (by grind)
  have hp0 : 4 < l*m := by grind
  have hf0 : 0 < (l-2)*(m-2) := by grind
  have hlm : 0 < l+m := by grind
  have hl : 0 < l := by
    by_cases h : 0 < l
    · exact h
    · have h' : l ≤ 0 := by grind
      have hm : 0 ≤ m := by grind
      have hn := mul_nonpos l m h' hm
      grind
  have hm : 0 < m := by
    by_cases h : 0 < m
    · exact h
    · have h' : m ≤ 0 := by grind
      have hn := mul_nonpos m l h' (Rat.le_of_lt hl)
      grind
  constructor
  · by_cases h : 2 < l
    · exact h
    · have h' : l ≤ 2 := by grind
      have hm2 : 2 < m := by
        by_cases hm2 : 2 < m
        · exact hm2
        · have hh := Rat.mul_le_mul_of_nonneg_right h' (Rat.le_of_lt hm)
          grind
      have hh := mul_nonpos (l-2) (m-2) (by grind) (by grind)
      grind
  · by_cases h : 2 < m
    · exact h
    · have h' : m ≤ 2 := by grind
      have hl2 : 2 < l := by
        by_cases hl2 : 2 < l
        · exact hl2
        · have hh := Rat.mul_le_mul_of_nonneg_right h' (Rat.le_of_lt hl)
          grind
      have hh := mul_nonpos (m-2) (l-2) (by grind) (by grind)
      grind

-- U_n(x/2), n>=0.
def H (x : Rat) : Nat → Rat
  | 0 => 1
  | 1 => x
  | n+2 => x*H x (n+1)-H x n

theorem cassini (x : Rat) (n : Nat) :
    H x (n+1)^2 - H x n * H x (n+2) = 1 := by
  induction n with
  | zero => simp [H]; grind
  | succ n ih =>
    have he : H x (n+3) = x*H x (n+2)-H x (n+1) := by rfl
    have hf : H x (n+2) = x*H x (n+1)-H x n := by rfl
    grind

-- A sequence satisfying the quadratic recurrence also satisfies the
-- fourth-order recurrence of the product of two reciprocal quadratics.
theorem H_product_rec (l m : Rat) (n : Nat) :
    H l (n+4) = (l+m)*H l (n+3)-(l*m+2)*H l (n+2)+(l+m)*H l (n+1)-H l n := by
  have h1 : H l (n+2) = l*H l (n+1)-H l n := by rfl
  have h2 : H l (n+3) = l*H l (n+2)-H l (n+1) := by rfl
  have h3 : H l (n+4) = l*H l (n+3)-H l (n+2) := by rfl
  grind

def hcoef (a b : Rat) : Nat → Rat
  | 0 => 1
  | 1 => a
  | 2 => a^2-b
  | 3 => a^3-2*a*b+a
  | n+4 => a*hcoef a b (n+3)-b*hcoef a b (n+2)+a*hcoef a b (n+1)-hcoef a b n

theorem divided_diff (l m : Rat) (r : Nat) :
    (l-m)*hcoef (l+m) (l*m+2) r = H l (r+1)-H m (r+1) := by
  induction r using Nat.strongRecOn with
  | ind r ih =>
    match r with
    | 0 => simp [hcoef,H]
    | 1 => simp [hcoef,H]; grind
    | 2 => simp [hcoef,H]; grind
    | 3 => simp [hcoef,H]; grind
    | n+4 =>
      have h0 := ih n (by omega)
      have h1 := ih (n+1) (by omega)
      have h2 := ih (n+2) (by omega)
      have h3 := ih (n+3) (by omega)
      have hl := H_product_rec l m (n+1)
      have hm := H_product_rec m l (n+1)
      have he : hcoef (l+m) (l*m+2) (n+4) =
        (l+m)*hcoef (l+m) (l*m+2) (n+3)-(l*m+2)*hcoef (l+m) (l*m+2) (n+2)+
        (l+m)*hcoef (l+m) (l*m+2) (n+1)-hcoef (l+m) (l*m+2) n := by rfl
      grind

-- Cross multiplied central minor using divided differences and Cassini.
theorem central_num (l0 l1 l2 m0 m1 m2 : Rat)
    (hl : l1^2-l0*l2=1) (hm : m1^2-m0*m2=1) :
    (l1-m1)^2-(l0-m0)*(l2-m2) =
      2-2*l1*m1+l0*m2+m0*l2 := by grind

theorem central_H (l m : Rat) (r : Nat) :
    (H l (r+1)-H m (r+1))^2-
      (H l r-H m r)*(H l (r+2)-H m (r+2)) =
      2-2*H l (r+1)*H m (r+1)+H l r*H m (r+2)+H m r*H l (r+2) :=
  central_num _ _ _ _ _ _ (cassini l r) (cassini m r)

-- Polynomial identity in the mixed real/unit-circle derivative calculation.
theorem mixed_norm (c k u : Rat) (h : c^2=1+k^2) :
    (c*u+k)*(c*u-k) = u^2+k^2*(u^2-1) := by grind

-- After clearing denominators the square-root expression for C is exact.
theorem mixed_C (ch sh co si : Rat) (hh : ch^2-sh^2=1) (hc : co^2+si^2=1) :
    (ch-co)^2 = (sh*si)^2+(ch*co-1)^2 := by grind

theorem mixed_base (ch sh co : Rat) (hh : ch^2-sh^2=1) :
    (ch-co)*ch+(ch*co-1)=sh^2 := by grind

-- Exact integer recurrence for the edges; no floating phase calculation.
def step (a b : Int) (x y z w : Int) := a*x-b*y+a*z-w

def run (a b : Int) : Nat → Int → Int → Int → Int → Int × Int × Int × Int
  | 0,x,y,z,w => (x,y,z,w)
  | n+1,x,y,z,w => run a b n (step a b x y z w) x y z

def edge (q v : Int) (r : Nat) := (run (v*(q+1)) (q*(v^2+v+2)-v) r 1 0 0 0).1

def ctr (q v : Int) (r : Nat) : Int :=
  let (x,y,z,_) := run (v*(q+1)) (q*(v^2+v+2)-v) (r+1) 1 0 0 0
  y^2-z*x

def exactOrder (q v : Int) (r : Nat) : Bool :=
  (List.range (r+1)).all (fun n => edge q v n > 0 && ctr q v n > 0) && edge q v (r+1) < 0

-- All possible finite-order integral q,E >= 2 at rank two.
theorem order_2_2 : exactOrder 2 1 2 = true := by decide
theorem order_2_3 : exactOrder 2 2 4 = true := by decide
theorem order_2_4 : exactOrder 2 3 7 = true := by decide
theorem order_2_5 : exactOrder 2 4 11 = true := by decide
theorem order_2_6 : exactOrder 2 5 25 = true := by decide
theorem order_3_2 : exactOrder 3 1 2 = true := by decide
theorem order_3_3 : exactOrder 3 2 5 = true := by decide
theorem order_3_4 : exactOrder 3 3 17 = true := by decide
theorem order_4_2 : exactOrder 4 1 2 = true := by decide
theorem order_4_3 : exactOrder 4 2 7 = true := by decide
theorem order_5_2 : exactOrder 5 1 2 = true := by decide
theorem order_6_2 : exactOrder 6 1 3 = true := by decide
theorem order_7_2 : exactOrder 7 1 3 = true := by decide
theorem order_8_2 : exactOrder 8 1 4 = true := by decide
theorem order_9_2 : exactOrder 9 1 4 = true := by decide
theorem order_10_2 : exactOrder 10 1 5 = true := by decide
theorem order_11_2 : exactOrder 11 1 7 = true := by decide
theorem order_12_2 : exactOrder 12 1 11 = true := by decide

#print axioms discriminant
#print axioms at_two
#print axioms at_two_pos
#print axioms b_gt_six
#print axioms real_roots_gt_two
#print axioms cassini
#print axioms H_product_rec
#print axioms divided_diff
#print axioms central_num
#print axioms central_H
#print axioms mixed_norm
#print axioms mixed_C
#print axioms mixed_base

end PFRank2Phase96
