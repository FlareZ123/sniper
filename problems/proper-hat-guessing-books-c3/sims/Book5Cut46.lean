import Std
namespace Book5Cut46

-- The arithmetic obstruction after the exact projection-profile reductions.
-- A bad cell has at least 20 entries and costs at least three extra slots.
theorem five_cell_obstruction
    (a b c d e z sa sb sc sd se : Nat)
    (ha : a ≤ 71) (hb : b ≤ 71) (hc : c ≤ 71) (hd : d ≤ 71)
    (he : e ≤ 71) (hz : z ≤ 71)
    (hsa : 20 ≤ a → 3 ≤ sa) (hsb : 20 ≤ b → 3 ≤ sb)
    (hsc : 20 ≤ c → 3 ≤ sc) (hsd : 20 ≤ d → 3 ≤ sd)
    (hse : 20 ≤ e → 3 ≤ se)
    (hslack : sa + sb + sc + sd + se ≤ 7) : a+b+c+d+e+z < 289 := by
  by_cases a0 : 20 ≤ a <;> by_cases b0 : 20 ≤ b <;>
  by_cases c0 : 20 ≤ c <;> by_cases d0 : 20 ≤ d <;>
  by_cases e0 : 20 ≤ e <;> omega

-- The total hole deficit in the five large slices bounds every cell,
-- including the cell in the small slice, in the chosen section.
theorem max_cell_bound (m h1 h2 h3 h4 h5 t1 t2 t3 t4 t5 t6 : Nat)
    (h₁ : m ≤ h1+t1) (h₂ : m ≤ h2+t2) (h₃ : m ≤ h3+t3)
    (h₄ : m ≤ h4+t4) (h₅ : m ≤ h5+t5)
    (hh : h1+h2+h3+h4+h5 ≤ 35)
    (ht : t1+t2+t3+t4+t5+t6 ≤ 321) : m ≤ 71 := by omega

theorem support_cost (n s : Nat) (hn : 3414 ≤ n) (hs : 25 ≤ s) : 3439 ≤ n+s := by omega

theorem equality_cost (n s : Nat) (hn : 3414 ≤ n) (hs : 25 ≤ s)
    (hcost : n+s ≤ 3439) : n=3414 ∧ s=25 := by omega

-- Upper witness via disjoint core and one additional proper face.
-- We check the dimensions/counts symbolically; a separate exact C++
-- literal checker verifies distinctness and the projection cardinalities.
theorem cube_face_cost : 5^5+289+25 = (3439 : Nat) := by decide

theorem cube_face_violation : 5^5+288 < (5^5+289 : Nat) := by decide

theorem overlap_capacity : 5^4-5^2 = (600 : Nat) := by decide

theorem forbidden_label_capacity : 4*5^3 = (500 : Nat) := by decide

theorem five_slices_overlap (a b c d e : Nat)
    (ha : a ≤ 600) (hb : b ≤ 600) (hc : c ≤ 600) (hd : d ≤ 600) (he : e ≤ 600) : a+b+c+d+e < 3100 := by omega

#print axioms five_cell_obstruction
#print axioms max_cell_bound
#print axioms support_cost
#print axioms equality_cost
#print axioms cube_face_cost
#print axioms cube_face_violation
#print axioms overlap_capacity
#print axioms forbidden_label_capacity
#print axioms five_slices_overlap
end Book5Cut46
