import Std

/-
Independent kernel audit of the arithmetic and ordered-group companion for
OEIS A357130. The external restricted-sumset theorems remain hypotheses in
this module, and the full combinatorial argument is in the signed review.
-/
namespace SunOrder23

-- The source uses integer (not truncated natural) bounds.
def rawEven (m k : Int) := (2*m)*(k-2)+1
def rawOddPath (m k : Int) := (2*m+1)*(k-2)+2
def rawOddCycle (m k : Int) := (2*m+1)*(k-2)-2

theorem even_arithmetic (m k : Int) :
    m*(2*k-3)-m+1 = rawEven m k := by
  simp [rawEven, Int.mul_sub, Int.mul_comm, Int.mul_left_comm]
  omega

theorem odd_path_arithmetic (m k : Int) :
    m*(2*k-3)+k-m = rawOddPath m k := by
  simp [rawOddPath, Int.mul_sub, Int.mul_add, Int.mul_comm, Int.mul_left_comm]
  omega

theorem odd_cycle_arithmetic (m k : Int) :
    (m-1)*(2*k-3)+(3*k-8)-(m-1) = rawOddCycle m k := by
  simp [rawOddCycle, Int.mul_sub, Int.sub_mul, Int.mul_add, Int.mul_comm, Int.mul_left_comm]
  omega

-- Addition of lower bounds with a saturation cap. Nonnegative excess is
-- crucial; this avoids silently treating a negative signed raw bound as a card.
theorem min_add_cap (p a b x y : Int)
    (hp : 1 <= p) (ha : 1 <= a) (hb : 1 <= b)
    (hx : min p a <= x) (hy : min p b <= y) :
    min p (a+b-1) <= min p (x+y-1) := by
  omega

theorem iterated_pair_cap (p b : Int) (m : Nat) (f : Nat → Int)
    (hp : 1 <= p) (hb : 1 <= b) (h0 : 1 <= f 0)
    (hstep : ∀ i, min p (f i+b-1) <= f (i+1)) :
    min p ((m : Int)*(b-1)+1) <= f m := by
  induction m with
  | zero => simp; omega
  | succ m ih =>
    have hraw : 1 <= (m : Int)*(b-1)+1 := by
      have := Int.mul_nonneg (Int.natCast_nonneg m) (show 0 <= b-1 by omega)
      omega
    have H := min_add_cap p ((m : Int)*(b-1)+1) b (f m) b hp hraw hb ih (by omega)
    have hs := hstep m
    have heq : (((m+1 : Nat) : Int)*(b-1)+1) = (m : Int)*(b-1)+1+b-1 := by
      simp [Int.natCast_add, Int.add_mul]; omega
    rw [heq]
    omega

-- A threshold update of a proper coloring preserves every edge. Larger
-- base colors must be updated before smaller base colors, but same-color
-- vertices may be updated in any order.
theorem shift_edge (a b u v : Nat) (hab : a ≠ b)
    (_hu : u <= 1) (_hv : v <= 1)
    (hup : a < b → u <= v) (hdown : b < a → v <= u) :
    a+u ≠ b+v := by omega

theorem shift_proper {V : Type} (edge : V → V → Prop) (c u : V → Nat)
    (hc : ∀ i j, edge i j → c i ≠ c j)
    (hu : ∀ i, u i <= 1)
    (horder : ∀ i j, c i < c j → u i <= u j) :
    ∀ i j, edge i j → c i + u i ≠ c j + u j := by
  intro i j h
  exact shift_edge (c i) (c j) (u i) (u j) (hc i j h) (hu i) (hu j)
    (horder i j) (horder j i)

-- A strict order compatible with multiplication on both sides. We avoid
-- pretending that left-orderability alone suffices.
structure OrderedOps (G : Type) where
  one : G
  mul : G → G → G
  lt : G → G → Prop
  one_mul : ∀ x, mul one x = x
  mul_one : ∀ x, mul x one = x
  assoc : ∀ x y z, mul (mul x y) z = mul x (mul y z)
  trans : ∀ x y z, lt x y → lt y z → lt x z
  irrefl : ∀ x, ¬ lt x x
  total : ∀ x y, x = y ∨ lt x y ∨ lt y x
  left_strict : ∀ x y z, lt x y → lt (mul z x) (mul z y)
  right_strict : ∀ x y z, lt x y → lt (mul x z) (mul y z)

variable {G : Type} (O : OrderedOps G)

def pow (a : G) : Nat → G
  | 0 => O.one
  | n+1 => O.mul (pow a n) a

theorem pow_add (a : G) (m n : Nat) :
    pow O a (m+n) = O.mul (pow O a m) (pow O a n) := by
  induction n with
  | zero => simp [pow, O.mul_one]
  | succ n ih => simp [pow, ih, O.assoc]

theorem pow_lt (a b : G) (h : O.lt a b) (n : Nat) :
    O.lt (pow O a (n+1)) (pow O b (n+1)) := by
  induction n with
  | zero => simpa [pow, O.one_mul] using h
  | succ n ih =>
    exact O.trans _ _ _ (O.right_strict _ _ a ih) (O.left_strict _ _ (pow O b (n+1)) h)

theorem unique_pos_roots (a b : G) (n : Nat)
    (h : pow O a (n+1) = pow O b (n+1)) : a = b := by
  rcases O.total a b with hab | hab | hba
  · exact hab
  · have hh := pow_lt O a b hab n
    rw [h] at hh
    exact False.elim (O.irrefl _ hh)
  · have hh := pow_lt O b a hba n
    rw [h] at hh
    exact False.elim (O.irrefl _ hh)

theorem left_cancel (a b c : G) (h : O.mul a b = O.mul a c) : b = c := by
  rcases O.total b c with hbc | hbc | hcb
  · exact hbc
  · have hh := O.left_strict _ _ a hbc
    rw [h] at hh
    exact False.elim (O.irrefl _ hh)
  · have hh := O.left_strict _ _ a hcb
    rw [h] at hh
    exact False.elim (O.irrefl _ hh)

-- Move the first letter through a power of an alternating pair.
theorem alternating_move (a b : G) (m : Nat) :
    O.mul a (pow O (O.mul b a) m) = O.mul (pow O (O.mul a b) m) a := by
  induction m with
  | zero => simp [pow, O.mul_one, O.one_mul]
  | succ m ih =>
    simp only [pow, ← O.assoc, ih]

theorem alternating_join (a b : G) (m : Nat) :
    O.mul (O.mul (pow O (O.mul a b) m) a)
      (O.mul (pow O (O.mul b a) m) b) = pow O (O.mul a b) (m+m+1) := by
  rw [O.assoc, ← O.assoc a, alternating_move]
  simp only [O.assoc, pow, pow_add]

-- The two proper odd alternating paths are never equal in a bi-ordered
-- monoid. This is false in general torsion-free noncommutative groups.
theorem odd_alternating_distinct (a b : G) (m : Nat) (hab : a ≠ b) :
    O.mul (pow O (O.mul a b) m) a ≠
      O.mul (pow O (O.mul b a) m) b := by
  intro h
  have hprod : pow O (O.mul a b) (m+m+1) = pow O (O.mul b a) (m+m+1) := by
    rw [← alternating_join O a b, ← alternating_join O b a]
    rw [h]
  have he := unique_pos_roots O (O.mul a b) (O.mul b a) (m+m) hprod
  rw [he] at h
  exact hab (left_cancel O _ _ _ h)

-- Explicit odd-cycle chain on indices 0,...,2m. Start with
-- (0,1)^m,2. Raise all but the last 1 to 2, then all but the last
-- 0 to 1. Each step raises exactly one coordinate.
def oddBase (m i : Nat) : Nat :=
  if i = 2*m then 2 else i % 2

def oddStage1 (m t i : Nat) : Nat :=
  oddBase m i + (if i % 2 = 1 ∧ i < 2*t then 1 else 0)

def oddStage2 (m t i : Nat) : Nat :=
  oddStage1 m (m-1) i + (if i % 2 = 0 ∧ i < 2*t then 1 else 0)

def cyclicProper (m : Nat) (c : Nat → Nat) : Prop :=
  (∀ i, i < 2*m → c i ≠ c (i+1)) ∧ c (2*m) ≠ c 0

theorem odd_stage1_proper (m t : Nat) (hm : 1 <= m) (ht : t < m) :
    cyclicProper m (oddStage1 m t) := by
  constructor
  · intro i hi
    unfold oddStage1 oddBase
    split <;> split <;> split <;> split <;> omega
  · unfold oddStage1 oddBase
    simp
    omega

theorem odd_stage2_proper (m t : Nat) (hm : 1 <= m) (ht : t < m) :
    cyclicProper m (oddStage2 m t) := by
  constructor
  · intro i hi
    unfold oddStage2 oddStage1 oddBase
    split <;> split <;> split <;> split <;> split <;> split <;> omega
  · have hlast : oddStage2 m t (2*m) = 2 := by
      unfold oddStage2 oddStage1 oddBase
      split <;> split <;> split <;> omega
    have hfirst : oddStage2 m t 0 <= 1 := by
      unfold oddStage2 oddStage1 oddBase
      split <;> split <;> split <;> omega
    omega

theorem odd_stage1_step (m t i : Nat) :
    oddStage1 m (t+1) i = oddStage1 m t i + (if i = 2*t+1 then 1 else 0) := by
  unfold oddStage1
  split <;> split <;> split <;> omega

theorem odd_stage2_step (m t i : Nat) :
    oddStage2 m (t+1) i = oddStage2 m t i + (if i = 2*t then 1 else 0) := by
  unfold oddStage2
  split <;> split <;> split <;> omega

theorem odd_stage_join (m i : Nat) :
    oddStage2 m 0 i = oddStage1 m (m-1) i := by
  simp [oddStage2]

theorem odd_stage2_palette (m t i : Nat) (_hm : 1 <= m) (ht : t < m) (_hi : i <= 2*m) :
    oddStage2 m t i <= 2 := by
  unfold oddStage2 oddStage1 oddBase
  split <;> split <;> split <;> omega

theorem odd_stage1_palette (m t i : Nat) (_hm : 1 <= m) (_ht : t < m) (_hi : i <= 2*m) :
    oddStage1 m t i <= 2 := by
  unfold oddStage1 oddBase
  split <;> split <;> omega

theorem odd_chain_count (m k : Int) :
    (2*m+1)*(k-3) + 2*(m-1) + 1 = rawOddCycle m k := by
  simp [rawOddCycle, Int.mul_sub]
  omega

def wordProd (xs : List G) : G :=
  match xs with
  | [] => O.one
  | x :: tail => O.mul x (wordProd tail)

theorem wordProd_append (xs ys : List G) :
    wordProd O (xs++ys) = O.mul (wordProd O xs) (wordProd O ys) := by
  induction xs with
  | nil => simp [wordProd, O.one_mul]
  | cons x xs ih => simp [wordProd, ih, O.assoc]

theorem word_one_change (xs ys : List G) (a b : G) (h : O.lt a b) :
    O.lt (wordProd O (xs ++ a :: ys)) (wordProd O (xs ++ b :: ys)) := by
  simp only [wordProd_append, wordProd]
  exact O.left_strict _ _ _ (O.right_strict _ _ _ h)

#print axioms even_arithmetic
#print axioms odd_path_arithmetic
#print axioms odd_cycle_arithmetic
#print axioms min_add_cap
#print axioms iterated_pair_cap
#print axioms shift_proper
#print axioms unique_pos_roots
#print axioms odd_alternating_distinct
#print axioms odd_stage1_proper
#print axioms odd_stage2_proper
#print axioms odd_stage1_step
#print axioms odd_stage2_step
#print axioms odd_stage_join
#print axioms odd_stage1_palette
#print axioms odd_stage2_palette
#print axioms odd_chain_count
#print axioms word_one_change
end SunOrder23
