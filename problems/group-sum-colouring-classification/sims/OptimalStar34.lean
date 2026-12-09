import Std

namespace OptimalStar34

set_option maxHeartbeats 0
set_option maxRecDepth 100000

abbrev Profile := Nat × Nat
abbrev Weights := Nat × Nat × Nat × Nat

def excess (p : Profile) (r : Nat) : Nat := (p.1-r)+(p.2-r)

def sameTail (p q : Profile) : Bool :=
  (List.range 4).all fun i => excess p (i+1) == excess q (i+1)

def code (c : Weights) (D : Nat) (p : Profile) : Nat :=
  (c.1 * 2^(D-excess p 4) + c.2.1 * 2^(D-excess p 3) +
    c.2.2.1 * 2^(D-excess p 2) + c.2.2.2 * 2^(D-excess p 1)) % 32768

def profiles (eps : Nat) : List Profile :=
  ((List.range 25).map fun a => (a,0)) ++
  ((List.range 10).flatMap fun a =>
    (List.range 10).filterMap fun b =>
      if 1 ≤ b ∧ b ≤ a ∧ a+b ≤ 8+eps then some (a,b) else none)

def check (eps : Nat) (c : Weights) : Bool :=
  (profiles eps).all fun p => (profiles eps).all fun q =>
    sameTail p q || code c (max (excess p 0) (excess q 0)) p !=
      code c (max (excess p 0) (excess q 0)) q

-- All five distinct rows of the eight coefficient vectors for s=11,...,18.
def table : List Weights :=
  [(1,23110,24120,16256), (1,29254,15928,16256),
   (1,8774,32312,16256), (1,582,32312,16256),
   (1,16966,32312,16256)]

-- The exact residue certificate; this is ordinary kernel reduction, not native_decide.
theorem tail_certificate : table.all (fun c => check 0 c && check 1 c) = true := by
  decide +kernel

#print axioms tail_certificate

-- Exact lower bound on the exponent gap for the decreasing early terms.
theorem pow_gap (d : Nat) (hd : 4 ≤ d) : d+2 < 2^d := by
  induction d with
  | zero => omega
  | succ d ih =>
    by_cases h : d < 4
    · have : d = 3 := by omega
      subst d
      decide
    · have := ih (by omega)
      rw [Nat.pow_succ]
      omega

#print axioms pow_gap

theorem early_rank_bound (i d n : Nat) (hi : 2 ≤ i) (hd : 4 ≤ d)
    (hn : n ≤ 2*(i+d)+1) : n / i < 2^d := by
  have hpos : 0 < i := by omega
  have hprod : 2*d+1 < i*(d+1) := by
    have h := Nat.mul_le_mul_right (d+1) hi
    omega
  have hlt : n < i*(d+3) := by
    have heq : i*(d+3) = i*(d+1)+2*i := by
      rw [show d+3 = (d+1)+2 by omega, Nat.mul_add, Nat.mul_comm i 2]
    rw [heq]
    omega
  have hq : n/i < d+3 := (Nat.div_lt_iff_lt_mul hpos).mpr (by
    rwa [Nat.mul_comm])
  have := pow_gap d hd
  omega

#print axioms early_rank_bound

end OptimalStar34
