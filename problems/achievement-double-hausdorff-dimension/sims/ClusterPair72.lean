import Std

def pairSpread : List Nat → Nat
  | a :: b :: xs => (a-b) + pairSpread xs
  | _ => 0

theorem spread_bound (xs : List Nat) (lo hi : Nat)
    (bounds : ∀ a ∈ xs, lo ≤ a ∧ a ≤ hi)
    (sorted : xs.Pairwise (· ≥ ·)) : pairSpread xs ≤ hi-lo := by
  match xs with
  | [] => simp [pairSpread]
  | [a] => simp [pairSpread]
  | a::b::xs =>
    have ha := bounds a (by simp)
    have hb := bounds b (by simp)
    have hab : b ≤ a := (List.pairwise_cons.mp sorted).1 b (by simp)
    have htail : xs.Pairwise (· ≥ ·) :=
      (List.pairwise_cons.mp (List.pairwise_cons.mp sorted).2).2
    have hbds : ∀ x ∈ xs, lo ≤ x ∧ x ≤ b := by
      intro x hx
      exact ⟨(bounds x (by simp [hx])).1,
        (List.pairwise_cons.mp (List.pairwise_cons.mp sorted).2).1 x hx⟩
    have ih := spread_bound xs lo b hbds htail
    simp only [pairSpread]
    omega
termination_by xs.length

theorem spread_with_zero (xs : List Nat) (hi : Nat)
    (bounds : ∀ a ∈ xs, a ≤ hi)
    (sorted : xs.Pairwise (· ≥ ·)) : pairSpread (xs ++ [0]) ≤ hi := by
  apply spread_bound (xs ++ [0]) 0 hi
  · intro a ha
    simp only [List.mem_append, List.mem_singleton] at ha
    rcases ha with h | h
    · exact ⟨Nat.zero_le _, bounds a h⟩
    · omega
  · rw [List.pairwise_append]
    exact ⟨sorted, by simp, by simp⟩

theorem cross_boundary (a b c d : Nat) (h1 : a < b)
    (h2 : b ≤ c) (h3 : c < d) : a < c ∧ b < d := by omega

def pick (a b : Int) (x : Bool) : Int := if x then a else b

theorem pair_correction (a b : Int) (x y : Bool) :
    pick a b x + pick a b y - (a+b) =
      (if x = y then if x then a-b else b-a else 0) := by
  cases x <;> cases y <;> simp [pick] <;> omega

theorem representative_error (a b u v e f : Int)
    (ha : -e ≤ a-u ∧ a-u ≤ e) (hb : -f ≤ b-v ∧ b-v ≤ f) :
    -(e+f) ≤ (a-b)-(u-v) ∧ (a-b)-(u-v) ≤ e+f := by omega

def cycPick (k g : Nat) (a : Nat → Int) (s : Nat) : Int :=
  ((List.range g).map fun t => a ((s+t)%k)).sum

theorem cyclic_three_two (a : Nat → Int) (s : Fin 3) :
    cycPick 3 2 a s.val + cycPick 3 2 a ((s.val+1)%3) +
      cycPick 3 2 a ((s.val+2)%3) = 2*(a 0+a 1+a 2) := by
  have h : s.val = 0 ∨ s.val = 1 ∨ s.val = 2 := by omega
  rcases h with h | h | h <;> simp [cycPick,h,List.range,List.range.loop] <;> omega

#print axioms spread_bound
#print axioms spread_with_zero
#print axioms cross_boundary
#print axioms pair_correction
#print axioms representative_error
#print axioms cyclic_three_two
