import Lean

namespace WheelRobust90

variable {V : Type}

-- All six edges of a four-clique, with pairwise distinct vertices.
def K4Free (E : V → V → Prop) : Prop :=
  ∀ a b c d, a ≠ b → a ≠ c → a ≠ d → b ≠ c → b ≠ d → c ≠ d →
  E a b → E a c → E a d → E b c → E b d → E c d → False

def Saturated (E : V → V → Prop) : Prop :=
  ∀ x y, x ≠ y → ¬ E x y → ∃ a b, x ≠ a ∧ x ≠ b ∧ y ≠ a ∧ y ≠ b ∧ a ≠ b ∧
    E x a ∧ E x b ∧ E y a ∧ E y b ∧ E a b

-- G is saturated on V, while F is a K4-free completion on V \ {v}.
-- Each edge added by completion is inside N_G(v), and has a retained triangle witness.
theorem completion_deleted_edge (G F : V → V → Prop) (v x y : V)
    (sym : ∀ a b, G a b → G b a)
    (incl : ∀ a b, a ≠ v → b ≠ v → G a b → F a b)
    (free : K4Free F) (sat : Saturated G)
    (hx : x ≠ v) (hy : y ≠ v) (hxy : x ≠ y)
    (added : F x y) (missing : ¬ G x y) :
    G x v ∧ G y v ∧ ∃ z, z ≠ v ∧ z ≠ x ∧ z ≠ y ∧ G z v ∧ G x z ∧ G y z := by
  obtain ⟨a,b,hxa,hxb,hya,hyb,hab,gxa,gxb,gya,gyb,gab⟩ := sat x y hxy missing
  by_cases ha : a = v
  · subst a
    exact ⟨gxa,gya,b,Ne.symm hab,Ne.symm hxb,Ne.symm hyb,sym v b gab,gxb,gyb⟩
  by_cases hb : b = v
  · subst b
    exact ⟨gxb,gyb,a,hab,Ne.symm hxa,Ne.symm hya,gab,gxa,gya⟩
  exact False.elim (free x y a b hxy hxa hxb hya hyb hab added
    (incl x a hx ha gxa) (incl x b hx hb gxb) (incl y a hy ha gya)
    (incl y b hy hb gyb) (incl a b ha hb gab))

-- Colors 0,...,4 on the rim, 5 at the hub.
def wheel (a b : Fin 6) : Bool :=
  a.val != b.val && (a.val == 5 || b.val == 5 || (a.val + 1) % 5 == b.val || (b.val + 1) % 5 == a.val)

-- The combinatorial fact guaranteeing a missing support class for every bad edge.
theorem bad_colors_common_edge : ∀ a b : Fin 6, wheel a b = false →
    ∃ c d : Fin 6, wheel c d = true ∧ wheel a c = true ∧ wheel b c = true ∧ wheel a d = true ∧ wheel b d = true := by decide

-- Every independent set of rim neighbor colors extends to a wheel color.
-- A bit mask is used so the universal statement is finite and checked by the kernel.
def has (m : Fin 32) (c : Fin 5) : Bool := m.val.testBit c.val

def rimAdjacent (a b : Fin 5) : Bool := (a.val + 1) % 5 == b.val || (b.val + 1) % 5 == a.val

theorem independent_rim_extensions : ∀ m : Fin 32,
  (∀ a b : Fin 5, has m a = true → has m b = true → rimAdjacent a b = false) →
  ∃ c : Fin 5, ∀ a : Fin 5, has m a = true → rimAdjacent a c = true := by decide

-- Scaled linear inequalities in an ordered rational lattice. With common positive
-- scaling: t=q/228, u=p^2 U, v=p^2 Q, e=bad edge mass, s=missing edge mass.
-- These are exactly the two tangent-line upper bounds in the paper.
theorem cut_dichotomy (t u v e s : Rat)
    (curvature : 46*u + 11*v ≤ 0) (saving : 57*e ≤ 11*s) :
    11*t + u + e ≤ 0 ∨ -46*t + v + e - s ≤ 0 := by grind

-- Fixed constants used when bounding U+(11/46)Q, with mΔ factored out.
theorem radius_constant : (837 : Nat)*20 ≤ 368*50 := by decide

-- Exact tangent identities, not merely numerical approximations.
theorem tangents (p : Rat) :
  p/4 - 23*p*p/100 = 425/6498 + (11/228)*(p-25/57) - (23/100)*(p-25/57)^2 ∧
  p/2 - 4*p*p/5 = 425/6498 - (46/228)*(p-25/57) - (4/5)*(p-25/57)^2 := by grind

-- The rational scalar core after factoring m*Delta.
theorem robust_curvature (u q z : Rat) (h : 0 ≤ z)
    (hu : u ≤ -(1/20)*50*z + (17/8)*z) (hq : q ≤ (5/8)*z) :
    46*u + 11*q ≤ 0 := by grind

-- Hub transfer, using the elementary bound x^2/4 <= x*L.
theorem transfer_cost (ax vl xx xl l : Rat)
    (hax : ax + vl ≤ l/2 - xl) (hxx : xx ≤ xl) (hl : l ≤ 1/8) :
    ax + vl + xx ≤ 1/16 := by grind

#print axioms completion_deleted_edge
#print axioms bad_colors_common_edge
#print axioms independent_rim_extensions
#print axioms cut_dichotomy
#print axioms radius_constant
#print axioms tangents
#print axioms robust_curvature
#print axioms transfer_cost
end WheelRobust90
