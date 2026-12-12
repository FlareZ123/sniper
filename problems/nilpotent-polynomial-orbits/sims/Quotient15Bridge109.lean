import Std
namespace Quotient15Bridge109

def repunit (a : Int) : Nat → Int
  | 0 => 0
  | n+1 => 1+a*repunit a n

theorem pow_repunit (a : Int) (n : Nat) : a^n = 1+(a-1)*repunit a n := by
  induction n with
  | zero => simp [repunit]
  | succ n ih =>
    rw [Int.pow_succ, ih, repunit]
    grind

def terminal (a k c : Int) (t : Nat) : Prop :=
  let q := a-1
  let B := 1+a*q*k
  a^t = 1+q*B+(k-1)*B*(B-1)+c*B*(B-1)*(B-a)

def adjacent (a k c : Int) (n : Nat) : Prop :=
  let q := a-1
  let B := 1+a*q*k
  let C := a*k-1
  repunit a n = k*C*(1+q*(k-1+c*B))

theorem terminal_iff_adjacent (a k c : Int) (n : Nat)
    (ha : a ≠ 0) (hq : a ≠ 1) : terminal a k c (n+1) ↔ adjacent a k c n := by
  unfold terminal adjacent
  dsimp
  rw [pow_repunit, repunit]
  have he :
      (1+(a-1)*(1+a*repunit a n)) -
      (1+(a-1)*(1+a*(a-1)*k)+(k-1)*(1+a*(a-1)*k)*((1+a*(a-1)*k)-1)+
        c*(1+a*(a-1)*k)*((1+a*(a-1)*k)-1)*((1+a*(a-1)*k)-a)) =
      (a*(a-1))*(repunit a n-k*(a*k-1)*(1+(a-1)*(k-1+c*(1+a*(a-1)*k)))) := by grind
  constructor
  · intro h
    have hz : (a*(a-1))*(repunit a n-k*(a*k-1)*(1+(a-1)*(k-1+c*(1+a*(a-1)*k)))) = 0 := by omega
    have hq' : a-1 ≠ 0 := by omega
    have hz' := Int.mul_eq_zero.mp hz
    cases hz' with
    | inl h => exact False.elim ((Int.mul_ne_zero ha hq') h)
    | inr h => omega
  · intro h
    rw [h] at he ⊢
    simp at he
    omega

theorem repunit_mod_one (a : Int) (n : Nat) : (a-1) ∣ repunit a n - n := by
  induction n with
  | zero => simp [repunit]
  | succ n ih =>
    obtain ⟨z,hz⟩ := ih
    refine ⟨a*z+n,?_⟩
    rw [repunit]
    simp only [Int.natCast_succ]
    grind

theorem repunit_mod_zero (a : Int) (n : Nat) : a ∣ repunit a (n+1) - 1 := by
  rw [repunit]
  refine ⟨repunit a n,?_⟩
  omega

theorem neighboring_divisors (a k c : Int) (n : Nat) (h : adjacent a k c n) :
    let q := a-1
    let B := 1+a*q*k
    let C := a*k-1
    k*C ∣ repunit a n ∧ B ∣ repunit a (n+1) := by
  unfold adjacent at h
  dsimp at h ⊢
  constructor
  · exact ⟨1+(a-1)*(k-1+c*(1+a*(a-1)*k)),h⟩
  · refine ⟨1+a*k*(k-1)+c*a*(a-1)*k*(a*k-1),?_⟩
    rw [repunit,h]
    grind

theorem quadratic_congruence (a k c : Int) (n : Nat) (h : adjacent a k c n) :
    (a-1) ∣ k*k-k-n := by
  unfold adjacent at h
  dsimp at h
  obtain ⟨z,hz⟩ := repunit_mod_one a n
  refine ⟨z - k*k - k*(a*k-1)*(k-1+c*(1+a*(a-1)*k)),?_⟩
  rw [h] at hz
  grind

theorem coprime_overlap (a k c : Int) (n : Nat) (h : adjacent a k c n)
    (d : Int) (h1 : d ∣ a-1) (h2 : d ∣ k*(a*k-1)) : d ∣ (n : Int) := by
  have hd : d ∣ repunit a n := Int.dvd_trans h2 (neighboring_divisors a k c n h).1
  have hn := Int.dvd_trans h1 (repunit_mod_one a n)
  have ht := Int.dvd_sub hd hn
  have he : repunit a n - (repunit a n - (n:Int)) = (n:Int) := by omega
  simpa [he] using ht

theorem unit_adjacent (a k c : Int) (n : Nat) (h : adjacent a k c (n+1))
    (d : Int) (ha : d ∣ a) (hk : d ∣ k) : d ∣ (1:Int) := by
  have hd := Int.dvd_trans (Int.dvd_trans hk (Int.dvd_mul_right k (a*k-1))) (neighboring_divisors a k c (n+1) h).1
  have hr := Int.dvd_trans ha (repunit_mod_zero a n)
  have he : repunit a (n+1) - (repunit a (n+1) - 1) = 1 := by omega
  simpa [he] using Int.dvd_sub hd hr

theorem q15_numerator_nonzero (k : Int) : k*k-k-14 ≠ 0 := by
  intro h
  have he : (2*k-1)*(2*k-1) = 57 := by grind
  have hr : ((2*k-1)%5)*((2*k-1)%5)%5 = 2 := by
    rw [← Int.mul_emod, he]
    decide
  have h0 := Int.emod_nonneg (2*k-1) (by decide : (5:Int) ≠ 0)
  have h5 := Int.emod_lt_of_pos (2*k-1) (by decide : (0:Int) < 5)
  have hh : (2*k-1)%5=0 ∨ (2*k-1)%5=1 ∨ (2*k-1)%5=2 ∨ (2*k-1)%5=3 ∨ (2*k-1)%5=4 := by omega
  rcases hh with hh|hh|hh|hh|hh <;> rw [hh] at hr <;> omega

end Quotient15Bridge109
#print axioms Quotient15Bridge109.pow_repunit
#print axioms Quotient15Bridge109.terminal_iff_adjacent
#print axioms Quotient15Bridge109.repunit_mod_one
#print axioms Quotient15Bridge109.repunit_mod_zero
#print axioms Quotient15Bridge109.neighboring_divisors
#print axioms Quotient15Bridge109.quadratic_congruence
#print axioms Quotient15Bridge109.coprime_overlap
#print axioms Quotient15Bridge109.unit_adjacent
#print axioms Quotient15Bridge109.q15_numerator_nonzero
