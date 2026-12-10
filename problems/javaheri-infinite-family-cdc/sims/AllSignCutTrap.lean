import Std

namespace AllSignCutTrap

-- Six zero edge-sums force alternating labels on the hexagon.
def ZeroRing (z : Fin 6 -> Int) : Prop :=
  forall i : Fin 6, z i + z (i + 1) = 0

theorem hex_alternation (z : Fin 6 -> Int) (h : ZeroRing z) :
    z 2 = z 0 /\ z 4 = z 0 /\ z 1 = -z 0 /\
    z 3 = -z 0 /\ z 5 = -z 0 := by
  have h0 := h 0
  have h1 := h 1
  have h2 := h 2
  have h3 := h 3
  have h4 := h 4
  change z 0 + z 1 = 0 at h0
  change z 1 + z 2 = 0 at h1
  change z 2 + z 3 = 0 at h2
  change z 3 + z 4 = 0 at h3
  change z 4 + z 5 = 0 at h4
  omega

-- In the mixed I=(0,1,3), O=(2,4,5), shift-zero stack,
-- two matching equations suffice to force both zero-ring amplitudes to zero.
theorem mixed_zero_amplitudes (x y : Fin 6 -> Int)
    (hx : ZeroRing x) (hy : ZeroRing y)
    (m0 : x 2 + y 0 = 0) (m1 : x 4 + y 1 = 0) :
    x 0 = 0 /\ y 0 = 0 := by
  have ax := hex_alternation x hx
  have ay := hex_alternation y hy
  omega

-- Local sumPrefix sum identity for each hexagon.
theorem hex_sum (z : Fin 6 -> Int) :
    (z 0 + z 1) + (z 1 + z 2) + (z 2 + z 3) +
    (z 3 + z 4) + (z 4 + z 5) + (z 5 + z 0) =
    2 * (z 0 + z 1 + z 2 + z 3 + z 4 + z 5) := by omega

def sumPrefix (f : Nat -> Int) : Nat -> Int
  | 0 => 0
  | n+1 => sumPrefix f n + f n

theorem telescoping (f g : Nat -> Int)
    (h : forall n, f n = 2 * (g (n+1) - g n)) (n : Nat) :
    sumPrefix f n = 2 * (g n - g 0) := by
  induction n with
  | zero => simp [sumPrefix]
  | succ n ih =>
    change sumPrefix f n + f n = 2 * (g (n+1) - g 0)
    rw [ih, h n]
    omega

-- At a fully occupied mixed layer, pair 12 enters I1 and I2.
-- I1 can only exit through O0. Distinct outward ports force I2->O1
-- for pair 12, hence I2->O0 for the other path, pair 02.
theorem forced_mixed_assignment (x y : Nat)
    (hx : x = 0 \/ x = 1) (hy : y = 0 \/ y = 1)
    (hxy : Ne x y) (h12 : Ne y 0) : x = 0 /\ y = 1 := by
  omega

-- Pair IDs 0=01, 1=02, 2=12. None means closed.
def fullStep : Fin 3 -> Option (Fin 3)
  | 0 => none
  | 1 => some 1
  | 2 => some 0

def carry (f : Fin 3 -> Option (Fin 3)) : Nat -> Option (Fin 3) -> Option (Fin 3)
  | 0, p => p
  | n+1, p => carry f n (p.bind f)

theorem cap_pair_persists (n : Nat) : carry fullStep n (some 1) = some 1 := by
  induction n with
  | zero => rfl
  | succ n ih => exact ih

-- Enumerate all 20 inward triples and 3 cyclic shifts.
def triples : List (List Nat) :=
  (List.range 6).flatMap fun a =>
    (List.range 6).flatMap fun b =>
      (List.range 6).filterMap fun c =>
        if a < b && b < c then some [a,b,c] else none

def compatible (i : List Nat) (s : Nat) : Bool :=
  let o := (List.range 6).filter fun j => !(i.contains j)
  (List.range 3).all fun j => i[(j+s)%3]! % 2 != o[j]! % 2

def compatibleCount : Nat :=
  (triples.flatMap fun i => (List.range 3).filter fun s => compatible i s).length

set_option maxRecDepth 10000 in
set_option maxHeartbeats 1000000 in
theorem all_sign_fail_count : triples.length = 20 /\ compatibleCount = 24 := by decide

theorem mixed_shift_zero_incompatible : compatible [0,1,3] 0 = false := by decide

#print axioms hex_alternation
#print axioms mixed_zero_amplitudes
#print axioms hex_sum
#print axioms telescoping
#print axioms forced_mixed_assignment
#print axioms cap_pair_persists
#print axioms all_sign_fail_count
#print axioms mixed_shift_zero_incompatible
end AllSignCutTrap
