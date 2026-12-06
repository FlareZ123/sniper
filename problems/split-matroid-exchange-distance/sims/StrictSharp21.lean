import Std

/-! Arithmetic and Boolean invariants of the full strict-intersection sharp
bound. The finite directed graph algorithms and literal swaps are proved in
prose and replayed separately; this is not an end-to-end matroid formalization. -/
namespace StrictSharp21

def bit (b : Bool) : Int := if b then 1 else 0

def good (a b : Bool) : Prop := bit b ≤ bit a

/-- A row containing u-1 or more H labels meets every other quota.
kh counts labels from H∩K and ko labels of K outside H. -/
theorem safe_band (r u v h kh ko : Int)
    (hh : u-1 ≤ h) (hi : kh ≤ u+v-r-1) (ho : ko ≤ r-h) :
    kh+ko ≤ v := by omega

/-- Removing an outside token from the lower band gives a core to which
any new absent label can be added (same H or another H label). -/
theorem lower_band_outside (r u v h kh ko : Int) (b : Bool)
    (hh : h = u-1) (hi : kh ≤ u+v-r-1) (ho : ko ≤ r-h-1) :
    h+bit b ≤ u ∧ kh+ko+1 ≤ v := by
  cases b <;> simp [bit] at * <;> omega

/-- A new H-tight endpoint can be made from the lower band only by a
non-H outgoing and H incoming label. -/
theorem last_increase (u : Int) (a b : Bool)
    (h : u-1-bit a+bit b = u) : a=false ∧ b=true := by
  cases a <;> cases b <;> simp [bit] at * <;> omega

/-- A downshift mark persists somewhere in a legal cross split of two
row transitions, including a split at the marked row itself. -/
theorem downshift_cross (a b x y : Bool)
    (h1 : good a x) (h2 : good b y)
    (hm : (a=true ∧ x=false) ∨ (b=true ∧ y=false)) :
    (good a y ∧ a=true ∧ y=false) ∨ (good b x ∧ b=true ∧ x=false) := by
  cases a <;> cases b <;> cases x <;> cases y <;>
    simp [good,bit] at * <;> omega

/-- At a repeated row whose marked transition is elsewhere, a forbidden
cross forces a downshift on the legal crossed half. -/
theorem forbidden_cross_downshift (a b x y : Bool)
    (h1 : good a x) (h2 : good b y) (hf : ¬good a y) :
    good b x ∧ b=true ∧ x=false := by
  cases a <;> cases b <;> cases x <;> cases y <;>
    simp [good,bit] at * <;> omega

/-- Moving residual cycles containing one dynamic row supplies enough
savings; each old phase cycle corrects at most one label of that row. -/
theorem dynamic_savings (r T c g gi q : Int)
    (hc : c ≤ T) (hg : gi ≤ g) (hq : c+gi+q=r) : r ≤ T+g+q := by omega

/-- Core slots separated into different components save enough cycles. -/
theorem separated_savings (r T u v c d p q : Int)
    (hs : r+1 ≤ u+v) (hc : c+d ≤ T)
    (hp : p=u-c) (hq : q=v-d) : r+1 ≤ T+p+q := by omega

/-- In the single core component, the first vertex of another hyperedge
in the topological order receives at most the intersection many F arcs.
The remaining degree plus all root cycles exceeds the target savings. -/
theorem first_cross_savings (r T u v c d p q f rest : Int)
    (hc : c+d ≤ T) (hp : p=u-c) (hq : q=v-d)
    (hf : f ≤ u+v-r-1) (hr : q-f ≤ rest) : r+1 ≤ T+p+rest := by omega

#print axioms safe_band
#print axioms lower_band_outside
#print axioms last_increase
#print axioms downshift_cross
#print axioms forbidden_cross_downshift
#print axioms dynamic_savings
#print axioms separated_savings
#print axioms first_cross_savings
end StrictSharp21
