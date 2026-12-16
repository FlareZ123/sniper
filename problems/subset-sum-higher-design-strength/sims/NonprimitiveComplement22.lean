import Std

namespace NonprimitiveComplement22

set_option maxRecDepth 100000
set_option maxHeartbeats 0

-- The three possible residues for the order-three leading term never
-- admit a zero in the middle two binomial-difference cases.
theorem odd_difference_six (m l : Int) (hm : m % 2 = 1) :
    m - 2 - 6*l ≠ 0 := by omega

theorem odd_difference_two (m l : Int) (hm : m % 2 = 1) :
    m - 2 - 2*l ≠ 0 := by omega

-- All large-order l>=9 Vandermonde estimates are reduced to this margin.
theorem large_margin (u : Nat) (hu : 60 ≤ u) :
    24 * 61 * u^3 < (u-3)^5 := by
  have h : 9*u ≤ 10*(u-3) := by omega
  have hp := Nat.pow_le_pow_left h 5
  rw [Nat.mul_pow, Nat.mul_pow] at hp
  have h2 : 3600 ≤ u^2 := by
    simpa using Nat.pow_le_pow_left hu 2
  have hc : 100000 * (24 * 61) < 59049 * u^2 := by omega
  have hu3 : 0 < u^3 := by exact Nat.pow_pos (by omega)
  have hh := Nat.mul_lt_mul_of_pos_right hc hu3
  have hpow : u^2 * u^3 = u^5 := by rw [← Nat.pow_add]
  simp only [Nat.mul_assoc, hpow] at hh
  have hp' : 59049 * u^5 ≤ 100000 * (u-3)^5 := by simpa using hp
  omega

theorem low_r1_margin (d l : Nat) (hd : 60 ≤ d) (hl : l ≤ 8) :
    4*l ≤ 3*d - 2 - 6*l := by omega

theorem low_r2_margin (d l : Nat) (hd : 60 ≤ d) (hl : l ≤ 8) :
    4*l ≤ 3*(3*d - 2 - 2*l) := by omega

theorem low_q1_margin (d : Nat) (hd : 60 ≤ d) :
    160*d < 8*d^2 := by
  have h : 160 < 8*d := by omega
  have h' := Nat.mul_lt_mul_of_pos_right h (by omega : 0 < d)
  simpa [Nat.pow_succ, Nat.mul_assoc] using h'

theorem low_q2_margin (d : Nat) (hd : 60 ≤ d) :
    165*d^2 < 16*d^3 := by
  have h : 165 < 16*d := by omega
  have h' := Nat.mul_lt_mul_of_pos_right h (Nat.pow_pos (by omega : 0 < d) : 0 < d^2)
  simpa [Nat.pow_succ, Nat.mul_assoc, Nat.mul_comm, Nat.mul_left_comm] using h'

-- Exact binomial values by the multiplicative recurrence, not a floating test.
def choose (n k : Nat) : Nat :=
  if k > n then 0 else (List.range k).foldl (fun a j => a*(n-j)/(j+1)) 1

def sign (n : Nat) : Int := if n % 2 = 0 then 1 else -1

def aS (g m k s : Nat) : Int :=
  let e := 3*g
  let i := g*s
  if k < i then 0 else
    let q := (k-i)/e
    let r := (k-i)%e+1
    let M := m/g
    sign q * (Int.ofNat (r*choose (M-2) q) - Int.ofNat (if q=0 then 0 else e*choose (M-3) (q-1)))

def bSbound (g m d k s : Nat) : Nat :=
  let e := 3*g
  let i := g*s
  if k < i then 0 else
    let n := (k-i)/e+1
    let j := k/(d*e)
    let t := n%d
    min t (d-t)*(d-1)*choose (m/g/d-1) j

def lead (A d k : Nat) : Nat :=
  let m := d*3^(A-1)
  (aS 1 m k 1 + aS 1 m k 2).natAbs

def tail (A d k : Nat) : Nat :=
  let m := d*3^(A-1)
  (List.range A).foldl (fun acc t =>
    let g := 3^t
    acc + g*(bSbound g m d k 1+bSbound g m d k 2 +
      (if t=0 then 0 else (aS g m k 1).natAbs+(aS g m k 2).natAbs))) 0

def covered (A d k : Nat) : Bool :=
  (lead A d k > tail A d k) || (A=2 && d=7 && k=10)

def sizeBand (A d : Nat) : List Nat :=
  let E := 3^A
  List.range' E ((d*E-3)/2+1-E)

def bandCovered (A d : Nat) : Bool := (sizeBand A d).all (covered A d)

-- Exact residual coefficient on y=2.  For p=3 inverse(s)=s mod 3.
def errS (g d k X s : Nat) : Int :=
  let e := 3*g
  let i := g*s
  if k < i then 0 else
  (List.range ((k-i)/e+1)).foldl (fun acc j =>
    let v := Int.ofNat (i+e*j)
    let T := (Int.ofNat k-Int.ofNat X+v)/Int.ofNat d - (-Int.ofNat X+2*v-1)/Int.ofNat d
    acc + Int.ofNat d*T - (Int.ofNat k-v+1)) 0

def bS (g m d k X s : Nat) : Int :=
  let j := k/(d*3*g)
  sign j * Int.ofNat (choose (m/g/d-1) j) * errS g d k X s

def residualCoeff (X z a : Nat) : Int :=
  ([1,3] : List Nat).foldl (fun acc g =>
    acc + ([1,2] : List Nat).foldl (fun acc2 s =>
      if g ∣ z && ((-(Int.ofNat (z/g*s))) % 3 == Int.ofNat a) then
        acc2 + Int.ofNat g*(aS g 21 10 s + bS g 21 7 10 X s)
      else acc2) 0) 0

def residualPass (X z : Nat) : Bool :=
  residualCoeff X z 0 != residualCoeff X z 1 || residualCoeff X z 1 != residualCoeff X z 2

theorem residual_all : (List.range 7).all (fun X => ([0,3] : List Nat).all (residualPass X)) = true := by decide

theorem band_2_5 : bandCovered 2 5 = true := by decide
theorem band_2_7 : bandCovered 2 7 = true := by decide
theorem band_2_11 : bandCovered 2 11 = true := by decide
theorem band_2_13 : bandCovered 2 13 = true := by decide
theorem band_2_17 : bandCovered 2 17 = true := by decide
theorem band_2_19 : bandCovered 2 19 = true := by decide
theorem band_2_23 : bandCovered 2 23 = true := by decide
theorem band_2_29 : bandCovered 2 29 = true := by decide
theorem band_2_31 : bandCovered 2 31 = true := by decide
theorem band_2_37 : bandCovered 2 37 = true := by decide
theorem band_2_41 : bandCovered 2 41 = true := by decide
theorem band_2_43 : bandCovered 2 43 = true := by decide
theorem band_2_47 : bandCovered 2 47 = true := by decide
theorem band_2_53 : bandCovered 2 53 = true := by decide
theorem band_2_59 : bandCovered 2 59 = true := by decide
theorem band_3_5 : bandCovered 3 5 = true := by decide
theorem band_3_7 : bandCovered 3 7 = true := by decide
theorem band_3_11 : bandCovered 3 11 = true := by decide
theorem band_3_13 : bandCovered 3 13 = true := by decide
theorem band_3_17 : bandCovered 3 17 = true := by decide
theorem band_3_19 : bandCovered 3 19 = true := by decide
theorem band_4_5 : bandCovered 4 5 = true := by decide
#print axioms odd_difference_six
#print axioms odd_difference_two
#print axioms large_margin
#print axioms low_r1_margin
#print axioms low_r2_margin
#print axioms low_q1_margin
#print axioms low_q2_margin
#print axioms residual_all
#print axioms band_2_5
#print axioms band_2_7
#print axioms band_2_11
#print axioms band_2_13
#print axioms band_2_17
#print axioms band_2_19
#print axioms band_2_23
#print axioms band_2_29
#print axioms band_2_31
#print axioms band_2_37
#print axioms band_2_41
#print axioms band_2_43
#print axioms band_2_47
#print axioms band_2_53
#print axioms band_2_59
#print axioms band_3_5
#print axioms band_3_7
#print axioms band_3_11
#print axioms band_3_13
#print axioms band_3_17
#print axioms band_3_19
#print axioms band_4_5
end NonprimitiveComplement22
