import Std.Tactic

namespace WeightedDRSGadget23

structure Params where
  a : Int
  wx : Int
  wy : Int
  wz : Int
  wg : Int
  Q0 : Int
  P0 : Int
  q : Int
  K : Int

def Good (p : Params) : Prop :=
  0 < p.wx ∧ 0 < p.wy ∧ 0 < p.wz ∧ 0 < p.wg ∧
  p.a + p.wx < p.Q0 ∧ p.a + p.wy < p.Q0 ∧
  p.P0 = p.Q0 + p.wg ∧ p.P0 < p.q ∧
  p.q + p.wx + p.wy ≤ p.K

inductive Site where
  | root
  | P (h : Int)
  | Q (h : Int)
  | PG (h : Int)
  | QG (h : Int)
  | QX (h : Int)
  | R (h : Int)
  deriving DecidableEq

def Valid (p : Params) : Site → Prop
  | .root => True
  | .P h => p.a < h ∧ h ≤ p.K
  | .Q h => p.a < h ∧ h ≤ p.K
  | .PG h => p.P0 < h ∧ h ≤ p.K
  | .QG h => p.Q0 < h ∧ h ≤ p.K
  | .QX h => p.q < h ∧ h ≤ p.K
  | .R h => p.a < h ∧ h ≤ p.K

-- Coordinates in order y,x,z,g; no graph assumptions hidden in the scalar model.
def Profile (p : Params) : Site → Int × Int × Int × Int
  | .root => (p.a,p.a,p.a,p.a)
  | .P h => (h, max p.a (h-p.wx), p.a, max p.a (min h p.P0-p.wg))
  | .Q h => (max p.a (h-p.wy), min h p.q, max p.a (h-p.wz), min h p.Q0)
  | .PG h => (p.P0, max p.a (p.P0-p.wx), p.a, max p.a (h-p.wg))
  | .QG h => (max p.a (p.Q0-p.wy), p.Q0, max p.a (p.Q0-p.wz), h)
  | .QX h => (max p.a (p.q-p.wy), h, max p.a (p.q-p.wz), p.Q0)
  | .R h => (p.a,p.a,h,p.a)

def Bad (p : Params) (u v : Site) : Prop :=
  p.q + p.wx + p.wy ≤ p.a + p.wz ∧
  ((u = .P (p.q+p.wx) ∧ v = .Q (p.q+p.wx+p.wy)) ∨
   (v = .P (p.q+p.wx) ∧ u = .Q (p.q+p.wx+p.wy)))

theorem pq_iff (p : Params) (g : Good p) (h t : Int)
    (hh : Valid p (.P h)) (ht : Valid p (.Q t)) :
    Profile p (.P h) = Profile p (.Q t) ↔
    h = p.q+p.wx ∧ t = p.q+p.wx+p.wy ∧ p.q+p.wx+p.wy ≤ p.a+p.wz := by
  simp [Good] at g
  simp [Valid] at hh ht
  simp [Profile, Prod.mk.injEq]
  omega

theorem collision_iff (p : Params) (g : Good p) (u v : Site)
    (hu : Valid p u) (hv : Valid p v) :
    Profile p u = Profile p v ↔ u = v ∨ Bad p u v := by
  cases u <;> cases v <;> simp [Valid, Profile, Bad, Prod.mk.injEq, Good] at * <;> omega

-- The intended pair really exists in the valid site domain.
theorem intended_pair_valid (p : Params) (g : Good p) :
    Valid p (.P (p.q+p.wx)) ∧ Valid p (.Q (p.q+p.wx+p.wy)) := by
  simp [Good] at g
  simp [Valid]
  omega

-- Shifted edge code; the strict bad threshold is exactly violation of upper consistency.
theorem code_inequality (a q x y e z : Int) (hz : z = q-a-1+e) :
    q+x+y ≤ a+z ↔ x+y < e := by omega

theorem list_sum_nonneg (xs : List Int) (h : ∀ x ∈ xs, 0 ≤ x) : 0 ≤ xs.sum := by
  induction xs with
  | nil => simp
  | cons a xs ih =>
    have ha : 0 ≤ a := h a (by simp)
    have hb : ∀ x ∈ xs, 0 ≤ x := fun x hx => h x (by simp [hx])
    simp only [List.sum_cons]
    exact Int.add_nonneg ha (ih hb)

theorem nonnegative_slacks_eq_zero (xs : List Int) (h : ∀ x ∈ xs, 0 ≤ x)
    (hs : xs.sum = 0) : ∀ x ∈ xs, x = 0 := by
  induction xs with
  | nil => simp
  | cons a xs ih =>
    have ha : 0 ≤ a := h a (by simp)
    have hb : ∀ x ∈ xs, 0 ≤ x := fun x hx => h x (by simp [hx])
    have hsum : 0 ≤ xs.sum := list_sum_nonneg xs hb
    simp only [List.sum_cons] at hs
    have h0 : a = 0 := by omega
    have ht : xs.sum = 0 := by omega
    intro x hx
    rcases List.mem_cons.mp hx with hx | hx
    · simpa [hx] using h0
    · exact ih hb ht x hx

#print axioms pq_iff
#print axioms collision_iff
#print axioms intended_pair_valid
#print axioms code_inequality
#print axioms nonnegative_slacks_eq_zero

end WeightedDRSGadget23
