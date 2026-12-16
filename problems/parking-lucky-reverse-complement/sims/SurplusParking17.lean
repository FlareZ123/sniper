import Std

namespace SurplusParking17

/-- Actual greedy parking on a sorted list of free positions; failure leaves the list unchanged. -/
def insertCar (x : Nat) : List Nat → List Nat
  | [] => []
  | a :: as => if x ≤ a then as else a :: insertCar x as

def run (req free : List Nat) : List Nat :=
  req.foldl (fun s x => insertCar x s) free

def countLE (k : Nat) (xs : List Nat) : Nat := xs.countP (fun x => decide (x ≤ k))

theorem insert_sublist (x : Nat) (s : List Nat) : (insertCar x s).Sublist s := by
  induction s with
  | nil => exact List.Sublist.refl _
  | cons a s ih =>
    unfold insertCar
    split
    · exact (List.Sublist.refl s).cons a
    · exact ih.cons_cons a

theorem insert_sorted (x : Nat) (s : List Nat) (hs : s.Pairwise (· ≤ ·)) :
    (insertCar x s).Pairwise (· ≤ ·) := by
  induction s with
  | nil => simp [insertCar]
  | cons a s ih =>
    rw [List.pairwise_cons] at hs
    simp only [insertCar]
    split
    · exact hs.2
    · rw [List.pairwise_cons]
      exact ⟨fun b hb => hs.1 b ((insert_sublist x s).subset hb), ih hs.2⟩

theorem run_sublist (req s : List Nat) : (run req s).Sublist s := by
  induction req generalizing s with
  | nil => exact List.Sublist.refl _
  | cons a req ih =>
    change (run req (insertCar a s)).Sublist s
    exact (ih (insertCar a s)).trans (insert_sublist a s)

theorem insert_comm_le (x y : Nat) (hxy : x ≤ y) (s : List Nat)
    (hs : s.Pairwise (· ≤ ·)) : insertCar x (insertCar y s) = insertCar y (insertCar x s) := by
  induction s with
  | nil => rfl
  | cons a s ih =>
    rw [List.pairwise_cons] at hs
    by_cases hya : y ≤ a
    · have hxa : x ≤ a := Nat.le_trans hxy hya
      simp only [insertCar, ite_eq_left hya, ite_eq_left hxa]
      cases s with
      | nil => rfl
      | cons b bs =>
        have hab : a ≤ b := hs.1 b (by simp)
        have hyb : y ≤ b := Nat.le_trans hya hab
        have hxb : x ≤ b := Nat.le_trans hxy hyb
        simp [insertCar, hxb, hyb]
    · by_cases hxa : x ≤ a
      · simp [insertCar, hya, hxa]
      · simp only [insertCar, ite_eq_right hya, ite_eq_right hxa]
        exact congrArg (List.cons a) (ih hs.2)

theorem insert_comm (x y : Nat) (s : List Nat) (hs : s.Pairwise (· ≤ ·)) :
    insertCar x (insertCar y s) = insertCar y (insertCar x s) := by
  rcases Nat.le_total x y with h | h
  · exact insert_comm_le x y h s hs
  · exact (insert_comm_le y x h s hs).symm

theorem run_perm {req req' : List Nat} (h : req.Perm req') (s : List Nat)
    (hs : s.Pairwise (· ≤ ·)) : run req s = run req' s := by
  induction h generalizing s with
  | nil => rfl
  | cons x h ih =>
    change run _ (insertCar x s) = run _ (insertCar x s)
    exact ih _ (insert_sorted x s hs)
  | swap x y l =>
    change run l (insertCar x (insertCar y s)) = run l (insertCar y (insertCar x s))
    rw [insert_comm x y s hs]
  | trans h₁ h₂ ih₁ ih₂ => exact (ih₁ s hs).trans (ih₂ s hs)

theorem countLE_cons (k a : Nat) (s : List Nat) :
    countLE k (a :: s) = countLE k s + if a ≤ k then 1 else 0 := by
  simp [countLE, List.countP_cons]

theorem insert_count_above (x k : Nat) (hx : k < x) (s : List Nat) :
    countLE k (insertCar x s) = countLE k s := by
  induction s with
  | nil => rfl
  | cons a s ih =>
    by_cases hxa : x ≤ a
    · have hak : ¬ a ≤ k := by omega
      simp [insertCar, hxa, countLE_cons, hak]
    · simp [insertCar, hxa, countLE_cons, ih]

theorem insert_count_below (x k : Nat) (hx : x ≤ k) (s : List Nat)
    (hs : s.Pairwise (· ≤ ·)) (hk : k ∈ s) :
    countLE k (insertCar x s) + 1 = countLE k s := by
  induction s with
  | nil => simp at hk
  | cons a s ih =>
    rw [List.pairwise_cons] at hs
    have hak : a ≤ k := by
      rcases List.mem_cons.mp hk with h | h
      · omega
      · exact hs.1 k h
    by_cases hxa : x ≤ a
    · simp [insertCar, hxa, countLE_cons, hak]
    · have hks : k ∈ s := by
        rcases List.mem_cons.mp hk with h | h
        · omega
        · exact h
      have H := ih hs.2 hks
      simp only [insertCar, ite_eq_right hxa, countLE_cons, ite_eq_left hak]
      omega

theorem run_count_surviving (req s : List Nat) (k : Nat)
    (hs : s.Pairwise (· ≤ ·)) (hk : k ∈ run req s) :
    countLE k s = countLE k (run req s) + countLE k req := by
  induction req generalizing s with
  | nil => simp [run, countLE]
  | cons a req ih =>
    have hk' : k ∈ run req (insertCar a s) := hk
    have hmem : k ∈ insertCar a s := (run_sublist req (insertCar a s)).subset hk'
    have hmem' : k ∈ s := (insert_sublist a s).subset hmem
    have H := ih (insertCar a s) (insert_sorted a s hs) hk'
    change countLE k s = countLE k (run req (insertCar a s)) + countLE k (a :: req)
    rw [countLE_cons]
    by_cases hak : a ≤ k
    · have E := insert_count_below a k hak s hs hmem'
      simp only [ite_eq_left hak]
      omega
    · have E := insert_count_above a k (by omega) s
      simp only [ite_eq_right hak]
      omega

/-- The deletion-fibre identity: with k the largest surviving hole, the
    number of initially free positions <= k is the number of final holes
    plus the number of later requests <= k. No bound on list lengths. -/
theorem deletion_fibre (later free : List Nat) (k : Nat)
    (hs : free.Pairwise (· ≤ ·)) (hk : k ∈ run later free)
    (hmax : ∀ a ∈ run later free, a ≤ k) :
    countLE k free = (run later free).length + countLE k later := by
  rw [run_count_surviving later free k hs hk]
  congr 1
  apply List.countP_eq_length.mpr
  intro a ha
  exact decide_eq_true (hmax a ha)

/-- A car succeeds iff an eligible free position exists. -/
theorem insertion_length (x : Nat) (s : List Nat) :
    (insertCar x s).length + (if ∃ a ∈ s, x ≤ a then 1 else 0) = s.length := by
  induction s with
  | nil => simp [insertCar]
  | cons a s ih =>
    by_cases hxa : x ≤ a
    · simp [insertCar, hxa]
    · simp only [insertCar, ite_eq_right hxa, List.length_cons]
      have he : (∃ b ∈ a :: s, x ≤ b) ↔ ∃ b ∈ s, x ≤ b := by
        constructor
        · rintro ⟨b, hb, hxb⟩
          rcases List.mem_cons.mp hb with h | h
          · subst b; exact False.elim (hxa hxb)
          · exact ⟨b, h, hxb⟩
        · rintro ⟨b, hb, hxb⟩
          exact ⟨b, List.mem_cons_of_mem _ hb, hxb⟩
      by_cases h : ∃ b ∈ s, x ≤ b
      · have h' := he.mpr h
        simp [h, h', hxa] at ih ⊢
        omega
      · have h' : ¬ ∃ b ∈ a :: s, x ≤ b := fun t => h (he.mp t)
        simp [h, h', hxa] at ih ⊢
        omega

theorem insertion_largest (x k : Nat) (s : List Nat) (hk : k ∈ s)
    (hmax : ∀ a ∈ s, a ≤ k) :
    (insertCar x s).length + (if x ≤ k then 1 else 0) = s.length := by
  have he : (∃ a ∈ s, x ≤ a) ↔ x ≤ k := by
    constructor
    · rintro ⟨a, ha, hxa⟩
      exact Nat.le_trans hxa (hmax a ha)
    · intro hx
      exact ⟨k, hk, hx⟩
  have E := insertion_length x s
  by_cases h : x ≤ k
  · simp [h, he.mpr h] at E ⊢
    exact E
  · have h' : ¬ ∃ a ∈ s, x ≤ a := fun t => h (he.mp t)
    simp [h, h'] at E ⊢
    exact E

#print axioms insert_comm
#print axioms run_perm
#print axioms run_count_surviving
#print axioms deletion_fibre
#print axioms insertion_largest

end SurplusParking17
