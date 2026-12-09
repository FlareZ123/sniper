import Std
namespace AbelianRainbowBound
-- Exact integer union-bound check for 1 <= n < 64, h >= 3, h | n.
def m (n : Nat) := n - 1 - ((3*n+3)/4)
def reprs (n : Nat) := 2*((3*n+3)/4) + 2 - n
def smallCheck (n h : Nat) : Bool :=
  if n == 0 || h < 3 || n % h != 0 || m n == 0 then true else
    let a := min (h-1) (m n)
    let b := m n - a
    let q := if h % 2 == 1 then 3 else 4
    let u := min ((reprs n - n/h + q-1)/q) ((reprs n + 3)/4)
    let v := (reprs n + 3)/4
    (a*2^v + b*2^u) < 2^(u+v)
theorem finite_union_bound : (List.range 64).all (fun n => (List.range 64).all (smallCheck n)) = true := by decide
#print axioms finite_union_bound
end AbelianRainbowBound

namespace CyclicRainbowConstants
-- The crude exponential-series and large-fiber union bounds.
theorem series_small (k : Nat) (hk : k ≥ 16) : 170*k < 2^k := by
  obtain ⟨j,hj⟩ : ∃ j, k = 16+j := ⟨k-16, by omega⟩
  subst k
  induction j with
  | zero => decide
  | succ j ih =>
    rw [show 16+(j+1) = (16+j)+1 by omega, Nat.pow_succ]
    omega

theorem fiber_union_small (m : Nat) (hm : m ≥ 32) :
    4 * 2^19 * (m+1) < 2^m := by
  obtain ⟨j,hj⟩ : ∃ j, m = 32+j := ⟨m-32, by omega⟩
  subst m
  induction j with
  | zero => decide
  | succ j ih =>
    rw [show 32+(j+1) = (32+j)+1 by omega, Nat.pow_succ]
    omega

example : (7 : Nat)^4 * 2 > 8^4 := by decide
example : 512*4 < (8 : Nat)^4 := by decide
#print axioms series_small
#print axioms fiber_union_small
end CyclicRainbowConstants
