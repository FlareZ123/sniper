import Std

namespace SimplePairPorts10

abbrev C := Fin 3

def repeated (a b c : C) : Prop := a = b ∨ a = c ∨ b = c
instance (a b c : C) : Decidable (repeated a b c) := by unfold repeated; infer_instance

-- A three-child path: two internal pair variables y,w; the end
-- ports each have two terminal values. The middle port compares y,w.
-- Whatever the fixed terminal labels, one child can be made good.
theorem three_port_path : ∀ (a b c d h : C) (i j : Bool),
    ∃ y w : C,
      y ≠ (if i then a else b) ∧
      w ≠ (if j then c else d) ∧ y ≠ w ∧
      (repeated a b y ∨ repeated y w h ∨ repeated c d w) := by decide

-- Two-child ear after prescribing one branching occurrence to match
-- its fixed parent pair variable. The internal pair still has a label.
theorem ear_repeated : ∀ (a c d : C) (i j : Bool),
    ∃ y : C,
      y ≠ (if i then a else a) ∧
      y ≠ (if j then c else d) ∧ repeated a a y := by decide

-- If the A inequality at an endpoint does not select the internal
-- variable, select it to match a terminal while avoiding the other
-- endpoint's possible single forbidden colour.
theorem ear_unused : ∀ a b f : C, a ≠ b →
    ∃ y : C, (y = a ∨ y = b) ∧ y ≠ f := by decide

-- With a fixed parent branching occurrence h, a parent tuple that
-- is not constant gives a pair label different from h. Two fixed
-- labels of a triple balance iff distinct (the third is forced).
theorem nonconstant_parent : ∀ a b h : C,
    ¬ (a = b ∧ b = h) → a ≠ h ∨ b ≠ h := by decide

theorem pair_avoidance : ∀ a b : C, ∃ y : C, y ≠ a ∧ y ≠ b := by decide
theorem two_step_path : ∀ a b : C, ∃ y : C, a ≠ y ∧ y ≠ b := by decide

-- In F_2^2 (represented by xor), two freely chosen nonzero labels
-- can fill any target; three nonzero labels can fill any target too.
theorem two_free : ∀ t : Fin 4, ∃ x y : Fin 4,
    x.val ≠ 0 ∧ y.val ≠ 0 ∧ x.val ^^^ y.val = t.val := by decide

theorem three_free : ∀ t : Fin 4, ∃ x y z : Fin 4,
    x.val ≠ 0 ∧ y.val ≠ 0 ∧ z.val ≠ 0 ∧ (x.val ^^^ y.val) ^^^ z.val = t.val := by decide

end SimplePairPorts10

#print axioms SimplePairPorts10.three_port_path
#print axioms SimplePairPorts10.ear_repeated
#print axioms SimplePairPorts10.ear_unused
#print axioms SimplePairPorts10.nonconstant_parent
#print axioms SimplePairPorts10.pair_avoidance
#print axioms SimplePairPorts10.two_step_path
#print axioms SimplePairPorts10.two_free
#print axioms SimplePairPorts10.three_free
