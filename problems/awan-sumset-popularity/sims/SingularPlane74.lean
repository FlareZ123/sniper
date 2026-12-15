import Lean

namespace AwanSingularPlane74

-- Symmetric trilinear polarization: a rank-one contraction at v and
-- a singular w force the mixed contraction to vanish.
theorem rankOneCross {V : Type} (H : V → V → V → Rat)
    (swap12 : ∀ x y z, H x y z = H y x z)
    (swap23 : ∀ x y z, H x y z = H x z y)
    (v w : V) (singW : ∀ x, H w w x = 0)
    (c : Rat) (L : V → Rat)
    (rankOne : ∀ x y, H v x y = c * L x * L y) :
    ∀ x, H v w x = 0 := by
  intro x
  have h : H v w w = 0 := calc
    H v w w = H w v w := swap12 _ _ _
    _ = H w w v := swap23 _ _ _
    _ = 0 := singW _
  rw [rankOne] at h ⊢
  grind

theorem singularAdd {V : Type} (H : V → V → V → Rat)
    (add : V → V → V)
    (add1 : ∀ a b c d, H (add a b) c d = H a c d + H b c d)
    (add2 : ∀ a b c d, H a (add b c) d = H a b d + H a c d)
    (a b : V) (aa : ∀ x, H a a x = 0) (ab : ∀ x, H a b x = 0)
    (ba : ∀ x, H b a x = 0) (bb : ∀ x, H b b x = 0) :
    ∀ x, H (add a b) (add a b) x = 0 := by
  intro x
  rw [add1, add2, add2, aa, ab, ba, bb]
  grind

theorem singularSmul {V : Type} (H : V → V → V → Rat)
    (smul : Rat → V → V)
    (smul1 : ∀ c a b d, H (smul c a) b d = c * H a b d)
    (smul2 : ∀ c a b d, H a (smul c b) d = c * H a b d)
    (a : V) (ha : ∀ x, H a a x = 0) (c : Rat) :
    ∀ x, H (smul c a) (smul c a) x = 0 := by
  intro x
  rw [smul1, smul2, ha]
  grind

theorem cubicLine {V : Type} (H : V → V → V → Rat)
    (add : V → V → V) (smul : Rat → V → V)
    (add1 : ∀ a b c d, H (add a b) c d = H a c d + H b c d)
    (add2 : ∀ a b c d, H a (add b c) d = H a b d + H a c d)
    (add3 : ∀ a b c d, H a b (add c d) = H a b c + H a b d)
    (smul1 : ∀ c a b d, H (smul c a) b d = c * H a b d)
    (smul2 : ∀ c a b d, H a (smul c b) d = c * H a b d)
    (smul3 : ∀ c a b d, H a b (smul c d) = c * H a b d)
    (swap12 : ∀ x y z, H x y z = H y x z)
    (swap23 : ∀ x y z, H x y z = H x z y)
    (v t : V) (sing : ∀ x, H v v x = 0) (s : Rat) :
    H (add t (smul s v)) (add t (smul s v)) (add t (smul s v)) =
      H t t t + 3 * s * H v t t := by
  have h1 : H t v v = 0 := by rw [swap12 t v v, swap23 v t v, sing]
  have h2 : H v t v = 0 := by rw [swap23 v t v, sing]
  have h3 : H t v t = H v t t := swap12 _ _ _
  have h4 : H t t v = H v t t := calc
    H t t v = H t v t := swap23 _ _ _
    _ = H v t t := h3
  simp only [add1, add2, add3, smul1, smul2, smul3, sing, h1, h2, h3, h4]
  grind

theorem quadraticCompletion (a b c u v : Int) :
    4*a*(a*u*u+b*u*v+c*v*v) =
    (2*a*u+b*v)*(2*a*u+b*v)+(4*a*c-b*b)*v*v := by grind

theorem rankOneCompletion (a b c u v : Int) (h : 4*a*c=b*b) :
    4*a*(a*u*u+b*u*v+c*v*v) = (2*a*u+b*v)*(2*a*u+b*v) := by
  rw [quadraticCompletion, h]
  grind

theorem nullDirectionNonzero (a b : Int) (ha : a ≠ 0) :
    2*a ≠ 0 ∧ 2*a*(-b)+b*(2*a)=0 := by
  constructor
  · omega
  · grind

#print axioms rankOneCross
#print axioms singularAdd
#print axioms singularSmul
#print axioms cubicLine
#print axioms quadraticCompletion
#print axioms rankOneCompletion
#print axioms nullDirectionNonzero

end AwanSingularPlane74
