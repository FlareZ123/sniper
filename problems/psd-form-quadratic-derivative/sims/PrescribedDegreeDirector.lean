import Std

-- Exact sixth-order axis and Laplacian certificates for the binary octic.
-- Coefficients in decreasing powers of x (dense coefficient vector).
def derivX (v : List Int) : List Int :=
  (v.zipIdx).map (fun (c,i) => c * Int.ofNat (v.length - 1 - i)) |>.dropLast

def derivY (v : List Int) : List Int :=
  (v.zipIdx).map (fun (c,i) => c * Int.ofNat i) |>.drop 1

def add (a b : List Int) : List Int := List.zipWith (· + ·) a b

def scale (a : Int) (v : List Int) := v.map (a * ·)
def dx2 (v : List Int) := derivX (derivX v)
def dy2 (v : List Int) := derivY (derivY v)
def lap (v : List Int) := add (dx2 v) (dy2 v)
def P : List Int := [2,0,-58,0,1682,0,-58,0,2]

theorem binary_axis : add (dx2 (dx2 (dx2 P))) (dy2 (dy2 (dy2 P))) = [-1440,0,-1440] := by decide

theorem binary_lap : lap (lap (lap P)) = [1326528,0,1326528] := by decide

-- Uniform elementary inequality behind the binary quartic extension.
theorem moment_ratio (d : Nat) (h : 4 ≤ d) :
    3 * d * (d-1) ≥ (d+1)*(d+2) := by
  have h1 : d+2 ≤ 2*(d-1) := by omega
  have h2 : 2*(d+1) ≤ 3*d := by omega
  calc
    (d+1)*(d+2) ≤ (d+1)*(2*(d-1)) := Nat.mul_le_mul_left _ h1
    _ = (2*(d+1))*(d-1) := by ac_rfl
    _ ≤ (3*d)*(d-1) := Nat.mul_le_mul_right _ h2

-- In the sextic representation the axes retain strictly positive mass.
theorem sextic_axis_mass (a b : Int) (ha : 0 < a) (hb : b ≤ 6*a) : 0 < 14*a-b := by omega

#print axioms binary_axis
#print axioms binary_lap
#print axioms moment_ratio
#print axioms sextic_axis_mass
