import Lean
open Lean.Grind Std
namespace AwanStarGradient74
set_option linter.unusedSectionVars false

section Ordered
variable {R : Type} [CommRing R] [LE R] [LT R]
  [LawfulOrderLT R] [IsLinearOrder R] [OrderedRing R]

theorem posPow (a : R) (ha : 0 < a) (n : Nat) : 0 < a ^ n := by
  induction n with
  | zero => simp [Semiring.pow_zero]; exact OrderedRing.zero_lt_one
  | succ n ih => rw [Semiring.pow_succ]; exact OrderedRing.mul_pos ih ha

theorem negEven (x : R) (k : Nat) : (-x)^(2*k+2) = x^(2*k+2) := by
  induction k with
  | zero => simp [Semiring.pow_two]; grind
  | succ k ih =>
    have he : 2*(k+1)+2=(2*k+2)+2 := by omega
    rw [he, Semiring.pow_add (-x) (2*k+2) 2, Semiring.pow_add x (2*k+2) 2,
      ih, Semiring.pow_two (-x), Semiring.pow_two x]
    grind

theorem evenPowPos (x : R) (k : Nat) (hx : x≠0) : 0 < x^(2*k+2) := by
  by_cases hp : 0<x
  · exact posPow x hp (2*k+2)
  · have hn : 0 < -x := by grind
    have h := posPow (-x) hn (2*k+2)
    rwa [negEven] at h

theorem evenPowNonneg (x : R) (k : Nat) : 0 ≤ x^(2*k+2) := by
  by_cases hx : x=0
  · rw [hx, show 2*k+2=2*k+1+1 by omega, Semiring.pow_succ (0:R) (2*k+1)]
    grind
  · have h := evenPowPos x k hx
    grind

-- Interior singleton/diagonal pairs cancel at C=0.
def sumAll (xs : List (R × Bool)) (k : Nat) : R :=
  xs.foldr (fun q acc => q.1^(2*k+2)+acc) 0

def sumIncluded (xs : List (R × Bool)) (k : Nat) : R :=
  xs.foldr (fun q acc => (if q.2 then q.1^(2*k+2) else 0)+acc) 0

def sumOmitted (xs : List (R × Bool)) (k : Nat) : R :=
  xs.foldr (fun q acc => (if q.2 then 0 else q.1^(2*k+2))+acc) 0

theorem maskCancellation (xs : List (R × Bool)) (k : Nat) :
    sumAll xs k - sumIncluded xs k = sumOmitted xs k := by
  induction xs with
  | nil => simp [sumAll, sumIncluded, sumOmitted]; grind
  | cons q qs ih =>
    cases hq : q.2 <;> simp only [sumAll, sumIncluded, sumOmitted, List.foldr_cons, hq] at * <;> grind

theorem omittedNonneg (xs : List (R × Bool)) (k : Nat) :
    0 ≤ sumOmitted xs k := by
  induction xs with
  | nil => simp [sumOmitted]
  | cons q qs ih =>
    have hp := evenPowNonneg q.1 k
    cases hq : q.2 <;> simp only [sumOmitted, List.foldr_cons, hq] at * <;> grind

theorem distinctEndpointNonzero (D B a b : R) (hab : a≠b)
    (h : D≠0 ∨ B≠0) : D+a*B≠0 ∨ D+b*B≠0 := by
  by_cases h1 : D+a*B≠0
  · exact Or.inl h1
  by_cases h2 : D+b*B≠0
  · exact Or.inr h2
  have hp : (a-b)*B=0 := by grind
  by_cases hb : B=0
  · grind
  · have h3 : a-b≠0 := by grind
    have ha : 0 < (a-b)*(a-b) := by
      by_cases hpos : 0<a-b
      · exact OrderedRing.mul_pos hpos hpos
      · have hh : 0< -(a-b) := by grind
        have hs := OrderedRing.mul_pos hh hh
        grind
    have hbb : 0<B*B := by
      by_cases hpos : 0<B
      · exact OrderedRing.mul_pos hpos hpos
      · have hh : 0< -B := by grind
        have hs := OrderedRing.mul_pos hh hh
        grind
    have hh := OrderedRing.mul_pos ha hbb
    have he : (a-b)*(a-b)*(B*B)=((a-b)*B)*((a-b)*B) := by grind
    rw [he,hp] at hh
    have hzero : (0:R)*(0:R)=0 := by grind
    rw [hzero] at hh
    grind

-- This is twice the C derivative divided by n at C=0.
theorem strictStarDerivative (D B a b : R) (xs : List (R × Bool))
    (k : Nat) (hab : a≠b) (h : D≠0 ∨ B≠0) :
    -(D+a*B)^(2*k+2)-(D+b*B)^(2*k+2)-sumAll xs k+sumIncluded xs k < 0 := by
  have hc := maskCancellation xs k
  have hr := omittedNonneg xs k
  have h1 := evenPowNonneg (D+a*B) k
  have h2 := evenPowNonneg (D+b*B) k
  cases distinctEndpointNonzero D B a b hab h with
  | inl hp => have hs := evenPowPos (D+a*B) k hp; grind
  | inr hq => have hs := evenPowPos (D+b*B) k hq; grind

-- At D=B=C=0 any retained join evaluates to +W or -W.
def weightSum (xs : List R) : R := xs.foldr (fun x acc => x+acc) 0

theorem weightSumPos (xs : List R) (hne : xs≠[])
    (hpos : ∀ a ∈ xs, 0<a) : 0<weightSum xs := by
  induction xs with
  | nil => contradiction
  | cons a xs ih =>
    have ha : 0<a := hpos a (by simp)
    by_cases h : xs=[]
    · subst xs; simp [weightSum]; grind
    · have hp := ih h (by intro b hb; exact hpos b (by simp [hb]))
      simp only [weightSum, List.foldr_cons] at hp ⊢
      grind

theorem nonzeroWDerivative (W : R) (xs : List R) (k : Nat)
    (hne : xs≠[]) (hpos : ∀ a ∈ xs, 0<a) (hw : W≠0) :
    -(weightSum xs)*W^(2*k+2) < 0 := by
  have hs := weightSumPos xs hne hpos
  have hp := evenPowPos W k hw
  have h := OrderedRing.mul_pos hs hp
  grind

-- Every nonzero vector in the 3-dimensional C=0 chart has a
-- nonzero normalized derivative, either the C derivative or the
-- actual-point directional derivative (on the W-axis).
theorem gradientDichotomy (D B W a b : R) (xs : List (R × Bool))
    (weights : List R) (k : Nat) (hab : a≠b) (hwne : weights≠[])
    (hpos : ∀ x ∈ weights, 0<x) (hn : D≠0 ∨ B≠0 ∨ W≠0) :
    (-(D+a*B)^(2*k+2)-(D+b*B)^(2*k+2)-sumAll xs k+sumIncluded xs k < 0) ∨
    (D=0 ∧ B=0 ∧ -(weightSum weights)*W^(2*k+2)<0) := by
  by_cases h : D≠0 ∨ B≠0
  · exact Or.inl (strictStarDerivative D B a b xs k hab h)
  · exact Or.inr ⟨by grind, by grind, nonzeroWDerivative W weights k hwne hpos (by grind)⟩

end Ordered

#print axioms maskCancellation
#print axioms omittedNonneg
#print axioms distinctEndpointNonzero
#print axioms strictStarDerivative
#print axioms weightSumPos
#print axioms nonzeroWDerivative
#print axioms gradientDichotomy
end AwanStarGradient74
