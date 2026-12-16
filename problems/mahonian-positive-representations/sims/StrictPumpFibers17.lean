import Std

namespace StrictPumpFibers17

def indicator (b : Bool) : Int := if b then 1 else 0

def topCharge (xs : List (Bool × Bool)) : Int :=
  (xs.map (fun x => indicator x.1)).sum

def bottomCharge (xs : List (Bool × Bool)) : Int :=
  (xs.map (fun x => indicator x.2)).sum

def crossingCharge (xs : List (Bool × Bool)) : Int :=
  (xs.map (fun x => indicator (x.1 && !x.2))).sum

theorem crossing_identity (xs : List (Bool × Bool))
    (h : ∀ x ∈ xs, x.2 = true → x.1 = true) :
    topCharge xs - bottomCharge xs = crossingCharge xs := by
  induction xs with
  | nil => simp [topCharge, bottomCharge, crossingCharge]
  | cons x xs ih =>
    have hx := h x (by simp)
    have hr : ∀ y ∈ xs, y.2 = true → y.1 = true := by
      intro y hy
      exact h y (by simp [hy])
    specialize ih hr
    rcases x with ⟨a,b⟩
    cases a <;> cases b <;>
      simp_all [topCharge, bottomCharge, crossingCharge, indicator] <;> omega

theorem crossing_nonnegative (xs : List (Bool × Bool)) : 0 ≤ crossingCharge xs := by
  induction xs with
  | nil => simp [crossingCharge]
  | cons x xs ih =>
    simp [crossingCharge, indicator] at *
    split <;> omega

theorem crossing_positive (xs : List (Bool × Bool))
    (h : (true,false) ∈ xs) : 1 ≤ crossingCharge xs := by
  induction xs with
  | nil => simp at h
  | cons x xs ih =>
    simp only [List.mem_cons] at h
    rcases h with he | hm
    · subst x
      have hp := crossing_nonnegative xs
      simp [crossingCharge, indicator] at *
      omega
    · specialize ih hm
      simp [crossingCharge, indicator] at *
      split <;> omega

theorem strict_pump_cost (xs : List (Bool × Bool)) (base : Int)
    (h : ∀ x ∈ xs, x.2 = true → x.1 = true)
    (hm : (true,false) ∈ xs) :
    base + bottomCharge xs < base + topCharge xs := by
  have h1 := crossing_identity xs h
  have h2 := crossing_positive xs hm
  omega

def choose : Nat → Nat → Nat
  | _, 0 => 1
  | 0, _+1 => 0
  | n+1, k+1 => choose n k + choose n (k+1)

def evalAt : List Int → Nat → Nat → Int
  | [], _, _ => 0
  | c::cs, n, j => c * Int.ofNat (choose n j) + evalAt cs n (j+1)

def eval (cs : List Int) (n : Nat) : Int := evalAt cs n 0

theorem pascal_eval (cs : List Int) (n j : Nat) :
    evalAt cs (n+1) (j+1) = evalAt cs n j + evalAt cs n (j+1) := by
  induction cs generalizing j with
  | nil => simp [evalAt]
  | cons c cs ih =>
    simp only [evalAt, choose, Int.ofNat_eq_natCast, Int.natCast_add, Int.mul_add]
    rw [ih (j+1)]
    omega

theorem eval_difference (cs : List Int) (n : Nat) :
    eval cs (n+1) - eval cs n = eval cs.tail n := by
  cases cs with
  | nil => simp [eval, evalAt]
  | cons c cs =>
    simp only [eval, evalAt, choose, List.tail_cons]
    rw [pascal_eval cs n 0]
    omega

def delta (f : Nat → Int) : Nat → Nat → Int
  | 0, n => f n
  | k+1, n => delta f k (n+1) - delta f k n

theorem delta_eval (cs : List Int) (k n : Nat) :
    delta (eval cs) k n = eval (cs.drop k) n := by
  induction k generalizing n with
  | zero => simp [delta]
  | succ k ih =>
    rw [delta, ih (n+1), ih n, eval_difference]
    rw [← List.drop_one, List.drop_drop]

theorem eval_zero (cs : List Int) : eval cs 0 = cs.headD 0 := by
  have hz : ∀ (ls : List Int) (j : Nat), evalAt ls 0 (j+1) = 0 := by
    intro ls j
    induction ls generalizing j with
    | nil => rfl
    | cons c ls ih => simp [evalAt, choose, ih (j+1)]
  cases cs with
  | nil => rfl
  | cons c cs => simp [eval, evalAt, choose, hz cs 0]

theorem delta_origin (cs : List Int) (k : Nat) :
    delta (eval cs) k 0 = (cs.drop k).headD 0 := by
  rw [delta_eval, eval_zero]

theorem delta_congr (f g : Nat → Int) (k s : Nat)
    (h : ∀ i, i ≤ k → f (s+i) = g (s+i)) :
    delta f k s = delta g k s := by
  induction k generalizing s with
  | zero => simpa [delta] using h 0 (by omega)
  | succ k ih =>
    rw [delta, delta, ih (s+1), ih s]
    · intro i hi
      exact h i (by omega)
    · intro i hi
      have he := h (i+1) (by omega)
      simpa [Nat.add_assoc, Nat.add_comm, Nat.add_left_comm] using he

theorem positive_newton_detect (cs : List Int) (g : Nat → Int) (k : Nat)
    (hp : 0 < (cs.drop (k+1)).headD 0)
    (hg : delta g (k+1) 0 = 0) :
    ∃ i, i ≤ k+1 ∧ eval cs i ≠ g i := by
  apply Classical.byContradiction
  intro hn
  have he := delta_congr (eval cs) g (k+1) 0 (by
    intro i hi
    simp only [Nat.zero_add]
    apply Classical.byContradiction
    intro hne
    exact hn ⟨i, hi, hne⟩)
  rw [delta_origin, hg] at he
  omega

#print axioms crossing_identity
#print axioms crossing_positive
#print axioms strict_pump_cost
#print axioms pascal_eval
#print axioms eval_difference
#print axioms delta_origin
#print axioms delta_congr
#print axioms positive_newton_detect

end StrictPumpFibers17
