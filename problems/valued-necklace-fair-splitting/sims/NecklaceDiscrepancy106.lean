import Lean

namespace NecklaceDiscrepancy106

/-- The two endpoint choices have mean zero displacement and this exact mean square. -/
theorem endpoint_energy (a b e r : Rat) :
    b * (e + a*r)^2 + a * (e - b*r)^2 =
      (a+b) * (e^2 + a*b*r^2) := by grind

theorem endpoint_product (a b : Rat) (ha : 0 <= a) (hb : 0 <= b)
    (hs : a+b <= 1) : 4*a*b <= 1 := by
  have h := Rat.mul_nonneg (show 0 <= 1-(a+b) by grind) (show 0 <= 1+(a+b) by grind)
  have hsquare : 0 <= (a-b)*(a-b) := by
    rcases (Rat.le_total (a := 0) (b := a-b)) with h | h
    · exact Rat.mul_nonneg h h
    · have h' := Rat.mul_nonneg (show 0 <= -(a-b) by grind) (show 0 <= -(a-b) by grind)
      grind
  grind

inductive Cube : Nat → Type where
  | leaf : Int → Cube 0
  | node : Cube n → Cube n → Cube (n+1)

open Cube

def add : Cube n → Cube n → Cube n
  | leaf x, leaf y => leaf (x+y)
  | node l r, node l' r' => node (add l l') (add r r')

def sub : Cube n → Cube n → Cube n
  | leaf x, leaf y => leaf (x-y)
  | node l r, node l' r' => node (sub l l') (sub r r')

def total : Cube n → Int
  | leaf x => x
  | node l r => total l + total r

def energy : Cube n → Int
  | leaf x => x*x
  | node l r => energy l + energy r

def origin : Cube n → Int
  | leaf x => x
  | node l _ => origin l

def walsh : Cube n → Cube n
  | leaf x => leaf x
  | node l r => node (add (walsh l) (walsh r)) (sub (walsh l) (walsh r))

def unit : Cube n → Prop
  | leaf x => x*x = 1
  | node l r => unit l ∧ unit r

def signsExceptOrigin : Cube n → Prop
  | leaf x => x = 0
  | node l r => signsExceptOrigin l ∧ unit r

def bounded (lo hi : Int) : Cube n → Prop
  | leaf x => lo ≤ x ∧ x ≤ hi
  | node l r => bounded lo hi l ∧ bounded lo hi r

theorem total_add (x y : Cube n) : total (add x y) = total x + total y := by
  induction x with
  | leaf a => cases y; rfl
  | node l r hl hr =>
    cases y with
    | node a b => simp [add, total, hl, hr]; grind

theorem total_sub (x y : Cube n) : total (sub x y) = total x - total y := by
  induction x with
  | leaf a => cases y; rfl
  | node l r hl hr =>
    cases y with
    | node a b => simp [sub, total, hl, hr]; grind

theorem parallelogram (x y : Cube n) :
    energy (add x y) + energy (sub x y) = 2*(energy x + energy y) := by
  induction x with
  | leaf a => cases y; simp [add, sub, energy]; grind
  | node l r hl hr =>
    cases y with
    | node a b => simp [add, sub, energy]; have h1 := hl a; have h2 := hr b; grind

theorem walsh_energy (x : Cube n) : energy (walsh x) = 2^n * energy x := by
  induction x with
  | leaf a => simp [walsh, energy]
  | node l r hl hr =>
    simp [walsh, energy, parallelogram, hl, hr, Int.pow_succ]; grind

theorem walsh_total (x : Cube n) : total (walsh x) = 2^n * origin x := by
  induction x with
  | leaf a => simp [walsh, total, origin]
  | node l r hl hr =>
    simp [walsh, total, total_add, total_sub, hl, hr, origin, Int.pow_succ]; grind

theorem unit_energy (x : Cube n) (h : unit x) : energy x = 2^n := by
  induction x with
  | leaf a => simpa [unit, energy] using h
  | node l r hl hr =>
    simp [unit] at h
    simp [energy, hl h.1, hr h.2, Int.pow_succ]; grind

theorem signs_energy (x : Cube n) (h : signsExceptOrigin x) :
    energy x = 2^n - 1 := by
  induction x with
  | leaf a => simp [signsExceptOrigin] at h; simp [energy, h]
  | node l r hl hr =>
    simp [signsExceptOrigin] at h
    simp [energy, hl h.1, unit_energy r h.2, Int.pow_succ]; grind

theorem signs_origin (x : Cube n) (h : signsExceptOrigin x) : origin x = 0 := by
  induction x with
  | leaf a => exact h
  | node l r hl hr => exact hl h.1

theorem interval_energy (x : Cube n) (lo hi : Int) (h : bounded lo hi x) :
    energy x ≤ (lo+hi)*total x - (2^n)*lo*hi := by
  induction x with
  | leaf a =>
    simp [bounded] at h
    have hh := Int.mul_nonneg (show 0 ≤ a-lo by grind) (show 0 ≤ hi-a by grind)
    simp [energy, total]; grind
  | node l r hl hr =>
    simp [bounded] at h
    have h1 := hl h.1
    have h2 := hr h.2
    simp [energy, total, Int.pow_succ]; grind

/-- Integer Walsh range bound: the unscaled errors are twice the allocation errors. -/
theorem hadamard_range (x : Cube n) (h : signsExceptOrigin x) (lo hi : Int)
    (hb : bounded lo hi (walsh x)) : 4*((2:Int)^n-1) ≤ (hi-lo)^2 := by
  have he := walsh_energy x
  rw [signs_energy x h] at he
  have ht := walsh_total x
  rw [signs_origin x h, Int.mul_zero] at ht
  have hh := interval_energy (walsh x) lo hi hb
  rw [he, ht, Int.mul_zero, Int.zero_sub] at hh
  have hp : (0:Int) < 2^n := Int.pow_pos (by decide : (0:Int)<2)
  have hcancel : (2:Int)^n-1 ≤ -(lo*hi) := by
    by_cases hn : (2:Int)^n-1 ≤ -(lo*hi)
    · exact hn
    · have hc := Int.mul_lt_mul_of_pos_left (show -(lo*hi) < (2:Int)^n-1 by grind) hp
      grind
  have hsq : 0 ≤ (hi+lo)*(hi+lo) := by
    by_cases hz : 0 ≤ hi+lo
    · exact Int.mul_nonneg hz hz
    · have hneg := Int.mul_nonneg (show 0 ≤ -(hi+lo) by grind) (show 0 ≤ -(hi+lo) by grind)
      grind
  grind

/-- The nonheavy transfer bound used in the EF1 repair obstruction. -/
theorem ef1_repair_small (eps R low high : Rat)
    (hl : low ≤ 1+R*eps) (hh : 3-R*eps ≤ high)
    (hbudget : (2*R+1)*eps < 2) : low < high-eps := by grind

theorem ef1_repair_heavy (eps R low high : Rat) (he : 0 ≤ eps)
    (hl : low ≤ 1+R*eps) (hh : 7-R*eps ≤ high)
    (hbudget : (2*R+1)*eps < 2) : low < high-4 := by grind

#print axioms endpoint_energy
#print axioms endpoint_product
#print axioms walsh_energy
#print axioms walsh_total
#print axioms signs_energy
#print axioms interval_energy
#print axioms hadamard_range
#print axioms ef1_repair_small
#print axioms ef1_repair_heavy
end NecklaceDiscrepancy106
