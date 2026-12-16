import Std
namespace TreeAnchor18

theorem root_outside_needs_child (parent kids : Nat) (hp : parent ≤ 1)
    (hvalid : parent+kids ≠ 1) (_hnoLocal : parent=0 → kids=0)
    (hnonempty : parent=0 → False) : 1 ≤ kids := by
  have h : parent=1 := by
    by_cases h : parent=0
    · exact False.elim (hnonempty h)
    · omega
  omega

theorem two_child_contributions (a b : Nat) (ha : a=1) (hb : b=1) : a+b ≠ 1 := by omega

theorem tight_budget (u k mass hit extra : Nat)
    (hm : mass=u*k) (hh : hit=mass+extra) (hc : hit≤u*k) : extra=0 := by omega

theorem omit_third (t i j : Nat) (ht : t≥3) (_hi : i<t) (_hj : j<t) :
    ∃ z, z<t ∧ z≠i ∧ z≠j := by
  by_cases h0 : 0≠i ∧ 0≠j
  · exact ⟨0,by omega,h0.1,h0.2⟩
  · by_cases h1 : 1≠i ∧ 1≠j
    · exact ⟨1,by omega,h1.1,h1.2⟩
    · have h2 : 2≠i ∧ 2≠j := by omega
      exact ⟨2,by omega,h2.1,h2.2⟩

theorem parent_overload (u a b cap : Nat) (hu : 0<u) (ha : a=u) (hb : b=u)
    (hc : cap≤u) (h : a+b≤cap) : False := by omega

theorem swapped_anchor_bits (outside a b : Nat)
    (h1 : outside+a=1) (h2 : outside+b=1) : a=b := by omega

theorem residual_equality (u k rem removed : Nat) (hk : k≥1)
    (hr : removed=u) (h : rem+removed=u*k) : rem=u*(k-1) := by
  have h' : k = (k-1)+1 := by omega
  calc
    rem = u*k-u := by omega
    _ = u*(k-1) := by
      have e : u*k = u*(k-1)+u := by
        calc
          u*k = u*((k-1)+1) := congrArg (u*·) h'
          _ = u*(k-1)+u := by simp [Nat.mul_add]
      omega

theorem greedy_two_bound (forts anchors : Nat) (h : anchors≤2*forts) : anchors/2≤forts := by omega

end TreeAnchor18
#print axioms TreeAnchor18.root_outside_needs_child
#print axioms TreeAnchor18.two_child_contributions
#print axioms TreeAnchor18.tight_budget
#print axioms TreeAnchor18.omit_third
#print axioms TreeAnchor18.parent_overload
#print axioms TreeAnchor18.swapped_anchor_bits
#print axioms TreeAnchor18.residual_equality
#print axioms TreeAnchor18.greedy_two_bound
