import Std

/-! Logical core of the Frobenius intersection and list/set reductions.
The coefficient-membership hypothesis is the algebraic fact obtained from
Frobenius-basis decomposition, not an asserted kernel proof of that fact.
No external algebra library is imported. -/
namespace Agent75Frob

variable {R C K : Type}

-- Representation-independent coefficient membership for an intersection.
def cap (J : K → R → Prop) (x : R) : Prop := ∀ j, J j x

def coefficientIdeal (coeff : C → R → R) (I : R → Prop) (x : R) : Prop :=
  ∀ c, I (coeff c x)

theorem frobeniusIntersection (coeff : C → R → R) (J : K → R → Prop) (x : R) :
    coefficientIdeal coeff (cap J) x ↔ cap (fun j => coefficientIdeal coeff (J j)) x := by
  constructor
  · intro h j c
    exact h c j
  · intro h c j
    exact h j c

-- A factor list whose entries lie in an intersection lies in every component.
theorem factorsInEveryComponent (J : K → R → Prop) (xs : List R)
    (h : ∀ x ∈ xs, cap J x) : ∀ j, ∀ x ∈ xs, J j x := by
  intro j x hx
  exact h x hx j

-- Local/irreducible component estimates imply the global estimate.
-- `prod` is the actual multiplication fold in the intended application.
theorem containmentByComponents (coeff : C → R → R) (J : K → R → Prop)
    (prod : List R → R) (N : Nat)
    (h : ∀ j xs, xs.length = N → (∀ x ∈ xs, J j x) →
      coefficientIdeal coeff (J j) (prod xs))
    (xs : List R) (hlen : xs.length = N) (hx : ∀ x ∈ xs, cap J x) :
    coefficientIdeal coeff (cap J) (prod xs) := by
  apply (frobeniusIntersection coeff J (prod xs)).mpr
  intro j
  exact h j xs hlen (factorsInEveryComponent J xs hx j)

-- The q-Frobenius membership test can be stated independently of the
-- chosen polynomial basis. Here 0 is the coefficient that detects descent.
theorem coefficientDescent (coeff : C → R → R) (c0 : C)
    (I : R → Prop) (pow : R → R) (h0 : ∀ x, coeff c0 (pow x) = x)
    (x : R) (hx : coefficientIdeal coeff I (pow x)) : I x := by
  have hh := hx c0
  rw [h0 x] at hh
  exact hh

-- Strengthened exponent padding: a component estimate at height h≤k
-- is enough at ambient dimension k, provided q≥1.
theorem heightPadding (h k q : Nat) (hh : h ≤ k) :
    h * (q - 1) + 1 ≤ k * (q - 1) + 1 := by
  exact Nat.add_le_add_right (Nat.mul_le_mul_right (q-1) hh) 1

-- The tagging construction uses the finite free A-basis 1,T,...,T^(r-1)
-- of A[T]/(T^r-a). Here the abstract basis-vector encoding is implemented
-- explicitly as a function of its coefficient index.
def tag [OfNat R 0] (i : Nat) (a : R) : Nat → R := fun j => if i = j then a else 0

theorem tagsDistinct [OfNat R 0] (i j : Nat) (a b : R) (hij : i ≠ j)
    (ha : a ≠ 0) : tag i a ≠ tag j b := by
  intro eq
  have hh := congrFun eq i
  simp [tag, Ne.symm hij] at hh
  exact ha hh

theorem tagNonzero [OfNat R 0] (i : Nat) (a : R) (ha : a ≠ 0) :
    tag i a ≠ (fun _ => 0) := by
  intro eq
  have hh := congrFun eq i
  simp [tag] at hh
  exact ha hh

-- Take degree r=n^2+1; the sum of tags 0,...,n-1 is below r.
theorem tagSumBound (n : Nat) : (List.range n).sum < n*n+1 := by
  induction n with
  | zero => simp
  | succ n ih =>
    rw [List.range_succ, List.sum_append]
    simp
    have h : n*n + n ≤ (n+1)*(n+1) := by
      rw [Nat.add_mul, Nat.mul_add]
      omega
    omega

theorem tagsInRange (n i : Nat) (hi : i < n) : i < n*n+1 := by
  have hn : n ≤ n*n := by
    cases n with
    | zero => simp
    | succ n =>
      calc
        n+1 = (n+1)*1 := by simp
        _ ≤ (n+1)*(n+1) := Nat.mul_le_mul_left _ (by omega)
  omega

#print axioms frobeniusIntersection
#print axioms factorsInEveryComponent
#print axioms containmentByComponents
#print axioms coefficientDescent
#print axioms heightPadding
#print axioms tagsDistinct
#print axioms tagNonzero
#print axioms tagSumBound
#print axioms tagsInRange

end Agent75Frob
