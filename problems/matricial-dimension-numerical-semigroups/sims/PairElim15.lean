import Std

set_option maxRecDepth 100000
set_option exponentiation.threshold 3000
set_option maxHeartbeats 0

namespace PairElim15

-- A_n(r) has coefficient 1 at each exponent 0,...,n-1.
def ac (n j : Nat) : Int := if j < n then 1 else 0

def fc (i j : Nat) : Int := if i < 7 ∧ 6-i ≤ j then ac (33+i) (j-(6-i)) else 0

def gc (i j : Nat) : Int := if i < 32 ∧ 31-i ≤ j then ac (1+i) (j-(31-i)) else 0

def timesPair (f : Nat → Nat → Int) (i j : Nat) : Int :=
  (if i ≥ 2 then f (i-2) j else 0) -
  (if i ≥ 1 then f (i-1) j else 0) -
  (if i ≥ 1 ∧ j ≥ 1 then f (i-1) (j-1) else 0) +
  (if j ≥ 1 then f i (j-1) else 0)

def shifted (n k j : Nat) : Int := if k ≤ j then ac n (j-k) else 0

def tcoeff (i j : Nat) : Int :=
  (if i=8 then -ac 39 j else 0) + (if i=7 then ac 40 j else 0) +
  (if i=1 then shifted 32 7 j else 0) - (if i=0 then shifted 33 7 j else 0)

def hcoeff (i j : Nat) : Int :=
  (if i=33 then -ac 32 j else 0) + (if i=32 then ac 33 j else 0) -
  (if i=0 ∧ j=32 then 1 else 0)

-- Negative of (z-1)(z-r) times the homogeneous versions of F,G.
theorem pair_T_coefficients : ∀ i : Fin 9, ∀ j : Fin 41,
  tcoeff i.val j.val = -timesPair fc i.val j.val := by decide

theorem pair_H_coefficients : ∀ i : Fin 34, ∀ j : Fin 34,
  hcoeff i.val j.val = -timesPair gc i.val j.val := by decide

theorem precision_arithmetic : (12000000 : Nat)^42 > 2^981 := by decide

theorem small_prime_valuations : 498 < 12*42 ∧ 405 < 12*42 ∧ 12 < 12*42 := by decide

-- Integer polynomial remainder in Z/mZ by monic degree-four polynomial R.
def p : Int := 41113

def rr : List Int := [17182,14921,7975,14118]

def xmul (m : Int) (a : List Int) : List Int :=
  let t := a[3]!
  (List.range 4).map fun i => ((if i = 0 then (0 : Int) else a[i-1]!) - t*rr[i]!) % m

def xpow (m : Int) (n : Nat) : List Int := Nat.rec [1,0,0,0] (fun _ a => xmul m a) n

def tRem (m : Int) : List Int := (List.range 4).map fun i =>
  ((xpow m 8)[i]! + (xpow m 7)[i]! + (if i=1 then 5996 else 0) + (if i=0 then 23552 else 0)) % m

def hRem (m : Int) : List Int := (List.range 4).map fun i =>
  ((xpow m 40)[i]! + (xpow m 39)[i]! - (if i=0 then 23408 else 0)) % m

theorem new_residue_divides : tRem p = [0,0,0,0] ∧ hRem p = [0,0,0,0] := by decide

def rt : List Int := (tRem (p*p)).map (fun x => x / p)
def rh : List Int := (hRem (p*p)).map (fun x => x / p)

def plus (a b : List Int) : List Int := (List.range 4).map fun i => (a[i]! + b[i]!) % p

def scale (k : Int) (a : List Int) : List Int := a.map fun x => (k*x) % p

def xp (n : Nat) (a : List Int) : List Int := Nat.rec a (fun _ b => xmul p b) n

def tDerivMul (a : List Int) : List Int := plus (plus (scale 8 (xp 7 a)) (scale 7 (xp 6 a))) (scale 5996 a)
def hDerivMul (a : List Int) : List Int := plus (scale 40 (xp 39 a)) (scale 39 (xp 38 a))
def liftRhs : List Int := let a := plus (tDerivMul rh) (scale (-1) (hDerivMul rt)); plus (xp 1 a) (xp 2 a)

theorem first_order_obstruction : liftRhs = [20988,10851,40728,28940] := by decide

theorem cubic_nonzero : liftRhs[3]! ≠ 0 := by decide

theorem parameter_units : 5996 % p ≠ 0 ∧ (23552-5996) % p ≠ 0 ∧ 23408 % p ≠ 0 := by decide

#print axioms pair_T_coefficients
#print axioms pair_H_coefficients
#print axioms precision_arithmetic
#print axioms small_prime_valuations
#print axioms new_residue_divides
#print axioms first_order_obstruction
#print axioms cubic_nonzero
#print axioms parameter_units
end PairElim15
