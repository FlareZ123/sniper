import Std

namespace PairedDefect3

structure Term where
  a : Int
  x : Int
  m : Int

def valid (t : Term) : Prop :=
  (t.a = 1 ∨ t.a = -1) ∧ (t.x = 1 ∨ t.x = -1)

def fav (D : Int) (t : Term) : Int :=
  if t.a * t.x = 1 then 2 * (D - t.m * t.x) else 0

def score (ts : List Term) : Int := (ts.map fun t => t.a * t.x).sum
def mean (ts : List Term) : Int := (ts.map fun t => t.a * t.m).sum
def bias (ts : List Term) : Int := (ts.map fun t => t.m * t.x).sum

theorem fav_point (D : Int) (t : Term) (h : valid t) :
    fav D t = D + D * (t.a * t.x) - t.m * t.x - t.a * t.m := by
  rcases t with ⟨a,x,m⟩
  rcases h with ⟨ha,hx⟩
  rcases ha with ha | ha <;> rcases hx with hx | hx <;>
    simp_all [fav] <;> omega

theorem fav_sum (D : Int) (ts : List Term) (h : ∀ t ∈ ts, valid t) :
    (ts.map (fav D)).sum = D * (ts.length : Int) + D * score ts - bias ts - mean ts := by
  induction ts with
  | nil => simp [score, mean, bias]
  | cons t ts ih =>
    have ht := h t (by simp)
    have hs : ∀ u ∈ ts, valid u := by
      intro u hu
      exact h u (by simp [hu])
    simp only [List.map_cons, List.sum_cons, List.length_cons, score, bias, mean]
    rw [fav_point D t ht, ih hs]
    simp only [score, bias, mean, Int.natCast_succ, Int.mul_add, Int.mul_one]
    omega

theorem tie_defect (D : Int) (ts : List Term) (h : ∀ t ∈ ts, valid t)
    (htie : score ts = 0) (hmean : mean ts = 0) :
    (ts.map (fav D)).sum = D * (ts.length : Int) - bias ts := by
  rw [fav_sum D ts h, htie, hmean]
  simp

theorem pair_mean (a m : Int) : a*m + (-a)*m = 0 := by
  rw [Int.neg_mul]
  omega

theorem paired_gap (a b x y : Int)
    (ha : a = 1 ∨ a = -1) (hb : b = 1 ∨ b = -1)
    (hx : x = 1 ∨ x = -1) (hy : y = 1 ∨ y = -1) :
    ∃ k : Int, a*(x-y)-b*(x-y)=4*k := by
  refine ⟨(a*(x-y)-b*(x-y))/4, ?_⟩
  rcases ha with ha | ha <;> rcases hb with hb | hb <;>
    rcases hx with hx | hx <;> rcases hy with hy | hy <;>
      simp_all

theorem single_gap (a b x : Int)
    (ha : a = 1 ∨ a = -1) (hb : b = 1 ∨ b = -1)
    (hx : x = 1 ∨ x = -1) :
    ∃ k : Int, a*x-b*x=4*k+ (if a=b then 0 else 2) := by
  refine ⟨(a*x-b*x-(if a=b then 0 else 2))/4, ?_⟩
  rcases ha with ha | ha <;> rcases hb with hb | hb <;>
    rcases hx with hx | hx <;> simp_all

theorem unique_no_cross (gap gap' : Int)
    (h : 4 ≤ gap) (h' : gap' ≤ -4) (hedge : gap - gap' ≤ 4) : False := by omega

theorem unique_neighbor_max (gap gap' : Int)
    (h : 4 ≤ gap) (hedge : gap-gap'≤4) : 0 ≤ gap' := by omega

theorem near_max_neighbor (mx mx' a a' : Int)
    (h : a = mx) (h1 : mx' ≤ mx+2) (h2 : a-2≤a') : mx'-a'≤4 := by omega

#print axioms fav_point
#print axioms fav_sum
#print axioms tie_defect
#print axioms pair_mean
#print axioms paired_gap
#print axioms single_gap
#print axioms unique_no_cross
#print axioms unique_neighbor_max
#print axioms near_max_neighbor
end PairedDefect3
