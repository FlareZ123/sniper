import Std

namespace EternalPath30

def bit : Bool → Nat
  | false => 0
  | true => 1

def count : List Bool → Nat
  | [] => 0
  | x :: xs => bit x + count xs

def Dom : Bool → List Bool → Prop
  | _, [] => True
  | b, x :: xs => (b = true ∨ x = true) ∧ Dom x xs

def alt : Bool → Nat → List Bool
  | _, 0 => []
  | b, n+1 => (!b) :: alt (!b) n

theorem bound (b : Bool) (xs : List Bool) (h : Dom b xs) :
    xs.length ≤ 2 * count xs + bit b := by
  induction xs generalizing b with
  | nil => simp [count]
  | cons x xs ih =>
    have ht := ih x h.2
    cases b <;> cases x <;> simp [Dom, bit, count] at h ht ⊢ <;> omega

theorem tight (b : Bool) (xs : List Bool) (h : Dom b xs)
    (he : xs.length = 2 * count xs + bit b) : xs = alt b xs.length := by
  induction xs generalizing b with
  | nil => rfl
  | cons x xs ih =>
    have ht := bound x xs h.2
    cases b <;> cases x <;> simp [Dom, bit, count, alt] at h he ht ⊢
    · exact ih true h (by simp [bit]; omega)
    · exact ih false h (by simp [bit]; omega)
    · omega

theorem even_min_from_first {xs : List Bool} {q : Nat} (h : Dom false xs)
    (hlen : xs.length = 2*q) (hc : count xs = q) : xs = alt false (2*q) := by
  rw [← hlen]
  exact tight false xs h (by simp [bit,hc,hlen])

theorem odd_min_root {xs : List Bool} {q : Nat} (h : Dom true xs)
    (hlen : xs.length = 2*q+1) (hc : count xs = q) : xs = alt true (2*q+1) := by
  rw [← hlen]
  exact tight true xs h (by simp [bit,hc,hlen])

-- A path move is a one-step injective move: in/out bits represent
-- transfers over the incident directed arcs. The balance and out<=occupied
-- conditions are exactly the local no-collision conditions.
inductive Move : Bool → List Bool → List Bool → Bool → Prop
  | nil (b) : Move b [] [] b
  | cons (b x y f e) (xs ys : List Bool)
      (ho : bit f ≤ bit x) (hb : bit x + bit b = bit y + bit f)
      (ht : Move f xs ys e) : Move b (x::xs) (y::ys) e

theorem move_length {b xs ys e} (h : Move b xs ys e) : xs.length = ys.length := by
  induction h with
  | nil => rfl
  | cons _ _ _ _ _ _ _ _ _ _ ih => simp [ih]

theorem move_balance {b xs ys e} (h : Move b xs ys e) :
    count xs + bit b = count ys + bit e := by
  induction h with
  | nil => simp [count]
  | cons _ _ _ _ _ _ _ ho hb ht ih => simp [count]; omega

theorem no_in_first {x y : Bool} {xs ys : List Bool} {e : Bool}
    (h : Move false (x::xs) (y::ys) e) (hy : y = true) : x = true := by
  subst y
  cases h with
  | cons b x y f e xs ys ho hb ht => cases x <;> cases f <;> simp [bit] at ho hb ⊢ <;> omega

-- If a petal of even private length has minimal occupancy and starts
-- with no root transfer, it cannot finish in the tight root-empty state
-- unless it was already that alternating state.
theorem even_no_in_ready {xs ys : List Bool} {e : Bool} {q : Nat}
    (hq : 0 < q) (hl : xs.length = 2*q) (hc : count xs = q)
    (hd : Dom true xs) (hm : Move false xs ys e)
    (hdy : Dom false ys) (hcy : count ys = q) : xs = alt false (2*q) := by
  have hylen := move_length hm
  have hy := even_min_from_first hdy (by omega : ys.length = 2*q) hcy
  cases xs with
  | nil => simp at hl; omega
  | cons x xs =>
    cases ys with
    | nil => simp at hylen
    | cons y ys =>
      have hyfirst : y = true := hdy.1.resolve_left (by decide)
      have hx := no_in_first hm hyfirst
      apply even_min_from_first (q:=q) _ hl hc
      exact ⟨Or.inr hx, hd.2⟩

def A : Nat → List Bool
  | 0 => []
  | n+1 => true :: false :: A n

def B : Nat → List Bool
  | 0 => []
  | n+1 => false :: true :: B n

def Z (q : Nat) := B q ++ [false]
def AP (q : Nat) := A q ++ [true]
def Q (q : Nat) := B q ++ [true]

theorem move_append {i j k : Bool} {xs ys us vs : List Bool}
    (h : Move i xs ys j) (g : Move j us vs k) : Move i (xs++us) (ys++vs) k := by
  induction h with
  | nil => exact g
  | cons b x y f e xs ys ho hb ht ih => exact Move.cons b x y f k _ _ ho hb (ih g)

theorem move_id (xs : List Bool) : Move false xs xs false := by
  induction xs with
  | nil => exact Move.nil false
  | cons x xs ih => exact Move.cons false x x false false xs xs (by simp [bit]) (by simp [bit]) ih

theorem move_AB (q : Nat) : Move false (A q) (B q) false := by
  induction q with
  | zero => exact Move.nil false
  | succ q ih =>
    exact Move.cons false true false true false _ _ (by decide) (by decide)
      (Move.cons true false true false false _ _ (by decide) (by decide) ih)

theorem move_BA (q : Nat) : Move true (B q) (A q) true := by
  induction q with
  | zero => exact Move.nil true
  | succ q ih =>
    exact Move.cons true false true false true _ _ (by decide) (by decide)
      (Move.cons false true false true true _ _ (by decide) (by decide) ih)

theorem move_Z_AP (q : Nat) : Move true (Z q) (AP q) false :=
  move_append (move_BA q) (Move.cons true false true false false [] [] (by decide) (by decide) (Move.nil false))

theorem move_AP_Z (q : Nat) : Move false (AP q) (Z q) true :=
  move_append (move_AB q) (Move.cons false true false true true [] [] (by decide) (by decide) (Move.nil true))

theorem move_AP_Q (q : Nat) : Move false (AP q) (Q q) false :=
  move_append (move_AB q) (move_id [true])

theorem move_Q_AP (q : Nat) : Move true (Q q) (AP q) true :=
  move_append (move_BA q) (Move.cons true true true true true [] [] (by decide) (by decide) (Move.nil true))

theorem move_Q_Z (q : Nat) : Move false (Q q) (Z q) true :=
  move_append (move_id (B q)) (Move.cons false true false true true [] [] (by decide) (by decide) (Move.nil true))

theorem count_A (q : Nat) : count (A q) = q := by
  induction q with
  | zero => rfl
  | succ q ih => simp [A,count,bit,ih]; omega

theorem count_B (q : Nat) : count (B q) = q := by
  induction q with
  | zero => rfl
  | succ q ih => simp [B,count,bit,ih]; omega

theorem count_append (xs ys : List Bool) : count (xs++ys) = count xs + count ys := by
  induction xs with
  | nil => simp [count]
  | cons x xs ih => simp [count, ih]; omega

theorem count_Z (q : Nat) : count (Z q) = q := by simp [Z,count_append,count_B,count,bit]
theorem count_AP (q : Nat) : count (AP q) = q+1 := by simp [AP,count_append,count_A,count,bit]
theorem count_Q (q : Nat) : count (Q q) = q+1 := by simp [Q,count_append,count_B,count,bit]

#print axioms move_AB
#print axioms move_BA
#print axioms move_Z_AP
#print axioms move_AP_Z
#print axioms move_AP_Q
#print axioms move_Q_AP
#print axioms move_Q_Z
#print axioms bound
#print axioms tight
#print axioms move_balance
#print axioms even_no_in_ready
end EternalPath30
