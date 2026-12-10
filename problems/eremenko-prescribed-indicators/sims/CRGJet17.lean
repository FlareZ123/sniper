import Std

namespace CRGJet17
open Lean.Grind
universe u
variable {R : Type u} [CommRing R]

-- Determinant by first-row Laplace expansion, using the finite initial square.
def fsum (f : Nat → R) : Nat → R
  | 0 => 0
  | n+1 => fsum f n + f n

def minor (A : Nat → Nat → R) (j : Nat) : Nat → Nat → R :=
  fun r c => A (r+1) (if c < j then c else c+1)

def det (A : Nat → Nat → R) : Nat → R
  | 0 => 1
  | n+1 => fsum (fun j => (if j % 2 = 0 then 1 else -1) * A 0 j * det (minor A j) n) (n+1)

def diagProd (A : Nat → Nat → R) : Nat → R
  | 0 => 1
  | n+1 => A 0 0 * diagProd (fun i j => A (i+1) (j+1)) n

theorem fsum_first (f : Nat → R) (n : Nat)
    (h : ∀ j, 0 < j → j ≤ n → f j = 0) : fsum f (n+1) = f 0 := by
  induction n with
  | zero => simp only [fsum]; grind
  | succ n ih =>
    rw [fsum, ih (fun j hj hle => h j hj (by omega)), h (n+1) (by omega) (by omega), Semiring.add_zero]

def Lower (A : Nat → Nat → R) (n : Nat) : Prop :=
  ∀ i j, i < j → j < n → A i j = 0

theorem triangular_det (A : Nat → Nat → R) (n : Nat) (h : Lower A n) :
    det A n = diagProd A n := by
  induction n generalizing A with
  | zero => rfl
  | succ n ih =>
    unfold det diagProd
    rw [fsum_first]
    · have hminor : Lower (minor A 0) n := by
        intro i j hij hj
        simp [minor]
        exact h (i+1) (j+1) (by omega) (by omega)
      rw [ih (minor A 0) hminor]
      have heq : minor A 0 = (fun i j => A (i+1) (j+1)) := by
        funext i j
        simp [minor]
      rw [heq]
      simp [Semiring.one_mul]
    · intro j hj hle
      rw [h 0 j hj (by omega), Semiring.mul_zero, Semiring.zero_mul]

-- A jet matrix for multiplication by weighted monomials about a point:
-- c_s is the Taylor coefficient of the scalar witness; weights_l include
-- the Gaussian scale and the normalization radius to the -l power.
def jet (c weights : Nat → R) (q l : Nat) : R :=
  if l ≤ q then weights l * c (q-l) else 0

def fprod (f : Nat → R) : Nat → R
  | 0 => 1
  | n+1 => f 0 * fprod (fun i => f (i+1)) n

theorem diag_as_product (A : Nat → Nat → R) (n : Nat) :
    diagProd A n = fprod (fun l => A l l) n := by
  induction n generalizing A with
  | zero => rfl
  | succ n ih => simp only [diagProd, fprod, ih]

theorem fprod_congr (f g : Nat → R) (n : Nat)
    (h : ∀ i, i < n → f i = g i) : fprod f n = fprod g n := by
  induction n generalizing f g with
  | zero => rfl
  | succ n ih =>
    rw [fprod, fprod, h 0 (by omega)]
    rw [ih _ _ (fun i hi => h (i+1) (by omega))]

theorem jet_det (c weights : Nat → R) (n : Nat) :
    det (jet c weights) n = fprod (fun l => weights l * c 0) n := by
  rw [triangular_det _ _ (by intro i j hij _; simp [jet, show ¬ j ≤ i by omega]), diag_as_product]
  apply fprod_congr
  intro i hi
  simp [jet]

theorem product_nonzero (f : Nat → R) (n : Nat) (h1 : (1 : R) ≠ 0)
    (hmul : ∀ a b : R, a ≠ 0 → b ≠ 0 → a*b ≠ 0)
    (h : ∀ i, i < n → f i ≠ 0) : fprod f n ≠ 0 := by
  induction n generalizing f with
  | zero => exact h1
  | succ n ih =>
    exact hmul _ _ (h 0 (by omega)) (ih _ (fun i hi => h (i+1) (by omega)))

theorem jet_nonsingular (c weights : Nat → R) (n : Nat)
    (h1 : (1 : R) ≠ 0) (hmul : ∀ a b : R, a ≠ 0 → b ≠ 0 → a*b ≠ 0)
    (hc : c 0 ≠ 0) (hw : ∀ i, i < n → weights i ≠ 0) :
    det (jet c weights) n ≠ 0 := by
  rw [jet_det]
  exact product_nonzero _ _ h1 hmul (fun i hi => hmul _ _ (hw i hi) hc)

-- The real coefficient sphere has dimension 2k; an e^(-2 eps t) net
-- costs exponent 4k eps t, while m proper complex jets give 2m eps t.
theorem jetNetStrict (n k : Nat) (hk : k ≤ n) :
    4*k < 2*(2*n+2) := by omega

#print axioms triangular_det
#print axioms jet_det
#print axioms jet_nonsingular
#print axioms jetNetStrict
end CRGJet17
