import Std.Tactic

namespace HereditaryOrder62

def fact : Nat → Nat
  | 0 => 1
  | n+1 => (n+1)*fact n

def alt : List Nat → Int
  | [] => 0
  | [a] => (a : Int)
  | a::b::cs => (a : Int) - (b : Int) + alt cs

def PairDom : List Nat → Prop
  | [] => True
  | [_] => True
  | a::b::cs => b ≤ a ∧ PairDom cs

theorem pair_alt_nonneg (xs : List Nat) (h : PairDom xs) : 0 ≤ alt xs := by
  cases xs with
  | nil => simp [alt]
  | cons a xs =>
    cases xs with
    | nil => simp [alt]
    | cons b cs =>
      have hp : b ≤ a ∧ PairDom cs := h
      have ih := pair_alt_nonneg cs hp.2
      simp only [alt]
      omega
termination_by xs.length

theorem weighted_face_monotone (n k f g : Nat) (hk : k < n)
    (h : (k+1)*g ≤ (n-k)*f) :
    g * fact (n-k-1) ≤ f * fact (n-k) := by
  have hg : g ≤ (n-k)*f := by
    have hh := Nat.mul_le_mul_right g (Nat.succ_le_succ (Nat.zero_le k))
    simp at hh
    exact Nat.le_trans hh h
  have he : n-k = (n-k-1)+1 := by omega
  have hf : fact (n-k) = (n-k)*fact (n-k-1) := by
    calc
      fact (n-k) = fact ((n-k-1)+1) := congrArg fact he
      _ = ((n-k-1)+1)*fact (n-k-1) := rfl
      _ = (n-k)*fact (n-k-1) := congrArg (fun z => z * fact (n-k-1)) he.symm
  calc
    g * fact (n-k-1) ≤ ((n-k)*f)*fact (n-k-1) := Nat.mul_le_mul_right _ hg
    _ = f * fact (n-k) := by rw [hf]; simp [Nat.mul_assoc, Nat.mul_comm]

theorem saturation_step (base coeff h cap : Int) (hc : 0 ≤ coeff) (hh : h ≤ cap) :
    base-cap*coeff ≤ base-h*coeff := by
  have hm := Int.mul_le_mul_of_nonneg_right hh hc
  omega

-- A nonincreasing sequence of factorial-weighted face counts can be paired
-- into even-minus-odd nonnegative contributions. This lemma makes explicit
-- the all-maximal-link combinatorial positivity used in the paper.
theorem list_pairdom_of_adjacent (xs : List Nat)
    (h : ∀ i (hi : i+1 < xs.length), xs[i+1] ≤ xs[i]'(by omega)) : PairDom xs := by
  cases xs with
  | nil => trivial
  | cons a xs =>
    cases xs with
    | nil => trivial
    | cons b cs =>
      have h0 := h 0 (by simp)
      have h1 : b ≤ a := by simpa using h0
      refine ⟨h1, ?_⟩
      apply list_pairdom_of_adjacent cs
      intro i hi
      have h2 := h (i+2) (by simp; omega)
      simpa using h2
termination_by xs.length

theorem adjacent_alt_nonneg (xs : List Nat)
    (h : ∀ i (hi : i+1 < xs.length), xs[i+1] ≤ xs[i]'(by omega)) : 0 ≤ alt xs :=
  pair_alt_nonneg xs (list_pairdom_of_adjacent xs h)

#print axioms pair_alt_nonneg
#print axioms weighted_face_monotone
#print axioms saturation_step
#print axioms list_pairdom_of_adjacent
#print axioms adjacent_alt_nonneg
end HereditaryOrder62
