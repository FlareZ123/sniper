import Std
namespace MatchingVariance94
abbrev Edge := List Nat
abbrev Matching := List Edge
def Disjoint (e f : Edge) : Prop := forall v, v ∈ e → v ∈ f → False
def Valid (m : Matching) : Prop := m.Pairwise Disjoint
theorem matching_append (a b : Matching) :
    Valid (a ++ b) ↔ Valid a ∧ Valid b ∧ (∀ e ∈ a, ∀ f ∈ b, Disjoint e f) := by
  simp [Valid, List.pairwise_append]
def N (xs : List Int) : Int := xs.length
def S (xs : List Int) : Int := xs.sum
def Q (xs : List Int) : Int := (xs.map fun x => x*x).sum
def V (xs : List Int) : Int := N xs * Q xs - S xs * S xs
def shift (x : Int) (xs : List Int) := xs.map (fun y => x+y)
def combine (xs ys : List Int) : List Int := xs.flatMap (fun x => shift x ys)
theorem N_nonneg (xs : List Int) : 0 ≤ N xs := by simp [N]
theorem N_append (xs ys : List Int) : N (xs ++ ys) = N xs + N ys := by simp [N]
theorem S_append (xs ys : List Int) : S (xs ++ ys) = S xs + S ys := by simp [S]
theorem Q_append (xs ys : List Int) : Q (xs ++ ys) = Q xs + Q ys := by simp [Q]
theorem N_shift (x : Int) (ys : List Int) : N (shift x ys) = N ys := by simp [N,shift]
theorem S_shift (x : Int) (ys : List Int) : S (shift x ys) = N ys*x + S ys := by
  induction ys with
  | nil => simp [N,S,shift]
  | cons y ys ih =>
    simp [shift,S,N] at *
    grind
theorem N_combine (xs ys : List Int) : N (combine xs ys) = N xs * N ys := by
  induction xs with
  | nil => simp [combine,N]
  | cons x xs ih =>
    change N (shift x ys ++ combine xs ys) = _
    rw [N_append,N_shift,ih]
    simp [N]
    grind
theorem S_combine (xs ys : List Int) :
    S (combine xs ys) = N ys*S xs + N xs*S ys := by
  induction xs with
  | nil => simp [combine,N,S]
  | cons x xs ih =>
    change S (shift x ys ++ combine xs ys) = _
    rw [S_append,S_shift,ih]
    simp [N,S]
    grind
def crossOne (x : Int) (ys : List Int) : Int := (ys.map fun y => (x-y)*(x-y)).sum
def cross (xs ys : List Int) : Int := (xs.map fun x => crossOne x ys).sum
theorem crossOne_eq (x : Int) (ys : List Int) :
    crossOne x ys = N ys*x*x - 2*x*S ys + Q ys := by
  induction ys with
  | nil => simp [crossOne,N,S,Q]
  | cons y ys ih =>
    simp [crossOne,N,S,Q] at *
    grind
theorem crossOne_nonneg (x : Int) (ys : List Int) : 0 ≤ crossOne x ys := by
  induction ys with
  | nil => simp [crossOne]
  | cons y ys ih =>
    change 0 ≤ (x-y)*(x-y) + crossOne x ys
    have h : 0 ≤ (x-y)*(x-y) := by
      by_cases h : 0 ≤ x-y
      · exact Int.mul_nonneg h h
      · have h2 : x-y ≤ 0 := by omega
        exact Int.mul_nonneg_of_nonpos_of_nonpos h2 h2
    omega
theorem cross_eq (xs ys : List Int) :
    cross xs ys = N ys*Q xs + N xs*Q ys - 2*S xs*S ys := by
  induction xs with
  | nil => simp [cross,N,S,Q]
  | cons x xs ih =>
    change crossOne x ys + cross xs ys = _
    rw [crossOne_eq,ih]
    simp [N,S,Q]
    grind
theorem cross_nonneg (xs ys : List Int) : 0 ≤ cross xs ys := by
  induction xs with
  | nil => simp [cross]
  | cons x xs ih =>
    change 0 ≤ crossOne x ys + cross xs ys
    have h := crossOne_nonneg x ys
    omega
theorem V_cons (x : Int) (xs : List Int) : V (x::xs) = V xs + crossOne x xs := by
  rw [crossOne_eq]
  simp [V,N,S,Q]
  grind
theorem V_nonneg (xs : List Int) : 0 ≤ V xs := by
  induction xs with
  | nil => simp [V,N,S,Q]
  | cons x xs ih =>
    rw [V_cons]
    have h := crossOne_nonneg x xs
    omega
theorem V_append (xs ys : List Int) : V (xs++ys) = V xs + V ys + cross xs ys := by
  rw [cross_eq]
  simp only [V,N_append,S_append,Q_append]
  grind
theorem V_mono_append (xs ys : List Int) : V xs ≤ V (xs++ys) := by
  rw [V_append]
  have h := V_nonneg ys
  have h' := cross_nonneg xs ys
  omega
theorem phase_identity (A B : List Int) :
    V (A++B)*(N A*N B) =
      (N A+N B)*(N B*V A+N A*V B)+(N B*S A-N A*S B)*(N B*S A-N A*S B) := by
  simp only [V,N_append,S_append,Q_append]
  grind
theorem phase_variance (A B C : List Int) :
    V (A++B++C)*(N A*N B) ≥
      (N B*S A-N A*S B)*(N B*S A-N A*S B) := by
  have ha := N_nonneg A
  have hb := N_nonneg B
  have h1 := Int.mul_nonneg hb (V_nonneg A)
  have h2 := Int.mul_nonneg ha (V_nonneg B)
  have h3 : 0 ≤ N A + N B := by omega
  have h4 : 0 ≤ N B*V A+N A*V B := by omega
  have h5 := Int.mul_nonneg h3 h4
  have h6 := phase_identity A B
  have h7 := Int.mul_le_mul_of_nonneg_right (V_mono_append (A++B) C) (Int.mul_nonneg ha hb)
  omega
#print axioms matching_append
#print axioms N_combine
#print axioms S_combine
#print axioms phase_variance
end MatchingVariance94
