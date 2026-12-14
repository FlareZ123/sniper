import Std

set_option linter.unusedSectionVars false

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
  | succ n ih =>
    change sumN n (fun i => f i + g i) + (f n + g n) = _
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


set_option linter.unusedSectionVars false

/-!
Unbounded finite-chain positivity for the two-supported divisibility kernel.
All scalar statements range over arbitrary linearly ordered commutative rings.
The kernel is doubled: c(1)=2, c(4)=c(6)=1, and all other c(q)=0.
-/

namespace ChainPositivity19
open Lean.Grind

variable {R : Type u} [CommRing R] [LE R] [LT R]
  [Std.IsLinearOrder R] [Std.LawfulOrderLT R] [OrderedRing R]

def sumN (n : Nat) (f : Nat → R) : R :=
  match n with
  | 0 => 0
  | k+1 => sumN k f + f k

theorem sumN_zero (f : Nat → R) : sumN 0 f = 0 := rfl
theorem sumN_succ (n : Nat) (f : Nat → R) :
    sumN (n+1) f = sumN n f + f n := rfl

theorem sumN_congr (n : Nat) (f g : Nat → R)
    (h : ∀ i, i < n → f i = g i) : sumN n f = sumN n g := by
  induction n with
  | zero => rfl
  | succ n ih =>
    rw [sumN_succ, sumN_succ, ih (by intro i hi; exact h i (by omega)), h n (by omega)]

theorem sumN_zero_fn (n : Nat) : sumN n (fun _ => (0 : R)) = 0 := by
  induction n with
  | zero => rfl
  | succ n ih => rw [sumN_succ, ih]; grind

theorem sumN_add (n : Nat) (f g : Nat → R) :
    sumN n (fun i => f i + g i) = sumN n f + sumN n g := by
  induction n with
  | zero => simp only [sumN_zero]; grind
  | succ n ih => simp only [sumN_succ, ih]; grind

theorem sumN_mul (n : Nat) (a : R) (f : Nat → R) :
    sumN n (fun i => a * f i) = a * sumN n f := by
  induction n with
  | zero => simp only [sumN_zero]; grind
  | succ n ih => simp only [sumN_succ, ih]; grind

theorem sumN_nonneg (n : Nat) (f : Nat → R)
    (h : ∀ i, i < n → 0 ≤ f i) : 0 ≤ sumN n f := by
  induction n with
  | zero => exact Std.le_refl 0
  | succ n ih =>
    have ha := ih (by intro i hi; exact h i (by omega))
    have hb := h n (by omega)
    rw [sumN_succ]
    grind

theorem sumN_mono (n : Nat) (f g : Nat → R)
    (h : ∀ i, i < n → f i ≤ g i) : sumN n f ≤ sumN n g := by
  induction n with
  | zero => exact Std.le_refl 0
  | succ n ih =>
    have ha := ih (by intro i hi; exact h i (by omega))
    have hb := h n (by omega)
    simp only [sumN_succ]
    grind

theorem sumN_swap (n m : Nat) (f : Nat → Nat → R) :
    sumN n (fun i => sumN m (fun j => f i j)) =
      sumN m (fun j => sumN n (fun i => f i j)) := by
  induction n with
  | zero => simp only [sumN_zero, sumN_zero_fn]
  | succ n ih =>
    simp only [sumN_succ]
    rw [sumN_add, ih]

theorem sumN_unique_le (n : Nat) (p : Nat → Bool) (v : R)
    (hv : 0 ≤ v)
    (hu : ∀ i, i < n → ∀ j, j < n → p i = true → p j = true → i = j) :
    sumN n (fun i => if p i then v else 0) ≤ v := by
  induction n with
  | zero => exact hv
  | succ n ih =>
    have hprev : ∀ i, i < n → ∀ j, j < n → p i = true → p j = true → i = j := by
      intro i hi j hj hpi hpj
      exact hu i (by omega) j (by omega) hpi hpj
    by_cases hn : p n = true
    · have hzero : sumN n (fun i => if p i then v else 0) = 0 := by
        calc
          _ = sumN n (fun _ => (0 : R)) := by
            apply sumN_congr
            intro i hi
            have hpi : p i = false := by
              cases hval : p i with
              | false => rfl
              | true =>
                have heq := hu i (by omega) n (by omega) hval hn
                omega
            simp [hpi]
          _ = 0 := sumN_zero_fn n
      rw [sumN_succ, hzero]
      simp [hn] <;> grind
    · have hh := ih hprev
      rw [sumN_succ]
      simp [hn]
      grind

def sum2 (n : Nat) (f : Nat → Nat → R) : R :=
  sumN n (fun i => sumN n (fun j => f i j))

theorem sum2_congr (n : Nat) (f g : Nat → Nat → R)
    (h : ∀ i, i < n → ∀ j, j < n → f i j = g i j) : sum2 n f = sum2 n g := by
  apply sumN_congr
  intro i hi
  apply sumN_congr
  intro j hj
  exact h i hi j hj

theorem sum2_add (n : Nat) (f g : Nat → Nat → R) :
    sum2 n (fun i j => f i j + g i j) = sum2 n f + sum2 n g := by
  simp only [sum2, sumN_add]

theorem sum2_mul (n : Nat) (a : R) (f : Nat → Nat → R) :
    sum2 n (fun i j => a * f i j) = a * sum2 n f := by
  simp only [sum2, sumN_mul]

theorem sum2_nonneg (n : Nat) (f : Nat → Nat → R)
    (h : ∀ i, i < n → ∀ j, j < n → 0 ≤ f i j) : 0 ≤ sum2 n f := by
  apply sumN_nonneg
  intro i hi
  apply sumN_nonneg
  intro j hj
  exact h i hi j hj

def rowUnique (n : Nat) (E : Nat → Nat → Bool) : Prop :=
  ∀ i, i < n → ∀ j, j < n → ∀ k, k < n →
    E i j = true → E i k = true → j = k

def colUnique (n : Nat) (E : Nat → Nat → Bool) : Prop :=
  ∀ j, j < n → ∀ i, i < n → ∀ k, k < n →
    E i j = true → E k j = true → i = k

/- A directed graph with at most one incoming and one outgoing edge at every
vertex has a positive semidefinite doubled covariance form.  This includes
every union of paths, without assuming any enumeration of its components. -/
theorem boundedDegree_positive (n : Nat) (E : Nat → Nat → Bool) (x : Nat → R)
    (hr : rowUnique n E) (hc : colUnique n E) :
    0 ≤ 2 * sumN n (fun i => (x i)^2) +
      2 * sum2 n (fun i j => if E i j then x i * x j else 0) := by
  let D := sumN n (fun i => (x i)^2)
  let S := sum2 n (fun i j => if E i j then (x i)^2 else 0)
  let T := sum2 n (fun i j => if E i j then (x j)^2 else 0)
  let B := sum2 n (fun i j => if E i j then x i * x j else 0)
  let A := sum2 n (fun i j => if E i j then (x i + x j)^2 else 0)
  have hs : S ≤ D := by
    apply sumN_mono
    intro i hi
    apply sumN_unique_le
    · exact OrderedRing.sq_nonneg
    · intro j hj k hk he1 he2
      exact hr i hi j hj k hk he1 he2
  have ht : T ≤ D := by
    change sumN n (fun i => sumN n (fun j => if E i j then (x j)^2 else 0)) ≤ D
    rw [sumN_swap]
    apply sumN_mono
    intro j hj
    apply sumN_unique_le
    · exact OrderedRing.sq_nonneg
    · intro i hi k hk he1 he2
      exact hc j hj i hi k hk he1 he2
  have ha : 0 ≤ A := by
    apply sum2_nonneg
    intro i hi j hj
    cases E i j with
    | false => exact Std.le_refl 0
    | true => exact OrderedRing.sq_nonneg
  have hab : A = S + T + 2 * B := by
    change sum2 n (fun i j => if E i j then (x i + x j)^2 else 0) =
      sum2 n (fun i j => if E i j then (x i)^2 else 0) +
      sum2 n (fun i j => if E i j then (x j)^2 else 0) +
      2 * sum2 n (fun i j => if E i j then x i * x j else 0)
    rw [← sum2_add, ← sum2_mul, ← sum2_add]
    apply sum2_congr
    intro i hi j hj
    cases E i j <;> simp only [Bool.false_eq_true, if_false, if_true]
    all_goals grind
  change 0 ≤ 2 * D + 2 * B
  grind

/- Literal arithmetic edge relation, avoiding an assumed prime-factor rank. -/
def quotientEdge (a b : Nat) : Bool := decide (b = 4*a ∨ b = 6*a)

def StrictDivisibilityChain (n : Nat) (ns : Nat → Nat) : Prop :=
  (∀ i, i < n → 0 < ns i) ∧
  (∀ i, i < n → ∀ j, j < n → i < j → ns i < ns j ∧ ns i ∣ ns j)

theorem quotientEdge_iff (a b : Nat) :
    quotientEdge a b = true ↔ b = 4*a ∨ b = 6*a := by
  simp [quotientEdge]

theorem chain_injective (n : Nat) (ns : Nat → Nat)
    (h : StrictDivisibilityChain n ns)
    (i j : Nat) (hi : i < n) (hj : j < n) (he : ns i = ns j) : i = j := by
  by_cases hij : i < j
  · have hh := (h.2 i hi j hj hij).1
    omega
  · by_cases hji : j < i
    · have hh := (h.2 j hj i hi hji).1
      omega
    · omega

theorem four_six_incomparable (a : Nat) (ha : 0 < a) :
    ¬ (4*a ∣ 6*a) ∧ ¬ (6*a ∣ 4*a) := by
  constructor
  · intro h
    have hh : 4 ∣ 6 := Nat.dvd_of_mul_dvd_mul_right ha h
    omega
  · intro h
    have hh : 6 ∣ 4 := Nat.dvd_of_mul_dvd_mul_right ha h
    omega

theorem chain_comparable (n : Nat) (ns : Nat → Nat)
    (h : StrictDivisibilityChain n ns) (i j : Nat) (hi : i < n) (hj : j < n) :
    ns i ∣ ns j ∨ ns j ∣ ns i := by
  by_cases hij : i < j
  · exact Or.inl (h.2 i hi j hj hij).2
  · by_cases hji : j < i
    · exact Or.inr (h.2 j hj i hi hji).2
    · have he : i = j := by omega
      subst j
      exact Or.inl (Nat.dvd_refl _)

theorem chain_outgoing_unique (n : Nat) (ns : Nat → Nat)
    (h : StrictDivisibilityChain n ns) :
    rowUnique n (fun i j => quotientEdge (ns i) (ns j)) := by
  intro i hi j hj k hk he1 he2
  have h1 := (quotientEdge_iff _ _).mp he1
  have h2 := (quotientEdge_iff _ _).mp he2
  have ha := h.1 i hi
  have hcomp := chain_comparable n ns h j k hj hk
  have hinc := four_six_incomparable (ns i) ha
  rcases h1 with h1 | h1 <;> rcases h2 with h2 | h2
  · exact chain_injective n ns h j k hj hk (by omega)
  · grind
  · grind
  · exact chain_injective n ns h j k hj hk (by omega)

theorem chain_incoming_unique (n : Nat) (ns : Nat → Nat)
    (h : StrictDivisibilityChain n ns) :
    colUnique n (fun i j => quotientEdge (ns i) (ns j)) := by
  intro j hj i hi k hk he1 he2
  have h1 := (quotientEdge_iff _ _).mp he1
  have h2 := (quotientEdge_iff _ _).mp he2
  have ha := h.1 i hi
  have hb := h.1 k hk
  have hcomp := chain_comparable n ns h i k hi hk
  rcases h1 with h1 | h1 <;> rcases h2 with h2 | h2
  · exact chain_injective n ns h i k hi hk (by omega)
  · have heq : 2 * ns i = 3 * ns k := by omega
    rcases hcomp with hik | hki
    · obtain ⟨t, ht⟩ := hik
      have hcancel : 2 = 3*t := by
        apply Nat.eq_of_mul_eq_mul_left ha
        calc
          ns i * 2 = 2 * ns i := Nat.mul_comm _ _
          _ = 3 * ns k := heq
          _ = ns i * (3*t) := by rw [ht]; simp [Nat.mul_assoc, Nat.mul_left_comm, Nat.mul_comm]
      omega
    · obtain ⟨t, ht⟩ := hki
      have hcancel : 3 = 2*t := by
        apply Nat.eq_of_mul_eq_mul_left hb
        calc
          ns k * 3 = 3 * ns k := Nat.mul_comm _ _
          _ = 2 * ns i := heq.symm
          _ = ns k * (2*t) := by rw [ht]; simp [Nat.mul_assoc, Nat.mul_left_comm, Nat.mul_comm]
      omega
  · have heq : 3 * ns i = 2 * ns k := by omega
    rcases hcomp with hik | hki
    · obtain ⟨t, ht⟩ := hik
      have hcancel : 3 = 2*t := by
        apply Nat.eq_of_mul_eq_mul_left ha
        calc
          ns i * 3 = 3 * ns i := Nat.mul_comm _ _
          _ = 2 * ns k := heq
          _ = ns i * (2*t) := by rw [ht]; simp [Nat.mul_assoc, Nat.mul_left_comm, Nat.mul_comm]
      omega
    · obtain ⟨t, ht⟩ := hki
      have hcancel : 2 = 3*t := by
        apply Nat.eq_of_mul_eq_mul_left hb
        calc
          ns k * 2 = 2 * ns k := Nat.mul_comm _ _
          _ = 3 * ns i := heq.symm
          _ = ns k * (3*t) := by rw [ht]; simp [Nat.mul_assoc, Nat.mul_left_comm, Nat.mul_comm]
      omega
  · exact chain_injective n ns h i k hi hk (by omega)

theorem strictChain_edgeForm_nonnegative (n : Nat) (ns : Nat → Nat)
    (h : StrictDivisibilityChain n ns) (x : Nat → R) :
    0 ≤ 2 * sumN n (fun i => (x i)^2) +
      2 * sum2 n (fun i j => if quotientEdge (ns i) (ns j) then x i*x j else 0) := by
  exact boundedDegree_positive n _ x
    (chain_outgoing_unique n ns h) (chain_incoming_unique n ns h)

def c (q : Nat) : R :=
  if q = 1 then 2 else if q = 4 ∨ q = 6 then 1 else 0

def entry (a b : Nat) : R := c (max a b / min a b)

def chainQuadratic (n : Nat) (ns : Nat → Nat) (x : Nat → R) : R :=
  sum2 n (fun i j => x i * entry (ns i) (ns j) * x j)

theorem entry_symmetric (a b : Nat) : (entry a b : R) = entry b a := by
  simp only [entry, Nat.max_comm, Nat.min_comm]

theorem c_strict_divisor (a b : Nat) (ha : 0 < a) (hab : a < b) (hd : a ∣ b) :
    (c (b / a) : R) = if quotientEdge a b then 1 else 0 := by
  have hm := Nat.mul_div_cancel' hd
  have hnotone : b/a ≠ 1 := by
    intro he
    rw [he] at hm
    omega
  have heq : (b/a = 4 ∨ b/a = 6) ↔ (b = 4*a ∨ b = 6*a) := by
    constructor
    · intro he
      rcases he with he | he <;> rw [he] at hm <;> omega
    · intro he
      rcases he with he | he
      · left
        rw [he]
        exact Nat.mul_div_cancel 4 ha
      · right
        rw [he]
        exact Nat.mul_div_cancel 6 ha
  simp only [c, if_neg hnotone, quotientEdge, decide_eq_true_eq, heq]

theorem edge_not_reverse (a b : Nat) (ha : 0 < a) (hab : a ≤ b) :
    quotientEdge b a = false := by
  simp [quotientEdge]
  omega

theorem chain_entry (n : Nat) (ns : Nat → Nat)
    (h : StrictDivisibilityChain n ns) (i j : Nat) (hi : i < n) (hj : j < n) :
    (entry (ns i) (ns j) : R) =
      (if i=j then 2 else 0) +
      (if quotientEdge (ns i) (ns j) then 1 else 0) +
      (if quotientEdge (ns j) (ns i) then 1 else 0) := by
  by_cases he : i = j
  · subst j
    have hp := h.1 i hi
    have hedge := edge_not_reverse (ns i) (ns i) hp (Nat.le_refl _)
    have hdiv : ns i / ns i = 1 := Nat.div_self hp
    simp [entry, c, hdiv, hedge] <;> grind
  · by_cases hij : i < j
    · have hp := h.1 i hi
      have hlt := (h.2 i hi j hj hij).1
      have hd := (h.2 i hi j hj hij).2
      have hm := c_strict_divisor (R := R) (ns i) (ns j) hp hlt hd
      have hedge := edge_not_reverse (ns i) (ns j) hp (by omega)
      rw [entry, Nat.max_eq_right (by omega), Nat.min_eq_left (by omega), hm]
      simp [he, hedge] <;> grind
    · have hji : j < i := by omega
      have hp := h.1 j hj
      have hlt := (h.2 j hj i hi hji).1
      have hd := (h.2 j hj i hi hji).2
      have hm := c_strict_divisor (R := R) (ns j) (ns i) hp hlt hd
      have hedge := edge_not_reverse (ns j) (ns i) hp (by omega)
      rw [entry, Nat.max_eq_left (by omega), Nat.min_eq_right (by omega), hm]
      simp [he, hedge] <;> grind

theorem sumN_single (n k : Nat) (hk : k < n) (v : R) :
    sumN n (fun i => if i = k then v else 0) = v := by
  induction n with
  | zero => omega
  | succ n ih =>
    by_cases hn : k = n
    · subst k
      have hz : sumN n (fun i => if i=n then v else 0) = 0 := by
        calc
          _ = sumN n (fun _ => (0 : R)) := by
            apply sumN_congr
            intro i hi
            have hne : i ≠ n := by omega
            simp [hne]
          _ = 0 := sumN_zero_fn n
      rw [sumN_succ, hz]
      simp <;> grind
    · have hkn : k < n := by omega
      rw [sumN_succ, ih hkn]
      have hnk : n ≠ k := by omega
      simp [hnk] <;> grind

theorem sum2_diagonal (n : Nat) (f : Nat → R) :
    sum2 n (fun i j => if j=i then f i else 0) = sumN n f := by
  apply sumN_congr
  intro i hi
  exact sumN_single n i hi (f i)

theorem sum2_reverse (n : Nat) (E : Nat → Nat → Bool) (x : Nat → R) :
    sum2 n (fun i j => if E j i then x i*x j else 0) =
      sum2 n (fun i j => if E i j then x i*x j else 0) := by
  unfold sum2
  rw [sumN_swap]
  apply sumN_congr
  intro i hi
  apply sumN_congr
  intro j hj
  by_cases he : E i j = true <;> simp [he] <;> grind

theorem strictChain_quadratic_identity (n : Nat) (ns : Nat → Nat)
    (h : StrictDivisibilityChain n ns) (x : Nat → R) :
    chainQuadratic n ns x = 2 * sumN n (fun i => (x i)^2) +
      2 * sum2 n (fun i j => if quotientEdge (ns i) (ns j) then x i*x j else 0) := by
  have hp : chainQuadratic n ns x =
      sum2 n (fun i j =>
        (if j=i then 2*(x i)^2 else 0) +
        (if quotientEdge (ns i) (ns j) then x i*x j else 0) +
        (if quotientEdge (ns j) (ns i) then x i*x j else 0)) := by
    apply sum2_congr
    intro i hi j hj
    have he := chain_entry (R := R) n ns h i j hi hj
    rw [he]
    by_cases hij : i=j
    · subst j
      cases quotientEdge (ns i) (ns i) <;> simp <;> grind
    · have hji : j ≠ i := by omega
      cases quotientEdge (ns i) (ns j) <;> cases quotientEdge (ns j) (ns i) <;>
        simp [hij, hji] <;> grind
  rw [hp, sum2_add, sum2_add, sum2_diagonal, sumN_mul, sum2_reverse]
  grind

/- Main all-size literal strict-chain theorem.  It quantifies over the
integer indices, length, divisibility relations and all scalar test vectors. -/
theorem strictChain_positiveSemidefinite (n : Nat) (ns : Nat → Nat)
    (h : StrictDivisibilityChain n ns) (x : Nat → R) :
    0 ≤ chainQuadratic n ns x := by
  rw [strictChain_quadratic_identity n ns h x]
  exact strictChain_edgeForm_nonnegative n ns h x

#print axioms boundedDegree_positive
#print axioms chain_outgoing_unique
#print axioms chain_incoming_unique
#print axioms strictChain_edgeForm_nonnegative
#print axioms strictChain_quadratic_identity
#print axioms strictChain_positiveSemidefinite

/- Repeated integer indices are handled by exact fiber aggregation.  No
injectivity or ordering is assumed in the main family theorem. -/

def indexBound (n : Nat) (ns : Nat → Nat) : Nat :=
  match n with
  | 0 => 0
  | k+1 => indexBound k ns + ns k + 1

theorem index_lt_bound (n : Nat) (ns : Nat → Nat) (i : Nat) (hi : i < n) :
    ns i < indexBound n ns := by
  induction n with
  | zero => omega
  | succ n ih =>
    simp only [indexBound]
    by_cases he : i = n
    · subst i; omega
    · have hprev := ih (by omega)
      omega

def present (n : Nat) (ns : Nat → Nat) (a : Nat) : Bool :=
  match n with
  | 0 => false
  | k+1 => present k ns a || decide (ns k = a)

theorem present_iff (n : Nat) (ns : Nat → Nat) (a : Nat) :
    present n ns a = true ↔ ∃ i, i < n ∧ ns i = a := by
  induction n with
  | zero => simp [present]
  | succ n ih =>
    simp only [present, Bool.or_eq_true, decide_eq_true_eq, ih]
    constructor
    · intro h
      rcases h with ⟨i, hi, he⟩ | he
      · exact ⟨i, by omega, he⟩
      · exact ⟨n, by omega, he⟩
    · rintro ⟨i, hi, he⟩
      by_cases hin : i = n
      · subst i; exact Or.inr he
      · exact Or.inl ⟨i, by omega, he⟩

def fiberWeight (n : Nat) (ns : Nat → Nat) (x : Nat → R) (a : Nat) : R :=
  sumN n (fun i => if ns i = a then x i else 0)

theorem fiberWeight_absent (n : Nat) (ns : Nat → Nat) (x : Nat → R)
    (a : Nat) (ha : present n ns a = false) : fiberWeight n ns x a = 0 := by
  unfold fiberWeight
  calc
    _ = sumN n (fun _ => (0 : R)) := by
      apply sumN_congr
      intro i hi
      have hne : ns i ≠ a := by
        intro he
        have ht := (present_iff n ns a).mpr ⟨i, hi, he⟩
        simp [ha] at ht
      simp [hne]
    _ = 0 := sumN_zero_fn n

theorem sumN_mul_right (n : Nat) (f : Nat → R) (a : R) :
    sumN n (fun i => f i * a) = sumN n f * a := by
  induction n with
  | zero => simp only [sumN_zero]; grind
  | succ n ih => simp only [sumN_succ, ih]; grind

theorem sumN_fibers (n m : Nat) (ns : Nat → Nat) (x f : Nat → R)
    (hb : ∀ i, i < n → ns i < m) :
    sumN m (fun a => fiberWeight n ns x a * f a) =
      sumN n (fun i => x i * f (ns i)) := by
  calc
    _ = sumN m (fun a => sumN n (fun i =>
        if ns i = a then x i * f a else 0)) := by
      apply sumN_congr
      intro a ha
      unfold fiberWeight
      rw [← sumN_mul_right]
      apply sumN_congr
      intro i hi
      by_cases he : ns i = a <;> simp [he] <;> grind
    _ = sumN n (fun i => sumN m (fun a =>
        if ns i = a then x i * f a else 0)) := sumN_swap _ _ _
    _ = _ := by
      apply sumN_congr
      intro i hi
      calc
        _ = sumN m (fun a => if a = ns i then x i * f (ns i) else 0) := by
          apply sumN_congr
          intro a ha
          by_cases he : a = ns i
          · subst a; simp
          · have hrev : ns i ≠ a := Ne.symm he
            simp [he, hrev]
        _ = _ := sumN_single m (ns i) (hb i hi) _

theorem quadratic_fibers (n m : Nat) (ns : Nat → Nat) (x : Nat → R)
    (K : Nat → Nat → R) (hb : ∀ i, i < n → ns i < m) :
    sum2 m (fun a b => fiberWeight n ns x a * K a b * fiberWeight n ns x b) =
      sum2 n (fun i j => x i * K (ns i) (ns j) * x j) := by
  unfold sum2
  calc
    _ = sumN m (fun a => fiberWeight n ns x a *
        sumN n (fun j => K a (ns j) * x j)) := by
      apply sumN_congr
      intro a ha
      calc
        _ = sumN m (fun b => fiberWeight n ns x b *
            (fiberWeight n ns x a * K a b)) := by
          apply sumN_congr
          intro b hb'
          grind
        _ = sumN n (fun j => x j * (fiberWeight n ns x a * K a (ns j))) :=
          sumN_fibers n m ns x _ hb
        _ = sumN n (fun j => fiberWeight n ns x a * (K a (ns j) * x j)) := by
          apply sumN_congr
          intro j hj
          grind
        _ = _ := sumN_mul n _ _
    _ = sumN n (fun i => x i * sumN n (fun j => K (ns i) (ns j) * x j)) :=
      sumN_fibers n m ns x _ hb
    _ = _ := by
      apply sumN_congr
      intro i hi
      rw [← sumN_mul]
      apply sumN_congr
      intro j hj
      grind

def ComparableFamily (n : Nat) (ns : Nat → Nat) : Prop :=
  (∀ i, i < n → 0 < ns i) ∧
  (∀ i, i < n → ∀ j, j < n → ns i ∣ ns j ∨ ns j ∣ ns i)

theorem present_positive (n : Nat) (ns : Nat → Nat) (h : ComparableFamily n ns)
    (a : Nat) (ha : present n ns a = true) : 0 < a := by
  obtain ⟨i, hi, he⟩ := (present_iff n ns a).mp ha
  rw [← he]
  exact h.1 i hi

theorem present_comparable (n : Nat) (ns : Nat → Nat) (h : ComparableFamily n ns)
    (a b : Nat) (ha : present n ns a = true) (hb : present n ns b = true) :
    a ∣ b ∨ b ∣ a := by
  obtain ⟨i, hi, he⟩ := (present_iff n ns a).mp ha
  obtain ⟨j, hj, hf⟩ := (present_iff n ns b).mp hb
  rw [← he, ← hf]
  exact h.2 i hi j hj

def supportedEdge (n : Nat) (ns : Nat → Nat) (a b : Nat) : Bool :=
  present n ns a && (present n ns b && quotientEdge a b)

theorem supportedEdge_iff (n : Nat) (ns : Nat → Nat) (a b : Nat) :
    supportedEdge n ns a b = true ↔
      present n ns a = true ∧ present n ns b = true ∧
      (b = 4*a ∨ b = 6*a) := by
  simp [supportedEdge, quotientEdge]

theorem supported_outgoing_unique (n m : Nat) (ns : Nat → Nat)
    (h : ComparableFamily n ns) : rowUnique m (supportedEdge n ns) := by
  intro a ha b hb d hd he1 he2
  obtain ⟨hpa, hpb, h1⟩ := (supportedEdge_iff n ns a b).mp he1
  obtain ⟨_, hpd, h2⟩ := (supportedEdge_iff n ns a d).mp he2
  have hp := present_positive n ns h a hpa
  have hc := present_comparable n ns h b d hpb hpd
  have hi := four_six_incomparable a hp
  rcases h1 with h1 | h1 <;> rcases h2 with h2 | h2
  · omega
  · grind
  · grind
  · omega

theorem supported_incoming_unique (n m : Nat) (ns : Nat → Nat)
    (h : ComparableFamily n ns) : colUnique m (supportedEdge n ns) := by
  intro b hb a ha d hd he1 he2
  obtain ⟨hpa, hpb, h1⟩ := (supportedEdge_iff n ns a b).mp he1
  obtain ⟨hpd, _, h2⟩ := (supportedEdge_iff n ns d b).mp he2
  have hp := present_positive n ns h a hpa
  have hq := present_positive n ns h d hpd
  have hc := present_comparable n ns h a d hpa hpd
  rcases h1 with h1 | h1 <;> rcases h2 with h2 | h2
  · omega
  · have heq : 2*a = 3*d := by omega
    rcases hc with had | hda
    · obtain ⟨t, ht⟩ := had
      have hcancel : 2 = 3*t := by
        apply Nat.eq_of_mul_eq_mul_left hp
        calc
          a*2 = 2*a := Nat.mul_comm _ _
          _ = 3*d := heq
          _ = a*(3*t) := by rw [ht]; simp [Nat.mul_assoc, Nat.mul_left_comm, Nat.mul_comm]
      omega
    · obtain ⟨t, ht⟩ := hda
      have hcancel : 3 = 2*t := by
        apply Nat.eq_of_mul_eq_mul_left hq
        calc
          d*3 = 3*d := Nat.mul_comm _ _
          _ = 2*a := heq.symm
          _ = d*(2*t) := by rw [ht]; simp [Nat.mul_assoc, Nat.mul_left_comm, Nat.mul_comm]
      omega
  · have heq : 3*a = 2*d := by omega
    rcases hc with had | hda
    · obtain ⟨t, ht⟩ := had
      have hcancel : 3 = 2*t := by
        apply Nat.eq_of_mul_eq_mul_left hp
        calc
          a*3 = 3*a := Nat.mul_comm _ _
          _ = 2*d := heq
          _ = a*(2*t) := by rw [ht]; simp [Nat.mul_assoc, Nat.mul_left_comm, Nat.mul_comm]
      omega
    · obtain ⟨t, ht⟩ := hda
      have hcancel : 2 = 3*t := by
        apply Nat.eq_of_mul_eq_mul_left hq
        calc
          d*2 = 2*d := Nat.mul_comm _ _
          _ = 3*a := heq.symm
          _ = d*(3*t) := by rw [ht]; simp [Nat.mul_assoc, Nat.mul_left_comm, Nat.mul_comm]
      omega
  · omega

theorem comparable_entry (a b : Nat) (ha : 0 < a) (hb : 0 < b)
    (hc : a ∣ b ∨ b ∣ a) :
    (entry a b : R) = (if a=b then 2 else 0) +
      (if quotientEdge a b then 1 else 0) + (if quotientEdge b a then 1 else 0) := by
  by_cases he : a = b
  · subst b
    have hedge := edge_not_reverse a a ha (Nat.le_refl _)
    have hdiv : a/a = 1 := Nat.div_self ha
    simp [entry, c, hdiv, hedge] <;> grind
  · by_cases hab : a < b
    · have hd : a ∣ b := by
        rcases hc with hd | hd
        · exact hd
        · have hh := Nat.le_of_dvd ha hd
          omega
      have hm := c_strict_divisor (R := R) a b ha hab hd
      have hedge := edge_not_reverse a b ha (by omega)
      rw [entry, Nat.max_eq_right (by omega), Nat.min_eq_left (by omega), hm]
      simp [he, hedge] <;> grind
    · have hba : b < a := by omega
      have hd : b ∣ a := by
        rcases hc with hd | hd
        · have hh := Nat.le_of_dvd hb hd
          omega
        · exact hd
      have hm := c_strict_divisor (R := R) b a hb hba hd
      have hedge := edge_not_reverse b a hb (by omega)
      rw [entry, Nat.max_eq_left (by omega), Nat.min_eq_right (by omega), hm]
      simp [he, hedge] <;> grind

theorem supported_entry_product (n : Nat) (ns : Nat → Nat)
    (h : ComparableFamily n ns) (x : Nat → R) (a b : Nat) :
    fiberWeight n ns x a * entry a b * fiberWeight n ns x b =
      (if b=a then 2*(fiberWeight n ns x a)^2 else 0) +
      (if supportedEdge n ns a b then fiberWeight n ns x a * fiberWeight n ns x b else 0) +
      (if supportedEdge n ns b a then fiberWeight n ns x a * fiberWeight n ns x b else 0) := by
  cases hpa : present n ns a with
  | false =>
    have hw := fiberWeight_absent n ns x a hpa
    simp [hw, supportedEdge, hpa] <;> grind
  | true =>
    cases hpb : present n ns b with
    | false =>
      have hw := fiberWeight_absent n ns x b hpb
      have hne : b ≠ a := by intro he; subst b; simp [hpa] at hpb
      simp [hw, supportedEdge, hpb, hne] <;> grind
    | true =>
      have he := comparable_entry (R := R) a b (present_positive n ns h a hpa)
        (present_positive n ns h b hpb) (present_comparable n ns h a b hpa hpb)
      rw [he]
      simp only [supportedEdge, hpa, hpb, Bool.true_and]
      by_cases hab : a = b
      · subst b
        cases quotientEdge a a <;> simp <;> grind
      · have hba : b ≠ a := Ne.symm hab
        cases quotientEdge a b <;> cases quotientEdge b a <;> simp [hab, hba] <;> grind

theorem family_quadratic_identity (n m : Nat) (ns : Nat → Nat)
    (h : ComparableFamily n ns) (x : Nat → R)
    (hb : ∀ i, i < n → ns i < m) :
    chainQuadratic n ns x =
      2 * sumN m (fun a => (fiberWeight n ns x a)^2) +
      2 * sum2 m (fun a b => if supportedEdge n ns a b then
        fiberWeight n ns x a * fiberWeight n ns x b else 0) := by
  have hq := quadratic_fibers n m ns x (fun a b => (entry a b : R)) hb
  change _ = chainQuadratic n ns x at hq
  rw [← hq]
  have he : sum2 m (fun a b => fiberWeight n ns x a * entry a b * fiberWeight n ns x b) =
      sum2 m (fun a b =>
        (if b=a then 2*(fiberWeight n ns x a)^2 else 0) +
        (if supportedEdge n ns a b then fiberWeight n ns x a * fiberWeight n ns x b else 0) +
        (if supportedEdge n ns b a then fiberWeight n ns x a * fiberWeight n ns x b else 0)) := by
    apply sum2_congr
    intro a ha b hb'
    exact supported_entry_product n ns h x a b
  rw [he, sum2_add, sum2_add, sum2_diagonal, sumN_mul, sum2_reverse]
  grind

/- Main all-size literal theorem, including repeated indices and any order. -/
theorem comparableFamily_positiveSemidefinite (n : Nat) (ns : Nat → Nat)
    (h : ComparableFamily n ns) (x : Nat → R) : 0 ≤ chainQuadratic n ns x := by
  rw [family_quadratic_identity n (indexBound n ns) ns h x
    (fun i hi => index_lt_bound n ns i hi)]
  exact boundedDegree_positive (indexBound n ns) (supportedEdge n ns) (fiberWeight n ns x)
    (supported_outgoing_unique n _ ns h) (supported_incoming_unique n _ ns h)

def DivisibilityChain (n : Nat) (ns : Nat → Nat) : Prop :=
  (∀ i, i < n → 0 < ns i) ∧
  (∀ i, i < n → ∀ j, j < n → i < j → ns i ∣ ns j)

theorem chain_comparableFamily (n : Nat) (ns : Nat → Nat)
    (h : DivisibilityChain n ns) : ComparableFamily n ns := by
  constructor
  · exact h.1
  · intro i hi j hj
    by_cases hij : i < j
    · exact Or.inl (h.2 i hi j hj hij)
    · by_cases hji : j < i
      · exact Or.inr (h.2 j hj i hi hji)
      · have he : i = j := by omega
        subst j
        exact Or.inl (Nat.dvd_refl _)

theorem chain_positiveSemidefinite (n : Nat) (ns : Nat → Nat)
    (h : DivisibilityChain n ns) (x : Nat → R) : 0 ≤ chainQuadratic n ns x :=
  comparableFamily_positiveSemidefinite n ns (chain_comparableFamily n ns h) x

theorem adjacent_implies_chain (n : Nat) (ns : Nat → Nat)
    (hpos : ∀ i, i < n → 0 < ns i)
    (hadj : ∀ i, i+1 < n → ns i ∣ ns (i+1)) : DivisibilityChain n ns := by
  have hall : ∀ j, j < n → ∀ i, i ≤ j → ns i ∣ ns j := by
    intro j
    induction j with
    | zero =>
      intro hj i hij
      have he : i = 0 := by omega
      subst i
      exact Nat.dvd_refl _
    | succ j ih =>
      intro hj i hij
      by_cases he : i = j+1
      · subst i
        exact Nat.dvd_refl _
      · have hp := ih (by omega) i (by omega)
        exact Nat.dvd_trans hp (hadj j hj)
  refine ⟨hpos, ?_⟩
  intro i hi j hj hij
  exact hall j hj i (by omega)

section NormalizedField
variable {F : Type v} [Field F] [LE F] [LT F]
  [Std.IsLinearOrder F] [Std.LawfulOrderLT F] [OrderedRing F]

def normalizedC (q : Nat) : F :=
  if q = 1 then 1 else if q = 4 ∨ q = 6 then 1/2 else 0

def normalizedEntry (a b : Nat) : F := normalizedC (max a b / min a b)

def normalizedQuadratic (n : Nat) (ns : Nat → Nat) (x : Nat → F) : F :=
  sum2 n (fun i j => x i * normalizedEntry (ns i) (ns j) * x j)

theorem normalizedC_double (q : Nat) : normalizedC q + normalizedC q = (c q : F) := by
  have hn : (2 : F) ≠ 0 := by grind
  have hm : (1 / 2 : F) * 2 = 1 := Field.div_mul_cancel hn
  have hh : (1 / 2 : F) + 1 / 2 = 1 := by grind
  by_cases h1 : q = 1
  · simp [normalizedC, c, h1]; grind
  · by_cases h2 : q = 4 ∨ q = 6
    · simp [normalizedC, c, h1, h2, hh]
    · simp [normalizedC, c, h1, h2]; grind

theorem normalizedQuadratic_double (n : Nat) (ns : Nat → Nat) (x : Nat → F) :
    normalizedQuadratic n ns x + normalizedQuadratic n ns x = chainQuadratic n ns x := by
  unfold normalizedQuadratic chainQuadratic
  rw [← sum2_add]
  apply sum2_congr
  intro i hi j hj
  have he := normalizedC_double (F := F) (max (ns i) (ns j) / min (ns i) (ns j))
  change normalizedEntry (ns i) (ns j) + normalizedEntry (ns i) (ns j) =
    (entry (ns i) (ns j) : F) at he
  grind

theorem comparableFamily_normalized_positiveSemidefinite (n : Nat) (ns : Nat → Nat)
    (h : ComparableFamily n ns) (x : Nat → F) : 0 ≤ normalizedQuadratic n ns x := by
  have hp := comparableFamily_positiveSemidefinite n ns h x
  have hd := normalizedQuadratic_double n ns x
  grind

theorem chain_normalized_positiveSemidefinite (n : Nat) (ns : Nat → Nat)
    (h : DivisibilityChain n ns) (x : Nat → F) : 0 ≤ normalizedQuadratic n ns x :=
  comparableFamily_normalized_positiveSemidefinite n ns (chain_comparableFamily n ns h) x

theorem adjacentChain_normalized_positiveSemidefinite (n : Nat) (ns : Nat → Nat)
    (hpos : ∀ i, i < n → 0 < ns i)
    (hadj : ∀ i, i+1 < n → ns i ∣ ns (i+1))
    (x : Nat → F) : 0 ≤ normalizedQuadratic n ns x :=
  chain_normalized_positiveSemidefinite n ns (adjacent_implies_chain n ns hpos hadj) x

end NormalizedField

#print axioms comparableFamily_positiveSemidefinite
#print axioms chain_positiveSemidefinite
#print axioms comparableFamily_normalized_positiveSemidefinite
#print axioms chain_normalized_positiveSemidefinite
#print axioms adjacentChain_normalized_positiveSemidefinite

end ChainPositivity19


namespace CovarianceCounterexample19
open Lean.Grind

variable {F : Type u} [Field F] [LE F] [LT F]
  [Std.IsLinearOrder F] [Std.LawfulOrderLT F] [OrderedRing F]

/- This is the literal source chain test on positive integers.  Repeated
indices are permitted.  Every vector of scalar coefficients is quantified. -/
def ChainPositive (c : Nat → F) : Prop :=
  ∀ (n : Nat) (ns : Nat → Nat),
    (∀ i, i < n → 0 < ns i) →
    (∀ i, i+1 < n → ns i ∣ ns (i+1)) →
    ∀ x : Nat → F,
      0 ≤ CovarianceFull19.sumN n (fun i => CovarianceFull19.sumN n
        (fun j => x i * c (max (ns i) (ns j) / min (ns i) (ns j)) * x j))

/- Every unspecified entry of a putative completion is existentially
quantified, including all pairs of incomparable positive integers. -/
def HasPSDCompletion (c : Nat → F) : Prop :=
  ∃ K : Nat → Nat → F,
    (∀ a b, 0 < a → 0 < b → K a b = K b a) ∧
    (∀ a b, 0 < a → 0 < b → a ∣ b → K a b = c (b/a)) ∧
    (∀ (n : Nat) (ns : Nat → Nat) (x : Nat → F),
      (∀ i, i < n → 0 < ns i) →
      0 ≤ CovarianceFull19.sumN n (fun i => CovarianceFull19.sumN n
        (fun j => x i * K (ns i) (ns j) * x j)))

theorem sumN_same (n : Nat) (f : Nat → F) :
    CovarianceFull19.sumN n f = ChainPositivity19.sumN n f := by
  induction n with
  | zero => rfl
  | succ n ih =>
    change CovarianceFull19.sumN n f + f n = ChainPositivity19.sumN n f + f n
    rw [ih]

/- Both obligations for one explicit, normalized sequence in one theorem:
all finite chain tests pass, yet no positive semidefinite completion exists.
Only the linearly ordered field laws appear as scalar hypotheses. -/
theorem twoSupportCounterexample :
    ∃ c : Nat → F,
      (∀ q, c q = if q = 1 then 1 else if q = 4 ∨ q = 6 then 1/2 else 0) ∧
      ChainPositive c ∧ ¬ HasPSDCompletion c := by
  refine ⟨ChainPositivity19.normalizedC, ?_, ?_, ?_⟩
  · intro q
    rfl
  · intro n ns hpos hchain x
    simp only [sumN_same]
    exact ChainPositivity19.adjacentChain_normalized_positiveSemidefinite n ns hpos hchain x
  · rintro ⟨K, hs, hc, hp⟩
    exact CovarianceFull19.noCompletionNormalizedTwo K hs hc hp

#print axioms twoSupportCounterexample

end CovarianceCounterexample19
