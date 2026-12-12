import Std

/-!
Concrete kernel-checked arithmetic for the k = 4 Steiner-Wiener analysis.

For an n-vertex tree the source decomposition is
  SW_4(T) = G_n + sum_e F_n(a_e),
where G_n = (n-1) * C(n-1,3), F_n(a) = C(n-1,4)-C(a,4)-C(n-a,4),
and every edge split size satisfies 1 <= a_e <= n-1.

The lists below deliberately allow arbitrary repetitions and lengths; this
is a superset of the edge-split lists of actual trees.
-/

def choose3 (n : Nat) : Nat :=
  if n < 3 then 0 else n * (n - 1) * (n - 2) / 6

def choose4 (n : Nat) : Nat :=
  if n < 4 then 0 else n * (n - 1) * (n - 2) * (n - 3) / 24

def choose5 (n : Nat) : Nat :=
  if n < 5 then 0 else n * (n - 1) * (n - 2) * (n - 3) * (n - 4) / 120

-- For n = 7, Fin 6 encodes all split sizes a = 1,...,6.
def F7 (a : Fin 6) : Nat := 15 - choose4 (a.val + 1) - choose4 (6 - a.val)

-- For n = 11, Fin 10 encodes all split sizes a = 1,...,10.
def F11 (a : Fin 10) : Nat := 210 - choose4 (a.val + 1) - choose4 (10 - a.val)

-- For n = 12, Fin 11 encodes all split sizes a = 1,...,11.
def F12 (a : Fin 11) : Nat := 330 - choose4 (a.val + 1) - choose4 (11 - a.val)

theorem choose_values :
    choose3 6 = 20 ∧ choose3 7 = 35 ∧ choose3 10 = 120 ∧ choose3 11 = 165 ∧
    choose3 12 = 220 ∧ choose5 7 = 21 ∧ choose5 11 = 462 ∧
    choose4 6 = 15 ∧ choose4 10 = 210 ∧ choose4 11 = 330 := by
  decide

theorem F7_even : ∀ a : Fin 6, F7 a % 2 = 0 := by
  decide

theorem F11_even : ∀ a : Fin 10, F11 a % 2 = 0 := by
  decide

def sumF7 : List (Fin 6) → Nat
  | [] => 0
  | a :: xs => F7 a + sumF7 xs

def sumF11 : List (Fin 10) → Nat
  | [] => 0
  | a :: xs => F11 a + sumF11 xs

theorem sumF7_even (xs : List (Fin 6)) : sumF7 xs % 2 = 0 := by
  induction xs with
  | nil => rfl
  | cons a xs ih => simp [sumF7, Nat.add_mod, F7_even a, ih]

theorem sumF11_even (xs : List (Fin 10)) : sumF11 xs % 2 = 0 := by
  induction xs with
  | nil => rfl
  | cons a xs ih => simp [sumF11, Nat.add_mod, F11_even a, ih]

def index7 (xs : List (Fin 6)) : Nat := 120 + sumF7 xs
def index11 (xs : List (Fin 10)) : Nat := 1200 + sumF11 xs

theorem index7_even (xs : List (Fin 6)) : index7 xs % 2 = 0 := by
  simp [index7, Nat.add_mod, sumF7_even]

theorem index11_even (xs : List (Fin 10)) : index11 xs % 2 = 0 := by
  simp [index11, Nat.add_mod, sumF11_even]

theorem order7_window_values :
    3 * choose5 7 = 63 ∧
    6 * choose3 6 = 120 ∧
    7 * choose3 7 = 245 := by
  decide

theorem order11_window_values :
    3 * choose5 11 = 1386 ∧
    10 * choose3 10 = 1200 ∧
    11 * choose3 11 = 1815 := by
  decide

theorem order11_largest_odd_window :
    1386 < 1813 ∧ 1813 < 1815 ∧ 1813 % 2 = 1 := by
  decide

theorem F12_values :
    F12 0 = 0 ∧ F12 1 = 120 ∧ F12 2 = 204 ∧ F12 3 = 259 ∧
    F12 4 = 290 ∧ F12 5 = 300 ∧ F12 6 = 290 ∧ F12 7 = 259 ∧
    F12 8 = 204 ∧ F12 9 = 120 ∧ F12 10 = 0 := by
  decide

-- If 2639 were an order-12 index, its increment over G_12 = 1815
-- would be 824, a sum of the five positive split weights above.
-- Positivity bounds their multiplicities by 6, 6, 3, 2, 2 respectively.
theorem no_coin_824 :
    ∀ (a : Fin 7) (b : Fin 7) (c : Fin 4) (d : Fin 3) (e : Fin 3),
      120 * a.val + 204 * b.val + 259 * c.val + 290 * d.val + 300 * e.val ≠ 824 := by
  decide

theorem order12_bounds_and_increment :
    3 * choose5 12 = 2376 ∧
    12 * choose3 12 = 2640 ∧
    2639 - 11 * choose3 11 = 824 := by
  decide
