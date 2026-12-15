import Std

namespace Pack64

def pack : List Int → Int
  | [] => 0
  | d :: ds => d + 64 * pack ds

def bounded : List Int → Prop
  | [] => True
  | d :: ds => -21 ≤ d ∧ d ≤ 21 ∧ bounded ds

theorem pack_injective_of_bounded (xs ys : List Int)
    (hx : bounded xs) (hy : bounded ys) (hlen : xs.length = ys.length)
    (hpack : pack xs = pack ys) : xs = ys := by
  induction xs generalizing ys with
  | nil =>
      cases ys with
      | nil => rfl
      | cons y ys => simp at hlen
  | cons x xs ih =>
      cases ys with
      | nil => simp at hlen
      | cons y ys =>
          simp only [bounded] at hx hy
          obtain ⟨hxlo, hxhi, hxtail⟩ := hx
          obtain ⟨hylo, hyhi, hytail⟩ := hy
          simp only [pack, List.length_cons] at hlen hpack
          have hdiff : x - y = 64 * (pack ys - pack xs) := by omega
          have hxy : x = y := by omega
          subst y
          have htail : pack xs = pack ys := by omega
          have hlen' : xs.length = ys.length := by omega
          have hrec := ih ys hxtail hytail hlen' htail
          simp [hrec]

def unit : Nat → Nat → List Int
  | 0, _ => []
  | n + 1, 0 => 1 :: List.replicate n 0
  | n + 1, j + 1 => 0 :: unit n j

theorem unit_length : ∀ n j, j < n → (unit n j).length = n := by
  intro n
  induction n with
  | zero => intro j hj; omega
  | succ n ih =>
      intro j hj
      cases j with
      | zero => simp [unit]
      | succ j =>
          have hj' : j < n := by omega
          simp [unit, ih j hj']

theorem bounded_replicate_zero : ∀ n, bounded (List.replicate n (0 : Int)) := by
  intro n
  induction n with
  | zero => simp [bounded]
  | succ n ih => simp [bounded, ih]

theorem unit_bounded : ∀ n j, bounded (unit n j) := by
  intro n
  induction n with
  | zero => intro j; simp [unit, bounded]
  | succ n ih =>
      intro j
      cases j with
      | zero => simp [unit, bounded, bounded_replicate_zero]
      | succ j => simp [unit, bounded, ih j]

theorem pack_replicate_zero : ∀ n, pack (List.replicate n (0 : Int)) = 0 := by
  intro n
  induction n with
  | zero => simp [pack]
  | succ n ih => simp [pack, ih]

theorem pack_unit : ∀ n j, j < n → pack (unit n j) = 64 ^ j := by
  intro n
  induction n with
  | zero => intro j hj; omega
  | succ n ih =>
      intro j hj
      cases j with
      | zero => simp [unit, pack, pack_replicate_zero]
      | succ j =>
          have hj' : j < n := by omega
          simp [unit, pack, ih j hj']

theorem unit_detection (xs : List Int) (j : Nat)
    (hx : bounded xs) (hlen : xs.length = 7) (hj : j < 7)
    (hpack : pack xs = 64 ^ j) : xs = unit 7 j := by
  apply pack_injective_of_bounded xs (unit 7 j) hx (unit_bounded 7 j) ?_ ?_
  · rw [unit_length 7 j hj]
  · rw [hpack, pack_unit 7 j hj]

def bound : Nat → Nat
  | 0 => 0
  | n + 1 => 21 + 64 * bound n

theorem pack_bounded : ∀ xs, bounded xs →
    -(Int.ofNat (bound xs.length)) ≤ pack xs ∧
      pack xs ≤ Int.ofNat (bound xs.length) := by
  intro xs
  induction xs with
  | nil =>
      intro _
      simp [pack, bound]
  | cons d ds ih =>
      intro h
      simp only [bounded] at h
      obtain ⟨hdlo, hdhi, hdt⟩ := h
      have ht := ih hdt
      constructor <;> simp [pack, bound, Int.ofNat_add] <;> omega

theorem pack_no_overflow_seven (xs : List Int) (hx : bounded xs)
    (hlen : xs.length = 7) :
    -(2 ^ 63 : Int) < pack xs ∧ pack xs < 2 ^ 63 := by
  have hb := pack_bounded xs hx
  rw [hlen] at hb
  have hconst : Int.ofNat (bound 7) < (2 ^ 63 : Int) := by decide
  omega

end Pack64
