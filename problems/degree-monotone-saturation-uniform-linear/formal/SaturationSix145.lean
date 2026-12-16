import Std
set_option warningAsError true
set_option maxHeartbeats 0
namespace SaturationSix145

/-- Integer-free form of the exact 4e-5n defect identity. -/
theorem defect_identity (n e H D J a H0 L : Nat)
    (hn : n + J + a = 3*H+D+H0) (he : 2*e+L=2*n+H+D) :
    4*e+H+H0+2*L=5*n+D+J+a := by omega

/-- Aggregate doubled charge, retaining both exceptional-component counters. -/
structure Component where
  h : Nat
  j : Nat
  d : Nat
  a2 : Nat
  bad : Nat
  iso : Nat

def total : List Component → Component
  | [] => ⟨0,0,0,0,0,0⟩
  | c::cs =>
    let t := total cs
    ⟨c.h+t.h,c.j+t.j,c.d+t.d,c.a2+t.a2,c.bad+t.bad,c.iso+t.iso⟩

def charged (c : Component) : Prop :=
  2*c.h ≤ 2*c.j+2*c.d+c.a2+4*c.bad+2*c.iso

theorem total_charged (cs : List Component) (h : ∀ c ∈ cs, charged c) : charged (total cs) := by
  induction cs with
  | nil => simp [charged,total]
  | cons c cs ih =>
    have hc := h c (by simp)
    have hr := ih (fun x hx => h x (by simp [hx]))
    unfold charged at hc hr ⊢
    simp only [total]
    omega

theorem one_exception_charge (c : Component) (hc : charged c)
    (ha : c.a2=2*a) (hexc : c.bad+c.iso≤1) :
    c.h+c.iso ≤ c.j+c.d+a+2 := by
  unfold charged at hc
  omega

theorem nonleaf_lower (n e H D J a H0 : Nat)
    (hn : n+J+a=3*H+D+H0) (he : 2*e=2*n+H+D)
    (hcharge : H+H0≤D+J+a+2) : 5*n≤4*e+2 := by omega

theorem leaf_tree_lower (n e H D J a : Nat)
    (hn : n+J+a=3*H+D) (he : 2*e+1=2*n+H+D)
    (ht : J+2=H) (hd : 1≤D) : 5*n≤4*e+3 := by omega

theorem leaf_cyclic_lower (n e H D J a : Nat)
    (hn : n+J+a=3*H+D) (he : 2*e+1=2*n+H+D)
    (ht : H≤J) (hd : 1≤D) : 5*n≤4*e+1 := by omega

theorem floor_lower (n e : Nat) (h : 5*n≤4*e+3) : 5*n/4≤e := by omega

theorem multiple_twelve_exact_lower (m e : Nat) (h : 5*(12*m)≤4*e+3) : 15*m≤e := by omega

/-- For any k>=6, the radius bounds used for the weak tree-center argument. -/
theorem center_radius (m r : Nat) (hm : 2≤m) (hr : 2*r≤m+1) : r+3≤m+2 := by omega

theorem adjacent_unique_center (m r : Nat) (hm : 3≤m) (hr : 2*r≤m) : r+1+3≤m+2 := by omega

theorem compare_five (n e6 e5 : Nat) (hn : 30≤n)
    (h6 : 5*n≤4*e6+3) (h5 : 6*e5≤7*n+10) : e5<e6 := by omega

#print axioms defect_identity
#print axioms total_charged
#print axioms one_exception_charge
#print axioms nonleaf_lower
#print axioms leaf_tree_lower
#print axioms leaf_cyclic_lower
#print axioms floor_lower
#print axioms multiple_twelve_exact_lower
#print axioms center_radius
#print axioms adjacent_unique_center
#print axioms compare_five
end SaturationSix145
