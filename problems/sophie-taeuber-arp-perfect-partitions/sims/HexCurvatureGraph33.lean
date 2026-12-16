import Std
import Std.Tactic

namespace HexCurvatureGraph33

-- The six cyclic directions in axial coordinates (e1,e1+e2,e2,...).
def dirs : List (Int × Int) := [(1,0),(1,1),(0,1),(-1,0),(-1,-1),(0,-1)]
def alphabet : List Int := [-1,0,1]
def patterns (n : Nat) : List (List Int) :=
  match n with
  | 0 => [[]]
  | n+1 => (patterns n).flatMap (fun p => alphabet.map (fun x => x::p))

def changes (p : List Int) : Nat :=
  let nz := p.filter (fun x => x != 0)
  ((nz.zip (nz.drop 1 ++ nz.take 1)).filter (fun (x,y) => x != y)).length

def countSign (p : List Int) (s : Int) : Nat := (p.filter (· == s)).length
def dot (a b : Int × Int) : Int := a.1*b.1+a.2*b.2
def tests : List (Int × Int) := [-2,-1,0,1,2].flatMap (fun x => [-2,-1,0,1,2].map (fun y => (x,y)))
def separates (p : List Int) (v : Int × Int) : Bool :=
  let q := (p.zip dirs).map (fun (s,d) => s*dot v d)
  q.all (· >= 0) && q.any (· > 0)

-- If both signs have at least two occurrences and there are at most two
-- cyclic sign changes, closure of the signed edge vectors is impossible:
-- a separating linear functional has nonnegative signed direction values,
-- at least one strictly positive. Singleton sign blocks are handled by
-- the strict support slack at a positive-length side in the prose proof.
def patternOk (p : List Int) : Bool :=
  if countSign p 1 >= 2 && countSign p (-1) >= 2 && changes p <= 2 then
    tests.any (separates p)
  else true

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem two_block_separator : (patterns 6).all patternOk = true := by decide

theorem face_deficit (d t : Nat) (hd : 3 <= d) (ht : t <= d) (he : t % 2 = 0) :
    t <= 2*d-4 ∧ (5 <= d → d-4 <= 2*d-4-t) := by omega

theorem large_face_perimeter (d : Nat) (hd : 5 <= d) : d <= 5*(d-4) := by omega

-- Euler and corner counting: the total face deficit plus the surplus
-- interior sign changes are paid by boundary vertices only.
theorem boundary_budget (V E F B T : Int)
    (hEuler : V-E+F=2) (hTurns : 4*(V-B)<=T) :
    4*E-4*F-T<=4*B-8 := by omega

-- Discrete square-lattice divergence of the signed stencil area.
def z (w : Int → Int → Int) (i j : Int) := w (i+1) j - w i j
def yy (w : Int → Int → Int) (i j : Int) := w i (j+1)+w i (j-1)-2*w i j
def area (w : Int → Int → Int) (i j : Int) :=
  2*(z w i j-z w (i-1) j)*yy w i j-
    (z w i j-z w i (j+1))*(z w i j-z w i (j+1))-
    (z w (i-1) (j-1)-z w (i-1) j)*(z w (i-1) (j-1)-z w (i-1) j)
def fluxX (w : Int → Int → Int) (i j : Int) :=
  2*z w (i-1) j*yy w i j+
    (z w (i-1) (j-1)-z w (i-1) j)*(z w (i-1) (j-1)-z w (i-1) j)
def fluxY (w : Int → Int → Int) (i j : Int) :=
  z w i j*z w i j-z w i (j-1)*z w i (j-1)

theorem area_divergence (w : Int → Int → Int) (i j : Int) :
    area w i j = fluxX w (i+1) j-fluxX w i j-fluxY w i (j+1)+fluxY w i j := by
  simp only [area, fluxX, fluxY, z, yy]
  have h1 : i+1-1=i := by omega
  have h2 : i-1+1=i := by omega
  have h3 : j+1-1=j := by omega
  rw [h1,h2,h3]
  grind

end HexCurvatureGraph33
#print axioms HexCurvatureGraph33.two_block_separator
#print axioms HexCurvatureGraph33.face_deficit
#print axioms HexCurvatureGraph33.large_face_perimeter
#print axioms HexCurvatureGraph33.boundary_budget
#print axioms HexCurvatureGraph33.area_divergence
