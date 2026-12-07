import Std

namespace CubicBoundary102

abbrev Poly := List Int

def coeff (f : Poly) (i : Nat) : Int := f[i]?.getD 0

def add (f g : Poly) : Poly :=
  (List.range (max f.length g.length)).map (fun i => coeff f i + coeff g i)

def scale (c : Int) (f : Poly) : Poly := f.map (c * ·)

def mul (f g : Poly) : Poly :=
  (List.range (f.length + g.length - 1)).map fun i =>
    ((List.range (i + 1)).map (fun j => coeff f j * coeff g (i-j))).foldl (· + ·) 0

def shift (i : Nat) (f : Poly) : Poly := List.replicate i 0 ++ f

/-- Eliminate degree `j` using a monic divisor of degree `m`. -/
def eliminate (f divisor : Poly) (m j : Nat) : Poly :=
  if j < m then f
  else add f (scale (-(coeff f j)) (shift (j-m) divisor))

/-- Descending long division; only coefficients of degree below divisor retained. -/
def remMonic (f divisor : Poly) : Poly :=
  let m := divisor.length - 1
  let r := ((List.range f.length).reverse).foldl
    (fun g j => eliminate g divisor m j) f
  (List.range m).map (coeff r)

def qrem (n : Int) (f divisor : Poly) : Poly :=
  (remMonic f divisor).map (· % n)

def zeroMod (n : Int) (f divisor : Poly) : Bool :=
  (qrem n f divisor).all (· == 0)

def sepMod (n : Int) (f g divisor : Poly) : Bool :=
  qrem n f divisor != qrem n g divisor

def cube (f : Poly) : Poly := mul (mul f f) f

def quadCert (n : Int) (f g h v divisor : Poly) (i : Nat) (w : Int) : Prop :=
  divisor.getLast? = some 1 ∧
  zeroMod n (cube f) divisor = true ∧
  zeroMod n (cube g) divisor = true ∧
  zeroMod n (cube h) divisor = true ∧
  zeroMod n (cube v) divisor = true ∧
  sepMod n f g divisor = true ∧ sepMod n f h divisor = true ∧
  sepMod n f v divisor = true ∧ sepMod n g h divisor = true ∧
  sepMod n g v divisor = true ∧ sepMod n h v divisor = true ∧
  coeff (qrem n (mul (mul (mul f g) h) v) divisor) i = w ∧ w ≠ 0

def m21 : Poly := shift 21 [1]
def mon7 : Poly := shift 7 [1]
def y2 : Poly := add (add (shift 9 [1]) (shift 6 [2])) [8]
def y5 : Poly := add (add (shift 9 [1]) (shift 6 [5])) [375]
def x3 : Poly := [3,0,0,3,0,0,1]
def y3 : Poly := add (shift 1 x3) (shift 4 [3])

theorem binary_cubic : quadCert 16 [4] mon7 (scale 3 mon7) y2 m21 20 8 := by
  unfold quadCert; decide

theorem ternary_cubic : quadCert 81 [9] x3 (scale 2 x3) y3 (cube x3) 16 54 := by
  unfold quadCert; decide

theorem quinary_cubic : quadCert 625 [25] mon7 (scale 2 mon7) y5 m21 20 250 := by
  unfold quadCert; decide

-- A3 boundary valuations: the upper exponent is 4, and the shifted factor
-- has coefficient p^3 after multiplication by the p^2 constant.
theorem cubic_boundary_margin : (4+3-1)/3+1 < (4:Nat) := by decide

-- Offsetting the pure exponent by one while the reciprocal shift is d
-- puts the first shifted product term strictly below the truncation.
theorem shifted_coefficient_position (d a : Nat) (hd : 2 ≤ d) (ha : d ≤ a+1) :
    (d-1)*a+(a+1-d) < d*a := by
  have h : (d-1)+1=d := by omega
  have e : (d-1)*a+a=d*a := by
    calc
      (d-1)*a+a = (d-1)*a+1*a := by simp
      _ = ((d-1)+1)*a := by rw [Nat.add_mul]
      _ = d*a := by rw [h]
  omega

theorem cubic_margin_except (E : Nat) (h : 8 ≤ E) :
    2*((E+2)/3)+1 < E := by omega

#print axioms binary_cubic
#print axioms ternary_cubic
#print axioms quinary_cubic
#print axioms cubic_boundary_margin
#print axioms shifted_coefficient_position
#print axioms cubic_margin_except

end CubicBoundary102
