import Lean

namespace PeripheralSplit59Order31


theorem high_uncharge_budget (leaves expanded t u h rank ej : Nat)
    (hleaves : 2 <= leaves)
    (hexpanded : expanded <= t)
    (hports : leaves+h <= u+expanded)
    (hidentity : ej+2 = t+u+2*rank) :
    h <= ej := by omega

theorem active_connector_count (positive zero ej h total : Nat)
    (hpositive : positive <= ej)
    (hzero : 2*zero <= h)
    (hhigh : h <= ej)
    (htotal : total <= positive+zero) :
    2*total <= 3*ej := by omega

theorem base_component_count (active zeroGroups positiveGroups farLinks triangles ej em rho s : Nat)
    (hactive : 2*active <= 3*ej)
    (hzero : 2*zeroGroups <= ej)
    (hpositive : positiveGroups <= em)
    (hfar : farLinks <= 5)
    (htriangles : triangles <= rho)
    (hs : s <= active+zeroGroups+positiveGroups+farLinks+triangles) :
    s <= 2*ej+em+5+rho := by omega

theorem active_far_bound (ej n b h c f : Nat)
    (hn : 2*n <= 3*ej)
    (hb : b <= ej+2*n)
    (hh : h <= 1+2*ej)
    (hc : c <= b+h+ej)
    (hf : f <= b+c) :
    f <= 11*ej+1 := by omega


theorem charged_port_cap (bare nonbare h ej : Nat)
    (hn : nonbare <= h)
    (hh : h <= ej)
    (hbare0 : nonbare = 0 -> bare <= 4)
    (hbare1 : 0 < nonbare -> bare <= 3) :
    bare+nonbare <= max 4 (ej+3) := by
  by_cases h0 : nonbare = 0
  · have hb := hbare0 h0
    omega
  · have hb := hbare1 (by omega)
    omega

theorem charged_port_cap_for_excess (bare nonbare h ej : Nat)
    (he : 2 <= ej)
    (hn : nonbare <= h)
    (hh : h <= ej)
    (hbare0 : nonbare = 0 -> bare <= 4)
    (hbare1 : 0 < nonbare -> bare <= 3) :
    bare+nonbare <= ej+3 := by
  have h := charged_port_cap bare nonbare h ej hn hh hbare0 hbare1
  omega

theorem final_order_bound
    (ej em rho n b h c k p groups links triangles base s l order fAct f0 : Nat)
    (he : 2 <= ej)
    (hn : 2*n <= 3*ej)
    (hb : b <= ej+2*n)
    (hh : h <= 1+2*ej)
    (hc : c <= b+h+ej)
    (hk : 2*k <= 9*ej+3)
    (hp : p <= ej+3)
    (hg : groups <= 6*em+2*ej)
    (hl : links <= 25)
    (ht : triangles <= 3*rho)
    (hbase : base <= 2*b+c+k+p+groups+links+triangles)
    (hs : s <= 2*ej+em+5+rho)
    (hquot : l+1 <= rho+s)
    (horder : order <= base+2*l)
    (hfa : fAct <= b+c)
    (hf0 : f0 <= 5)
    (hneg : rho+ej+em <= fAct+f0) :
    rho+em <= 10*ej+6 ∧ order <= 80+97*ej+em := by
  have hb4 : b <= 4*ej := by omega
  have hc7 : c <= 7*ej+1 := by omega
  have hk5 : k <= 5*ej+1 := by omega
  have hbase' : base <= 30+23*ej+6*em+3*rho := by omega
  have hfar : fAct <= 11*ej+1 := by omega
  have hrho : rho+em <= 10*ej+6 := by omega
  have horder' : order+2 <= 82+97*ej+em := by omega
  omega

#print axioms high_uncharge_budget
#print axioms active_connector_count
#print axioms base_component_count
#print axioms active_far_bound
#print axioms charged_port_cap
#print axioms charged_port_cap_for_excess
#print axioms final_order_bound

end PeripheralSplit59Order31
