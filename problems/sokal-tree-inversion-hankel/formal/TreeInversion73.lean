import Lean

namespace TreeInversion73

-- A nonzero term of a minor of an upper bidiagonal matrix cannot
-- contain an inversion. The row and column indices need not be consecutive.
theorem bidiagonal_pair (r s c d : Nat) (hr : r < s)
    (hc : r ≤ c ∧ c ≤ r+1) (hd : s ≤ d ∧ d ≤ s+1)
    (hne : c ≠ d) : c < d := by omega

theorem bidiagonal_order {k : Nat} (row col : Fin k → Nat)
    (hr : ∀ i j, i < j → row i < row j)
    (hc : ∀ i, row i ≤ col i ∧ col i ≤ row i+1)
    (hinj : ∀ i j, col i = col j → i = j) :
    ∀ i j, i < j → col i < col j := by
  intro i j hij
  exact bidiagonal_pair (row i) (row j) (col i) (col j) (hr i j hij)
    (hc i) (hc j) (fun h => (Fin.ne_of_lt hij) (hinj i j h))

-- Labeled parking multiplicities give n! times the rational excursion weight.
-- Keep height 0,1,2 only, with weight 1,x,y at the respective destinations.
-- We count directly with multinomial labels, using remaining car count rem.
def choose : Nat → Nat → Nat
  | _, 0 => 1
  | 0, _+1 => 0
  | n+1, k+1 => choose n k + choose n (k+1)

def coeff : Nat → Nat → Nat → Nat → Nat → Nat
  | 0, h, rem, a, b => if h=0 ∧ rem=0 ∧ a=0 ∧ b=0 then 1 else 0
  | l+1, h, rem, a, b =>
    ((List.range (rem+1)).map fun m =>
      if h+m = 0 then 0 else
      match h+m-1 with
      | 0 => choose rem m * coeff l 0 (rem-m) a b
      | 1 => if a=0 then 0 else choose rem m * coeff l 1 (rem-m) (a-1) b
      | 2 => if b=0 then 0 else choose rem m * coeff l 2 (rem-m) a (b-1)
      | _+3 => 0).sum

def moment (n a b : Nat) : Nat := coeff n 0 n a b

-- Exact coefficient of x^a y^b in a product of three labeled moments.
def triple (n1 n2 n3 a b : Nat) : Int :=
  Int.ofNat (((List.range (a+1)).map fun a1 =>
    ((List.range (a-a1+1)).map fun a2 =>
      ((List.range (b+1)).map fun b1 =>
        ((List.range (b-b1+1)).map fun b2 =>
          moment n1 a1 b1 * moment n2 a2 b2 *
            moment n3 (a-a1-a2) (b-b1-b2)).sum).sum).sum).sum)

def shiftedDetCoeff (a b : Nat) : Int :=
  triple 1 3 5 a b + triple 2 4 3 a b + triple 3 2 4 a b
  - triple 3 3 3 a b - triple 2 2 5 a b - triple 1 4 4 a b

-- This is an actual multivariate coefficient counterexample, not a
-- counterexample to the one-variable conjecture: y=x^2 merges terms.
theorem factorial_height_lift_fails : shiftedDetCoeff 1 2 = -16 := by decide

theorem three_products_exact :
    triple 1 3 5 1 2 = 240 ∧ triple 2 4 3 1 2 = 48 ∧
    triple 3 2 4 1 2 = 48 ∧ triple 3 3 3 1 2 = 0 ∧
    triple 2 2 5 1 2 = 160 ∧ triple 1 4 4 1 2 = 192 := by decide

#print axioms bidiagonal_pair
#print axioms bidiagonal_order
#print axioms factorial_height_lift_fails
#print axioms three_products_exact

end TreeInversion73
