import Lean

namespace TwoSphereReduction

/-- A minimal three-coordinate vector used to check the algebraic reduction. -/
structure V3 (K : Type) where
  x : K
  y : K
  z : K

variable {K : Type} [Field K]

def sub (a b : V3 K) : V3 K :=
  ⟨a.x - b.x, a.y - b.y, a.z - b.z⟩

def dot (a b : V3 K) : K :=
  a.x * b.x + a.y * b.y + a.z * b.z

def normSq (a : V3 K) : K := dot a a

/-- The squared-distance identity behind the two-sphere reduction. -/
theorem distance_bilinear_identity (a b c1 c2 : V3 K) :
    normSq (sub a b) + 2 * dot (sub a c2) (sub b c1) =
      normSq (sub a c1) + normSq (sub b c2) - normSq (sub c1 c2) := by
  simp [normSq, dot, sub]
  ring

/-- On two fixed spheres, unit distance is one bilinear level-set condition. -/
theorem unit_distance_iff_bilinear
    (a b c1 c2 : V3 K) (r2 s2 d2 : K)
    (ha : normSq (sub a c1) = r2)
    (hb : normSq (sub b c2) = s2)
    (hd : normSq (sub c1 c2) = d2) :
    normSq (sub a b) = 1 ↔
      2 * dot (sub a c2) (sub b c1) = r2 + s2 - d2 - 1 := by
  constructor
  · intro h
    have hi := distance_bilinear_identity a b c1 c2
    rw [h, ha, hb, hd] at hi
    calc
      2 * dot (sub a c2) (sub b c1) = r2 + s2 - d2 - 1 := by
        linear_combination hi
  · intro h
    have hi := distance_bilinear_identity a b c1 c2
    rw [ha, hb, hd] at hi
    calc
      normSq (sub a b) = r2 + s2 - d2 - 2 * dot (sub a c2) (sub b c1) := by
        linear_combination hi
      _ = 1 := by linear_combination h

/-- The exceptional radius/center relation turns the bilinear condition into orthogonality. -/
theorem exceptional_case_is_orthogonality
    (a b c1 c2 : V3 K) (r2 s2 d2 : K)
    (ha : normSq (sub a c1) = r2)
    (hb : normSq (sub b c2) = s2)
    (hd : normSq (sub c1 c2) = d2)
    (hExceptional : r2 + s2 - d2 = 1) :
    normSq (sub a b) = 1 ↔ dot (sub a c2) (sub b c1) = 0 := by
  rw [unit_distance_iff_bilinear a b c1 c2 r2 s2 d2 ha hb hd]
  constructor
  · intro h
    have h' : 2 * dot (sub a c2) (sub b c1) = 0 := by
      calc
        2 * dot (sub a c2) (sub b c1) = r2 + s2 - d2 - 1 := h
        _ = 0 := by rw [hExceptional]; ring
    exact (mul_eq_zero.mp h').resolve_left (by norm_num)
  · intro h
    rw [h, hExceptional]
    ring

end TwoSphereReduction
