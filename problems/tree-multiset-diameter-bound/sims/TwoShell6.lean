import Std

namespace TwoShell6

def shell {V : Type} (f : V → Int) (xs : List V) (r : Int) : Nat :=
  xs.countP (fun x => decide (f x = r))

theorem shell_append {V : Type} (f : V → Int) (xs ys : List V) (r : Int) :
    shell f (xs ++ ys) r = shell f xs r + shell f ys r := by
  simp [shell, List.countP_append]

theorem shell_eq {V : Type} (f g : V → Int) (xs : List V) (r t : Int)
    (H : ∀ x ∈ xs, f x = r ↔ g x = t) : shell f xs r = shell g xs t := by
  unfold shell
  apply List.countP_congr
  intro x hx
  simpa only [decide_eq_true_eq] using H x hx

theorem shell_zero {V : Type} (f : V → Int) (xs : List V) (r : Int)
    (H : ∀ x ∈ xs, f x < r) : shell f xs r = 0 := by
  unfold shell
  apply List.countP_eq_zero.mpr
  intro x hx
  intro he
  have heq := of_decide_eq_true he
  have hh := H x hx
  omega

-- A and B are the two branches below the least common ancestor; C is outside.
-- The own-branch distance bound is two less than the maximum possible distance.
theorem cross_shell {V : Type} (dx dy depth : V → Int) (A B C : List V)
    (base h t : Int) (ht : h - 1 ≤ t)
    (ownA : ∀ a ∈ A, dx a ≤ base + h - 2)
    (ownB : ∀ b ∈ B, dy b ≤ base + h - 2)
    (crossA : ∀ a ∈ A, dy a = base + depth a)
    (crossB : ∀ b ∈ B, dx b = base + depth b)
    (outside : ∀ c ∈ C, dx c = dy c) :
    shell dx (A ++ B ++ C) (base + t) = shell depth B t + shell dx C (base + t) ∧
    shell dy (A ++ B ++ C) (base + t) = shell depth A t + shell dx C (base + t) := by
  have xa : shell dx A (base + t) = 0 := shell_zero dx A _ (by intro a ha; have := ownA a ha; omega)
  have yb : shell dy B (base + t) = 0 := shell_zero dy B _ (by intro b hb; have := ownB b hb; omega)
  have ya : shell dy A (base + t) = shell depth A t := shell_eq dy depth A _ _ (by intro a ha; rw [crossA a ha]; omega)
  have xb : shell dx B (base + t) = shell depth B t := shell_eq dx depth B _ _ (by intro b hb; rw [crossB b hb]; omega)
  have cc : shell dy C (base + t) = shell dx C (base + t) := shell_eq dy dx C _ _ (by intro c hc; rw [outside c hc])
  simp only [shell_append, xa, yb, ya, xb, cc, Nat.zero_add, Nat.add_zero, and_self]

theorem two_shell_separates {V : Type} (dx dy depth : V → Int) (A B C : List V)
    (base h : Int)
    (ownA : ∀ a ∈ A, dx a ≤ base + h - 2)
    (ownB : ∀ b ∈ B, dy b ≤ base + h - 2)
    (crossA : ∀ a ∈ A, dy a = base + depth a)
    (crossB : ∀ b ∈ B, dx b = base + depth b)
    (outside : ∀ c ∈ C, dx c = dy c)
    (diff : shell depth A h ≠ shell depth B h ∨ shell depth A (h-1) ≠ shell depth B (h-1)) :
    ∃ r, shell dx (A ++ B ++ C) r ≠ shell dy (A ++ B ++ C) r := by
  rcases diff with ht | ht
  · refine ⟨base+h, ?_⟩
    obtain ⟨hx,hy⟩ := cross_shell dx dy depth A B C base h h (by omega) ownA ownB crossA crossB outside
    rw [hx, hy]
    omega
  · refine ⟨base+h-1, ?_⟩
    have he : base+h-1 = base+(h-1) := by omega
    rw [he]
    obtain ⟨hx,hy⟩ := cross_shell dx dy depth A B C base h (h-1) (by omega) ownA ownB crossA crossB outside
    rw [hx, hy]
    omega

-- Lexicographic minimum among branches of positive top count.
theorem min_decrement (a b c d : Nat) (ha : 0 < a) (hb : 0 < b)
    (h : c = 0 ∨ a < c ∨ (a = c ∧ b ≤ d)) :
    a ≠ c ∨ b - 1 ≠ d := by omega

theorem max_increment (a b c d : Nat) (ha : 0 < a)
    (h : c = 0 ∨ c < a ∨ (a = c ∧ d ≤ b)) :
    a ≠ c ∨ b + 1 ≠ d := by omega

-- Combining the abstract shell calculation with the exact branch-choice rule.
theorem compressed_min {V : Type} (dx dy depth : V → Int) (A B C : List V)
    (base h : Int) (a b c d : Nat)
    (ownA : ∀ x ∈ A, dx x ≤ base + h - 2)
    (ownB : ∀ x ∈ B, dy x ≤ base + h - 2)
    (crossA : ∀ x ∈ A, dy x = base + depth x)
    (crossB : ∀ x ∈ B, dx x = base + depth x)
    (outside : ∀ x ∈ C, dx x = dy x)
    (hA : shell depth A h = a) (hA1 : shell depth A (h-1) = b-1)
    (hB : shell depth B h = c) (hB1 : shell depth B (h-1) = d)
    (ha : 0<a) (hb : 0<b)
    (choice : c=0 ∨ a<c ∨ (a=c ∧ b≤d)) :
    ∃ r, shell dx (A ++ B ++ C) r ≠ shell dy (A ++ B ++ C) r := by
  apply two_shell_separates dx dy depth A B C base h ownA ownB crossA crossB outside
  rw [hA, hA1, hB, hB1]
  exact min_decrement a b c d ha hb choice

end TwoShell6
#print axioms TwoShell6.cross_shell
#print axioms TwoShell6.two_shell_separates
#print axioms TwoShell6.min_decrement
#print axioms TwoShell6.max_increment
#print axioms TwoShell6.compressed_min
