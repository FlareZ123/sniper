import Std
set_option maxRecDepth 4096
set_option maxHeartbeats 2000000
namespace Splice91
def strip3 : Nat → Nat → Nat × Nat
  | 0, n => (0,n)
  | fuel+1, n =>
    if n > 0 && n % 3 == 0 then
      let z := strip3 fuel (n/3)
      (z.1+1,z.2)
    else (0,n)
def ap (c n : Nat) : Nat × Nat :=
  (List.range n).foldl (fun (v,u) i =>
    let t := strip3 12 (4*i+c)
    (v+t.1,(u*t.2)%9)) (0,1)
def ratioCheck (N c d v u : Nat) : Bool :=
  let a := ap c N
  let b := ap 4 d
  a.1 == b.1+v && a.2 == (u*b.2)%9
theorem R_blocks : ratioCheck 2 1 2 0 1 = true ∧
    ratioCheck 4 1 4 1 4 = true ∧
    ratioCheck 10 1 10 0 4 = true ∧
    ratioCheck 6 3 6 0 1 = true := by decide
theorem seed26 : ratioCheck 26 1 25 3 4 = true ∧
    ratioCheck 78 3 77 4 4 = true ∧
    ratioCheck 130 5 129 3 7 = true ∧
    ratioCheck 130 1 129 3 2 = true := by decide
theorem seed2 : ratioCheck 2 1 1 0 8 = true ∧
    ratioCheck 2 3 1 1 4 = true := by decide
theorem block_mod9 (t : Nat) : ((3*t+1)*(3*t+2))%9 = 2 := by
  have ht : t%3 < 3 := Nat.mod_lt _ (by decide)
  have h1 : (3*t+1)%9 = 3*(t%3)+1 := by omega
  have h2 : (3*t+2)%9 = 3*(t%3)+2 := by omega
  rw [Nat.mul_mod, h1, h2]
  have h : t%3 = 0 ∨ t%3 = 1 ∨ t%3 = 2 := by omega
  rcases h with h | h | h <;> simp [h]
def good (u e : Nat) : Bool :=
  (u+e)%9 != 0 && (u+9-e%9)%9 != 0
theorem two_good : ∀ u e : Fin 9,
    u.val%3 ≠ 0 → e.val%3 ≠ 0 →
    ((good u.val e.val).toNat + (good (4*u.val) e.val).toNat +
      (good (7*u.val) e.val).toNat = 2) := by decide
theorem seed_log : ∀ w : Fin 9, (w.val*w.val)%9 = 7 →
    (108*(1+w.val))%243 ≠ 0 ∧
    (108*(10-w.val))%243 ≠ 0 := by decide
theorem tail_bound (W j t : Nat) (hW : 2 ≤ W) (hj : 6 ≤ j)
    (ht : 2*t+1 ≤ j) : 3*W+2+t ≤ W*(j-1) := by
  have hJ : j-4 ≥ 2 := by omega
  have hm := Nat.mul_le_mul_right (j-4) hW
  have he : j-1 = (j-4)+3 := by omega
  rw [he, Nat.mul_add]
  omega
#print axioms R_blocks
#print axioms seed26
#print axioms seed2
#print axioms block_mod9
#print axioms two_good
#print axioms seed_log
#print axioms tail_bound
end Splice91
