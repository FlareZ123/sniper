import Std

/-! Agent 18, issue #4276. Arithmetic certificates for the odd-order
mixed-primary pair obstruction. No Mathlib or external computational axioms. -/
namespace MixedOddPair18

-- Multiplicative binomial recurrence: after step i the value is C(n,i+1).
def binom (n k : Nat) : Nat :=
  if k > n then 0 else
    (List.range (min k (n-k))).foldl (fun b i => b * (n-i) / (i+1)) 1

def mag (a b : Nat) : Nat := (Int.ofNat a - Int.ofNat b).natAbs

-- Coefficient majorant at degree k-e, valid for every e-th root chi(a).
def bound (e m k : Nat) : Nat :=
  if k < e then 0 else
    let t := (k-e)/e
    let u := (k-e)%e
    (u+1)*binom (m-4) t + (e-1-u)*(if t=0 then 0 else binom (m-4) (t-1))

def leading (n q k : Nat) : Nat :=
  let N := n/q
  let l := k/q
  let s := k%q+1
  mag (s*binom (N-4) (l-1))
      ((q-s)*(if l < 2 then 0 else binom (N-4) (l-2)))

def high3 (n q k : Nat) : Nat :=
  let M := n/(3*q)
  (q-1)*(3*M/q+1)*bound (3*q) M k

def higher (n q k : Nat) : Nat :=
  (List.range (n/q+1)).foldl (fun z h =>
    let e := q*h
    if h >= 5 && h%2=1 && n%e=0 && (n/e)%q=0 then
      z + n*bound e (n/e) k
    else z) 0

def fails (n q : Nat) : List Nat :=
  ((List.range ((n-3)/2-q+1)).map (fun i => q+i)).filter
    (fun k => leading n q k <= high3 n q k + higher n q k)

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem residual75 : fails 75 5 = [15,20,26,31] := by decide
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem residual147 : fails 147 7 = [28,43] := by decide
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem residual363 : fails 363 11 = [44] := by decide
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem residual507 : fails 507 13 = [52] := by decide
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem residual867 : fails 867 17 = [68] := by decide
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem residual1083 : fails 1083 19 = [76] := by decide
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem residual1587 : fails 1587 23 = [92] := by decide
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem residual225 : fails 225 5 = [] := by decide
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem residual375 : fails 375 5 = [] := by decide

-- Sum over all nontrivial p-th roots: p-1 if p divides exponent, -1 otherwise.
def ram (p h a x : Nat) : Int :=
  if (h*a)%p=x%p then Int.ofNat (p-1) else -1

def isum (n : Nat) (f : Nat → Int) : Int :=
  (List.range n).foldl (fun z i => z+f i) 0

def sig (d : Nat) : Int := if d%2=0 then 1 else -1

-- For G=C3 x Cq x Cq, e=q or 3q. A,X are evaluations on a fixed q-line.
-- Negation common to all odd-order F_alpha F_-alpha factors is omitted.
def orbit (q k e a3 x3 A X : Nat) : Int :=
  if k < e then 0 else
    isum ((k-e)/e+1) (fun j =>
      let d := k-e-e*j
      sig d * Int.ofNat (binom (3*q*q/e-2) j) *
        isum (d+1) (fun h =>
          ram q h A X * (if e=q then 1 else ram 3 h a3 x3)))

-- By GL(2,q) and Aut(C3), deleted direction is (a3,a1,0) in three types.
-- The q-coordinate of x is 0 or e1 if a1=0, else c e1 or e2.
def xs (q a1 : Nat) : List (Nat × Nat) :=
  if a1=0 then [(0,0),(1,0)]
  else ((List.range q).map (fun c => (c,0))) ++ [(0,1)]

def profiles (q : Nat) : List (Nat × Nat × Nat × Nat × Nat) :=
  [(1,0),(0,1),(1,1)].flatMap (fun (a3,a1) =>
    (List.range 3).flatMap (fun x3 =>
      (xs q a1).map (fun (x1,x2) => (a3,a1,x3,x1,x2))))

def contrast (q k : Nat) (p : Nat × Nat × Nat × Nat × Nat) : Int :=
  let (a3,a1,x3,x1,x2) := p
  orbit q k q a3 x3 0 x2 + orbit q k (3*q) a3 x3 0 x2 -
    orbit q k (3*q) a3 x3 a1 x1

def allContrasts (q k : Nat) : Bool :=
  (profiles q).all (fun p => contrast q k p != 0)

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem exact5 : allContrasts 5 15 && allContrasts 5 20 &&
    allContrasts 5 26 && allContrasts 5 31 = true := by decide
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem exact7 : allContrasts 7 28 && allContrasts 7 43 = true := by decide
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem exact11 : allContrasts 11 44 = true := by decide
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem exact13 : allContrasts 13 52 = true := by decide
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem exact17 : allContrasts 17 68 = true := by decide
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem exact19 : allContrasts 19 76 = true := by decide
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem exact23 : allContrasts 23 92 = true := by decide

-- Universal arithmetic primitives and base inequalities used in analytic proof.
theorem numerator_nonzero (q N s l : Nat) (hN : q ∣ N)
    (h3 : 3 ≤ N) (hn : ¬ q ∣ 3*s) : s*(N-3) ≠ q*(l-1) := by
  intro h
  have hd : q ∣ s*(N-3) := h ▸ Nat.dvd_mul_right q (l-1)
  have he : q ∣ s*N := Nat.dvd_trans hN (Nat.dvd_mul_left N s)
  apply hn
  have hz : s*(N-3)+3*s = s*N := by
    rw [Nat.mul_comm 3 s, ← Nat.mul_add, Nat.sub_add_cancel h3]
  have hh := Nat.dvd_sub he hd
  rw [← hz, Nat.add_sub_cancel_left] at hh
  exact hh

theorem support_count (q M a : Nat) (hM : q ≤ M)
    (ha : q*a ≤ 3*M) : (q-1)*(a+1) ≤ 4*M := by
  have h1 : (q-1)*a ≤ q*a := Nat.mul_le_mul_right a (Nat.sub_le q 1)
  have h2 : q-1 ≤ M := Nat.le_trans (Nat.sub_le q 1) hM
  rw [Nat.mul_add, Nat.mul_one]
  omega

theorem vandermonde_index (h l t : Nat) (hh : 1 ≤ h)
    (hl : h*(t+1) ≤ l) : h-1 ≤ l-1-t := by
  rw [Nat.mul_add, Nat.mul_one] at hl
  have ht : t ≤ h*t := by
    simpa using Nat.mul_le_mul_right t hh
  omega

theorem l4_margin (M : Nat) (hM : 27 ≤ M) :
    8*(M*M-1) < (3*M-4)*(3*M-5) := by
  have hprod : 27*M ≤ M*M := Nat.mul_le_mul_right M hM
  have h4 : 4 ≤ 3*M := by omega
  have h5 : 5 ≤ 3*M := by omega
  have he : (3*M-4)*(3*M-5) + 27*M = 9*(M*M)+20 := by
    rw [Nat.mul_sub_right_distrib, Nat.mul_sub_left_distrib, Nat.mul_sub_left_distrib]
    have hsq : (3*M)*(3*M) = 9*(M*M) := by
      change (3*M)*(3*M) = (3*3)*(M*M)
      ac_rfl
    omega
  omega

-- Base margins for the monotone analytic inequalities.
theorem baseMargins :
    4^8*8^8 > 40320*4*9^3*5^4 ∧
    14^6*6^6 > 720*4*7^3*15^4 ∧
    256*44^4*81 > 24*500*45^4 ∧
    binom 41 5 > 72*21^3 := by decide

#print axioms residual75
#print axioms residual147
#print axioms residual363
#print axioms residual507
#print axioms residual867
#print axioms residual1083
#print axioms residual1587
#print axioms residual225
#print axioms residual375
#print axioms exact5
#print axioms exact7
#print axioms exact11
#print axioms exact13
#print axioms exact17
#print axioms exact19
#print axioms exact23
#print axioms numerator_nonzero
#print axioms support_count
#print axioms vandermonde_index
#print axioms l4_margin
#print axioms baseMargins
end MixedOddPair18
