import Std

set_option maxRecDepth 20000
set_option maxHeartbeats 0

namespace SeparableTransport50

def add (a b : Nat) := Nat.xor a b
def xt (a : Nat) : Nat := if a.testBit 3 then add (a*2) 19 else a*2
def mul (a b : Nat) : Nat :=
  add (add (if b.testBit 0 then a else 0) (if b.testBit 1 then xt a else 0))
      (add (if b.testBit 2 then xt (xt a) else 0) (if b.testBit 3 then xt (xt (xt a)) else 0))
def sq (a : Nat) := mul a a
def tr (a : Nat) := add (add a (sq a)) (add (sq (sq a)) (sq (sq (sq a))))
def W : List Nat := (List.range 16).filter (fun a => tr a == 0)
def D : List Nat := [0,5,1,2,6,4,3,7]
def E : List Nat := [0,1,4,5,3,2,7,6]
def f : List Nat := [0,2,3,6,5,1,4,7]
def g : List Nat := [0,4,5,7,2,1,3,6]
def pairs : List (Nat × Nat) := W.flatMap (fun x => W.map (fun y => (x,y)))
def B (x y : Nat) : Nat × Nat := (g[y]!, add x f[y]!)
def atSlice (t : Nat) (p : Nat × Nat) : Nat × Nat :=
  let b := B p.1 p.2
  (add (mul (add 1 t) p.1) (mul t b.1), add (mul (add 1 t) p.2) (mul t b.2))
def slice (t : Nat) := pairs.map (atSlice t)
def intercepts (t : Nat) := ((slice t).map (fun p => add (mul t p.1) (mul (add 1 t) p.2))).eraseDups

theorem trace_W : W = List.range 8 := by decide

theorem map_permutations : D.Nodup ∧ E.Nodup ∧ f.Nodup ∧ g.Nodup ∧
  ∀ c : Fin 8, D.contains c.val = true ∧ E.contains c.val = true ∧ f.contains c.val = true ∧ g.contains c.val = true := by decide

theorem inverse_maps : ∀ b : Fin 8, D[f[b.val]!]! = b.val ∧ E[f[b.val]!]! = g[b.val]! := by decide

theorem nonlinear_D : D[3]! ≠ add D[1]! D[2]! := by decide

theorem marked_zero : slice 0 = pairs := by decide

theorem marked_one : (slice 1).Nodup ∧ (slice 1).length = 64 ∧ (slice 1).all (fun p => W.contains p.1 && W.contains p.2) = true := by decide

theorem every_slice : ∀ t : Fin 16, (slice t.val).Nodup ∧ (slice t.val).length = 64 ∧
  (slice t.val).all (fun p => p.1 < 16 && p.2 < 16) = true := by decide

theorem mobius_row_count : ∀ t : Fin 16, 2 ≤ t.val → (intercepts t.val).length = 4 := by decide

theorem pair_criterion : ∀ c c' : Fin 8, c ≠ c' → ∃ v : Fin 16,
  tr v.val = 1 ∧ mul (add D[c.val]! D[c'.val]!) (add E[c.val]! E[c'.val]!) = add (sq v.val) (mul (add c.val c'.val) v.val) := by decide

-- Arithmetic implication of the per-trajectory intersection count. The
-- Möbius case has k^2 points, k=q/2 and c common-direction partners.
theorem mobius_common_bound (k c : Int) (hk : k > 2)
    (h : (2*k-2)*(2*k-1-c) ≤ 2*(k*k-1-c)) : k-1 ≤ c := by
  by_cases hc : k-1 ≤ c
  · exact hc
  · have hp : (2*k-4)*(k-1-c) > 0 := Int.mul_pos (by omega) (by omega)
    have he : (2*k-2)*(2*k-1-c) - 2*(k*k-1-c) = (2*k-4)*(k-1-c) := by grind
    omega

-- Non-Möbius rational maps of degree at most two meet any trajectory
-- direction at at most three field parameters, impossible for k>=8.
theorem degree_two_count (k : Int) (hk : k ≥ 8) :
    3*(k*k-1) < (2*k-2)*(2*k-1) := by
  have hp : 0 ≤ (k-8)*(k+2) := Int.mul_nonneg (by omega) (by omega)
  have he : (2*k-2)*(2*k-1) - 3*(k*k-1) = (k-8)*(k+2)+21 := by grind
  omega

#print axioms trace_W
#print axioms map_permutations
#print axioms inverse_maps
#print axioms nonlinear_D
#print axioms marked_zero
#print axioms marked_one
#print axioms every_slice
#print axioms mobius_row_count
#print axioms pair_criterion
#print axioms mobius_common_bound
#print axioms degree_two_count
end SeparableTransport50
