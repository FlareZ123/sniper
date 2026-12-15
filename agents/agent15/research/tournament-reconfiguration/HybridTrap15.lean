import Std

namespace HybridTrap15

-- The fixed slack is total initial size minus the floor.
theorem local_floor {a r s others : Nat}
    (ha : a = s + others) (hr : r ≤ a) :
    r - others = s - (a - r) := by omega

-- In a trajectory within the proposed box, all other heavy blocks and
-- the light total are bounded by their initial aggregate values.
theorem projection_floor {r a s h other light cur curOther curLight : Nat}
    (ha : a = s + other + light) (hh : a = r + h)
    (hc : r ≤ cur + curOther + curLight)
    (ho : curOther ≤ other) (hl : curLight ≤ light) :
    s - h ≤ cur := by omega

-- A heavy block has at least two tokens before a first box exit.
theorem heavy_persists {s h cur next : Nat}
    (hs : h + 2 ≤ s) (hc : s - h ≤ cur)
    (step : cur ≤ next + 1) : 0 < next := by omega

-- An increase in the light total caused by a heavy-to-light slide
-- cannot simultaneously remove a heavy module under the above hypotheses.
theorem light_projection_support {s h cur next : Nat}
    (hs : h + 2 ≤ s) (hc : s - h ≤ cur)
    (step : cur ≤ next + 1) : 1 ≤ next := by omega

-- A light block needs a local floor of at most one.
theorem light_floor {s h : Nat} (hs : s ≤ h + 1) : s - h ≤ 1 := by omega

-- Keeping heavy blocks at their initial maxima only reduces the
-- required floor in the projected light graph.
theorem light_floor_projection {r heavy light curHeavy curLight : Nat}
    (hr : r ≤ curHeavy + curLight) (hc : curHeavy ≤ heavy)
    (h : light = r - heavy) : light ≤ curLight := by omega

-- Max-capacity support swap may shrink the departing block to one token.
theorem swap_floor {K otherCap otherCount : Nat}
    (hc : otherCount ≤ otherCap) (hf : K ≤ otherCount + 1) :
    K ≤ otherCap + 1 := by omega

-- Generic first-exit principle.  No finite trajectory can leave a region
-- closed under its directed transitions.  This isolates the induction used
-- after proving the three exit cases in the mathematical manuscript.
inductive Walk {α : Type} (edge : α → α → Prop) : α → α → Prop where
  | nil (x : α) : Walk edge x x
  | cons {x y z : α} : edge x y → Walk edge y z → Walk edge x z

theorem no_first_exit {α : Type} {edge : α → α → Prop} {box : α → Prop}
    (closed : ∀ x y, box x → edge x y → box y)
    {x y : α} (w : Walk edge x y) (hx : box x) : box y := by
  induction w with
  | nil => exact hx
  | cons e _ ih => exact ih (closed _ _ hx e)

#print axioms local_floor
#print axioms projection_floor
#print axioms heavy_persists
#print axioms light_projection_support
#print axioms light_floor
#print axioms light_floor_projection
#print axioms swap_floor
#print axioms no_first_exit
end HybridTrap15
