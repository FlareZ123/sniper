import Std
set_option maxHeartbeats 0
set_option maxRecDepth 10000
set_option synthInstance.maxSize 100000
set_option synthInstance.maxHeartbeats 0
namespace Equality66

def survives (t a b c d z : Nat) : Prop :=
  let r := a+b+c+d
  let g := a+2*b+3*c+4*d
  let e1 := 8-r-z-1
  let e2 := 8-r-z-2
  let e3 := 8-r-z-3
  let e4 := 8-r-z-4
  let e := a*e1+b*e2+c*e3+d*e4
  2 ≤ r ∧ g < t ∧ t ≤ 6 ∧ z ≤ 3 ∧
  7*e+13*z ≤ 48-t ∧ e+z ≤ t ∧
  6*a*e1+5*b*e2+4*c*e3+3*d*e4+z*(7-g) ≤ 7*(t-g)

instance (t a b c d z : Nat) : Decidable (survives t a b c d z) := by
  unfold survives
  dsimp
  infer_instance

-- All positive multiplicity partitions for the one-nonisolated-component case:
-- g<=5, r>=2, so the largest possible group is 4.
theorem profile_elimination : ∀ (t : Fin 7) (a : Fin 6) (b : Fin 3) (c d : Fin 2) (z : Fin 4),
  survives t.val a.val b.val c.val d.val z.val →
  t.val=6 ∧ c.val=0 ∧ d.val=0 ∧
    ((a.val=4 ∧ b.val=0 ∧ z.val=3) ∨
     (a.val=3 ∧ b.val=1 ∧ z.val=3) ∨
     (a.val=5 ∧ b.val=0 ∧ (z.val=2 ∨ z.val=3))) := by decide

theorem equality_profiles (ell t s : Nat) (he : 7 ≤ ell) (hs : 4 ≤ s) (ht : 1 ≤ t)
    (hb : ell+t+s=13) : (ell=7 ∧ t=1 ∧ s=5) ∨ (ell=8 ∧ t=1 ∧ s=4) ∨ (ell=7 ∧ t=2 ∧ s=4) := by omega

theorem double_component_budget (t u z d : Nat) (h : 86-6*t+7*u+7*z+6*d ≤ 91-7*t)
    (ht : t ≤ 6) (hd : z ≤ d) : t ≤ 5 ∧ u=0 ∧ z=0 := by omega

theorem one_component_budget (t u z d : Nat) (h : 43-6*t+7*u+7*z+6*d ≤ 91-7*t)
    (ht : 1 ≤ t) (ht' : t ≤ 6) (hd : z ≤ d) : 7*u+13*z ≤ 48-t ∧ z ≤ 3 := by omega

theorem distinct_map_weight_one (g m : Nat) (hg : g ≤ 6) (hm : g+1 ≤ m) : 7*g < 1+6*m := by omega

theorem w_good_slices : ∀ (t g : Fin 7), 1 ≤ g.val → g.val < t.val → t.val ≤ 5 →
    g.val+1 ≤ 7 - (7*(t.val-g.val))/(7-g.val) := by decide

theorem two_component_exclusive (g r k : Nat) (hg : r+k ≤ g+1) (hm : 8 ≤ r+2*k) : 7 ≤ g+k := by omega

theorem two_component_four (m1 m2 d1 d2 : Nat) (hm : m1+m2=7) (h1 : m1≤4) (h2 : m2≤4)
    (hd1 : 4*m1 ≤ 7*d1) (hd2 : 4*m2 ≤ 7*d2) : 5 ≤ d1+d2 := by omega

theorem light_slice_budget (large small : Nat) (h : large+small=6) (hm : 7*large ≤ 20) : 4 ≤ small := by omega

theorem residue_budget (r : Nat) (h : 6*r ≤ 5) : r=0 := by omega

theorem small_trans_mass (g n : Nat) (hn : n≤3) (hg : 7*g=7*n) : g≤3 := by omega

theorem case_four_vertical (D : Nat) (h : 7*D-12 ≤ 14) (hd : 3≤D) : D=3 := by omega

theorem case_five_vertical (z D : Nat) (hz : z=2 ∨ z=3) (h : 7*D-5*z ≤ 7) (hd : z≤D) : D=z := by omega

#print axioms profile_elimination
#print axioms equality_profiles
#print axioms double_component_budget
#print axioms one_component_budget
#print axioms distinct_map_weight_one
#print axioms w_good_slices
#print axioms two_component_exclusive
#print axioms two_component_four
#print axioms light_slice_budget
#print axioms residue_budget
#print axioms small_trans_mass
#print axioms case_four_vertical
#print axioms case_five_vertical
end Equality66
