import Std

namespace DyadicThreeGrade108

-- A zero trace with even next digit has no nonzero lower digits.
theorem zero_trace_even_digit (q S h : Int) (_hq : 0 < q)
    (hS : 0 <= S ∧ S < 2*q) (hh : h=0 ∨ h=2)
    (h0 : S-q*h=0) : S=0 ∧ h=0 := by
  rcases hh with rfl | rfl <;> simp_all <;> omega

-- A later trace is S+q modulo 2q when the shell digit is one.
-- If it vanishes, the trace at the shell was already zero.
theorem no_later_zero_trace (q S z : Int) (_hq : 0 < q)
    (hS : 0 <= S ∧ S < 2*q) (h0 : S+q+2*q*z=0) : S=q := by
  have hnon : 0 <= 2*q := by omega
  by_cases hz : 0 <= z
  · have hm := Int.mul_nonneg hnon hz
    omega
  · by_cases hz2 : z <= -2
    · have hm := Int.mul_le_mul_of_nonneg_left hz2 hnon
      simp [Int.mul_neg] at hm
      omega
    · have hz1 : z = -1 := by omega
      subst z
      simp at h0
      omega

-- The companion-last branch would require a square congruent to 3 mod 4.
theorem square_mod_four (g : Int) : (g*g)%4 ≠ 3 := by
  rw [Int.mul_emod]
  have h : g%4=0 ∨ g%4=1 ∨ g%4=2 ∨ g%4=3 := by omega
  rcases h with h | h | h | h <;> rw [h] <;> decide

theorem no_square_one_less (g q : Int) (h : g*g=q-1) (hq : q%4=0) : False := by
  have h3 : (g*g)%4=3 := by omega
  exact square_mod_four g h3

-- Odd divisors of powers of two, without importing a primality library.
theorem odd_dvd_two_pow (d w : Nat) (hd : d%2=1) (h : d ∣ 2^w) : d=1 := by
  induction w generalizing d with
  | zero => simp at h; exact h
  | succ w ih =>
    rw [Nat.pow_succ] at h
    rcases Nat.dvd_mul.mp h with ⟨a,b,ha,hb,hab⟩
    have hbpos := Nat.pos_of_dvd_of_pos hb (by decide : 0 < 2)
    have hble := Nat.le_of_dvd (by decide : 0 < 2) hb
    have hb12 : b=1 ∨ b=2 := by omega
    rcases hb12 with rfl | rfl
    · simp at hab
      subst d
      exact ih a hd ha
    · rw [←hab, Nat.mul_mod] at hd
      simp at hd

theorem consecutive_divisor (a w : Nat) (ha : 1 <= a)
    (h : a*(a+1) ∣ 2^w) : a=1 := by
  have hpar : a%2=0 ∨ a%2=1 := by omega
  rcases hpar with he | ho
  · have hd : a+1 ∣ 2^w := Nat.dvd_trans (Nat.dvd_mul_left (a+1) a) h
    have hdodd : (a+1)%2=1 := by omega
    have := odd_dvd_two_pow (a+1) w hdodd hd
    omega
  · exact odd_dvd_two_pow a w ho (Nat.dvd_trans (Nat.dvd_mul_right a (a+1)) h)

-- If the shell is not the top spatial shell, its next trace is q or -3q.
-- Together with the anti-compressed support size, only q=4,g=2 survives.
theorem nontop_shell (q g : Int) (hq : 4 <= q) (hg : 0 < g)
    (hb : g*g <= q) (h : 2*g=q ∨ 2*g=3*q) : q=4 ∧ g=2 := by
  have hge : 2 <= g := by omega
  have hgle : g <= 2 := by
    by_cases hlt : g <= 2
    · exact hlt
    · have hpos : 0 < g*(g-2) := Int.mul_pos hg (by omega)
      grind
  omega

-- The diagonal of A^2 in the top-shell case, using a constant-diagonal
-- last-grade projector of rank one on 4q vertices.
def diagResidual (q g k xi : Int) : Int := 4*q*(k-g*g)-k*k-xi*xi+2*g*g

theorem diag_no_early_shell (q g b l : Int) (_hq : 0 < q)
    (hb : b*b=g*g) (hl : l*l=g*g)
    (h : diagResidual q g (q-b) (-q-l)=0) : q=2*g*g+b+l := by
  have hp : q*(q-2*g*g-b-l)=0 := by
    unfold diagResidual at h
    grind
  rcases Int.mul_eq_zero.mp hp with he | he <;> omega

-- Complementing the formal nonprincipal spectrum reflects this equation.
theorem diag_reflection (q g k xi : Int) :
    diagResidual q g (4*q-k) (-xi)=diagResidual q g k xi := by
  unfold diagResidual
  grind

-- Three exact scalar equations for the earlier full shell case.
theorem diag_early_both_negative (q g : Int) (_hq : 0 < q)
    (h : diagResidual q g (3*q-g) (q-g)=0) : q=2*g*(g-1) := by
  have hp : q*(q-2*g*(g-1))=0 := by
    unfold diagResidual at h
    grind
  rcases Int.mul_eq_zero.mp hp with he | he <;> omega

theorem diag_early_opposite (q g b l : Int)
    (hsgn : (b=g ∧ l= -g) ∨ (b= -g ∧ l=g))
    (h : diagResidual q g (3*q-2*g-b) (q-2*g-l)=0) :
    q*q+(4*g-2*g*g)*q-4*g*g=0 := by
  unfold diagResidual at h
  rcases hsgn with ⟨rfl,rfl⟩ | ⟨rfl,rfl⟩ <;> grind

theorem diag_early_both_positive (q g : Int)
    (h : diagResidual q g (3*q-3*g) (q-3*g)=0) :
    q*q+(6*g-2*g*g)*q-8*g*g=0 := by
  unfold diagResidual at h
  grind

-- Cancel the positive square g^2 after q=g*x.
theorem cancel_opposite (g x : Int) (hg : 0 < g)
    (h : (g*x)*(g*x)+(4*g-2*g*g)*(g*x)-4*g*g=0) :
    x*(x+4-2*g)=4 := by
  have hp : (g*g)*(x*(x+4-2*g)-4)=0 := by grind
  have hgg : 0 < g*g := Int.mul_pos hg hg
  rcases Int.mul_eq_zero.mp hp with he | he <;> omega

theorem cancel_positive (g x : Int) (hg : 0 < g)
    (h : (g*x)*(g*x)+(6*g-2*g*g)*(g*x)-8*g*g=0) :
    x*(x+6-2*g)=8 := by
  have hp : (g*g)*(x*(x+6-2*g)-8)=0 := by grind
  have hgg : 0 < g*g := Int.mul_pos hg hg
  rcases Int.mul_eq_zero.mp hp with he | he <;> omega

theorem product_bound (x y c : Int) (hx : 0 < x) (hc : 0 < c)
    (h : x*y=c) : 1 <= y ∧ x <= c := by
  have hy : 0 < y := by
    by_cases h1 : 0 < y
    · exact h1
    · have hh := Int.mul_nonpos_of_nonneg_of_nonpos (Int.le_of_lt hx) (show y<=0 by omega)
      omega
  have hb := Int.mul_le_mul_of_nonneg_left (show 1<=y by omega) (Int.le_of_lt hx)
  omega

theorem exclude_early_negative (g x : Int) (hg : g%2=0) (hx : x%4=0)
    (h : x=2*(g-1)) : False := by omega

theorem exclude_early_opposite (g x : Int) (hx : 4 <= x)
    (h : x*(x+4-2*g)=4) : False := by
  have hb := product_bound x (x+4-2*g) 4 (by omega) (by decide) h
  have hx4 : x=4 := by omega
  subst x
  omega

theorem early_positive_exception (g x : Int) (hx : 4 <= x) (hdiv : x%4=0)
    (h : x*(x+6-2*g)=8) : g=4 ∧ x=4 := by
  have hb := product_bound x (x+6-2*g) 8 (by omega) (by decide) h
  have hx48 : x=4 ∨ x=8 := by omega
  rcases hx48 with rfl | rfl <;> simp_all <;> omega

-- All arithmetic possibilities with an earlier full spatial shell contradict
-- distinctness of the fourth eigenvalue.  The reflected pattern uses
-- diag_reflection and reverses the signs of b,l,xi.
theorem early_shell_impossible (g x b l : Int)
    (hg : 2 <= g) (hge : g%2=0) (hx : 4 <= x) (hxe : x%4=0)
    (hb : b=g ∨ b= -g) (hl : l=g ∨ l= -g)
    (h : diagResidual (g*x) g (3*(g*x)-2*g-b) ((g*x)-2*g-l)=0)
    (hne : (g*x)-2*g-l ≠ g) : False := by
  have hq : 0 < g*x := Int.mul_pos (by omega) (by omega)
  rcases hb with hb | hb <;> rcases hl with hl | hl
  · have hh := diag_early_both_positive (g*x) g (by rw [hb,hl] at h; unfold diagResidual at h ⊢; grind)
    have hp := cancel_positive g x (by omega) hh
    obtain ⟨hg4,hx4⟩ := early_positive_exception g x hx hxe hp
    rw [hl,hg4,hx4] at hne
    simp at hne
  · exact exclude_early_opposite g x hx (cancel_opposite g x (by omega) (diag_early_opposite (g*x) g b l (Or.inl ⟨hb,hl⟩) h))
  · exact exclude_early_opposite g x hx (cancel_opposite g x (by omega) (diag_early_opposite (g*x) g b l (Or.inr ⟨hb,hl⟩) h))
  · have hh := diag_early_both_negative (g*x) g hq (by rw [hb,hl] at h; unfold diagResidual at h ⊢; grind)
    have he : x=2*(g-1) := Int.eq_of_mul_eq_mul_left (show g ≠ 0 by omega) (by grind)
    exact exclude_early_negative g x hge hxe he

-- The zero-earlier-shell case: the diagonal identity and spectral radius
-- allow only opposite signs.  All powers-of-two arithmetic is over Nat.
theorem top_shell_opposite (q g w : Nat) (hq : q=2^w) (hq4 : 4<=q)
    (hg : 1<=g) (b l : Int) (hb : b=(g:Int) ∨ b= -(g:Int))
    (hl : l=(g:Int) ∨ l= -(g:Int))
    (h : (q:Int)=2*(g:Int)*(g:Int)+b+l)
    (hradius : -((q:Int)-b)<= -(q:Int)-l)
    (hne : -(q:Int)-l ≠ -(g:Int)) : b+l=0 ∧ q=2*g*g := by
  rcases hb with rfl | rfl <;> rcases hl with rfl | rfl
  · omega
  · constructor
    · omega
    · have hcast : (q:Int) = ((2*g*g : Nat):Int) := by
        simp [Int.natCast_mul]
        omega
      exact Int.natCast_inj.mp hcast
  · constructor
    · omega
    · have hcast : (q:Int) = ((2*g*g : Nat):Int) := by
        simp [Int.natCast_mul]
        omega
      exact Int.natCast_inj.mp hcast
  · have hg2 : 2<=g := by
      by_cases hg1 : g=1
      · subst g; simp at h; omega
      · omega
    let a := g-1
    have ha : 1<=a := by dsimp [a]; omega
    have hga : g=a+1 := by dsimp [a]; omega
    have hcast : (q:Int) = ((2*a*(a+1) : Nat):Int) := by
      simp [Int.natCast_mul]
      have hgaI : (g:Int)=(a:Int)+1 := by omega
      rw [hgaI] at h
      grind
    have hnat : q=2*a*(a+1) := Int.natCast_inj.mp hcast
    have hdiv : a*(a+1) ∣ 2^w := by
      rw [←hq,hnat]
      exact ⟨2, by grind⟩
    have ha1 := consecutive_divisor a w ha hdiv
    have hgval : g=2 := by omega
    have hqval : q=4 := by rw [hnat,ha1]
    rw [hgval,hqval] at hne
    simp at hne

#print axioms zero_trace_even_digit
#print axioms no_later_zero_trace
#print axioms square_mod_four
#print axioms no_square_one_less
#print axioms odd_dvd_two_pow
#print axioms consecutive_divisor
#print axioms nontop_shell
#print axioms diag_no_early_shell
#print axioms diag_reflection
#print axioms diag_early_both_negative
#print axioms diag_early_opposite
#print axioms diag_early_both_positive
#print axioms cancel_opposite
#print axioms cancel_positive
#print axioms product_bound
#print axioms exclude_early_negative
#print axioms exclude_early_opposite
#print axioms early_positive_exception
#print axioms early_shell_impossible
#print axioms top_shell_opposite

end DyadicThreeGrade108
