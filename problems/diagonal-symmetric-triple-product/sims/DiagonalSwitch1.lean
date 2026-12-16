import Lean

namespace DiagonalSwitch1

abbrev Ty := Nat × Nat

def Compat (p q : Ty) : Prop :=
  p.1 = q.1 ∨ p.2 = q.2 ∨ (p.1 = p.2 ∧ q.1 = q.2) ∨
    (p.1 = q.2 ∧ p.2 = q.1)

def Nonloop (p : Ty) : Prop := p.1 ≠ p.2

def merge (a b z : Nat) : Nat := if z = b then a else z

-- Two distinct original cycles b1,b2 become one after merging a1,a2
-- exactly when their unordered pair is the same as the merged pair.
theorem merge_iff (a1 a2 b1 b2 : Nat) (ha : a1 ≠ a2) (hb : b1 ≠ b2) :
    merge a1 a2 b1 = merge a1 a2 b2 ↔
      (a1=b1 ∧ a2=b2) ∨ (a1=b2 ∧ a2=b1) := by
  unfold merge
  split <;> split <;> grind

theorem loop_endpoint (u v w : Nat) (h : u ≠ v)
    (hc : Compat (u,v) (w,w)) : w=u ∨ w=v := by
  simp [Compat] at hc
  grind

theorem opposite_only (u v a b : Nat) (hu : u ≠ v) (hab : a ≠ b)
    (h1 : Compat (u,v) (a,b)) (h2 : Compat (v,u) (a,b)) :
    (a=u ∧ b=v) ∨ (a=v ∧ b=u) := by
  simp [Compat] at h1 h2
  grind

theorem source_star (u v w a b : Nat) (huv : u≠v) (huw : u≠w)
    (hvw : v≠w) (hab : a≠b)
    (h1 : Compat (u,v) (a,b)) (h2 : Compat (u,w) (a,b)) : a=u := by
  simp [Compat] at h1 h2
  grind

theorem target_star (u v w a b : Nat) (huv : u≠v) (huw : u≠w)
    (hvw : v≠w) (hab : a≠b)
    (h1 : Compat (v,u) (a,b)) (h2 : Compat (w,u) (a,b)) : b=u := by
  simp [Compat] at h1 h2
  grind

theorem center_loop (u v w a : Nat) (huv : u≠v) (huw : u≠w)
    (hvw : v≠w) (h1 : Compat (u,v) (a,a)) (h2 : Compat (u,w) (a,a)) : a=u := by
  have e1 := loop_endpoint u v a huv h1
  have e2 := loop_endpoint u w a huw h2
  grind

-- If all pairs are compatible and two are distinct nonloops, either a
-- common source/target star is forced, or the two are reversals.
theorem classify_distinct (u v a b : Nat) (huv : u≠v) (hab : a≠b)
    (hne : (u,v) ≠ (a,b)) (h : Compat (u,v) (a,b)) :
    (u=a ∧ v≠b) ∨ (v=b ∧ u≠a) ∨ (u=b ∧ v=a) := by
  simp [Compat] at h
  grind

-- After the neutral split-center/merge-leaves switch, a third leaf
-- conflicts with one of the first two new base types.
theorem third_leaf_conflict (a b c d t : Nat)
    (hab : a≠b) (hac : a≠c) (had : a≠d)
    (hbc : b≠c) (hbd : b≠d) (hcd : c≠d)
    (ht : t=a ∨ t=b) :
    ¬ Compat (a,c) (t,d) ∨ ¬ Compat (b,c) (t,d) := by
  rcases ht with h|h <;> simp [h,Compat] <;> grind

-- After splitting a pair of full-fiber cycles, one split base and any
-- third full-fiber cycle necessarily give a reducing switch.
theorem third_loop_conflict (a b c : Nat) (hab : a≠b) (hac : a≠c) (hbc : b≠c) :
    ¬ Compat (a,b) (c,c) := by
  simp [Compat]; grind

-- Cycles with a and b full bases and c split bases have sizes
-- 2a+c, 2b+c. Padding the smaller by b-a full bases equalizes them.
theorem pad_equal (a b c : Nat) (h : a≤b) :
    2*a+c+2*(b-a) = 2*b+c ∧
    2*b+c = (a+b+c)+(b-a) := by omega

theorem pad_bound (a b c : Nat) (ha : 1≤a) (hb : 1≤b) (h : a≤b) :
    (a+b+c)+(b-a) ≤ 2*(a+b+c)-2 := by omega

#print axioms merge_iff
#print axioms loop_endpoint
#print axioms opposite_only
#print axioms source_star
#print axioms target_star
#print axioms center_loop
#print axioms classify_distinct
#print axioms third_leaf_conflict
#print axioms third_loop_conflict
#print axioms pad_equal
#print axioms pad_bound
end DiagonalSwitch1
