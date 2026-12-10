import Std

namespace NearChain60

/-- Integer monoid witnesses represented by lists of words; each word has
    exactly `k` shifts and every shift is at most `A`. -/
def Allowed (A k : Nat) (ws : List (List Nat)) : Prop :=
  forall w, w ∈ ws -> w.length = k ∧ forall i, i ∈ w -> i ≤ A

def wordEval (t : Int) (w : List Nat) : Int :=
  (w.map (fun i => t + Int.ofNat i)).prod

def sumEval (t : Int) (ws : List (List Nat)) : Int :=
  (ws.map (wordEval t)).sum

theorem allowed_append {A k : Nat} {u v : List (List Nat)}
    (hu : Allowed A k u) (hv : Allowed A k v) : Allowed A k (u ++ v) := by
  intro w h
  cases List.mem_append.mp h with
  | inl h => exact hu w h
  | inr h => exact hv w h

theorem sum_append (t : Int) (u v : List (List Nat)) :
    sumEval t (u ++ v) = sumEval t u + sumEval t v := by
  simp [sumEval, List.map_append, List.sum_append]

theorem allowed_repeat (A k n : Nat) (ws : List (List Nat))
    (h : Allowed A k ws) : Allowed A k ((List.replicate n ws).flatten) := by
  induction n with
  | zero => simp [Allowed]
  | succ n ih => simpa [List.replicate_succ] using allowed_append h ih

theorem sum_repeat (t : Int) (n : Nat) (ws : List (List Nat)) :
    sumEval t ((List.replicate n ws).flatten) = Int.ofNat n * sumEval t ws := by
  induction n with
  | zero => simp [sumEval]
  | succ n ih =>
    simp only [List.replicate_succ, List.flatten_cons, sum_append, ih]
    have he : Int.ofNat (n+1) = Int.ofNat n + 1 := by rfl
    rw [he, Int.add_mul, Int.one_mul, Int.add_comm]

theorem allowed_raise {A B k : Nat} {ws : List (List Nat)}
    (h : Allowed A k ws) (hAB : A ≤ B) : Allowed B k ws := by
  intro w hw
  obtain ⟨hl, hm⟩ := h w hw
  exact ⟨hl, fun i hi => Nat.le_trans (hm i hi) hAB⟩

theorem allowed_chain {A k L : Nat} {ws : List (List Nat)}
    (h : Allowed A k ws) (hL : L ≤ A+1) :
    Allowed A (L+k) (ws.map (fun w => List.range L ++ w)) := by
  intro v hv
  obtain ⟨w, hw, rfl⟩ := List.mem_map.mp hv
  obtain ⟨hl, hm⟩ := h w hw
  refine ⟨by simp [hl], ?_⟩
  intro i hi
  cases List.mem_append.mp hi with
  | inl hi => have hi' := List.mem_range.mp hi; omega
  | inr hi => exact hm i hi

theorem sum_chain (t : Int) (L : Nat) (ws : List (List Nat)) :
    sumEval t (ws.map (fun w => List.range L ++ w)) =
      wordEval t (List.range L) * sumEval t ws := by
  induction ws with
  | nil => simp [sumEval]
  | cons w ws ih =>
    simp only [List.map_cons, sumEval, List.sum_cons] at ih ⊢
    simp only [wordEval, List.map_append, List.prod_append] at *
    rw [ih, Int.mul_add]

theorem rectangle_defect (a b : Nat) (ha : 1 ≤ a) (hb : 1 ≤ b) :
    5 ≤ a*b+(3-a)+(3-b) := by
  by_cases ha1 : a = 1
  · subst a; simp; omega
  by_cases hb1 : b = 1
  · subst b; simp; omega
  have ha2 : 2 ≤ a := by omega
  have hb2 : 2 ≤ b := by omega
  by_cases ha3 : a = 2
  · subst a; simp [Nat.mul_comm]; omega
  by_cases hb3 : b = 2
  · subst b; simp; omega
  have h1 : 9 ≤ a*b := Nat.mul_le_mul (by omega : 3 ≤ a) (by omega : 3 ≤ b)
  omega

theorem rectangle_height (a b : Nat) (ha : 1 ≤ a) (hb : 1 ≤ b) :
    a+b ≤ a*b+1 := by
  obtain ⟨x, rfl⟩ := Nat.exists_eq_add_of_le ha
  obtain ⟨y, rfl⟩ := Nat.exists_eq_add_of_le hb
  simp [Nat.add_mul, Nat.mul_add]
  omega

end NearChain60

#print axioms NearChain60.allowed_repeat
#print axioms NearChain60.sum_repeat
#print axioms NearChain60.allowed_raise
#print axioms NearChain60.allowed_chain
#print axioms NearChain60.sum_chain
#print axioms NearChain60.rectangle_defect
#print axioms NearChain60.rectangle_height
