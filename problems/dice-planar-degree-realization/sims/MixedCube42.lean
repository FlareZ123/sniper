import Std
namespace MixedCube42
theorem edge_budgets (H C E h a b z D O : Int)
    (ha : 0 <= a) (hb : 0 <= b) (hh : h <= E) (hz : h + z <= E)
    (hd : D = 8*H + 2*C - 16 - 2*a - b + h)
    (ho : O <= 4*a + 3*b + h + 2*z) :
    D <= 8*H + 2*C + E - 16 ∧
    3*D + O <= 24*H + 6*C + 4*E - 48 := by omega
theorem euler_budget (H C E D m : Int)
    (hm : m <= 3*(H+C)-6+E) (hd : D+3*C+E = 2*m) :
    D <= 6*H+3*C+E-12 := by omega
theorem mixed_four_budgets (H C L1 L2 L4 h a b z D O : Int)
    (ha : 0 <= a) (hb : 0 <= b) (hh : h <= L1) (hz : h + z <= L1)
    (hd : D = 8*H + 2*(C+L2+L4) - 16 - 2*a - b + h)
    (ho : O <= 4*a+3*b+2*(L2+L4)+2*z+h) :
    D <= 8*H+2*C+L1+2*L2+2*L4-16 ∧
    3*D+O <= 24*H+6*C+4*(L1+2*L2+2*L4)-48 := by omega
theorem mixed_four_euler (H C L1 L2 L4 D m : Int)
    (hm : m <= 3*(H+C+L4)-6+L1+2*L2)
    (hd : D+3*C+L1+2*L2+4*L4 = 2*m) :
    D <= 6*H+3*C+L1+2*L2+2*L4-12 := by omega
theorem sector_odd (c2 c3 c4 edges ext : Nat)
    (hd : c3+2*c4 = 2*edges+ext) (ho : (c2+c3+c4)%2=1) :
    1 <= c2+c4+ext := by omega

-- Coordinates multiplied by six to clear all denominators.
def feasible (r h o e c : Int) : Prop :=
  0 <= e ∧ 0 <= c ∧
  e+3*c >= 6*(r+2*h) ∧ e+2*c >= 6*r ∧ 4*e+6*c >= 6*(3*r+o)
theorem vertexA (r h o : Int) (hh : 0 <= h) (ho : 0 <= o)
    (hr : 4*h+o <= r) : feasible r h o (6*(r+2*h)) 0 := by
  unfold feasible; omega
theorem vertexB (r h o : Int) (hh : 0 <= h) (ho : 0 <= o)
    (hr : 4*h+o <= r) : feasible r h o (6*(r-4*h)) (12*h) := by
  unfold feasible; omega
theorem vertexC (r h o : Int) (hh : 0 <= h) (ho : 0 <= o)
    (hr : 4*h+o <= r) : feasible r h o (6*o) (3*(r-o)) := by
  unfold feasible; omega
theorem vertexD (r h o : Int) (hh : 0 <= h) (ho : 0 <= o)
    (hr : 4*h+o <= r) : feasible r h o 0 (3*r+o) := by
  unfold feasible; omega
theorem ordered_breakpoints (r h o : Int) (hh : 0 <= h) (ho : 0 <= o)
    (hr : 4*h+o <= r) : 0 <= 12*h ∧ 12*h <= 3*(r-o) ∧ 3*(r-o) <= 3*r+o := by omega
theorem segmentAB (r h o e c : Int) (_hh : 0 <= h) (_ho : 0 <= o)
    (hr : 4*h+o <= r) (he : 0 <= e) (hc : 0 <= c) (hb : c <= 12*h) :
    feasible r h o e c ↔ e+3*c >= 6*(r+2*h) := by
  unfold feasible; omega
theorem segmentBC (r h o e c : Int) (hh : 0 <= h) (_ho : 0 <= o)
    (_hr : 4*h+o <= r) (he : 0 <= e) (hc : 12*h <= c) (hb : c <= 3*(r-o)) :
    feasible r h o e c ↔ e+2*c >= 6*r := by
  unfold feasible; omega
theorem segmentCD (r h o e c : Int) (hh : 0 <= h) (_ho : 0 <= o)
    (hr : 4*h+o <= r) (he : 0 <= e) (hc : 3*(r-o) <= c) (_hb : c <= 3*r+o) :
    feasible r h o e c ↔ 4*e+6*c >= 6*(3*r+o) := by
  unfold feasible; omega
theorem segmentD (r h o e c : Int) (hh : 0 <= h) (ho : 0 <= o)
    (hr : 4*h+o <= r) (he : 0 <= e) (hc : 3*r+o <= c) : feasible r h o e c := by
  unfold feasible; omega
theorem reserve (E C R r h o E' C' : Int) (hR : 0 <= R)
    (he : E' >= E-5*R) (hc : C' >= C-R)
    (h1 : E+3*C >= r+2*h+26*R)
    (h2 : E+2*C >= r+26*R)
    (h3 : 4*E+6*C >= 3*r+o+26*R) :
    E'+3*C' >= r+2*h ∧ E'+2*C' >= r ∧ 4*E'+6*C' >= 3*r+o := by omega
theorem repairs (Ds R excess residue rem : Nat)
    (hR : R >= 900*Ds+100)
    (hE : excess <= 720*Ds) (hN : residue <= 144*Ds)
    (hM : R <= rem+excess+residue) : 100 <= rem := by omega
theorem low_parity (a c : Nat) (h : (a+3*c)%2=0) (hc : c%2=1) : a%2=1 := by omega
theorem odd_star_repair (a c : Nat) (ha : 3<=a) (hc : 1<=c)
    (h1 : a%2=1) (h3 : c%2=1) : (a-3)%2=0 ∧ (c-1)%2=0 := by omega
#print axioms mixed_four_budgets
#print axioms mixed_four_euler
#print axioms sector_odd
#print axioms edge_budgets
#print axioms euler_budget
#print axioms vertexA
#print axioms vertexB
#print axioms vertexC
#print axioms vertexD
#print axioms ordered_breakpoints
#print axioms segmentAB
#print axioms segmentBC
#print axioms segmentCD
#print axioms segmentD
#print axioms reserve
#print axioms repairs
#print axioms low_parity
#print axioms odd_star_repair
end MixedCube42
