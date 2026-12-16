import Std

namespace DepthNested65

-- Each step discards <ell visible representatives and at most one
-- private-label representative. Keeping one survivor after d steps
-- contradicts the extra own-label omission outside the d controlled rows.
theorem survivors (d ell s m removed : Nat)
    (hs : s <= d) (hm : d*ell+1 <= m)
    (hr : removed <= s*ell) : 1 <= m-removed := by
  have h := Nat.mul_le_mul_right ell hs
  omega

theorem enough_free (d ell s m removed : Nat)
    (hs : s < d) (hm : d*ell+1 <= m)
    (hr : removed <= s*ell) : ell+1 <= m-removed := by
  have h := Nat.mul_le_mul_right ell (show s+1 <= d by omega)
  rw [Nat.add_mul, Nat.one_mul] at h
  omega

-- If each of k failure sets fixes at least ell bits of an n-bit cube,
-- this is the strict counting inequality needed for a surviving assignment.
theorem strict_cube (k ell n : Nat) (hk : k < 2^ell)
    (hn : ell <= n) : k * 2^(n-ell) < 2^n := by
  have h := Nat.mul_lt_mul_of_pos_right hk (Nat.two_pow_pos (n-ell))
  have he : 2^ell * 2^(n-ell) = 2^n := by
    rw [← Nat.pow_add, show ell+(n-ell)=n by omega]
  omega

-- Exact leakage cap, one depth class contributes at most d*ell.
def cap (ell : Nat) : Nat -> Nat
  | 0 => 0
  | t+1 => cap ell t + t*ell

theorem cap_double (ell t : Nat) :
    2 * cap ell t = t*(t-1)*ell := by
  induction t with
  | zero => simp [cap]
  | succ t ih =>
    cases t with
    | zero => simp [cap]
    | succ t =>
      change 2 * (cap ell (t+1) + (t+1)*ell) = (t+2)*(t+1)*ell
      have ee : (t+2)*(t+1)*ell = (t+1)*t*ell + 2*((t+1)*ell) := by
        rw [Nat.mul_comm (t+2) (t+1), Nat.mul_add, Nat.add_mul, Nat.mul_comm (t+1) 2, Nat.mul_assoc 2]
      simp only [show t+1-1=t by omega] at ih
      rw [Nat.mul_add, ih, ee]


-- A conditional private-coordinate switch only needs to be togglable at
-- its current target and to leave later target coordinates unchanged.
-- This abstracts the triangular control ordering; graph legality and
-- component visibility are proved in the accompanying manuscript.
def repair {S : Type} (get : Nat -> S -> Bool) (sw : Nat -> S -> S)
    (want : Nat -> Bool) : Nat -> S -> S
  | 0, x => x
  | n+1, x => repair get sw want n (if get n x = want n then x else sw n x)

theorem repair_preserves {S : Type} (get : Nat -> S -> Bool)
    (sw : Nat -> S -> S) (want : Nat -> Bool)
    (pres : forall i j x, i < j -> get j (sw i x) = get j x)
    (n j : Nat) (hj : n <= j) (x : S) :
    get j (repair get sw want n x) = get j x := by
  induction n generalizing x with
  | zero => rfl
  | succ n ih =>
    simp only [repair]
    rw [ih (by omega)]
    split
    · rfl
    · exact pres n j x (by omega)

theorem repair_correct {S : Type} (get : Nat -> S -> Bool)
    (sw : Nat -> S -> S) (want : Nat -> Bool)
    (flip : forall i x, get i (sw i x) = !(get i x))
    (pres : forall i j x, i < j -> get j (sw i x) = get j x)
    (n i : Nat) (hi : i < n) (x : S) :
    get i (repair get sw want n x) = want i := by
  induction n generalizing x with
  | zero => omega
  | succ n ih =>
    simp only [repair]
    by_cases h : i < n
    · exact ih h _
    · have eq : i = n := by omega
      subst i
      rw [repair_preserves get sw want pres n n (by omega)]
      split
      · assumption
      · rw [flip]
        cases hx : get n x <;> cases hw : want n <;> simp_all

-- Uniform height-five tail; the small ell=9 interval is literal.
theorem quadratic_step (e : Nat) (he : 3 <= e) :
    (e+1)*(3*(e+1)+14) <= 2*(e*(3*e+14)) := by
  have h : e <= e*e := by
    have hh := Nat.mul_le_mul_left e (show 1 <= e by omega)
    simpa using hh
  simp only [Nat.mul_add, Nat.add_mul]
  omega

theorem height5_large (e : Nat) (he : 10 <= e) :
    e*(3*e+14) < 2^(e-1) := by
  obtain ⟨j,hj⟩ : exists j, e=10+j := ⟨e-10, by omega⟩
  subst e
  induction j with
  | zero => decide
  | succ j ih =>
    have h := quadratic_step (10+j) (by omega)
    have he : 10+(j+1)-1=(10+j-1)+1 := by omega
    rw [he, Nat.pow_succ, show 10+(j+1)=10+j+1 by omega]
    omega

#print axioms survivors
#print axioms enough_free
#print axioms strict_cube
#print axioms cap_double
#print axioms repair_preserves
#print axioms repair_correct
#print axioms quadratic_step
#print axioms height5_large
end DepthNested65
