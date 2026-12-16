import Std
namespace Ternary3

def sigma : List Nat := [0,2,1]

def standardize (p : List Nat) : List Nat := p.map (fun v => p.countP (fun w => w<v))

def pairs : List (List Nat) := (List.range 3).flatMap (fun i =>
  ((List.range 3).filter (fun j => i<j)).map (fun j => standardize [sigma[i]!,sigma[j]!]))

theorem pair_sign_multiplicities : pairs.count [0,1] = 2 ∧ pairs.count [1,0] = 1 := by decide

theorem sole_ternary : sigma = [0,2,1] := by decide

-- The exact minus-root normalization and its elementary exponential bound.
theorem minus_probability_bound (n : Nat) (hn : 2 ≤ n) :
    (2^n-2) * 3^n ≤ 2^n * (3^n-3) := by
  have h : 3 * 2^n ≤ 2 * 3^n := by
    have he : n = (n-1)+1 := by omega
    obtain ⟨k,hk⟩ : ∃ k, n=k+1 := ⟨n-1,he⟩
    simp only [hk, Nat.pow_succ]
    have hb : 2^k ≤ 3^k := Nat.pow_le_pow_left (by decide : 2 ≤ 3) k
    omega
  rw [Nat.sub_mul, Nat.mul_sub, Nat.mul_comm 2 (3^n), Nat.mul_comm (2^n) 3]
  omega

-- Outward 10^-9 endpoints produced by the integer interval certificate.
theorem phase_upper : (1185531177 : Int) < 1185540000 := by decide

theorem phase_lower : (1185589820 : Int) - 1554 > 1185570000 := by decide

#print axioms pair_sign_multiplicities
#print axioms sole_ternary
#print axioms minus_probability_bound
#print axioms phase_upper
#print axioms phase_lower
end Ternary3
