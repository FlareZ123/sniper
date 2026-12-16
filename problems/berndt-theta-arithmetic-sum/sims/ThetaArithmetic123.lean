import Std

namespace ThetaArithmetic123

def eps (n : Nat) : Int := if n % 2 = 0 then 1 else -1

theorem eps_add (a b : Nat) : eps (a+b) = eps a * eps b := by
  unfold eps
  have h := Nat.add_mod a b 2
  have ha := Nat.mod_lt a (by decide : 0 < 2)
  have hb := Nat.mod_lt b (by decide : 0 < 2)
  rcases Nat.eq_zero_or_pos (a % 2) with ha0 | ha1 <;>
    rcases Nat.eq_zero_or_pos (b % 2) with hb0 | hb1
  all_goals
    have hpar : (a+b)%2 = ((a%2)+(b%2))%2 := h
    repeat' first | split | omega | decide

theorem eps_mul_odd (a k : Nat) (hk : k % 2 = 1) : eps (a*k) = eps a := by
  unfold eps
  rw [Nat.mul_mod, hk, Nat.mul_one, Nat.mod_mod]

theorem eps_neg_sign (a : Nat) : eps (a+1) = -eps a := by
  rw [eps_add]
  change eps a * (-1) = -eps a
  omega

theorem eps_quotient (n k : Nat) (hk : k % 2 = 1) :
    eps (n/k) = eps n * eps (n%k) := by
  have h := Nat.mod_add_div n k
  have he := congrArg eps h
  rw [eps_add, Nat.mul_comm k, eps_mul_odd _ _ hk] at he
  have e : eps (n%k) = 1 ∨ eps (n%k) = -1 := by
    unfold eps; split <;> simp
  rcases e with e | e <;> rw [e] at he ⊢ <;> omega

def summand (h j k : Nat) : Int := eps (j+1+(h*j)/k)

theorem odd_h (h j k : Nat) (hh : h%2 = 1) (hk : k%2=1) :
    summand h j k = -eps (h*j%k) := by
  unfold summand
  rw [eps_add, eps_neg_sign, eps_quotient _ _ hk, Nat.mul_comm h j, eps_mul_odd _ _ hh]
  unfold eps
  split <;> split <;> omega

theorem even_h (h j k : Nat) (hh : h%2 = 0) (hk : k%2=1) :
    summand h j k = -eps j * eps (h*j%k) := by
  have he : eps (h*j) = 1 := by
    unfold eps; rw [Nat.mul_mod, hh, Nat.zero_mul]; decide
  unfold summand
  rw [eps_add, eps_neg_sign, eps_quotient _ _ hk, he, Int.one_mul]

-- If x and m are odd-scaled, the sign is preserved on the residue.
theorem scale_remainder (d a j b : Nat) (hd : d%2=1) :
    eps ((d*a*j) % (d*b)) = eps ((a*j)%b) := by
  rw [Nat.mul_assoc, Nat.mul_mod_mul_left, Nat.mul_comm d, eps_mul_odd _ _ hd]

theorem eps_odd_block (t b l : Nat) (hb : b%2=1) :
    eps (t+l*b) = eps t * eps l := by
  rw [eps_add, eps_mul_odd _ _ hb]

theorem eps_complement (b t : Nat) (hb : b%2=1) (ht : t ≤ b) :
    eps (b-t) = -eps t := by
  have h := eps_add (b-t) t
  rw [Nat.sub_add_cancel ht] at h
  have hb' : eps b = -1 := by unfold eps; simp [hb]
  rw [hb'] at h
  have e : eps t = 1 ∨ eps t = -1 := by unfold eps; split <;> simp
  rcases e with e | e <;> rw [e] at h ⊢ <;> omega

-- The total sign of an odd block is one.
def altSum : Nat → Int
  | 0 => 0
  | n+1 => altSum n + eps n

theorem altSum_pair (n : Nat) : altSum (2*n) = 0 := by
  induction n with
  | zero => rfl
  | succ n ih =>
    have he : eps (2*n) = 1 := by unfold eps; omega
    have ho : eps (2*n+1) = -1 := by rw [eps_neg_sign, he]
    rw [show 2*(n+1) = 2*n+1+1 by omega, altSum, altSum, ih, he, ho]
    decide

theorem altSum_odd (n : Nat) (hn : n%2=1) : altSum n = 1 := by
  have he : eps (2*(n/2)) = 1 := by unfold eps; omega
  calc
    altSum n = altSum (2*(n/2)+1) := congrArg altSum (by omega)
    _ = 1 := by rw [altSum, altSum_pair, he]; decide

theorem altSum_even (n : Nat) (hn : n%2=0) : altSum n = 0 := by
  calc
    altSum n = altSum (2*(n/2)) := congrArg altSum (by omega)
    _ = 0 := altSum_pair _

#print axioms eps_add
#print axioms eps_mul_odd
#print axioms eps_quotient
#print axioms odd_h
#print axioms even_h
#print axioms scale_remainder
#print axioms eps_odd_block
#print axioms eps_complement
#print axioms altSum_pair
#print axioms altSum_odd
#print axioms altSum_even
end ThetaArithmetic123
