import Std

namespace MedicoTreeRigidity110

/-- The selected two tags can underpay the cap-one port penalty by at most one. -/
theorem selected_shortfall (w d1 d2 t : Nat)
    (hw : 3 ≤ w) (h1 : 2 ≤ d1) (h2 : 2 ≤ d2) (ht : t ≤ 2)
    (hspan : t = 2 → w ≤ d1 ∧ w ≤ d2) :
    6+t ≤ d1+d2+3 := by
  by_cases ht2 : t=2
  · obtain ⟨a,b⟩ := hspan ht2; omega
  · omega

/-- Any extra active tag on a heavy edge after removal of rank-one tails
pays at least two net units at higher weight, or at least one at weight two. -/
theorem extra_tag_strict (w d p : Nat)
    (hw : 3 ≤ w) (hd : 2 ≤ d) (hp : p ≤ 2)
    (hspan : p=2 → w ≤ d) : p+2 ≤ d+1 := by
  by_cases h : p=2
  · have := hspan h; omega
  · omega

theorem extra_tag_rank_two (d p : Nat) (hd : 2 ≤ d) (hp : p ≤ 2) :
    p+1 ≤ d+1 := by omega

theorem extra_excludes_equality (f n penalty fp np pp : Nat)
    (hselected : 6+penalty ≤ f+n+1)
    (hextra : pp+2 ≤ fp+np) :
    6+penalty+pp < f+fp+n+np := by omega

/-- Exact per-edge equality allows just the three span totals. Two double
ports force rank three, and rank >=4 rules them out. -/
theorem span_types (w d1 d2 t : Nat)
    (hw : 3 ≤ w) (h1 : 2 ≤ d1) (h2 : 2 ≤ d2) (ht : t ≤ 2)
    (heq : d1+d2=4+t)
    (hspan : t=2 → w ≤ d1 ∧ w ≤ d2) :
    (t=0 ∧ d1=2 ∧ d2=2) ∨
    (t=1 ∧ ((d1=2 ∧ d2=3) ∨ (d1=3 ∧ d2=2))) ∨
    (t=2 ∧ w=3 ∧ d1=3 ∧ d2=3) := by
  by_cases ht2 : t=2
  · obtain ⟨a,b⟩ := hspan ht2; omega
  · omega

theorem light_both_ends (n u v : Nat) (hu : u ≤ n) (hv : v ≤ n)
    (heq : u+v=2*n) : u=n ∧ v=n := by omega

/-- Isolate a maximum-cap edge in the junction inequality: saturation forces
all crossing tags to occur on it and their count to be at most that cap. -/
theorem maximum_cap_saturation (t k cap rest bound : Nat)
    (ht : t ≤ k) (hr : rest ≤ bound)
    (heq : min t cap + rest = k+bound) :
    t=k ∧ k ≤ cap ∧ rest=bound := by omega

/-- The two incomparable chain components of a thin ideal lattice include a
singleton, from its exact width-two rank cardinality. -/
theorem thin_two_chains (u v : Nat) (hu : 1 ≤ u) (hv : 1 ≤ v)
    (heq : (u+1)*(v+1)=2*(u+v)) : u=1 ∨ v=1 := by
  obtain ⟨a, rfl⟩ : ∃ a : Nat, u = a+1 := ⟨u-1, by omega⟩
  obtain ⟨b, rfl⟩ : ∃ b : Nat, v = b+1 := ⟨v-1, by omega⟩
  simp only [Nat.add_mul, Nat.mul_add, Nat.one_mul, Nat.mul_one] at heq
  have hz : a*b=0 := by omega
  rcases Nat.mul_eq_zero.mp hz with h | h <;> simp [h]

/-- If at least two nonconstant factors each contain >=3 vertices, their
product costs strictly more than their separate sum. -/
theorem two_factor_strict (a b : Nat) (ha : 3 ≤ a) (hb : 3 ≤ b) : a+b < a*b := by
  obtain ⟨x, rfl⟩ : ∃ x : Nat, a=x+3 := ⟨a-3, by omega⟩
  obtain ⟨y, rfl⟩ : ∃ y : Nat, b=y+3 := ⟨b-3, by omega⟩
  simp only [Nat.add_mul, Nat.mul_add]
  omega

#print axioms selected_shortfall
#print axioms extra_tag_strict
#print axioms extra_tag_rank_two
#print axioms extra_excludes_equality
#print axioms span_types
#print axioms light_both_ends
#print axioms maximum_cap_saturation
#print axioms thin_two_chains
#print axioms two_factor_strict
end MedicoTreeRigidity110
