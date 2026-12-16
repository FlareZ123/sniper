import Std.Tactic

namespace Agent80T

def pairEq (a b c d : Nat) : Prop := (a = c ∧ b = d) ∨ (a = d ∧ b = c)

theorem residue_tail (f1 f2 f3 f4 f5 f6 : Nat)
    (h45 : pairEq f4 f5 f5 f6)
    (h3 : pairEq f3 f4 f5 f6 ∨ pairEq f3 f5 f5 f6)
    (h2 : pairEq f2 f3 f4 f5 ∨ pairEq f2 f4 f4 f5)
    (h1 : pairEq f1 f2 f3 f4 ∨ pairEq f1 f3 f3 f4)
    (nonconstant : ¬(f1=f2 ∧ f2=f3 ∧ f3=f4 ∧ f4=f5 ∧ f5=f6)) :
    f4=f6 ∧ f4≠f5 := by
  have h46 : f4=f6 := by unfold pairEq at h45; omega
  refine ⟨h46, ?_⟩
  intro h
  unfold pairEq at h3 h2 h1
  rcases h3 with h3 | h3 <;> rcases h2 with h2 | h2 <;> rcases h1 with h1 | h1 <;> omega

-- At high-rank cells the two triangle costs lie in {2,3}. If different,
-- ordered diagonal congruence would identify the separated 4,5 residues.
theorem costs_match (m0 m1 f3 f4 f5 : Nat)
    (h0 : 2<=m0 ∧ m0<=3) (h1 : 2<=m1 ∧ m1<=3)
    (hsep : f4≠f5)
    (ordered : m0≠m1 → f5=f4) : m0=m1 := by
  by_cases h : m0=m1
  · exact h
  · exact False.elim (hsep (ordered h).symm)

-- The degree-five scalar block and degree-four scalar unit lift cannot
-- share a pair-residue multiset when f4=f6!=f5.
theorem mixed_lifts (f4 f5 f6 h k : Nat)
    (h46 : f4=f6) (hsep : f4≠f5)
    (hh : h=5 ∨ h=6) (hk : k=4 ∨ k=5)
    (cong : pairEq f5 (if h=5 then f5 else f6) f4 (if k=4 then f4 else f5)) :
    h=6 ∧ k=5 := by
  unfold pairEq at cong
  rcases hh with hh | hh <;> rcases hk with hk | hk <;> simp [hh,hk] at cong ⊢ <;> omega

-- Two-letter reachability, and enlargement when an existing letter is doubled.
def reach2 (a b t : Nat) : Prop :=
  (a=b ∧ t<=a) ∨ (a<b ∧ t=b) ∨ (b<a ∧ t=a)

def reachDouble (a b t : Nat) : Prop :=
  (b<=a ∧ t<=a) ∨ (a<b ∧ t=b)

theorem duplicate_preserves (a b t : Nat) (h : reach2 a b t) : reachDouble a b t := by
  unfold reach2 at h; unfold reachDouble; omega

theorem duplicate_lowers_max (a b r t : Nat) (h : reach2 a b r)
    (ha : b<=a) (ht : t<=r) : reachDouble a b t := by
  unfold reach2 at h; unfold reachDouble; omega

-- A Boolean cost-3 region closed under raising a coordinate reaches the top.
-- Four-dimensional version specialized to the three triangle coordinates.
theorem lift_top {R : Nat → Nat → Nat → Prop} (a b c A B C : Nat)
    (ha : a<=A) (hb : b<=B) (hc : c<=C) (h : R a b c)
    (r1 : ∀ x y z u, x<=u → R x y z → R u y z)
    (r2 : ∀ x y z u, y<=u → R x y z → R x u z)
    (r3 : ∀ x y z u, z<=u → R x y z → R x y u) : R A B C :=
  r3 A B c C hc (r2 A b c B hb (r1 a b c A ha h))

#print axioms residue_tail
#print axioms costs_match
#print axioms mixed_lifts
#print axioms duplicate_preserves
#print axioms duplicate_lowers_max
#print axioms lift_top
end Agent80T
