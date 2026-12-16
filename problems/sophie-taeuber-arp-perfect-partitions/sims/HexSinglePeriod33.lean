import Std
import Std.Tactic

namespace HexSinglePeriod33

def area (x y c e : Int) : Int := 2*x*y-c*c-e*e

def sumN (f : Nat → Int) : Nat → Int
  | 0 => 0
  | n+1 => sumN f n + f n

theorem sumN_add (f g : Nat → Int) (n : Nat) :
    sumN (fun i => f i + g i) n = sumN f n + sumN g n := by
  induction n with
  | zero => rfl
  | succ n ih => simp only [sumN, ih]; omega

theorem sumN_sub (f g : Nat → Int) (n : Nat) :
    sumN (fun i => f i - g i) n = sumN f n - sumN g n := by
  induction n with
  | zero => rfl
  | succ n ih => simp only [sumN, ih]; omega

theorem sumN_mul (a : Int) (f : Nat → Int) (n : Nat) :
    sumN (fun i => a * f i) n = a * sumN f n := by
  induction n with
  | zero => simp [sumN]
  | succ n ih => simp only [sumN, ih, Int.mul_add]

theorem sumN_const (a : Int) (n : Nat) :
    sumN (fun _ => a) n = (Int.ofNat n)*a := by
  induction n with
  | zero => simp [sumN]
  | succ n ih =>
    simp only [sumN, ih]
    change Int.ofNat n * a + a = (Int.ofNat n + 1) * a
    rw [Int.add_mul, Int.one_mul]

theorem telescope (f : Nat → Int) (n : Nat) :
    sumN (fun i => f (i+1) - f i) n = f n - f 0 := by
  induction n with
  | zero => simp [sumN]
  | succ n ih => simp only [sumN, ih]; omega

-- Three adjacent rows, indexed by column i,i+1,i+2. The stencil is centered at i+1.
def dx (f : Nat → Int) (i : Nat) : Int := f (i+1)-f i

def yy (p q r : Nat → Int) (i : Nat) : Int := p i+r i-2*q i

def xStencil (q : Nat → Int) (i : Nat) : Int := dx q (i+1)-dx q i

def cStencil (q r : Nat → Int) (i : Nat) : Int := dx q (i+1)-dx r (i+1)

def eStencil (p q : Nat → Int) (i : Nat) : Int := dx p i-dx q i

def rowArea (p q r : Nat → Int) (i : Nat) : Int :=
  area (xStencil q i) (yy p q r (i+1)) (cStencil q r i) (eStencil p q i)

def rowEnergy (f : Nat → Int) (i : Nat) : Int := dx f (i+1)*dx f (i+1)

def flux (p q r : Nat → Int) (i : Nat) : Int :=
  2*dx q i*yy p q r (i+1)+(dx p i-dx q i)*(dx p i-dx q i)

-- Local conservation law, before any use of periodicity or integration by parts.
theorem local_conservation (p q r : Nat → Int) (i : Nat) :
    rowArea p q r i =
      2*rowEnergy q i-rowEnergy p i-rowEnergy r i+
      (flux p q r (i+1)-flux p q r i) := by
  simp only [rowArea, area, xStencil, yy, cStencil, eStencil, rowEnergy, flux, dx]
  grind

-- The cyclic horizontal sum of area equals the negative vertical second
-- difference of horizontal Dirichlet energies, exactly (no asymptotic error).
theorem row_conservation (p q r : Nat → Int) (n : Nat)
    (hp0 : p n = p 0) (hp1 : p (n+1) = p 1)
    (hq0 : q n = q 0) (hq1 : q (n+1) = q 1)
    (hr1 : r (n+1) = r 1) :
    sumN (rowArea p q r) n =
      2*sumN (rowEnergy q) n - sumN (rowEnergy p) n - sumN (rowEnergy r) n := by
  have hflux : flux p q r n = flux p q r 0 := by
    simp only [flux, dx, yy, hp0, hp1, hq0, hq1, hr1, Nat.zero_add]
  have heq : rowArea p q r = fun i =>
      2*rowEnergy q i-rowEnergy p i-rowEnergy r i+
      (flux p q r (i+1)-flux p q r i) := by
    funext i; exact local_conservation p q r i
  rw [heq, sumN_add, sumN_sub, sumN_sub, sumN_mul, telescope, hflux]
  omega

-- Adding the quadratic/row-mean drift. The cross terms disappear on a cyclic
-- row whose residual stencil sums are zero.
theorem drift_area (a b d x y c e : Int) :
    area (a+x) (d+y) (c-b) (e-b) =
      (2*a*d-2*b*b)+area x y c e+2*a*y+2*d*x+2*b*c+2*b*e := by
  unfold area; grind

theorem row_drift (a b d : Int) (x y c e : Nat → Int) (n : Nat)
    (hx : sumN x n = 0) (hy : sumN y n = 0)
    (hc : sumN c n = 0) (he : sumN e n = 0) :
    sumN (fun i => area (a+x i) (d+y i) (c i-b) (e i-b)) n =
      (Int.ofNat n)*(2*a*d-2*b*b) + sumN (fun i => area (x i) (y i) (c i) (e i)) n := by
  have h : (fun i => area (a+x i) (d+y i) (c i-b) (e i-b)) =
      fun i => (2*a*d-2*b*b)+area (x i) (y i) (c i) (e i)+2*a*y i+2*d*x i+2*b*c i+2*b*e i := by
    funext i; exact drift_area a b d (x i) (y i) (c i) (e i)
  rw [h, sumN_add, sumN_add, sumN_add, sumN_add, sumN_add,
    sumN_const, sumN_mul, sumN_mul, sumN_mul, sumN_mul, hx,hy,hc,he]
  simp

end HexSinglePeriod33
#print axioms HexSinglePeriod33.local_conservation
#print axioms HexSinglePeriod33.row_conservation
#print axioms HexSinglePeriod33.drift_area
#print axioms HexSinglePeriod33.row_drift
