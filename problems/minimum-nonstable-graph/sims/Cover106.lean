import Std
namespace Cover106

def eval (x : Int) : List Int → Int
  | [] => 0
  | a :: as => a + x * eval x as

def addCarry (a : Int) : List Int → List Int
  | [] => [a]
  | b :: bs => (a+b) :: addCarry b bs

def mulLinear : List Int → List Int
  | [] => []
  | a :: as => a :: addCarry a as

theorem eval_addCarry (x a : Int) (as : List Int) :
    eval x (addCarry a as) = a + (1+x) * eval x as := by
  induction as generalizing a with
  | nil => simp [eval, addCarry]
  | cons b bs ih =>
    simp only [addCarry, eval, ih]
    grind

theorem eval_mulLinear (x : Int) (q : List Int) :
    eval x (mulLinear q) = (1+x) * eval x q := by
  cases q with
  | nil => simp [eval, mulLinear]
  | cons a as =>
    simp only [mulLinear, eval, eval_addCarry]
    grind

/-- The forward ascending-coefficient recurrence used by synthetic division.
The returned scalar is the final coefficient minus the final quotient coefficient. -/
def syntheticAux (a : Int) : List Int → List Int × Int
  | [] => ([], a)
  | b :: bs => let out := syntheticAux (b-a) bs; (a :: out.1, out.2)

theorem synthetic_identity (x a : Int) (as : List Int) :
    eval x (a::as) = (1+x)*eval x (syntheticAux a as).1 +
      x ^ as.length * (syntheticAux a as).2 := by
  induction as generalizing a with
  | nil => simp [eval, syntheticAux]
  | cons b bs ih =>
    have h := ih (b-a)
    simp only [eval] at h
    simp only [syntheticAux, eval, List.length_cons, Int.pow_succ]
    grind

theorem synthetic_zero_iff (a : Int) (as : List Int) :
    eval (-1) (a::as) = 0 ↔ (syntheticAux a as).2 = 0 := by
  rw [synthetic_identity]
  simp only [Int.reduceNeg, Int.reduceAdd, Int.zero_mul, Int.zero_add]
  have h : (-1 : Int) ^ as.length ≠ 0 := by
    induction as with
    | nil => simp
    | cons b bs ih => simp [Int.pow_succ, ih]
  exact ⟨fun hz => (Int.mul_eq_zero.mp hz).resolve_left h, fun hz => by rw [hz, Int.mul_zero]⟩

theorem synthetic_exact (a x : Int) (as : List Int)
    (h : eval (-1) (a::as)=0) :
    eval x (a::as) = (1+x)*eval x (syntheticAux a as).1 := by
  have hz := (synthetic_zero_iff a as).mp h
  rw [synthetic_identity, hz, Int.mul_zero, Int.add_zero]

theorem synthetic_length (a : Int) (as : List Int) : (syntheticAux a as).1.length = as.length := by
  induction as generalizing a with
  | nil => rfl
  | cons b bs ih => simp [syntheticAux, ih]

#print axioms eval_mulLinear
#print axioms synthetic_identity
#print axioms synthetic_zero_iff
#print axioms synthetic_exact
#print axioms synthetic_length
end Cover106
