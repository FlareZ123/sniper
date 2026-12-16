import Std

namespace HighHalf99

inductive Choice where
  | heavy | light | clique | missing
  deriving DecidableEq

-- The exact degree/deficit accounting used by the injection.
def weight (a b : Nat) : Choice → Nat
  | .heavy => a
  | .light => b
  | .clique => 1
  | .missing => 0

def loss (a b : Nat) : Choice → Nat
  | .heavy => 0
  | .light => a-b
  | .clique => a-1
  | .missing => a

theorem pair_split (a b : Nat) (hab : b ≤ a) (ha : 1 ≤ a) (c : Choice) :
    weight a b c + loss a b c = a := by
  cases c <;> simp [weight, loss] <;> omega

def degree : List (Nat × Nat × Choice) → Nat
  | [] => 0
  | (a,b,c)::xs => weight a b c + degree xs

def deficit : List (Nat × Nat × Choice) → Nat
  | [] => 0
  | (a,b,c)::xs => loss a b c + deficit xs

def capacity : List (Nat × Nat × Choice) → Nat
  | [] => 0
  | (a,_,_)::xs => a + capacity xs

theorem degree_deficit (xs : List (Nat × Nat × Choice))
    (ok : ∀ t ∈ xs, t.2.1 ≤ t.1 ∧ 1 ≤ t.1) :
    degree xs + deficit xs = capacity xs := by
  induction xs with
  | nil => rfl
  | cons t xs ih =>
    rcases t with ⟨a,b,c⟩
    have ht := ok (a,b,c) (by simp)
    have htail := ih (by intro u hu; exact ok u (by simp [hu]))
    have h := pair_split a b ht.1 ht.2 c
    simp only [degree,deficit,capacity]
    omega

-- Exact integer scalar gates from the analytic proof.
theorem ratio_s (s : Nat) (hs : 8 ≤ s) : 81*s ≤ 8*(s+1)*(s+1) := by
  obtain ⟨t, rfl⟩ := Nat.exists_eq_add_of_le hs
  simp only [Nat.add_mul, Nat.mul_add]
  omega

theorem analytic_margin : 21*100*63 + 64*63 + 64*100 < 40*64*63 := by decide

theorem moment_constant : 242*3*512 + 561*512 + 2601*81 < 21*81*512 := by decide

theorem far_margin : 2*100*24*16^4 < 3*640^3 := by decide

-- For 0<=s<=7 the small-pair high-half argument has a uniform margin.
theorem small_s_margin (s : Nat) (h : s ≤ 7) :
    2 * 15^s < 3 * 8^s * (s+1)^2 := by
  have hcases : s=0 ∨ s=1 ∨ s=2 ∨ s=3 ∨ s=4 ∨ s=5 ∨ s=6 ∨ s=7 := by omega
  rcases hcases with h0|h1|h2|h3|h4|h5|h6|h7 <;> subst s <;> decide

theorem eight_prime_cutoff : 2*3*5*7*11*13*17*19 > 48*9*4^7 := by decide

theorem max_prime_cutoff : 48*9*4^2 = 2*3*1152 := by decide

theorem power_square_step (a : Nat) (ha : 3 ≤ a) :
    (a+1)*(a+1) ≤ 2*(a*a) := by
  have h := Nat.mul_le_mul_right a ha
  simp only [Nat.add_mul, Nat.mul_add, Nat.mul_one, Nat.one_mul]
  omega

theorem power_square (t : Nat) : (4+t)*(4+t) ≤ 2^(4+t) := by
  induction t with
  | zero => decide
  | succ t ih =>
    have h := power_square_step (4+t) (by omega)
    have h' := Nat.mul_le_mul_left 2 ih
    rw [Nat.add_succ, Nat.pow_succ]
    rw [Nat.mul_comm (2^(4+t)) 2]
    exact Nat.le_trans h h'


#print axioms pair_split
#print axioms degree_deficit
#print axioms ratio_s
#print axioms analytic_margin
#print axioms small_s_margin
#print axioms eight_prime_cutoff
#print axioms max_prime_cutoff
#print axioms moment_constant
#print axioms far_margin
#print axioms power_square
end HighHalf99
