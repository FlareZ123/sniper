import Std
set_option autoImplicit false
namespace MixedCutoff20

theorem two_unit_budget (d B U Q K eps N : Int)
    (hn : 0≤B ∧ 0≤U ∧ 0≤Q ∧ 0≤K)
    (he : eps≤2) (hN : N≤1)
    (hd : d=B+U+Q+K-eps-N) (hneg : d<0) :
    B+U+Q+K≤2 := by omega

theorem nonzero_local_or_resource (B U Q K eps N : Int)
    (hn : 0≤B ∧ 0≤U ∧ 0≤Q ∧ 0≤K ∧ 0≤N)
    (he : eps≤2) (hN : N≤1)
    (hb : B+U+Q+K≤eps+N-1) (hpos : 1≤B+U) :
    1≤eps ∧ B+U≤2 ∧
    (N=0 → eps=2 ∧ B+U=1 ∧ Q=0 ∧ K=0) := by omega

theorem connector_bound (b D r s t : Int)
    (hn : 0≤r ∧ 0≤s ∧ 0≤t)
    (hD : D≤19*s+25*r+t)
    (hb : b≤5*D+2*r-2+3*t+2*t*t)
    (ht : t≤8) :
    b≤127*(r+s+t) := by
  have hc : t=0 ∨ t=1 ∨ t=2 ∨ t=3 ∨ t=4 ∨ t=5 ∨ t=6 ∨ t=7 ∨ t=8 := by omega
  rcases hc with h|h|h|h|h|h|h|h|h <;> subst t <;> omega

theorem resource_group (m R L u : Int)
    (h : R=u+1) (hL : L≤R) (hm : m≤R+L+1) : m≤2*u+3 := by omega

theorem profile_common (U u n : Int)
    (hn : 0≤u ∧ u≤U ∧ U≤2)
    (hc : 2*n≤3*(2*u+3)*(2*u+3)-(2*u+3)+6*(2*u+3)*(2*(U-u)+3)) :
    n≤(2*U+9)*(2*U+9) := by
  have hU : U=0 ∨ U=1 ∨ U=2 := by omega
  have hu : u=0 ∨ u=1 ∨ u=2 := by omega
  rcases hU with h|h|h <;> subst U <;> rcases hu with h|h|h <;> subst u <;> omega

theorem peripheral_cutoff (B U b t r m n EJ EM f : Int)
    (hn : 0≤B ∧ 0≤U) (hbu : B+U≤2)
    (hb : b≤508*B+13*(2*U+9)*(2*U+9)+28*(3+U)+105*U+8*(3+U)+U+2)
    (ht : t≤4*B+5*U+4) (hr : r≤4*B) (hm : m≤b+t)
    (horder : n≤3*b+2*r+7*m+5*U)
    (hEJ : EJ≤b+2*r+2*t+m+U) (hEM : EM≤m+U) (hf : f≤2*b+2*r) :
    n≤26018 ∧ EJ≤5226 ∧ EM≤2607 ∧ f≤5182 := by
  have hcases : U=0 ∨ U=1 ∨ U=2 := by omega
  rcases hcases with h|h|h <;> subst U <;> omega


-- Scalar implications of the independently stated graph-level local payments.
theorem final_budget (d B U Q K eps N : Int)
    (hn : 0 ≤ U ∧ 0 ≤ Q ∧ 0 ≤ K ∧ 1 ≤ B)
    (he : eps ≤ 2) (hN : N ≤ 1)
    (hd : d = B + U + Q + K - eps - N) (hneg : d < 0)
    (hexcl : B = 1 → U ≠ 0) :
    (B = 1 ∧ U = 1 ∧ Q = 0 ∧ K = 0 ∧ eps = 2 ∧ N = 1 ∧ d = -1) ∨
    (B = 2 ∧ U = 0 ∧ Q = 0 ∧ K = 0 ∧ eps = 2 ∧ N = 1 ∧ d = -1) := by omega

theorem charged_payment (B c h r s t : Int)
    (he : r+s+t=h+B+1) (hs : 2*c+2*h≤s) (ht : c≤t) :
    3*c+h+r≤B+1 := by omega

theorem no_charged_unit (B c h r : Int)
    (hn : 0≤c ∧ 0≤h ∧ 0≤r) (hb : B=1)
    (hp : 3*c+h+r≤B+1) : c=0 := by omega

theorem unique_final_tree (B c h r s t : Int)
    (hn : 1≤c ∧ 0≤h ∧ 0≤r) (hb : B=2)
    (he : r+s+t=h+B+1) (hs : 2*c+2*h≤s) (ht : c≤t) :
    c=1 ∧ h=0 ∧ r=0 ∧ s=2 ∧ t=1 := by omega

end MixedCutoff20

#print axioms MixedCutoff20.two_unit_budget
#print axioms MixedCutoff20.nonzero_local_or_resource
#print axioms MixedCutoff20.connector_bound
#print axioms MixedCutoff20.resource_group
#print axioms MixedCutoff20.profile_common
#print axioms MixedCutoff20.peripheral_cutoff

#print axioms MixedCutoff20.final_budget
#print axioms MixedCutoff20.charged_payment
#print axioms MixedCutoff20.no_charged_unit
#print axioms MixedCutoff20.unique_final_tree
