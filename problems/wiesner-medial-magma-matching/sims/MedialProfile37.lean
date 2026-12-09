import Std

set_option maxRecDepth 8192

namespace MedialProfile37

-- A selected resource pays its positive excess above the cutoff; an omitted
-- resource pays its positive shortage below it. The identity avoids Int.
theorem regretScalar (w q : Nat) (selected : Bool) :
    (if selected then w-q else q-w) + (if selected then q else 0) =
      (if selected then w else 0) + (q-w) := by
  cases selected <;> simp <;> omega

def selectedCount (xs : List (Nat × Bool)) : Nat :=
  (xs.map fun p => if p.2 then 1 else 0).sum

def selectedWeight (xs : List (Nat × Bool)) : Nat :=
  (xs.map fun p => if p.2 then p.1 else 0).sum

def regret (q : Nat) (xs : List (Nat × Bool)) : Nat :=
  (xs.map fun p => if p.2 then p.1-q else q-p.1).sum

def shortage (q : Nat) (xs : List (Nat × Bool)) : Nat :=
  (xs.map fun p => q-p.1).sum

theorem regretAggregate (q : Nat) (xs : List (Nat × Bool)) :
    regret q xs + q * selectedCount xs = selectedWeight xs + shortage q xs := by
  induction xs with
  | nil => simp [regret, selectedCount, selectedWeight, shortage]
  | cons p xs ih =>
    rcases p with ⟨w,b⟩
    have h := regretScalar w q b
    cases b <;>
      simp [regret, selectedCount, selectedWeight, shortage, Nat.mul_add] at ih h ⊢ <;>
      omega

theorem deficitAggregate (R : Nat) (xs : List Nat)
    (h : ∀ x ∈ xs, x ≤ R) :
    (xs.map fun x => R-x).sum + xs.sum = xs.length * R := by
  induction xs with
  | nil => simp
  | cons x xs ih =>
    have hx : x ≤ R := h x (by simp)
    have ht : ∀ y ∈ xs, y ≤ R := by
      intro y hy
      exact h y (by simp [hy])
    have t := ih ht
    simp [Nat.add_mul]
    omega

-- Forward and backward totalizer clauses characterize the capped sum when
-- instantiated at the exact input counts. The actual clauses include all
-- such index pairs; this scalar theorem uses just the decisive pair.
theorem cappedTotalizer (a b k c : Nat)
    (hc : c ≤ k)
    (forward : ∀ i j, i ≤ a → j ≤ b → i+j ≤ k → i+j ≤ c)
    (backward : ∀ i j, a ≤ i → b ≤ j → i+j+1 ≤ k → c < i+j+1) :
    c = min k (a+b) := by
  by_cases hab : a+b ≤ k
  · have hlo := forward a b (by omega) (by omega) hab
    by_cases hlt : a+b < k
    · have hhi := backward a b (by omega) (by omega) (by omega)
      omega
    · omega
  · have hk : k ≤ a+b := by omega
    let i := min a k
    let j := k-i
    have hi : i ≤ a := by dsimp [i]; omega
    have hij : i+j = k := by dsimp [i,j]; omega
    have hj : j ≤ b := by dsimp [i,j]; omega
    have hlo := forward i j hi hj (by omega)
    omega

def diagWeights : List Nat := (List.range 7).flatMap fun _ => List.range 10

def offWeights : List Nat := (List.range 7).flatMap fun _ =>
  (List.range 10).flatMap fun i => ((List.range 10).filter fun j => i < j).map fun j => i+j

theorem diagCutShortage : (diagWeights.map fun w => 1-w).sum = 7 := by decide

theorem offCutShortage : (offWeights.map fun w => 5-w).sum = 91 := by decide

theorem splitBase : 10*1 + 45*5 - (7+91) = 137 := by decide

theorem slackIdentity (M I O regretCost deficit : Nat)
    (hI : I = O) (hr : regretCost + (137+M) = I)
    (hd : deficit + O = 360) : regretCost + deficit + (137+M) = 360 := by omega

#print axioms regretScalar
#print axioms regretAggregate
#print axioms deficitAggregate
#print axioms cappedTotalizer
#print axioms diagCutShortage
#print axioms offCutShortage
#print axioms splitBase
#print axioms slackIdentity

end MedialProfile37
