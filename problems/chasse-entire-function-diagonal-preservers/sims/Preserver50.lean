import Std

set_option autoImplicit false
namespace Preserver50

-- Exact Bezout consequence for the two second-difference equations,
-- valid for the entire forward sequence, without negative shifts.
theorem step34_affine (u : Nat → Rat)
    (h3 : ∀ n, u (n+6) - 2*u (n+3) + u n = 0)
    (h4 : ∀ n, u (n+8) - 2*u (n+4) + u n = 0) :
    ∀ n, u (n+2) - 2*u (n+1) + u n = 0 := by
  intro n
  have a2 := h3 (n+2)
  have a3 := h3 (n+3)
  have a4 := h3 (n+4)
  have a5 := h3 (n+5)
  have b0 := h4 n
  have b1 := h4 (n+1)
  have b2 := h4 (n+2)
  have b3 := h4 (n+3)
  simp only [Nat.add_assoc, Nat.reduceAdd] at a2 a3 a4 a5 b0 b1 b2 b3
  grind

-- If each consecutive second difference vanishes the first
-- difference is globally constant.
theorem affine_from_second (u : Nat → Rat)
    (h : ∀ n, u (n+2) - 2*u (n+1) + u n = 0) :
    ∀ n, u (n+1) - u n = u 1 - u 0 := by
  intro n
  induction n with
  | zero => rfl
  | succ n ih =>
    have he := h n
    grind

-- The signs in the real-sample P18 proof have both periods 6 and 8.
theorem two_period {A : Type} (s : Nat → A)
    (h6 : ∀ n, s (n+6) = s n) (h8 : ∀ n, s (n+8) = s n) :
    ∀ n, s (n+2) = s n := by
  intro n
  calc
    s (n+2) = s ((n+2)+6) := (h6 (n+2)).symm
    _ = s (n+8) := by congr 1 <;> omega
    _ = s n := h8 n

-- Falling-factorial splitting: the initial r-support shift
-- leaves a binomial-type sequence in the remaining degree.
def fall (n : Nat) : Nat → Nat
  | 0 => 1
  | k+1 => fall n k * (n-k)

theorem fall_split (n r j : Nat) :
    fall (n+r) (r+j) = fall (n+r) r * fall n j := by
  induction j with
  | zero => simp [fall]
  | succ j ih =>
    have h : n+r-(r+j) = n-j := by omega
    change fall (n+r) (r+j+1) = fall (n+r) r * fall n (j+1)
    rw [fall, fall, ih, h, Nat.mul_assoc]

-- Newton coefficient reconstruction over rational scalars, all degrees.
-- w i encodes (-1)^i s_(i+1). The recurrence determines c_0=1 uniquely.
def sumTo (f : Nat → Rat) : Nat → Rat
  | 0 => 0
  | n+1 => sumTo f n + f n

theorem sumTo_congr (f g : Nat → Rat) (n : Nat)
    (h : ∀ i, i<n → f i=g i) : sumTo f n=sumTo g n := by
  induction n with
  | zero => rfl
  | succ n ih =>
    simp only [sumTo]
    rw [ih (fun i hi => h i (by omega)), h n (by omega)]

theorem newton_coeff_unique (a b w : Nat → Rat)
    (h0 : a 0 = b 0)
    (ha : ∀ k : Nat, 0<k → (k:Rat)*a k = sumTo (fun i => w i*a (k-(i+1))) k)
    (hb : ∀ k : Nat, 0<k → (k:Rat)*b k = sumTo (fun i => w i*b (k-(i+1))) k) :
    ∀ k, a k=b k := by
  intro k
  induction k using Nat.strongRecOn with
  | ind k ih =>
    by_cases hz : k=0
    · simpa [hz] using h0
    · have hp : 0<k := by omega
      have hs := sumTo_congr (fun i => w i*a (k-(i+1))) (fun i => w i*b (k-(i+1))) k (by
        intro i hi
        rw [ih (k-(i+1)) (by omega)])
      have he : (k:Rat)*(a k-b k)=0 := by
        have ha' := ha k hp
        have hb' := hb k hp
        grind
      have hk : (k:Rat) ≠ 0 := by exact_mod_cast hz
      rcases Rat.mul_eq_zero.mp he with h | h
      · exact False.elim (hk h)
      · grind

-- Nonzero near-zero root of the differentiated test polynomial
-- (z-a)^n*z: (n-r+1)z+r(z-a)=0 at z=ra/(n+1).
theorem derivative_root (a n r : Rat) (hn : 0 ≤ n) :
    (n-r+1)*(r*a/(n+1)) + r*(r*a/(n+1)-a)=0 := by
  have hnz : n+1 ≠ 0 := by grind
  have he := Rat.div_mul_cancel (a:=r*a) hnz
  grind

-- Clearing the denominator proves that this root is never zero
-- when the differentiated multiplicity r and test root a are nonzero.
theorem derivative_root_nonzero (a n r : Rat) (ha : a ≠ 0)
    (hr : r ≠ 0) (hn : 0 ≤ n) : r*a/(n+1) ≠ 0 := by
  intro h
  have hnz : n+1 ≠ 0 := by grind
  have he := Rat.div_mul_cancel (a:=r*a) hnz
  have hp : r*a=0 := by grind
  rcases Rat.mul_eq_zero.mp hp with h' | h'
  · exact hr h'
  · exact ha h'

end Preserver50

#print axioms Preserver50.step34_affine
#print axioms Preserver50.affine_from_second
#print axioms Preserver50.two_period
#print axioms Preserver50.fall_split
#print axioms Preserver50.sumTo_congr
#print axioms Preserver50.newton_coeff_unique
#print axioms Preserver50.derivative_root
#print axioms Preserver50.derivative_root_nonzero
