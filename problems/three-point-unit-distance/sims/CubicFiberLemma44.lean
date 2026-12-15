import Lean.Elab.Tactic.Ring
import Lean.Elab.Tactic.Omega
import Lean

structure Vec3 where
  x : Int
  y : Int
  z : Int
  deriving DecidableEq

def vadd (a b : Vec3) : Vec3 :=
  ⟨a.x + b.x, a.y + b.y, a.z + b.z⟩

def vscale (r : Int) (a : Vec3) : Vec3 :=
  ⟨r * a.x, r * a.y, r * a.z⟩

def dot3 (a b : Vec3) : Int :=
  a.x * b.x + a.y * b.y + a.z * b.z

def normSq3 (a : Vec3) : Int := dot3 a a

theorem normSq_line_difference (x w : Vec3) (r s : Int) :
    normSq3 (vadd x (vscale r w)) - normSq3 (vadd x (vscale s w)) =
      (r - s) * ((r + s) * normSq3 w + 2 * dot3 x w) := by
  cases x with
  | mk x1 x2 x3 =>
    cases w with
    | mk w1 w2 w3 =>
      simp [normSq3, dot3, vadd, vscale]
      ring

theorem three_collinear_equal_norm_impossible
    (x w : Vec3) (hw : 0 < normSq3 w)
    (r s t R : Int)
    (hrs : r ≠ s) (hst : s ≠ t) (hrt : r ≠ t)
    (hr : normSq3 (vadd x (vscale r w)) = R)
    (hs : normSq3 (vadd x (vscale s w)) = R)
    (ht : normSq3 (vadd x (vscale t w)) = R) : False := by
  have h1 : (r - s) * ((r + s) * normSq3 w + 2 * dot3 x w) = 0 := by
    rw [← normSq_line_difference]
    omega
  have h2 : (s - t) * ((s + t) * normSq3 w + 2 * dot3 x w) = 0 := by
    rw [← normSq_line_difference]
    omega
  have hrs0 : r - s ≠ 0 := by omega
  have hst0 : s - t ≠ 0 := by omega
  have hA : (r + s) * normSq3 w + 2 * dot3 x w = 0 :=
    (mul_eq_zero.mp h1).resolve_left hrs0
  have hB : (s + t) * normSq3 w + 2 * dot3 x w = 0 :=
    (mul_eq_zero.mp h2).resolve_left hst0
  have hprod : (r - t) * normSq3 w = 0 := by
    calc
      (r - t) * normSq3 w =
          ((r + s) * normSq3 w + 2 * dot3 x w) -
          ((s + t) * normSq3 w + 2 * dot3 x w) := by ring
      _ = 0 := by omega
  have hrt0 : r - t ≠ 0 := by omega
  have hn : normSq3 w = 0 := (mul_eq_zero.mp hprod).resolve_left hrt0
  omega

theorem segre_minor_identity
    (a b c d x y z w : Int) :
    (a * x - c * y) * (b * w - d * z) -
      (a * z - c * w) * (b * y - d * x) =
    (a * d - b * c) * (x * w - y * z) := by
  ring

theorem nonzero_factor_forces_minor_zero
    (a b : Int) (ha : a ≠ 0) (h : a * b = 0) : b = 0 := by
  exact (mul_eq_zero.mp h).resolve_left ha

#check normSq_line_difference
#check three_collinear_equal_norm_impossible
#check segre_minor_identity
#check nonzero_factor_forces_minor_zero
