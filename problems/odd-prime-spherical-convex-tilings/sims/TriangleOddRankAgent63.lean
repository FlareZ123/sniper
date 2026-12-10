import Std.Tactic

-- At the largest coordinate M of the T row, a positive lattice step
-- would force q*M*g >= L*M-p.  But L >= p+4, g <= M,
-- q <= 2, M >= 1, and 2*M < p make this impossible.
theorem positive_rank_two_step_impossible
    (p M g q L : Nat) (hM : 1 <= M) (hg : g <= M)
    (hq : q <= 2) (hp : 2*M < p) (hL : p+4 <= L) :
    p + q*M*g < L*M := by
  have h1 : q*M*g <= 2*M*M :=
    Nat.mul_le_mul (Nat.mul_le_mul_right M hq) hg
  obtain ⟨d,hd⟩ : ∃ d : Nat, p = 2*M+1+d := by
    exact ⟨p-(2*M+1), by omega⟩
  obtain ⟨m,hm⟩ : ∃ m : Nat, M = m+1 := by
    exact ⟨M-1, by omega⟩
  have h2 : (p+4)*M <= L*M := Nat.mul_le_mul_right M hL
  have h3 : p+2*M*M < (p+4)*M := by
    rw [hd,hm]
    simp only [Nat.add_mul, Nat.mul_add, Nat.mul_one, Nat.one_mul]
    omega
  omega

#print axioms positive_rank_two_step_impossible
