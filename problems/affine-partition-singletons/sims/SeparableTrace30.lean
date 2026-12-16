import Std

namespace SeparableTrace30

-- The endpoint triangle row sizes are p for trace 0 and r for r>0.
-- Scalar contradictions used in the characteristic >= 5 proof.
theorem row_one (p r s : Nat) (_hp : 3 ≤ p) (hr : r = 1)
    (_hs : 0 < s) (hsp : s < p) : p+1 > r+s := by omega

theorem row_two (p r : Nat) (hp : 3 ≤ p) (hr : r < p)
    (h : r=0 ∨ r+2≥p+1) : r=0 ∨ r=p-1 := by omega

theorem forbidden_small_shift (p v : Nat) (hp : 5 ≤ p)
    (hv : v=p-1 ∨ v=p-2) :
    ∃ a : Nat, 2≤a ∧ a≤3 ∧ a≤p-2 ∧ a+v=p+1 := by
  rcases hv with h|h
  · exact ⟨2, by omega, by omega, by omega, by omega⟩
  · exact ⟨3, by omega, by omega, by omega, by omega⟩

-- If the smallest nonzero trace column is already saturated by a=0,
-- the entire consecutive prefix of labels for a>0 must avoid trace 1.
theorem avoid_one_interval (p a u : Nat) (hp : 3≤p)
    (_ha : 1≤a) (hap : a<p) (hu : u<p)
    (havoid : ∀ b : Nat, b<p-a → (b+u)%p ≠ 1) :
    2≤u ∧ u≤a+1 ∨ u=0 ∧ a=p-1 := by
  by_cases hu0 : u=0
  · right
    refine ⟨hu0,?_⟩
    by_cases h : a=p-1
    · exact h
    · exfalso
      have hb : 1<p-a := by omega
      have hh := havoid 1 hb
      rw [hu0, Nat.add_zero, Nat.mod_eq_of_lt (by omega)] at hh
      exact hh rfl
  · left
    have hu1 : u≠1 := by
      intro h
      have hh := havoid 0 (by omega)
      rw [h, Nat.zero_add, Nat.mod_eq_of_lt (by omega)] at hh
      exact hh rfl
    constructor
    · omega
    · by_cases h : u≤a+1
      · exact h
      · exfalso
        have hb : p+1-u<p-a := by omega
        have he : p+1-u+u=p+1 := by omega
        have hm : (p+1)%p=1 := by
          rw [Nat.add_comm p 1, Nat.add_mod_right, Nat.mod_eq_of_lt (by omega)]
        exact havoid (p+1-u) hb (by rw [he,hm])

-- In F9 encode a+i*b by 3*a+b with i^2=-1. Products and traces are exact.
def sub9 (x y : Nat) : Nat :=
  3*((x/3+3-y/3)%3)+(x%3+3-y%3)%3

def mul9 (x y : Nat) : Nat :=
  3*((x/3*(y/3)+9-x%3*(y%3))%3)+(x/3*(y%3)+x%3*(y/3))%3

def tr9 (x : Nat) : Nat := (2*(x/3))%3

def realShift (x : Nat) : Nat := if tr9 x=2 then 0 else 1

-- A six-point restriction already forces at least five distinct nonzero
-- products. Normalize the imaginary part of f(0) by a constant shift.
def pts : Array Nat := #[0,1,3,4,5,6]
def f9 (code j : Nat) : Nat :=
  3*realShift pts[j]! + if j=0 then 0 else (code / 3^(j-1))%3

def products (code : Nat) : Nat :=
  (List.range 6).foldl (fun mask j =>
    (List.range j).foldl (fun m k =>
      let z := mul9 (sub9 pts[j]! pts[k]!) (sub9 (f9 code j) (f9 code k))
      if z=0 then m else m ||| (2^(z-1))) mask) 0

def pop8 (n : Nat) : Nat :=
  (List.range 8).foldl (fun s i => s + (n/2^i)%2) 0

def allProducts : Bool :=
  (List.range 243).all (fun i => 5 ≤ pop8 (products i))

set_option maxRecDepth 20000 in
set_option maxHeartbeats 0 in
theorem p3_product_bound : allProducts = true := by decide

#print axioms row_one
#print axioms row_two
#print axioms forbidden_small_shift
#print axioms avoid_one_interval
#print axioms p3_product_bound

end SeparableTrace30
