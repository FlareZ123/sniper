import Std

def memberS (n : Nat) : Bool :=
  (List.range (n / 39 + 1)).any fun a =>
    (List.range (n / 40 + 1)).any fun b =>
      (List.range (n / 47 + 1)).any fun c =>
        39 * a + 40 * b + 47 * c == n

def allowed79 : List Nat := [0,7,39,40,46,47,54,78,79]

theorem support79 : (List.range 80).filter (fun j => !(memberS (389-j))) = allowed79 := by decide

theorem supports :
  (([0,39,40].flatMap fun i => [0,7,39].map fun j => i+j).all
    fun k => allowed79.contains k) = true := by decide

set_option maxHeartbeats 1000000 in
theorem cubic_value (D a e : Int) :
  (D-a)*(D+e)*(D+e) =
    D*D*D + (2*e-a)*D*D + (e*e-2*a*e)*D - a*e*e := by
  grind

theorem missing54 :
  (([0,39,40].flatMap fun i => [0,7,39].map fun j => i+j).contains 54) = false := by decide

theorem support_shifts :
  ((List.range 80).all fun j =>
    if memberS (389-j) then
      ([0,39,40,78,79,80].all fun k =>
        if k <= j then memberS (389-(j-k)) else true)
    else true) = true := by decide


-- Minimal commutative distributive algebra needed for the factor-lifting step.
-- Work in the quotient K[X]/(G): a,b are the corrected residual classes,
-- and h*a=q*b is their compatibility. Bezout explicitly constructs gamma.
class CommDistributiveCore (R : Type) extends Add R, Mul R, One R where
  mul_assoc : forall a b c : R, (a * b) * c = a * (b * c)
  mul_comm : forall a b : R, a * b = b * a
  left_distrib : forall a b c : R, a * (b + c) = a * b + a * c
  mul_one : forall a : R, a * 1 = a

namespace CommDistributiveCore

variable {R : Type} [CommDistributiveCore R]

theorem bezout_compatibility_lift (q h u v a b : R)
    (bezout : u * q + v * h = 1) (compat : h * a = q * b) :
    (u * a + v * b) * q = a /\\ (u * a + v * b) * h = b := by
  have compat' : b * q = a * h := by
    calc
      b * q = q * b := mul_comm _ _
      _ = h * a := compat.symm
      _ = a * h := mul_comm _ _
  have expandQ : (u * a + v * b) * q = a * (u * q) + b * (v * q) := by
    calc
      (u * a + v * b) * q = q * (u * a + v * b) := mul_comm _ _
      _ = q * (u * a) + q * (v * b) := left_distrib _ _ _
      _ = (q * u) * a + (q * v) * b := by rw [mul_assoc, mul_assoc]
      _ = a * (u * q) + b * (v * q) := by
        rw [mul_comm q u, mul_comm q v, mul_comm (u * q) a, mul_comm (v * q) b]
  have expandH : (u * a + v * b) * h = a * (u * h) + b * (v * h) := by
    calc
      (u * a + v * b) * h = h * (u * a + v * b) := mul_comm _ _
      _ = h * (u * a) + h * (v * b) := left_distrib _ _ _
      _ = (h * u) * a + (h * v) * b := by rw [mul_assoc, mul_assoc]
      _ = a * (u * h) + b * (v * h) := by
        rw [mul_comm h u, mul_comm h v, mul_comm (u * h) a, mul_comm (v * h) b]
  constructor
  · calc
      (u * a + v * b) * q = a * (u * q) + b * (v * q) := expandQ
      _ = a * (u * q) + a * (v * h) := by
        congr 1
        calc
          b * (v * q) = (b * v) * q := (mul_assoc _ _ _).symm
          _ = (v * b) * q := by rw [mul_comm b v]
          _ = v * (b * q) := mul_assoc _ _ _
          _ = v * (a * h) := by rw [compat']
          _ = (v * a) * h := (mul_assoc _ _ _).symm
          _ = (a * v) * h := by rw [mul_comm v a]
          _ = a * (v * h) := mul_assoc _ _ _
      _ = a * (u * q + v * h) := (left_distrib _ _ _).symm
      _ = a := by rw [bezout, mul_one]
  · calc
      (u * a + v * b) * h = a * (u * h) + b * (v * h) := expandH
      _ = b * (u * q) + b * (v * h) := by
        congr 1
        calc
          a * (u * h) = (a * u) * h := (mul_assoc _ _ _).symm
          _ = (u * a) * h := by rw [mul_comm a u]
          _ = u * (a * h) := mul_assoc _ _ _
          _ = u * (b * q) := by rw [compat']
          _ = (u * b) * q := (mul_assoc _ _ _).symm
          _ = (b * u) * q := by rw [mul_comm u b]
          _ = b * (u * q) := mul_assoc _ _ _
      _ = b * (u * q + v * h) := (left_distrib _ _ _).symm
      _ = b := by rw [bezout, mul_one]

end CommDistributiveCore
