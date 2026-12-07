import Std

namespace CarryGram74

-- The weighted digit sum and exact balance of a carry path.
def weighted (p : Nat) : List Nat → Nat
  | [] => 0
  | a :: as => a + p * weighted p as

inductive Carry (p : Nat) : Nat → List Nat → List Nat → Nat → Prop where
  | nil (k : Nat) : Carry p k [] [] k
  | cons {c a k mid out : Nat} {cs as : List Nat}
      (step : c + k = a + p * mid)
      (tail : Carry p mid cs as out) : Carry p k (c :: cs) (a :: as) out

theorem carry_balance {p k out : Nat} {cs as : List Nat}
    (H : Carry p k cs as out) :
    weighted p cs + k = weighted p as + p ^ cs.length * out := by
  induction H with
  | nil k => simp [weighted]
  | @cons c a k mid out cs as step tail ih =>
    simp only [weighted, List.length_cons, Nat.pow_succ]
    calc
      c + p * weighted p cs + k = c + k + p * weighted p cs := by omega
      _ = a + p * mid + p * weighted p cs := by rw [step]
      _ = a + p * (weighted p cs + mid) := by rw [Nat.mul_add]; omega
      _ = a + p * (weighted p as + p ^ cs.length * out) := by rw [ih]
      _ = a + p * weighted p as + (p ^ cs.length * p) * out := by
        simp only [Nat.mul_add]; ac_rfl

theorem carry_lengths {p k out : Nat} {cs as : List Nat}
    (H : Carry p k cs as out) : cs.length = as.length := by
  induction H with
  | nil => rfl
  | cons _ _ ih => simp [ih]

-- Even and odd bounded-composition counts, on an alphabet of size 2h+1.
def parityCounts (h : Nat) : Nat → Nat × Nat
  | 0 => (1, 0)
  | n+1 =>
    let (e,o) := parityCounts h n
    (e * (h+1) + o*h, e*h + o*(h+1))

theorem parity_diff (h n : Nat) :
    (parityCounts h n).1 = (parityCounts h n).2 + 1 := by
  induction n with
  | zero => rfl
  | succ n ih =>
    simp only [parityCounts]
    cases H : parityCounts h n with
    | mk e o =>
      rw [H] at ih
      simp at ih ⊢
      rw [ih]
      simp only [Nat.mul_add, Nat.add_mul, Nat.one_mul, Nat.mul_one]
      omega

theorem parity_total (h n : Nat) :
    (parityCounts h n).1 + (parityCounts h n).2 = (2*h+1)^n := by
  induction n with
  | zero => rfl
  | succ n ih =>
    simp only [parityCounts, Nat.pow_succ]
    cases H : parityCounts h n with
    | mk e o =>
      rw [H] at ih
      simp at ih ⊢
      rw [← ih]
      simp only [Nat.mul_add, Nat.add_mul, Nat.mul_one]
      rw [show e * (2*h) = e*h+e*h by rw [show 2*h = h+h by omega, Nat.mul_add]]
      rw [show o * (2*h) = o*h+o*h by rw [show 2*h = h+h by omega, Nat.mul_add]]
      omega

theorem even_count_twice (h n : Nat) :
    2 * (parityCounts h n).1 = (2*h+1)^n + 1 := by
  have A := parity_diff h n
  have B := parity_total h n
  omega

-- Boolean subset union matrix and actual signed subset sum, recursively.
def cover : List Bool → List Bool → Int
  | [], [] => 1
  | a::as, b::bs => (if a || b then 1 else 0) * cover as bs
  | _, _ => 0

def mobius : List Bool → (List Bool → Int) → Int
  | [], f => f []
  | s::ss, f =>
    if s then mobius ss (fun u => f (true::u)) - mobius ss (fun u => f (false::u))
    else mobius ss (fun u => f (false::u))

theorem mobius_scale (S : List Bool) (c : Int) (f : List Bool → Int) :
    mobius S (fun U => c * f U) = c * mobius S f := by
  induction S generalizing f with
  | nil => rfl
  | cons a S ih =>
    cases a <;> simp only [mobius, Bool.false_eq_true, ite_false, ite_true, ih, Int.mul_sub]

theorem mobius_sub (S : List Bool) (f g : List Bool → Int) :
    mobius S (fun U => f U - g U) = mobius S f - mobius S g := by
  induction S generalizing f g with
  | nil => rfl
  | cons a S ih =>
    cases a <;> simp only [mobius, Bool.false_eq_true, ite_false, ite_true, ih] <;> omega

theorem mobius_zero (S : List Bool) : mobius S (fun _ => 0) = 0 := by
  induction S with
  | nil => rfl
  | cons a S ih => cases a <;> simp [mobius, ih]

theorem mobius_cover (S T : List Bool) :
    mobius S (fun U => cover U T) = if S = T.map (! ·) then 1 else 0 := by
  induction S generalizing T with
  | nil => cases T <;> simp [mobius, cover]
  | cons a S ih =>
    cases T with
    | nil => cases a <;> simp [mobius, cover, mobius_zero]
    | cons b T =>
      cases a <;> cases b <;>
        simp [mobius, cover, mobius_zero, ih]

def emptySupport : List Bool → Int
  | [] => 1
  | b::bs => if b then 0 else emptySupport bs

def trueCount : List Bool → Nat
  | [] => 0
  | b::bs => (if b then 1 else 0) + trueCount bs

theorem mobius_empty (S : List Bool) :
    mobius S emptySupport = (-1 : Int) ^ trueCount S := by
  induction S with
  | nil => rfl
  | cons b S ih =>
    cases b <;> simp [mobius, emptySupport, trueCount, mobius_zero, ih, Int.pow_succ, Nat.add_comm]

theorem mobius_missing_empty (S T : List Bool) (allTrueT : Int) :
    mobius S (fun U => cover U T - allTrueT * emptySupport U) =
      (if S = T.map (! ·) then 1 else 0) - allTrueT * (-1 : Int)^trueCount S := by
  rw [mobius_sub, mobius_scale, mobius_cover, mobius_empty]

#print axioms carry_balance
#print axioms carry_lengths
#print axioms parity_diff
#print axioms parity_total
#print axioms even_count_twice
#print axioms mobius_cover
#print axioms mobius_missing_empty
end CarryGram74
