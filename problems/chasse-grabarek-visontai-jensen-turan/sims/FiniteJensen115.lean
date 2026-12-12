import Std

set_option warningAsError true
set_option maxHeartbeats 800000

namespace FiniteJensen115

/- Integer factorial functional on the homogeneous monomial X^a Y^b. -/
def fac : Nat → Int
  | 0 => 1
  | n+1 => ((n : Int) + 1) * fac n

 theorem fac_pos (n : Nat) : 0 < fac n := by
  induction n with
  | zero => decide
  | succ n ih =>
    rw [fac]
    exact Int.mul_pos (by have := Int.natCast_nonneg n; omega) ih

/- F(a,b,l) is the alternating factorial functional on
   X^a Y^b (Y-X)^l, defined by exact binomial/Pascal recursion. -/
def F (a b : Nat) : Nat → Int
  | 0 => fac a * fac b
  | l+1 => F a (b+1) l - F (a+1) b l

 theorem signed_shift (a b l : Nat) :
    ((a : Int)+1)*F a (b+1) (l+1) - ((b : Int)+1)*F (a+1) b (l+1) =
      2*((l : Int)+1)*F (a+1) (b+1) l := by
  induction l generalizing a b with
  | zero =>
    simp only [F, fac, Int.natCast_succ]
    grind only
  | succ l ih =>
    have h1 := ih a (b+1)
    have h2 := ih (a+1) b
    clear ih
    have h3 : F (a+1) (b+1) (l+1) = F (a+1) (b+2) l - F (a+2) (b+1) l := rfl
    change ((a : Int)+1)*(F a (b+2) (l+1)-F (a+1) (b+1) (l+1)) - ((b : Int)+1)*(F (a+1) (b+1) (l+1)-F (a+2) b (l+1)) = 2*(((l+1 : Nat):Int)+1)*F (a+1) (b+1) (l+1)
    simp only [Int.natCast_succ] at h1 h2 ⊢
    grind only

 theorem diagonal_recurrence (a l : Nat) :
    ((a : Int)+1)*F a a (l+2) = 2*((l : Int)+1)*F (a+1) (a+1) l := by
  have h := signed_shift a a l
  change ((a:Int)+1)*(F a (a+1) (l+1)-F (a+1) a (l+1)) = _
  grind only

/- Double factorial for the even signed-binomial identity:
   ev(s) = 2^s (2s-1)!! = (2s)! / s! . -/
def ev : Nat → Int
  | 0 => 1
  | s+1 => 2 * (2*(s : Int)+1) * ev s

 theorem ev_fac (s : Nat) : ev s * fac s = fac (2*s) := by
  induction s with
  | zero => decide
  | succ s ih =>
    have hn : 2*(s+1) = (2*s)+1+1 := by omega
    change ev (s+1) * fac (s+1) = fac (2*(s+1))
    rw [hn]
    change (2*(2*(s:Int)+1)*ev s)*(((s:Int)+1)*fac s) = ((((2*s+1 : Nat):Int)+1) * ((((2*s : Nat):Int)+1)*fac (2*s)))
    simp only [Int.natCast_succ, Int.natCast_mul, Int.cast_ofNat_Int]
    grind only

 theorem signed_even (a s : Nat) :
    F a a (2*s) = fac (a+s) * fac a * ev s := by
  induction s generalizing a with
  | zero => simp [F, ev]
  | succ s ih =>
    have hn : 2*(s+1) = (2*s)+2 := by omega
    rw [hn]
    have h := diagonal_recurrence a (2*s)
    rw [ih (a+1)] at h
    have hsa : a+1+s = a+(s+1) := by omega
    rw [hsa] at h
    clear ih
    have hp : (a : Int)+1 ≠ 0 := by have := Int.natCast_nonneg a; omega
    apply Int.eq_of_mul_eq_mul_left hp
    change ((a:Int)+1)*F a a (2*s+2) = ((a:Int)+1)*(fac (a+(s+1))*fac a*(2*(2*(s:Int)+1)*ev s))
    have hfac : fac (a+1) = ((a:Int)+1)*fac a := rfl
    rw [hfac] at h
    simp only [Int.natCast_mul, Int.cast_ofNat_Int] at h
    grind only

#print axioms fac_pos
#print axioms signed_shift
#print axioms diagonal_recurrence
#print axioms ev_fac
#print axioms signed_even

end FiniteJensen115
