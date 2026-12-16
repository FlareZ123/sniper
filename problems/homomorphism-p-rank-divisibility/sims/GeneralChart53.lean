import Lean

namespace GeneralChart53

-- The coinduced orbit coordinates are determined by the zeroth coordinate.
def iter {E : Type} (L : E → E) : Nat → E → E
  | 0, x => x
  | n+1, x => L (iter L n x)

theorem iter_succ_right {E : Type} (L : E → E) (n : Nat) (x : E) :
    iter L (n+1) x = iter L n (L x) := by
  induction n with
  | zero => rfl
  | succ n ih => exact congrArg L ih

theorem iter_add {E : Type} (L : E → E) (m n : Nat) (x : E) :
    iter L (m+n) x = iter L m (iter L n x) := by
  induction m with
  | zero => simp [iter]
  | succ m ih => rw [Nat.succ_add]; simp only [iter, ih]

def orbit {E A : Type} (L : E → E) (lambda : E → A) (x : E) (n : Nat) : A :=
  lambda (iter L n x)

theorem orbit_equivariant {E A : Type} (L : E → E) (lambda : E → A)
    (x : E) (n : Nat) : orbit L lambda (L x) n = orbit L lambda x (n+1) := by
  simp only [orbit, iter_succ_right]

theorem orbit_periodic {E A : Type} (L : E → E) (lambda : E → A) (p : Nat)
    (hL : ∀ x, iter L p x = x) (x : E) (n : Nat) :
    orbit L lambda x (n+p) = orbit L lambda x n := by
  simp only [orbit, iter_add, hL]

theorem orbit_extraction {E A : Type} (L : E → E) (phi : E → Nat → A)
    (h : ∀ x n, phi (L x) n = phi x (n+1)) (x : E) (n : Nat) :
    phi x n = orbit L (fun y => phi y 0) x n := by
  induction n generalizing x with
  | zero => rfl
  | succ n ih => rw [← h, ih]; exact orbit_equivariant L _ x n

theorem orbit_additive {E A : Type} (addE : E → E → E) (addA : A → A → A)
    (L : E → E) (lambda : E → A)
    (hL : ∀ x y, L (addE x y) = addE (L x) (L y))
    (hl : ∀ x y, lambda (addE x y) = addA (lambda x) (lambda y))
    (x y : E) (n : Nat) :
    orbit L lambda (addE x y) n = addA (orbit L lambda x n) (orbit L lambda y n) := by
  have hiter : ∀ m x y, iter L m (addE x y) = addE (iter L m x) (iter L m y) := by
    intro m
    induction m with
    | zero => intros; rfl
    | succ m ih => intro x y; simp only [iter, ih, hL]
  simp only [orbit, hiter, hl]

-- If p*x is a multiple of p*D, cancellation yields D | x.
-- Applied with x = p^(e-1)*lambda(k), D = p^(e-1), in the variant below.
theorem cancel_positive_factor (a p x : Nat) (ha : 0 < a) :
    a*p ∣ a*x ↔ p ∣ x := by
  constructor
  · rintro ⟨k,hk⟩
    refine ⟨k, ?_⟩
    apply Nat.eq_of_mul_eq_mul_left ha
    simpa [Nat.mul_assoc] using hk
  · rintro ⟨k,hk⟩
    exact ⟨k, by rw [hk, Nat.mul_assoc]⟩

theorem top_torsion_reduces_zero (p e x : Nat) (hp : 0 < p) :
    p^(e+1) ∣ p^e*x ↔ p ∣ x := by
  rw [Nat.pow_succ]
  exact cancel_positive_factor (p^e) p x (Nat.pow_pos hp)

-- Exact norm kernel size from cardinalities; no division convention needed.
theorem norm_fiber_size (p e n k : Nat) (hp : 0 < p)
    (h : k*p^e = p^(n+e)) : k = p^n := by
  apply Nat.eq_of_mul_eq_mul_right (Nat.pow_pos hp)
  rw [← Nat.pow_add]
  exact h

-- Binary geometric identity, including d=0.
def carryProduct (q : Nat) : Nat → Nat
  | 0 => 1
  | d+1 => carryProduct q d * (1+q^(2^d))

theorem carry (q d : Nat) (hq : 1 ≤ q) :
    1+(q-1)*carryProduct q d = q^(2^d) := by
  induction d with
  | zero => simp [carryProduct]; omega
  | succ d ih =>
    simp only [carryProduct, Nat.pow_succ 2, Nat.pow_mul]
    have he : (q-1)*carryProduct q d = q^(2^d)-1 := by omega
    rw [← Nat.mul_assoc, he]
    have hpos : 1 ≤ q^(2^d) := Nat.pow_pos (by omega)
    have hsplit : q^(2^d)-1+1 = q^(2^d) := by omega
    calc
      1+(q^(2^d)-1)*(1+q^(2^d))
          = 1+(q^(2^d)-1)+(q^(2^d)-1)*q^(2^d) := by rw [Nat.mul_add, Nat.mul_one, Nat.add_assoc]
      _ = q^(2^d)+(q^(2^d)-1)*q^(2^d) := by rw [Nat.add_comm 1, hsplit]
      _ = (1+(q^(2^d)-1))*q^(2^d) := by rw [Nat.add_mul, Nat.one_mul]
      _ = (q^(2^d))^2 := by rw [Nat.add_comm 1, hsplit, Nat.pow_succ, Nat.pow_one]

-- Any sum of powers has divisibility at least its smallest exponent.
def powerSum (p : Nat) : List Nat → Nat
  | [] => 0
  | x::xs => p^x + powerSum p xs

theorem powerSum_dvd (p t : Nat) (xs : List Nat) (h : ∀ x ∈ xs, t ≤ x) :
    p^t ∣ powerSum p xs := by
  induction xs with
  | nil => simp [powerSum]
  | cons x xs ih =>
    have hx : t ≤ x := h x (by simp)
    have hr : ∀ y ∈ xs, t ≤ y := by intro y hy; exact h y (by simp [hy])
    have hd : p^t ∣ p^x := by
      refine ⟨p^(x-t), ?_⟩
      rw [← Nat.pow_add, Nat.add_sub_of_le hx]
    exact Nat.dvd_add hd (ih hr)

end GeneralChart53

#print axioms GeneralChart53.iter_succ_right
#print axioms GeneralChart53.iter_add
#print axioms GeneralChart53.orbit_equivariant
#print axioms GeneralChart53.orbit_periodic
#print axioms GeneralChart53.orbit_extraction
#print axioms GeneralChart53.orbit_additive
#print axioms GeneralChart53.cancel_positive_factor
#print axioms GeneralChart53.top_torsion_reduces_zero
#print axioms GeneralChart53.norm_fiber_size
#print axioms GeneralChart53.carry
#print axioms GeneralChart53.powerSum_dvd
