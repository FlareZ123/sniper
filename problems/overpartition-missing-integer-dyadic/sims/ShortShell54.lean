import Std

namespace ShortShell54

def ind (p : Prop) [Decidable p] : Nat := if p then 1 else 0

/-- The number of nonempty two-step parity subsequences of a maximal run. -/
def children (r : Nat) (even delta : Bool) : Nat :=
  if even then ind (2 ≤ r) + ind (3 ≤ r)
  else ind (2 + (if delta then 1 else 0) ≤ r)

/-- Exact, nonnegative deficit from the maximal possible number of children. -/
def weight (r : Nat) (even delta : Bool) : Nat :=
  if even then 2 * ind (r = 1) + ind (r = 2)
  else ind (r = 1 ∨ (r = 2 ∧ delta = true))

theorem local_deficit (r : Nat) (e d : Bool) (hr : 1 ≤ r) :
    children r e d + weight r e d = 1 + (if e then 1 else 0) := by
  by_cases h1 : r = 1
  · subst r
    cases e <;> cases d <;> decide
  by_cases h2 : r = 2
  · subst r
    cases e <;> cases d <;> decide
  have h3 : 3 ≤ r := by omega
  have h4 : 2 ≤ r := by omega
  cases e <;> cases d <;> simp [children, weight, ind, h1, h2, h3, h4]

/-- The shell bound for a residue-class progression of one or two steps. -/
theorem annulus (m j d : Nat) (hj : j < d)
    (hr1 : d + j ≤ 2*m) (hr2 : 2*m < 3*d+j) :
    (m+2)/2 ≤ d ∧ d ≤ 2*m := by omega

/-- Unique odd vertex in an odd-invariant run, with at least one edge. -/
theorem odd_shell (m u d : Int) (hu : 0 ≤ u) (_hd : 0 < d) :
    ((u-2*d < -m ∧ m < u+2*d) ∧
      (-m ≤ u-d ∨ u+d ≤ m)) ↔
    (m+u < 2*d ∧ d ≤ m+u) := by omega

/-- The exact identity follows from the lift, turn count, and short-run transfer. -/
theorem exact_recurrence (sm s s1 s2 l e e1 t b : Int)
    (h1 : s1 = 2*s+2*e+b)
    (h2 : s2 = 2*s1+2*e1+2*b)
    (h3 : l = s1-s-2*sm-b)
    (h4 : e1 = l+e-t) :
    2*t = 5*s1-s2-4*s-4*sm-b := by omega

theorem mod16_recurrence (sm s s1 s2 t b : Int)
    (h : 2*t = 5*s1-s2-4*s-4*sm-b)
    (hm : sm % 4 = 2) (hs : s % 4 = 2)
    (h1 : s1 % 4 = 2) (h2 : s2 % 4 = 2) (hb : b % 16 = 0) :
    t % 2 = 0 ∧ (s2-s1-8+2*t) % 16 = 0 := by omega

def shellSum (T : Nat → Int) (n : Nat) : Nat → Int
  | 0 => 0
  | k+1 => T n + shellSum T (n+4) k

def pairedAlt (S : Nat → Int) (n : Nat) : Nat → Int
  | 0 => 0
  | k+1 => S (n+2) - S (n+4) + pairedAlt S (n+4) k

theorem window_step (a b c d t k : Int)
    (hnow : (b-a-8+2*t) % 16 = 0)
    (hnext : (c-2*d+8*k) % 16 = 0) :
    (a-b+c-2*(t+d)+8*(k+1)) % 16 = 0 := by omega

theorem window_identity (S T : Nat → Int) (N : Nat)
    (h : ∀ n ≥ N, (S (n+4)-S (n+2)-8+2*T n) % 16 = 0)
    (k n : Nat) (hn : N ≤ n) :
    (pairedAlt S n k - 2*shellSum T n k + 8*(Int.ofNat k)) % 16 = 0 := by
  induction k generalizing n with
  | zero => simp [pairedAlt, shellSum]
  | succ k ih =>
    have hnext := ih (n+4) (by omega)
    have hnow := h n hn
    simp only [pairedAlt, shellSum, Int.ofNat_eq_natCast, Int.natCast_add, Int.natCast_one]
    exact window_step _ _ _ _ _ _ hnow hnext

theorem mod_divide (a b : Int) (h : (a-2*b+64) % 16 = 0) :
    a % 16 = 0 ↔ b % 8 = 0 := by omega

theorem window_iff (S T : Nat → Int) (N : Nat)
    (h : ∀ n ≥ N, (S (n+4)-S (n+2)-8+2*T n) % 16 = 0)
    (n : Nat) (hn : N ≤ n) :
    pairedAlt S n 8 % 16 = 0 ↔ shellSum T n 8 % 8 = 0 := by
  have hw := window_identity S T N h 8 n hn
  exact mod_divide _ _ hw

#print axioms local_deficit
#print axioms annulus
#print axioms odd_shell
#print axioms exact_recurrence
#print axioms mod16_recurrence
#print axioms window_identity
#print axioms window_iff

end ShortShell54
