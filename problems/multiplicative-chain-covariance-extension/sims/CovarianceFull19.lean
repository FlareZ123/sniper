import Std

/-!
Literal partial-kernel no-completion theorems, independently formalized by
Agent 19.  Coefficients and prescribed kernels are doubled, so the results
hold over every linearly ordered commutative ring, including the reals.
No existence, stationarity, Gaussianity, or unknown-covariance hypothesis
is assumed.  The definition `PositiveSemidefinite` is the full finite
quadratic-form condition on positive-integer indices.

This file is intentionally self-contained and imports only Lean core/Std.
-/

namespace CovarianceFull19
open Lean.Grind

variable {R : Type u} [CommRing R] [LE R] [LT R]
  [Std.IsLinearOrder R] [Std.LawfulOrderLT R] [OrderedRing R]

def sumN (n : Nat) (f : Nat → R) : R :=
  match n with
  | 0 => 0
  | k+1 => sumN k f + f k

def quadratic (n : Nat) (ns : Nat → Nat) (K : Nat → Nat → R)
    (x : Nat → R) : R :=
  sumN n (fun i => sumN n (fun j => x i * K (ns i) (ns j) * x j))

def PositiveSemidefinite (K : Nat → Nat → R) : Prop :=
  ∀ (n : Nat) (ns : Nat → Nat) (x : Nat → R),
    (∀ i, i < n → 0 < ns i) → 0 ≤ quadratic n ns K x

def Symmetric (K : Nat → Nat → R) : Prop :=
  ∀ m n, 0 < m → 0 < n → K m n = K n m

def cTwo (q : Nat) : R :=
  if q = 1 then 2 else if q = 4 ∨ q = 6 then 1 else 0

def cThree (q : Nat) : R :=
  if q = 1 then 2 else if q = 4 then -1 else if q = 6 ∨ q = 9 then 1 else 0

def Prescribes (K : Nat → Nat → R) (c : Nat → R) : Prop :=
  ∀ m n, 0 < m → 0 < n → m ∣ n → K m n = c (n / m)

def nsThree : Nat → Nat
  | 0 => 2
  | 1 => 3
  | 2 => 12
  | 3 => 18
  | 4 => 72
  | 5 => 108
  | 6 => 432
  | _ => 648

def aThree : Nat → R
  | 0 => 1
  | 1 => 0
  | 2 => -1
  | 3 => -1
  | 4 => 0
  | 5 => 2
  | 6 => 1
  | _ => -1

def bThree : Nat → R
  | 0 => 0
  | 1 => 1
  | 2 => 1
  | 3 => -1
  | 4 => -2
  | 5 => 0
  | 6 => 1
  | _ => 1

theorem positiveThree : ∀ i, i < 8 → 0 < nsThree i := by
  intro i hi
  have cases_i : i = 0 ∨ i = 1 ∨ i = 2 ∨ i = 3 ∨ i = 4 ∨ i = 5 ∨ i = 6 ∨ i = 7 := by omega
  rcases cases_i with h0 | h1 | h2 | h3 | h4 | h5 | h6 | h7
  all_goals subst i; decide

set_option maxRecDepth 10000 in
set_option maxHeartbeats 0 in
theorem identityThree (K : Nat → Nat → R)
    (hs : Symmetric K) (hc : Prescribes K cThree) :
    quadratic 8 nsThree K aThree + quadratic 8 nsThree K bThree = -4 := by
  have h0_0 : K 2 2 = 2 := by
    simpa [cThree] using hc 2 2 (by decide) (by decide) (by decide)
  have h0_2 : K 2 12 = 1 := by
    simpa [cThree] using hc 2 12 (by decide) (by decide) (by decide)
  have h2_0 : K 12 2 = 1 := by
    rw [hs 12 2 (by decide) (by decide), h0_2]
  have h0_3 : K 2 18 = 1 := by
    simpa [cThree] using hc 2 18 (by decide) (by decide) (by decide)
  have h3_0 : K 18 2 = 1 := by
    rw [hs 18 2 (by decide) (by decide), h0_3]
  have h0_4 : K 2 72 = 0 := by
    simpa [cThree] using hc 2 72 (by decide) (by decide) (by decide)
  have h4_0 : K 72 2 = 0 := by
    rw [hs 72 2 (by decide) (by decide), h0_4]
  have h0_5 : K 2 108 = 0 := by
    simpa [cThree] using hc 2 108 (by decide) (by decide) (by decide)
  have h5_0 : K 108 2 = 0 := by
    rw [hs 108 2 (by decide) (by decide), h0_5]
  have h0_6 : K 2 432 = 0 := by
    simpa [cThree] using hc 2 432 (by decide) (by decide) (by decide)
  have h6_0 : K 432 2 = 0 := by
    rw [hs 432 2 (by decide) (by decide), h0_6]
  have h0_7 : K 2 648 = 0 := by
    simpa [cThree] using hc 2 648 (by decide) (by decide) (by decide)
  have h7_0 : K 648 2 = 0 := by
    rw [hs 648 2 (by decide) (by decide), h0_7]
  have h1_1 : K 3 3 = 2 := by
    simpa [cThree] using hc 3 3 (by decide) (by decide) (by decide)
  have h1_2 : K 3 12 = -1 := by
    simpa [cThree] using hc 3 12 (by decide) (by decide) (by decide)
  have h2_1 : K 12 3 = -1 := by
    rw [hs 12 3 (by decide) (by decide), h1_2]
  have h1_3 : K 3 18 = 1 := by
    simpa [cThree] using hc 3 18 (by decide) (by decide) (by decide)
  have h3_1 : K 18 3 = 1 := by
    rw [hs 18 3 (by decide) (by decide), h1_3]
  have h1_4 : K 3 72 = 0 := by
    simpa [cThree] using hc 3 72 (by decide) (by decide) (by decide)
  have h4_1 : K 72 3 = 0 := by
    rw [hs 72 3 (by decide) (by decide), h1_4]
  have h1_5 : K 3 108 = 0 := by
    simpa [cThree] using hc 3 108 (by decide) (by decide) (by decide)
  have h5_1 : K 108 3 = 0 := by
    rw [hs 108 3 (by decide) (by decide), h1_5]
  have h1_6 : K 3 432 = 0 := by
    simpa [cThree] using hc 3 432 (by decide) (by decide) (by decide)
  have h6_1 : K 432 3 = 0 := by
    rw [hs 432 3 (by decide) (by decide), h1_6]
  have h1_7 : K 3 648 = 0 := by
    simpa [cThree] using hc 3 648 (by decide) (by decide) (by decide)
  have h7_1 : K 648 3 = 0 := by
    rw [hs 648 3 (by decide) (by decide), h1_7]
  have h2_2 : K 12 12 = 2 := by
    simpa [cThree] using hc 12 12 (by decide) (by decide) (by decide)
  have h2_4 : K 12 72 = 1 := by
    simpa [cThree] using hc 12 72 (by decide) (by decide) (by decide)
  have h4_2 : K 72 12 = 1 := by
    rw [hs 72 12 (by decide) (by decide), h2_4]
  have h2_5 : K 12 108 = 1 := by
    simpa [cThree] using hc 12 108 (by decide) (by decide) (by decide)
  have h5_2 : K 108 12 = 1 := by
    rw [hs 108 12 (by decide) (by decide), h2_5]
  have h2_6 : K 12 432 = 0 := by
    simpa [cThree] using hc 12 432 (by decide) (by decide) (by decide)
  have h6_2 : K 432 12 = 0 := by
    rw [hs 432 12 (by decide) (by decide), h2_6]
  have h2_7 : K 12 648 = 0 := by
    simpa [cThree] using hc 12 648 (by decide) (by decide) (by decide)
  have h7_2 : K 648 12 = 0 := by
    rw [hs 648 12 (by decide) (by decide), h2_7]
  have h3_3 : K 18 18 = 2 := by
    simpa [cThree] using hc 18 18 (by decide) (by decide) (by decide)
  have h3_4 : K 18 72 = -1 := by
    simpa [cThree] using hc 18 72 (by decide) (by decide) (by decide)
  have h4_3 : K 72 18 = -1 := by
    rw [hs 72 18 (by decide) (by decide), h3_4]
  have h3_5 : K 18 108 = 1 := by
    simpa [cThree] using hc 18 108 (by decide) (by decide) (by decide)
  have h5_3 : K 108 18 = 1 := by
    rw [hs 108 18 (by decide) (by decide), h3_5]
  have h3_6 : K 18 432 = 0 := by
    simpa [cThree] using hc 18 432 (by decide) (by decide) (by decide)
  have h6_3 : K 432 18 = 0 := by
    rw [hs 432 18 (by decide) (by decide), h3_6]
  have h3_7 : K 18 648 = 0 := by
    simpa [cThree] using hc 18 648 (by decide) (by decide) (by decide)
  have h7_3 : K 648 18 = 0 := by
    rw [hs 648 18 (by decide) (by decide), h3_7]
  have h4_4 : K 72 72 = 2 := by
    simpa [cThree] using hc 72 72 (by decide) (by decide) (by decide)
  have h4_6 : K 72 432 = 1 := by
    simpa [cThree] using hc 72 432 (by decide) (by decide) (by decide)
  have h6_4 : K 432 72 = 1 := by
    rw [hs 432 72 (by decide) (by decide), h4_6]
  have h4_7 : K 72 648 = 1 := by
    simpa [cThree] using hc 72 648 (by decide) (by decide) (by decide)
  have h7_4 : K 648 72 = 1 := by
    rw [hs 648 72 (by decide) (by decide), h4_7]
  have h5_5 : K 108 108 = 2 := by
    simpa [cThree] using hc 108 108 (by decide) (by decide) (by decide)
  have h5_6 : K 108 432 = -1 := by
    simpa [cThree] using hc 108 432 (by decide) (by decide) (by decide)
  have h6_5 : K 432 108 = -1 := by
    rw [hs 432 108 (by decide) (by decide), h5_6]
  have h5_7 : K 108 648 = 1 := by
    simpa [cThree] using hc 108 648 (by decide) (by decide) (by decide)
  have h7_5 : K 648 108 = 1 := by
    rw [hs 648 108 (by decide) (by decide), h5_7]
  have h6_6 : K 432 432 = 2 := by
    simpa [cThree] using hc 432 432 (by decide) (by decide) (by decide)
  have h7_7 : K 648 648 = 2 := by
    simpa [cThree] using hc 648 648 (by decide) (by decide) (by decide)
  simp only [quadratic, sumN, nsThree, aThree, bThree]
  grind

theorem noCompletionThree (K : Nat → Nat → R)
    (hs : Symmetric K) (hc : Prescribes K cThree) :
    ¬ PositiveSemidefinite K := by
  intro hp
  have ha := hp 8 nsThree aThree positiveThree
  have hb := hp 8 nsThree bThree positiveThree
  have hsum := identityThree K hs hc
  grind

def nsTwo : Nat → Nat
  | 0 => 2
  | 1 => 3
  | 2 => 12
  | 3 => 18
  | 4 => 72
  | 5 => 108
  | 6 => 432
  | 7 => 648
  | 8 => 2592
  | 9 => 3888
  | 10 => 15552
  | _ => 23328

def aTwo : Nat → R
  | 0 => 2839714
  | 1 => 0
  | 2 => -3758445
  | 3 => 2004504
  | 4 => 3163972
  | 5 => -4716480
  | 6 => -572220
  | 7 => 5650528
  | 8 => -1615629
  | 9 => -3941280
  | 10 => 2186850
  | _ => 1811536

def bTwo : Nat → R
  | 0 => 0
  | 1 => 2839714
  | 2 => -2004504
  | 3 => -3758445
  | 4 => 4716480
  | 5 => 3163972
  | 6 => -5650528
  | 7 => -572220
  | 8 => 3941280
  | 9 => -1615629
  | 10 => -1811536
  | _ => 2186850

theorem positiveTwo : ∀ i, i < 12 → 0 < nsTwo i := by
  intro i hi
  have cases_i : i = 0 ∨ i = 1 ∨ i = 2 ∨ i = 3 ∨ i = 4 ∨ i = 5 ∨ i = 6 ∨ i = 7 ∨ i = 8 ∨ i = 9 ∨ i = 10 ∨ i = 11 := by omega
  rcases cases_i with h0 | h1 | h2 | h3 | h4 | h5 | h6 | h7 | h8 | h9 | h10 | h11
  all_goals subst i; decide

set_option maxRecDepth 10000 in
set_option maxHeartbeats 0 in
theorem identityTwo (K : Nat → Nat → R)
    (hs : Symmetric K) (hc : Prescribes K cTwo) :
    quadratic 12 nsTwo K aTwo + quadratic 12 nsTwo K bTwo = -948703011976 := by
  have h0_0 : K 2 2 = 2 := by
    simpa [cTwo] using hc 2 2 (by decide) (by decide) (by decide)
  have h0_2 : K 2 12 = 1 := by
    simpa [cTwo] using hc 2 12 (by decide) (by decide) (by decide)
  have h2_0 : K 12 2 = 1 := by
    rw [hs 12 2 (by decide) (by decide), h0_2]
  have h0_3 : K 2 18 = 0 := by
    simpa [cTwo] using hc 2 18 (by decide) (by decide) (by decide)
  have h3_0 : K 18 2 = 0 := by
    rw [hs 18 2 (by decide) (by decide), h0_3]
  have h0_4 : K 2 72 = 0 := by
    simpa [cTwo] using hc 2 72 (by decide) (by decide) (by decide)
  have h4_0 : K 72 2 = 0 := by
    rw [hs 72 2 (by decide) (by decide), h0_4]
  have h0_5 : K 2 108 = 0 := by
    simpa [cTwo] using hc 2 108 (by decide) (by decide) (by decide)
  have h5_0 : K 108 2 = 0 := by
    rw [hs 108 2 (by decide) (by decide), h0_5]
  have h0_6 : K 2 432 = 0 := by
    simpa [cTwo] using hc 2 432 (by decide) (by decide) (by decide)
  have h6_0 : K 432 2 = 0 := by
    rw [hs 432 2 (by decide) (by decide), h0_6]
  have h0_7 : K 2 648 = 0 := by
    simpa [cTwo] using hc 2 648 (by decide) (by decide) (by decide)
  have h7_0 : K 648 2 = 0 := by
    rw [hs 648 2 (by decide) (by decide), h0_7]
  have h0_8 : K 2 2592 = 0 := by
    simpa [cTwo] using hc 2 2592 (by decide) (by decide) (by decide)
  have h8_0 : K 2592 2 = 0 := by
    rw [hs 2592 2 (by decide) (by decide), h0_8]
  have h0_9 : K 2 3888 = 0 := by
    simpa [cTwo] using hc 2 3888 (by decide) (by decide) (by decide)
  have h9_0 : K 3888 2 = 0 := by
    rw [hs 3888 2 (by decide) (by decide), h0_9]
  have h0_10 : K 2 15552 = 0 := by
    simpa [cTwo] using hc 2 15552 (by decide) (by decide) (by decide)
  have h10_0 : K 15552 2 = 0 := by
    rw [hs 15552 2 (by decide) (by decide), h0_10]
  have h0_11 : K 2 23328 = 0 := by
    simpa [cTwo] using hc 2 23328 (by decide) (by decide) (by decide)
  have h11_0 : K 23328 2 = 0 := by
    rw [hs 23328 2 (by decide) (by decide), h0_11]
  have h1_1 : K 3 3 = 2 := by
    simpa [cTwo] using hc 3 3 (by decide) (by decide) (by decide)
  have h1_2 : K 3 12 = 1 := by
    simpa [cTwo] using hc 3 12 (by decide) (by decide) (by decide)
  have h2_1 : K 12 3 = 1 := by
    rw [hs 12 3 (by decide) (by decide), h1_2]
  have h1_3 : K 3 18 = 1 := by
    simpa [cTwo] using hc 3 18 (by decide) (by decide) (by decide)
  have h3_1 : K 18 3 = 1 := by
    rw [hs 18 3 (by decide) (by decide), h1_3]
  have h1_4 : K 3 72 = 0 := by
    simpa [cTwo] using hc 3 72 (by decide) (by decide) (by decide)
  have h4_1 : K 72 3 = 0 := by
    rw [hs 72 3 (by decide) (by decide), h1_4]
  have h1_5 : K 3 108 = 0 := by
    simpa [cTwo] using hc 3 108 (by decide) (by decide) (by decide)
  have h5_1 : K 108 3 = 0 := by
    rw [hs 108 3 (by decide) (by decide), h1_5]
  have h1_6 : K 3 432 = 0 := by
    simpa [cTwo] using hc 3 432 (by decide) (by decide) (by decide)
  have h6_1 : K 432 3 = 0 := by
    rw [hs 432 3 (by decide) (by decide), h1_6]
  have h1_7 : K 3 648 = 0 := by
    simpa [cTwo] using hc 3 648 (by decide) (by decide) (by decide)
  have h7_1 : K 648 3 = 0 := by
    rw [hs 648 3 (by decide) (by decide), h1_7]
  have h1_8 : K 3 2592 = 0 := by
    simpa [cTwo] using hc 3 2592 (by decide) (by decide) (by decide)
  have h8_1 : K 2592 3 = 0 := by
    rw [hs 2592 3 (by decide) (by decide), h1_8]
  have h1_9 : K 3 3888 = 0 := by
    simpa [cTwo] using hc 3 3888 (by decide) (by decide) (by decide)
  have h9_1 : K 3888 3 = 0 := by
    rw [hs 3888 3 (by decide) (by decide), h1_9]
  have h1_10 : K 3 15552 = 0 := by
    simpa [cTwo] using hc 3 15552 (by decide) (by decide) (by decide)
  have h10_1 : K 15552 3 = 0 := by
    rw [hs 15552 3 (by decide) (by decide), h1_10]
  have h1_11 : K 3 23328 = 0 := by
    simpa [cTwo] using hc 3 23328 (by decide) (by decide) (by decide)
  have h11_1 : K 23328 3 = 0 := by
    rw [hs 23328 3 (by decide) (by decide), h1_11]
  have h2_2 : K 12 12 = 2 := by
    simpa [cTwo] using hc 12 12 (by decide) (by decide) (by decide)
  have h2_4 : K 12 72 = 1 := by
    simpa [cTwo] using hc 12 72 (by decide) (by decide) (by decide)
  have h4_2 : K 72 12 = 1 := by
    rw [hs 72 12 (by decide) (by decide), h2_4]
  have h2_5 : K 12 108 = 0 := by
    simpa [cTwo] using hc 12 108 (by decide) (by decide) (by decide)
  have h5_2 : K 108 12 = 0 := by
    rw [hs 108 12 (by decide) (by decide), h2_5]
  have h2_6 : K 12 432 = 0 := by
    simpa [cTwo] using hc 12 432 (by decide) (by decide) (by decide)
  have h6_2 : K 432 12 = 0 := by
    rw [hs 432 12 (by decide) (by decide), h2_6]
  have h2_7 : K 12 648 = 0 := by
    simpa [cTwo] using hc 12 648 (by decide) (by decide) (by decide)
  have h7_2 : K 648 12 = 0 := by
    rw [hs 648 12 (by decide) (by decide), h2_7]
  have h2_8 : K 12 2592 = 0 := by
    simpa [cTwo] using hc 12 2592 (by decide) (by decide) (by decide)
  have h8_2 : K 2592 12 = 0 := by
    rw [hs 2592 12 (by decide) (by decide), h2_8]
  have h2_9 : K 12 3888 = 0 := by
    simpa [cTwo] using hc 12 3888 (by decide) (by decide) (by decide)
  have h9_2 : K 3888 12 = 0 := by
    rw [hs 3888 12 (by decide) (by decide), h2_9]
  have h2_10 : K 12 15552 = 0 := by
    simpa [cTwo] using hc 12 15552 (by decide) (by decide) (by decide)
  have h10_2 : K 15552 12 = 0 := by
    rw [hs 15552 12 (by decide) (by decide), h2_10]
  have h2_11 : K 12 23328 = 0 := by
    simpa [cTwo] using hc 12 23328 (by decide) (by decide) (by decide)
  have h11_2 : K 23328 12 = 0 := by
    rw [hs 23328 12 (by decide) (by decide), h2_11]
  have h3_3 : K 18 18 = 2 := by
    simpa [cTwo] using hc 18 18 (by decide) (by decide) (by decide)
  have h3_4 : K 18 72 = 1 := by
    simpa [cTwo] using hc 18 72 (by decide) (by decide) (by decide)
  have h4_3 : K 72 18 = 1 := by
    rw [hs 72 18 (by decide) (by decide), h3_4]
  have h3_5 : K 18 108 = 1 := by
    simpa [cTwo] using hc 18 108 (by decide) (by decide) (by decide)
  have h5_3 : K 108 18 = 1 := by
    rw [hs 108 18 (by decide) (by decide), h3_5]
  have h3_6 : K 18 432 = 0 := by
    simpa [cTwo] using hc 18 432 (by decide) (by decide) (by decide)
  have h6_3 : K 432 18 = 0 := by
    rw [hs 432 18 (by decide) (by decide), h3_6]
  have h3_7 : K 18 648 = 0 := by
    simpa [cTwo] using hc 18 648 (by decide) (by decide) (by decide)
  have h7_3 : K 648 18 = 0 := by
    rw [hs 648 18 (by decide) (by decide), h3_7]
  have h3_8 : K 18 2592 = 0 := by
    simpa [cTwo] using hc 18 2592 (by decide) (by decide) (by decide)
  have h8_3 : K 2592 18 = 0 := by
    rw [hs 2592 18 (by decide) (by decide), h3_8]
  have h3_9 : K 18 3888 = 0 := by
    simpa [cTwo] using hc 18 3888 (by decide) (by decide) (by decide)
  have h9_3 : K 3888 18 = 0 := by
    rw [hs 3888 18 (by decide) (by decide), h3_9]
  have h3_10 : K 18 15552 = 0 := by
    simpa [cTwo] using hc 18 15552 (by decide) (by decide) (by decide)
  have h10_3 : K 15552 18 = 0 := by
    rw [hs 15552 18 (by decide) (by decide), h3_10]
  have h3_11 : K 18 23328 = 0 := by
    simpa [cTwo] using hc 18 23328 (by decide) (by decide) (by decide)
  have h11_3 : K 23328 18 = 0 := by
    rw [hs 23328 18 (by decide) (by decide), h3_11]
  have h4_4 : K 72 72 = 2 := by
    simpa [cTwo] using hc 72 72 (by decide) (by decide) (by decide)
  have h4_6 : K 72 432 = 1 := by
    simpa [cTwo] using hc 72 432 (by decide) (by decide) (by decide)
  have h6_4 : K 432 72 = 1 := by
    rw [hs 432 72 (by decide) (by decide), h4_6]
  have h4_7 : K 72 648 = 0 := by
    simpa [cTwo] using hc 72 648 (by decide) (by decide) (by decide)
  have h7_4 : K 648 72 = 0 := by
    rw [hs 648 72 (by decide) (by decide), h4_7]
  have h4_8 : K 72 2592 = 0 := by
    simpa [cTwo] using hc 72 2592 (by decide) (by decide) (by decide)
  have h8_4 : K 2592 72 = 0 := by
    rw [hs 2592 72 (by decide) (by decide), h4_8]
  have h4_9 : K 72 3888 = 0 := by
    simpa [cTwo] using hc 72 3888 (by decide) (by decide) (by decide)
  have h9_4 : K 3888 72 = 0 := by
    rw [hs 3888 72 (by decide) (by decide), h4_9]
  have h4_10 : K 72 15552 = 0 := by
    simpa [cTwo] using hc 72 15552 (by decide) (by decide) (by decide)
  have h10_4 : K 15552 72 = 0 := by
    rw [hs 15552 72 (by decide) (by decide), h4_10]
  have h4_11 : K 72 23328 = 0 := by
    simpa [cTwo] using hc 72 23328 (by decide) (by decide) (by decide)
  have h11_4 : K 23328 72 = 0 := by
    rw [hs 23328 72 (by decide) (by decide), h4_11]
  have h5_5 : K 108 108 = 2 := by
    simpa [cTwo] using hc 108 108 (by decide) (by decide) (by decide)
  have h5_6 : K 108 432 = 1 := by
    simpa [cTwo] using hc 108 432 (by decide) (by decide) (by decide)
  have h6_5 : K 432 108 = 1 := by
    rw [hs 432 108 (by decide) (by decide), h5_6]
  have h5_7 : K 108 648 = 1 := by
    simpa [cTwo] using hc 108 648 (by decide) (by decide) (by decide)
  have h7_5 : K 648 108 = 1 := by
    rw [hs 648 108 (by decide) (by decide), h5_7]
  have h5_8 : K 108 2592 = 0 := by
    simpa [cTwo] using hc 108 2592 (by decide) (by decide) (by decide)
  have h8_5 : K 2592 108 = 0 := by
    rw [hs 2592 108 (by decide) (by decide), h5_8]
  have h5_9 : K 108 3888 = 0 := by
    simpa [cTwo] using hc 108 3888 (by decide) (by decide) (by decide)
  have h9_5 : K 3888 108 = 0 := by
    rw [hs 3888 108 (by decide) (by decide), h5_9]
  have h5_10 : K 108 15552 = 0 := by
    simpa [cTwo] using hc 108 15552 (by decide) (by decide) (by decide)
  have h10_5 : K 15552 108 = 0 := by
    rw [hs 15552 108 (by decide) (by decide), h5_10]
  have h5_11 : K 108 23328 = 0 := by
    simpa [cTwo] using hc 108 23328 (by decide) (by decide) (by decide)
  have h11_5 : K 23328 108 = 0 := by
    rw [hs 23328 108 (by decide) (by decide), h5_11]
  have h6_6 : K 432 432 = 2 := by
    simpa [cTwo] using hc 432 432 (by decide) (by decide) (by decide)
  have h6_8 : K 432 2592 = 1 := by
    simpa [cTwo] using hc 432 2592 (by decide) (by decide) (by decide)
  have h8_6 : K 2592 432 = 1 := by
    rw [hs 2592 432 (by decide) (by decide), h6_8]
  have h6_9 : K 432 3888 = 0 := by
    simpa [cTwo] using hc 432 3888 (by decide) (by decide) (by decide)
  have h9_6 : K 3888 432 = 0 := by
    rw [hs 3888 432 (by decide) (by decide), h6_9]
  have h6_10 : K 432 15552 = 0 := by
    simpa [cTwo] using hc 432 15552 (by decide) (by decide) (by decide)
  have h10_6 : K 15552 432 = 0 := by
    rw [hs 15552 432 (by decide) (by decide), h6_10]
  have h6_11 : K 432 23328 = 0 := by
    simpa [cTwo] using hc 432 23328 (by decide) (by decide) (by decide)
  have h11_6 : K 23328 432 = 0 := by
    rw [hs 23328 432 (by decide) (by decide), h6_11]
  have h7_7 : K 648 648 = 2 := by
    simpa [cTwo] using hc 648 648 (by decide) (by decide) (by decide)
  have h7_8 : K 648 2592 = 1 := by
    simpa [cTwo] using hc 648 2592 (by decide) (by decide) (by decide)
  have h8_7 : K 2592 648 = 1 := by
    rw [hs 2592 648 (by decide) (by decide), h7_8]
  have h7_9 : K 648 3888 = 1 := by
    simpa [cTwo] using hc 648 3888 (by decide) (by decide) (by decide)
  have h9_7 : K 3888 648 = 1 := by
    rw [hs 3888 648 (by decide) (by decide), h7_9]
  have h7_10 : K 648 15552 = 0 := by
    simpa [cTwo] using hc 648 15552 (by decide) (by decide) (by decide)
  have h10_7 : K 15552 648 = 0 := by
    rw [hs 15552 648 (by decide) (by decide), h7_10]
  have h7_11 : K 648 23328 = 0 := by
    simpa [cTwo] using hc 648 23328 (by decide) (by decide) (by decide)
  have h11_7 : K 23328 648 = 0 := by
    rw [hs 23328 648 (by decide) (by decide), h7_11]
  have h8_8 : K 2592 2592 = 2 := by
    simpa [cTwo] using hc 2592 2592 (by decide) (by decide) (by decide)
  have h8_10 : K 2592 15552 = 1 := by
    simpa [cTwo] using hc 2592 15552 (by decide) (by decide) (by decide)
  have h10_8 : K 15552 2592 = 1 := by
    rw [hs 15552 2592 (by decide) (by decide), h8_10]
  have h8_11 : K 2592 23328 = 0 := by
    simpa [cTwo] using hc 2592 23328 (by decide) (by decide) (by decide)
  have h11_8 : K 23328 2592 = 0 := by
    rw [hs 23328 2592 (by decide) (by decide), h8_11]
  have h9_9 : K 3888 3888 = 2 := by
    simpa [cTwo] using hc 3888 3888 (by decide) (by decide) (by decide)
  have h9_10 : K 3888 15552 = 1 := by
    simpa [cTwo] using hc 3888 15552 (by decide) (by decide) (by decide)
  have h10_9 : K 15552 3888 = 1 := by
    rw [hs 15552 3888 (by decide) (by decide), h9_10]
  have h9_11 : K 3888 23328 = 1 := by
    simpa [cTwo] using hc 3888 23328 (by decide) (by decide) (by decide)
  have h11_9 : K 23328 3888 = 1 := by
    rw [hs 23328 3888 (by decide) (by decide), h9_11]
  have h10_10 : K 15552 15552 = 2 := by
    simpa [cTwo] using hc 15552 15552 (by decide) (by decide) (by decide)
  have h11_11 : K 23328 23328 = 2 := by
    simpa [cTwo] using hc 23328 23328 (by decide) (by decide) (by decide)
  simp only [quadratic, sumN, nsTwo, aTwo, bTwo]
  grind

theorem noCompletionTwo (K : Nat → Nat → R)
    (hs : Symmetric K) (hc : Prescribes K cTwo) :
    ¬ PositiveSemidefinite K := by
  intro hp
  have ha := hp 12 nsTwo aTwo positiveTwo
  have hb := hp 12 nsTwo bTwo positiveTwo
  have hsum := identityTwo K hs hc
  grind

/- Exact normalization bridge: the source has variance one and correlations
one-half.  Doubling a PSD kernel remains PSD; the literal half kernels below
double to the integer-valued kernels certified above. -/

theorem sumN_add (n : Nat) (f g : Nat → R) :
    sumN n (fun i => f i + g i) = sumN n f + sumN n g := by
  induction n with
  | zero => simp [sumN]; grind
  | succ n ih => change sumN n (fun i => f i + g i) + (f n + g n) = _
                rw [ih]
                change sumN n f + sumN n g + (f n + g n) =
                  (sumN n f + f n) + (sumN n g + g n)
                grind

theorem quadratic_add (n : Nat) (ns : Nat → Nat) (K L : Nat → Nat → R)
    (x : Nat → R) :
    quadratic n ns (fun a b => K a b + L a b) x =
      quadratic n ns K x + quadratic n ns L x := by
  unfold quadratic
  calc
    _ = sumN n (fun i =>
        sumN n (fun j => x i * K (ns i) (ns j) * x j) +
        sumN n (fun j => x i * L (ns i) (ns j) * x j)) := by
      apply congrArg (sumN n)
      funext i
      rw [← sumN_add]
      apply congrArg (sumN n)
      funext j
      grind
    _ = _ := sumN_add n _ _

theorem positiveSemidefinite_add (K L : Nat → Nat → R)
    (hK : PositiveSemidefinite K) (hL : PositiveSemidefinite L) :
    PositiveSemidefinite (fun a b => K a b + L a b) := by
  intro n ns x hpos
  have ha := hK n ns x hpos
  have hb := hL n ns x hpos
  rw [quadratic_add]
  grind

def halfTwo (h : R) (q : Nat) : R :=
  if q = 1 then 1 else if q = 4 ∨ q = 6 then h else 0

def halfThree (h : R) (q : Nat) : R :=
  if q = 1 then 1 else if q = 4 then -h else if q = 6 ∨ q = 9 then h else 0

theorem halfTwo_double (h : R) (hh : h + h = 1) (q : Nat) :
    halfTwo h q + halfTwo h q = cTwo q := by
  by_cases h1 : q = 1
  · simp [halfTwo, cTwo, h1]; grind
  · by_cases h2 : q = 4 ∨ q = 6
    · simp [halfTwo, cTwo, h1, h2, hh]
    · simp [halfTwo, cTwo, h1, h2]; grind

theorem halfThree_double (h : R) (hh : h + h = 1) (q : Nat) :
    halfThree h q + halfThree h q = cThree q := by
  by_cases h1 : q = 1
  · simp [halfThree, cThree, h1]; grind
  · by_cases h4 : q = 4
    · simp [halfThree, cThree, h1, h4]; grind
    · by_cases h2 : q = 6 ∨ q = 9
      · simp [halfThree, cThree, h1, h4, h2, hh]
      · simp [halfThree, cThree, h1, h4, h2]; grind

theorem noCompletionHalfTwo (h : R) (hh : h + h = 1) (K : Nat → Nat → R)
    (hs : Symmetric K) (hc : Prescribes K (halfTwo h)) :
    ¬ PositiveSemidefinite K := by
  intro hp
  let D := fun a b => K a b + K a b
  have hsD : Symmetric D := by
    intro a b ha hb
    dsimp [D]
    rw [hs a b ha hb]
  have hcD : Prescribes D cTwo := by
    intro a b ha hb hd
    dsimp [D]
    rw [hc a b ha hb hd, halfTwo_double h hh]
  have hpD : PositiveSemidefinite D := positiveSemidefinite_add K K hp hp
  exact noCompletionTwo D hsD hcD hpD

theorem noCompletionHalfThree (h : R) (hh : h + h = 1) (K : Nat → Nat → R)
    (hs : Symmetric K) (hc : Prescribes K (halfThree h)) :
    ¬ PositiveSemidefinite K := by
  intro hp
  let D := fun a b => K a b + K a b
  have hsD : Symmetric D := by
    intro a b ha hb
    dsimp [D]
    rw [hs a b ha hb]
  have hcD : Prescribes D cThree := by
    intro a b ha hb hd
    dsimp [D]
    rw [hc a b ha hb hd, halfThree_double h hh]
  have hpD : PositiveSemidefinite D := positiveSemidefinite_add K K hp hp
  exact noCompletionThree D hsD hcD hpD

section NormalizedField
variable {F : Type v} [Field F] [LE F] [LT F]
  [Std.IsLinearOrder F] [Std.LawfulOrderLT F] [OrderedRing F]

theorem oneHalf_add : (1 / 2 : F) + 1 / 2 = 1 := by
  have hn : (2 : F) ≠ 0 := by grind
  have hm : (1 / 2 : F) * 2 = 1 := Field.div_mul_cancel hn
  grind

/- Literal normalized statement: arbitrary positive-integer kernel, variance
one, prescribed value 1/2 only at quotients 4 and 6, all other nontrivial
integer quotients zero.  All unspecified kernel entries remain quantified. -/
theorem noCompletionNormalizedTwo (K : Nat → Nat → F)
    (hs : Symmetric K) (hc : Prescribes K (halfTwo (1/2))) :
    ¬ PositiveSemidefinite K := by
  exact noCompletionHalfTwo (1/2) oneHalf_add K hs hc

theorem noCompletionNormalizedThree (K : Nat → Nat → F)
    (hs : Symmetric K) (hc : Prescribes K (halfThree (1/2))) :
    ¬ PositiveSemidefinite K := by
  exact noCompletionHalfThree (1/2) oneHalf_add K hs hc

end NormalizedField

#print axioms noCompletionNormalizedTwo
#print axioms noCompletionNormalizedThree

#print axioms identityThree
#print axioms noCompletionThree
#print axioms identityTwo
#print axioms noCompletionTwo

end CovarianceFull19
