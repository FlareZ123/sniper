import Std

namespace PairGauge19

variable {α : Type}

def siteProd (w : α → Nat) : List α → Nat
  | [] => 1
  | x :: xs => w x * siteProd w xs

def ageFrom (w : α → Nat) (k : Nat) : List α → Nat
  | [] => 1
  | x :: xs => w x ^ k * ageFrom w (k+1) xs

def pairWeight (p : α → α → Nat) : List α → Nat
  | [] => 1
  | x :: xs => siteProd (p x) xs * pairWeight p xs

def gauge (w : α → Nat) (p : α → α → Nat) (xs : List α) : Nat :=
  ageFrom w 1 xs * pairWeight p xs

theorem siteProd_append_single (w : α → Nat) (xs : List α) (y : α) :
    siteProd w (xs ++ [y]) = siteProd w xs * w y := by
  induction xs with
  | nil => simp [siteProd]
  | cons x xs ih => simp only [List.cons_append, siteProd, ih]; ac_rfl

theorem age_shift (w : α → Nat) (xs : List α) (k : Nat) :
    ageFrom w (k+1) xs = siteProd w xs * ageFrom w k xs := by
  induction xs generalizing k with
  | nil => simp [siteProd, ageFrom]
  | cons x xs ih =>
    simp only [ageFrom, siteProd, Nat.pow_succ, ih (k+1)]
    ac_rfl

theorem age_append_single (w : α → Nat) (xs : List α) (y : α) (k : Nat) :
    ageFrom w k (xs ++ [y]) = ageFrom w k xs * w y ^ (k + xs.length) := by
  induction xs generalizing k with
  | nil => simp [ageFrom]
  | cons x xs ih =>
    simp only [List.cons_append, ageFrom, ih, List.length_cons]
    rw [show k + 1 + xs.length = k + (xs.length + 1) by omega]
    ac_rfl

theorem pair_append_single (p : α → α → Nat) (xs : List α) (y : α) :
    pairWeight p (xs ++ [y]) = pairWeight p xs * siteProd (fun x => p x y) xs := by
  induction xs with
  | nil => simp [pairWeight, siteProd]
  | cons x xs ih =>
    simp only [List.cons_append, pairWeight, siteProd_append_single, siteProd, ih]
    ac_rfl

theorem gauge_cons (w : α → Nat) (p : α → α → Nat) (x : α) (xs : List α) :
    gauge w p (x::xs) = gauge w p xs * siteProd w (x::xs) * siteProd (p x) xs := by
  simp only [gauge, ageFrom, Nat.pow_one, pairWeight, siteProd, age_shift w xs 1]
  ac_rfl

theorem gauge_append (w : α → Nat) (p : α → α → Nat) (xs : List α) (y : α) :
    gauge w p (xs ++ [y]) = gauge w p xs * w y ^ (1+xs.length) *
      siteProd (fun x => p x y) xs := by
  simp only [gauge, age_append_single, pair_append_single]; ac_rfl

-- Exactly the full FIFO transition: park at a previously vacant y, then delete x.
-- No distinctness or vacancy assumption is needed for the algebraic identity;
-- those hypotheses are supplied by the actual transition in the row oracle.
theorem fifo_gauge_cancel (w : α → Nat) (p : α → α → Nat) (x y : α) (xs : List α) :
    gauge w p (x::xs) * (w y ^ (1+xs.length) * siteProd (fun z => p z y) xs) =
      gauge w p (xs ++ [y]) * (siteProd w (x::xs) * siteProd (p x) xs) := by
  rw [gauge_cons, gauge_append]
  ac_rfl

-- The pair gauge changes only by factors involving the removed/inserted car.
-- This form uses local side order rather than global chronological ages.
theorem pair_fifo_cancel (p : α → α → Nat) (x y : α) (xs : List α) :
    pairWeight p (x::xs) * siteProd (fun z => p z y) xs =
      pairWeight p (xs ++ [y]) * siteProd (p x) xs := by
  rw [pair_append_single]; simp only [pairWeight]; ac_rfl

#print axioms siteProd_append_single
#print axioms age_shift
#print axioms age_append_single
#print axioms pair_append_single
#print axioms gauge_cons
#print axioms gauge_append
#print axioms fifo_gauge_cancel
#print axioms pair_fifo_cancel
end PairGauge19
