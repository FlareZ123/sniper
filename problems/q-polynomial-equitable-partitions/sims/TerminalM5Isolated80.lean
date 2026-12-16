import Std.Tactic

def PEq (f : Nat → Nat) (a b c d : Nat) : Prop :=
  (f a = f c ∧ f b = f d) ∨ (f a = f d ∧ f b = f c)

theorem tailNoncollapse (f : Nat → Nat)
    (adj : PEq f 4 5 5 6)
    (st1 : PEq f 1 2 3 4 ∨ PEq f 1 3 3 4)
    (st2 : PEq f 2 3 4 5 ∨ PEq f 2 4 4 5)
    (st3 : PEq f 3 4 5 6 ∨ PEq f 3 5 5 6)
    (nonconst : ¬ (f 1 = f 2 ∧ f 2 = f 3 ∧ f 3 = f 4 ∧ f 4 = f 5 ∧ f 5 = f 6)) :
    f 4 = f 6 ∧ f 4 ≠ f 5 := by
  unfold PEq at *
  constructor
  · rcases adj with h | h <;> omega
  · intro h
    rcases adj with a | a <;>
      rcases st1 with b | b <;> rcases b with b | b <;>
      rcases st2 with c | c <;> rcases c with c | c <;>
      rcases st3 with d | d <;> rcases d with d | d <;> omega

theorem commonCost (f : Nat → Nat) (m n : Nat)
    (hm : 2 <= m ∧ m <= 3) (hn : 2 <= n ∧ n <= 3)
    (ordered : f (m+2) = f (m+1) ∧ f (n+2) = f (n+1))
    (sep : f 4 ≠ f 5) : m = n := by
  have mm : m=2 ∨ m=3 := by omega
  have nn : n=2 ∨ n=3 := by omega
  rcases mm with rfl | rfl <;> rcases nn with rfl | rfl <;> simp_all

theorem highCostThree (f : Nat → Nat) (a b : Nat)
    (ha : a = 5 ∨ a = 6) (hb : b = 4 ∨ b = 5)
    (h46 : f 4 = f 6) (sep : f 4 ≠ f 5)
    (hp : PEq f 5 a 4 b) : a = 6 ∧ b = 5 := by
  unfold PEq at hp
  rcases ha with rfl | rfl <;> rcases hb with rfl | rfl <;> simp_all

theorem highCostTwo (f : Nat → Nat) (a b : Nat)
    (ha : a = 4 ∨ a = 5) (hb : b = 3 ∨ b = 4)
    (h35 : f 3 = f 5) (sep : f 3 ≠ f 4)
    (hp : PEq f 4 a 3 b) : a = 5 ∧ b = 4 := by
  unfold PEq at hp
  rcases ha with rfl | rfl <;> rcases hb with rfl | rfl <;> simp_all

-- A two-letter sum can reach a lower target after duplicating a maximal letter.
def Reach2 (a b t : Nat) : Prop := t <= max a b ∧ (a = b ∨ t = max a b)
theorem liftedResidual (u v t : Nat) (hv : v ≠ t) (h : Reach2 u v t) :
    v <= u ∧ t <= u := by
  unfold Reach2 at h
  omega

theorem adjacentPair (f : Nat → Nat) (i : Nat)
    (h : PEq f i (i+1) (i+1) (i+2)) : f i = f (i+2) := by
  unfold PEq at h
  rcases h with h | h <;> omega

#print axioms tailNoncollapse
#print axioms commonCost
#print axioms highCostThree
#print axioms highCostTwo
#print axioms liftedResidual
#print axioms adjacentPair
