import Std

namespace FieldCapacity3

-- A proper d-dimensional subspace over F_q contains q^d - 1 nonzero vectors.
-- The cost 2d-1 is the relevant dimension/component budget.
def pts (q a : Nat) : Nat := q^a - 1
def cost (a : Nat) : Nat := 2*a-1

theorem pts_succ (q a : Nat) (hq : 1 ≤ q) :
    pts q (a+1) = q * pts q a + (q-1) := by
  have hp : 1 ≤ q^a := Nat.one_le_pow _ _ hq
  unfold pts
  rw [Nat.pow_succ]
  rw [Nat.mul_comm (q^a) q]
  rw [Nat.mul_sub_left_distrib]
  have hqp : q ≤ q * q^a := by simpa using Nat.mul_le_mul_left q hp
  omega

theorem cost_pos (a : Nat) (ha : 1 ≤ a) : 0 < cost a := by
  unfold cost
  omega

theorem adjacent (q a : Nat) (hq : 2 ≤ q) (ha : 1 ≤ a) :
    cost (a+1) * pts q a ≤ cost a * pts q (a+1) := by
  by_cases h : a = 1
  · subst a
    rw [pts_succ q 1 (by omega)]
    simp [pts, cost]
    have hp := Nat.mul_le_mul_right (q-1) hq
    omega
  · have hc : cost (a+1) ≤ 2 * cost a := by unfold cost; omega
    have hc' : 2 * cost a ≤ q * cost a := Nat.mul_le_mul_right _ hq
    calc
      cost (a+1) * pts q a ≤ (q * cost a) * pts q a := Nat.mul_le_mul_right _ (Nat.le_trans hc hc')
      _ = cost a * (q * pts q a) := by ac_rfl
      _ ≤ cost a * pts q (a+1) := by
        apply Nat.mul_le_mul_left
        rw [pts_succ q a (by omega)]
        omega

theorem ratio_mono (q a b : Nat) (hq : 2 ≤ q) (ha : 1 ≤ a) (hab : a ≤ b) :
    cost b * pts q a ≤ cost a * pts q b := by
  induction b with
  | zero => omega
  | succ b ih =>
    by_cases h : a = b+1
    · subst a; exact Nat.le_refl _
    · have h' : a ≤ b := by omega
      have hb : 1 ≤ b := by omega
      have i := ih h'
      have j := adjacent q b hq hb
      have k : cost b * (cost (b+1) * pts q a) ≤ cost b * (cost a * pts q (b+1)) := by
        calc
          cost b * (cost (b+1) * pts q a) = cost (b+1) * (cost b * pts q a) := by ac_rfl
          _ ≤ cost (b+1) * (cost a * pts q b) := Nat.mul_le_mul_left _ i
          _ = cost a * (cost (b+1) * pts q b) := by ac_rfl
          _ ≤ cost a * (cost b * pts q (b+1)) := Nat.mul_le_mul_left _ j
          _ = cost b * (cost a * pts q (b+1)) := by ac_rfl
      exact Nat.le_of_mul_le_mul_left k (cost_pos b hb)

def sumPts (q : Nat) (as : List Nat) : Nat := List.foldr (fun a n => pts q a+n) 0 as
def sumCost (as : List Nat) : Nat := List.foldr (fun a n => cost a+n) 0 as

theorem sum_ratio (q b : Nat) (hq : 2 ≤ q) (as : List Nat)
    (h : ∀ a ∈ as, 1 ≤ a ∧ a ≤ b) :
    cost b * sumPts q as ≤ pts q b * sumCost as := by
  induction as with
  | nil => simp [sumPts,sumCost]
  | cons a as ih =>
    have ha := h a (by simp)
    have hr := ratio_mono q a b hq ha.1 ha.2
    rw [Nat.mul_comm (cost a) (pts q b)] at hr
    have hi := ih (fun x hx => h x (by simp [hx]))
    simp only [sumPts,sumCost,List.foldr_cons,Nat.mul_add] at hi ⊢
    exact Nat.add_le_add hr hi

-- Strengthened cover cost: the exact ratio inequality is retained, and this
-- integer bound suffices for the sharp dimension-independent degree threshold.
theorem cover_cost (q m : Nat) (hq : 2 ≤ q) (hm : 2 ≤ m)
    (as : List Nat) (h : ∀ a ∈ as, 1 ≤ a ∧ a < m)
    (hc : pts q m ≤ sumPts q as) :
    2*m+q-3 ≤ sumCost as := by
  let b := m-1
  have hb : 1 ≤ b := by omega
  have hm' : m = b+1 := by omega
  have hi := sum_ratio q b hq as (fun a ha => ⟨(h a ha).1, by have := (h a ha).2; omega⟩)
  have hp := Nat.mul_le_mul_left (cost b) hc
  have hwhole : cost b * pts q (b+1) ≤ pts q b * sumCost as := by rw [←hm']; exact Nat.le_trans hp hi
  have hstrict : q * cost b < sumCost as := by
    by_cases hlt : q * cost b < sumCost as
    · exact hlt
    have hn' : sumCost as ≤ q * cost b := by omega
    have hr : pts q b * sumCost as ≤ pts q b * (q * cost b) := Nat.mul_le_mul_left _ hn'
    have hl : pts q b * (q * cost b) < cost b * pts q (b+1) := by
      rw [pts_succ q b (by omega), Nat.mul_add]
      have hpos : 0 < cost b * (q-1) := Nat.mul_pos (cost_pos b hb) (by omega)
      have he : pts q b * (q * cost b) = cost b * (q * pts q b) := by ac_rfl
      omega
    omega
  have hcost : cost b = 2*(m-2)+1 := by unfold cost; dsimp [b]; omega
  rw [hcost, Nat.mul_add, Nat.mul_one] at hstrict
  have hx : 2*(m-2) ≤ q * (2*(m-2)) := by
    have hh := Nat.mul_le_mul_right (2*(m-2)) (show 1 ≤ q by omega)
    simpa using hh
  omega

def extra (as : List Nat) : Nat := List.foldr (fun a n => (a-1)+n) 0 as

theorem cost_extra (as : List Nat) (h : ∀ a ∈ as, 1 ≤ a) :
    sumCost as = 2*extra as + as.length := by
  induction as with
  | nil => simp [sumCost,extra]
  | cons a as ih =>
    have hi := ih (fun b hb => h b (by simp [hb]))
    have ha := h a (by simp)
    simp [sumCost,extra,cost] at hi ⊢
    omega

theorem finite_vertex_budget (q m d s : Nat) (as : List Nat)
    (hq : 2 ≤ q) (hm : 2 ≤ m) (hd : d+1 ≤ q)
    (hs : as.length ≤ s) (h : ∀ a ∈ as, 1 ≤ a ∧ a < m)
    (hc : pts q m ≤ sumPts q as) :
    2*(m-1) + d ≤ 2*extra as + s := by
  have hcost := cover_cost q m hq hm as h hc
  rw [cost_extra as (fun a ha => (h a ha).1)] at hcost
  omega

-- The counterexample uses two length-2 central vertices and q-1
-- length-1 leaves on each. Every edge is one-dimensional except the
-- central diagonal edge (length 2). The bound fails by exactly one.
theorem double_star_gap (q : Nat) :
    let vertices := 2 + 2*(q-1)
    let edges := 1 + 2*(q-1)
    let moduleLen := 4 + 2*(q-1)
    let socleLen := 2 + 2*(q-1)
    moduleLen + edges = socleLen + vertices + 1 := by omega

#print axioms pts_succ
#print axioms adjacent
#print axioms ratio_mono
#print axioms sum_ratio
#print axioms cover_cost
#print axioms cost_extra
#print axioms finite_vertex_budget
#print axioms double_star_gap

end FieldCapacity3
