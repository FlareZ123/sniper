import Std
import Lean

namespace AubrunMoment96

-- A weighted atom in the plane. The proof's real version is the identical
-- polynomial identity; this kernel-checks the algebra over the rationals.
structure Atom where
  w : Rat
  x : Rat
  y : Rat
  deriving Repr

def moments (s : List Atom) (f : Rat → Rat → Rat) : Rat :=
  (s.map (fun p => p.w * f p.x p.y)).sum

def quadratic (a b c d e f x y : Rat) : Rat :=
  a*x*x + b*x*y + c*y*y + d*x + e*y + f

theorem quadratic_moments (s : List Atom) (a b c d e f : Rat) :
    moments s (quadratic a b c d e f) =
      a * moments s (fun x _ => x*x) +
      b * moments s (fun x y => x*y) +
      c * moments s (fun _ y => y*y) +
      d * moments s (fun x _ => x) +
      e * moments s (fun _ y => y) +
      f * moments s (fun _ _ => 1) := by
  induction s with
  | nil => simp [moments]; grind
  | cons p ps ih =>
    simp only [moments, List.map_cons, List.sum_cons] at ih ⊢
    simp only [quadratic] at *
    grind

theorem equal_quadratic_moments (s t : List Atom) (a b c d e f : Rat)
    (hxx : moments s (fun x _ => x*x) = moments t (fun x _ => x*x))
    (hxy : moments s (fun x y => x*y) = moments t (fun x y => x*y))
    (hyy : moments s (fun _ y => y*y) = moments t (fun _ y => y*y))
    (hx : moments s (fun x _ => x) = moments t (fun x _ => x))
    (hy : moments s (fun _ y => y) = moments t (fun _ y => y))
    (h1 : moments s (fun _ _ => 1) = moments t (fun _ _ => 1)) :
    moments s (quadratic a b c d e f) = moments t (quadratic a b c d e f) := by
  rw [quadratic_moments, quadratic_moments, hxx, hxy, hyy, hx, hy, h1]

theorem quadratic_step (a b c d e f x y u v t : Rat) :
    quadratic a b c d e f (x+t*u) (y+t*v) - quadratic a b c d e f x y =
      t * ((2*a*x+b*y+d)*u + (b*x+2*c*y+e)*v) +
      t*t * (a*u*u+b*u*v+c*v*v) := by
  simp only [quadratic]
  grind

-- Six cyclically ordered rational circle points: a concrete exact replay
-- of the alternating moment dependence (not a proof of the general lemma).
def circle (r : Rat) : Rat × Rat :=
  ((1-r*r)/(1+r*r), 2*r/(1+r*r))

def a (w r : Rat) : Atom := ⟨w, (circle r).1, (circle r).2⟩

-- t = 0,1/3,1/2,1,2,3 (positive increasing); weights proportional to
-- (1+t²)² / prod_{s≠t}|t-s|. Odd and even triples have the same moments.
-- Exact rational weights generated independently by the Lagrange formula.
def oddAtoms : List Atom := [a (1/16) 0, a (5/8) (1/2), a (5/16) 2]
def evenAtoms : List Atom := [a (15/32) (1/3), a (3/8) 1, a (5/32) 3]

theorem exact_six_atom_replay :
    moments oddAtoms (fun _ _ => 1) = 1 ∧
    moments evenAtoms (fun _ _ => 1) = 1 ∧
    moments oddAtoms (fun x _ => x) = moments evenAtoms (fun x _ => x) ∧
    moments oddAtoms (fun _ y => y) = moments evenAtoms (fun _ y => y) ∧
    moments oddAtoms (fun x _ => x*x) = moments evenAtoms (fun x _ => x*x) ∧
    moments oddAtoms (fun x y => x*y) = moments evenAtoms (fun x y => x*y) ∧
    moments oddAtoms (fun _ y => y*y) = moments evenAtoms (fun _ y => y*y) := by
  simp [moments, oddAtoms, evenAtoms, a, circle] <;> grind

theorem six_atom_quadratic (a b c d e f : Rat) :
    moments oddAtoms (quadratic a b c d e f) =
      moments evenAtoms (quadratic a b c d e f) := by
  obtain ⟨h0,h1,hx,hy,hxx,hxy,hyy⟩ := exact_six_atom_replay
  exact equal_quadratic_moments _ _ _ _ _ _ _ _ hxx hxy hyy hx hy (h0.trans h1.symm)

-- Affine first-order evaluation of a quadratic at a unit circle point.
theorem unit_disk_affine_step (x y a b c p q t : Rat) (h : x*x+y*y=1) :
    let u := a*x+b*y+p
    let v := b*x+c*y+q
    (x+t*u)^2+(y+t*v)^2-1 =
      2*t*(a*x*x+2*b*x*y+c*y*y+p*x+q*y)+t*t*(u*u+v*v) := by
  dsimp
  grind

end AubrunMoment96

#print axioms AubrunMoment96.quadratic_moments
#print axioms AubrunMoment96.equal_quadratic_moments
#print axioms AubrunMoment96.quadratic_step

#print axioms AubrunMoment96.exact_six_atom_replay
#print axioms AubrunMoment96.six_atom_quadratic
#print axioms AubrunMoment96.unit_disk_affine_step
