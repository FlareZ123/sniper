import Std

namespace SparsePole106

/-- A mark group has its number of atoms and the number of paired atoms. -/
abbrev MarkGroup := Nat × Nat

def atoms (xs : List MarkGroup) : Nat := (xs.map Prod.fst).sum

def absorbed (xs : List MarkGroup) : Nat :=
  (xs.map (fun g => if g.1 ≥ 2 then g.2 else 0)).sum

def defect (xs : List MarkGroup) : Nat :=
  (xs.map (fun g => g.1 - 1)).sum

/-- Each nonsingleton group uses at most twice its number of forest edges
    in paired atoms. No bound depending on the total number of singleton atoms. -/
theorem absorbed_le_twice_defect (xs : List MarkGroup)
    (h : ∀ g ∈ xs, g.2 ≤ g.1) : absorbed xs ≤ 2 * defect xs := by
  induction xs with
  | nil => simp [absorbed, defect]
  | cons g xs ih =>
    have hg : g.2 ≤ g.1 := h g (by simp)
    have hx : ∀ a ∈ xs, a.2 ≤ a.1 := by
      intro a ha
      exact h a (by simp [ha])
    have hi := ih hx
    simp only [absorbed, defect, List.map_cons, List.sum_cons] at hi ⊢
    by_cases h2 : g.1 ≥ 2
    · rw [if_pos h2]; omega
    · rw [if_neg h2]; omega

/-- The forest-edge count of a positive-size partition is exactly r-k. -/
theorem defect_add_length (xs : List MarkGroup)
    (h : ∀ g ∈ xs, 0 < g.1) : defect xs + xs.length = atoms xs := by
  induction xs with
  | nil => simp [defect, atoms]
  | cons g xs ih =>
    have hg := h g (by simp)
    have hx : ∀ a ∈ xs, 0 < a.1 := by
      intro a ha
      exact h a (by simp [ha])
    have hi := ih hx
    simp only [defect, atoms, List.map_cons, List.sum_cons, List.length_cons] at hi ⊢
    omega

theorem absorbed_le_partition_defect (xs : List MarkGroup)
    (hpos : ∀ g ∈ xs, 0 < g.1) (hpair : ∀ g ∈ xs, g.2 ≤ g.1) :
    absorbed xs ≤ 2 * (atoms xs - xs.length) := by
  have h := absorbed_le_twice_defect xs hpair
  have hd := defect_add_length xs hpos
  omega

/-- Each absorbed paired atom can be charged a factor A^2; the whole grouping
    then costs at most A^(4(r-k)), independently of the unabsorbed pairs. -/
theorem absorbed_power_bound (xs : List MarkGroup) (A : Nat) (hA : 0 < A)
    (hpos : ∀ g ∈ xs, 0 < g.1) (hpair : ∀ g ∈ xs, g.2 ≤ g.1) :
    A ^ (2 * absorbed xs) ≤ A ^ (4 * (atoms xs - xs.length)) := by
  have h := absorbed_le_partition_defect xs hpos hpair
  apply Nat.pow_le_pow_right hA
  omega

/-- Rising product (m+1)...(m+h), including the empty product. -/
def rising (m : Nat) : Nat → Nat
  | 0 => 1
  | h+1 => rising m h * (m+h+1)

def factorial : Nat → Nat
  | 0 => 1
  | h+1 => factorial h * (h+1)

theorem factorial_split (a j : Nat) :
    factorial (a+j) = factorial a * rising a j := by
  induction j with
  | zero => simp [rising, Nat.add_zero]
  | succ j ih =>
    simp only [Nat.add_succ, factorial, rising]
    grind

theorem rising_bound (m h n : Nat) (hb : m+h ≤ n) :
    rising m h ≤ n^h := by
  induction h with
  | zero => simp [rising]
  | succ h ih =>
    rw [rising, Nat.pow_succ]
    apply Nat.mul_le_mul (ih (by omega))
    omega

/-- Division-free factorial/pole loss bound. With h=k-j-1,
    rising M h equals h! * choose(M+h,h).  Cancel h! to obtain
    (k-1)!*choose(M+h,h) ≤ k^j n^h. -/
theorem pole_loss_cleared (M h j k n : Nat) (hk : h+j ≤ k)
    (hn : M+h ≤ n) :
    factorial (h+j) * rising M h ≤ factorial h * (k^j * n^h) := by
  rw [factorial_split]
  have h1 := rising_bound h j k hk
  have h2 := rising_bound M h n hn
  calc
    factorial h * rising h j * rising M h =
        factorial h * (rising h j * rising M h) := by grind
    _ ≤ factorial h * (k^j * n^h) := Nat.mul_le_mul_left _ (Nat.mul_le_mul h1 h2)

/-- Each term is its number of remainder factors and its scalar coefficient.
    This exact subset expansion keeps the principal pole value separate. -/
def linearChoices : List (Int × Int) → List (Nat × Int)
  | [] => [(0,1)]
  | (a,b)::xs =>
    (linearChoices xs).map (fun jc => (jc.1,a*jc.2)) ++
    (linearChoices xs).map (fun jc => (jc.1+1,b*jc.2))

def evalChoices (w : Int) (xs : List (Nat × Int)) : Int :=
  (xs.map (fun jc => jc.2 * w^jc.1)).sum

theorem eval_append (w : Int) (xs ys : List (Nat × Int)) :
    evalChoices w (xs ++ ys) = evalChoices w xs + evalChoices w ys := by
  simp [evalChoices, List.map_append, List.sum_append]

theorem eval_scale (w a : Int) (xs : List (Nat × Int)) :
    evalChoices w (xs.map (fun jc => (jc.1,a*jc.2))) = a * evalChoices w xs := by
  induction xs with
  | nil => simp [evalChoices]
  | cons jc xs ih =>
    simp only [evalChoices, List.map_cons, List.sum_cons] at ih ⊢
    grind

theorem eval_shift_scale (w b : Int) (xs : List (Nat × Int)) :
    evalChoices w (xs.map (fun jc => (jc.1+1,b*jc.2))) =
      (w*b) * evalChoices w xs := by
  induction xs with
  | nil => simp [evalChoices]
  | cons jc xs ih =>
    simp only [evalChoices, List.map_cons, List.sum_cons, Int.pow_succ] at ih ⊢
    grind

theorem principal_remainder_expansion (w : Int) (xs : List (Int × Int)) :
    evalChoices w (linearChoices xs) =
      (xs.map (fun ab => ab.1 + w*ab.2)).prod := by
  induction xs with
  | nil => simp [linearChoices, evalChoices]
  | cons ab xs ih =>
    obtain ⟨a,b⟩ := ab
    simp only [linearChoices, eval_append, eval_scale, eval_shift_scale, ih,
      List.map_cons, List.prod_cons]
    grind

#print axioms absorbed_le_twice_defect
#print axioms defect_add_length
#print axioms absorbed_le_partition_defect
#print axioms absorbed_power_bound
#print axioms factorial_split
#print axioms rising_bound
#print axioms pole_loss_cleared
#print axioms principal_remainder_expansion

end SparsePole106
