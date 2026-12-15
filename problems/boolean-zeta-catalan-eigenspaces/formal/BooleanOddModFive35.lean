import Std
import Init.GrindInstances.Ring.Fin

open Lean.Grind
set_option linter.unusedSectionVars false
set_option linter.unusedSimpArgs false
set_option maxHeartbeats 150000

namespace OddCatalan35

abbrev F := Fin 5
abbrev Poly (R : Type) := Nat → R

section Algebra
variable {R : Type} [CommRing R]

def zeroP : Poly R := fun _ => 0
def constP (a : R) : Poly R := fun | 0 => a | _+1 => 0
def addP (p q : Poly R) : Poly R := fun i => p i + q i
def negP (p : Poly R) : Poly R := fun i => -p i
def subP (p q : Poly R) : Poly R := fun i => p i - q i
def scaleP (a : R) (p : Poly R) : Poly R := fun i => a * p i
def tailP (p : Poly R) : Poly R := fun i => p (i+1)
def shiftP (p : Poly R) : Poly R := fun | 0 => 0 | i+1 => p i

def bounded (n : Nat) (p : Poly R) : Prop := ∀ i, n < i → p i = 0

def shiftN (k : Nat) (p : Poly R) : Poly R := match k with
  | 0 => p
  | k+1 => shiftP (shiftN k p)

def mono (n : Nat) (a : R) : Poly R := fun i => if i = n then a else 0

def u (n : Nat) (p : Poly R) : Poly R := match n with
  | 0 => constP (p 0)
  | n+1 => addP (constP (p 0)) (addP (u n (tailP p)) (shiftP (u n (tailP p))))

def j (n : Nat) (p : Poly R) : Poly R := fun i => if i ≤ n then p (n-i) else 0

def l (n : Nat) (p : Poly R) : Poly R := j n (u n (j n p))

def ev (n : Nat) (p : Poly R) (x y : R) : R := match n with
  | 0 => p 0
  | n+1 => p 0 * x^(n+1) + y * ev n (tailP p) x y

@[simp] theorem zeroP_apply (i : Nat) : (zeroP : Poly R) i = 0 := rfl
@[simp] theorem constP_zero (a : R) : constP a 0 = a := rfl
@[simp] theorem constP_succ (a : R) (i : Nat) : constP a (i+1) = 0 := rfl
@[simp] theorem shiftP_zero (p : Poly R) : shiftP p 0 = 0 := rfl
@[simp] theorem shiftP_succ (p : Poly R) (i : Nat) : shiftP p (i+1) = p i := rfl
@[simp] theorem tailP_shiftP (p : Poly R) : tailP (shiftP p) = p := rfl
@[simp] theorem tailP_constP (a : R) : tailP (constP a) = zeroP := rfl
@[simp] theorem addP_apply (p q : Poly R) (i : Nat) : addP p q i = p i + q i := rfl
@[simp] theorem negP_apply (p : Poly R) (i : Nat) : negP p i = -p i := rfl
@[simp] theorem subP_apply (p q : Poly R) (i : Nat) : subP p q i = p i - q i := rfl
@[simp] theorem scaleP_apply (a : R) (p : Poly R) (i : Nat) : scaleP a p i = a * p i := rfl
@[simp] theorem tailP_apply (p : Poly R) (i : Nat) : tailP p i = p (i+1) := rfl

theorem bounded_mono {p : Poly R} (h : bounded n p) (h' : n ≤ m) : bounded m p := by
  intro i hi; exact h i (by omega)

theorem bounded_tail {p : Poly R} (h : bounded (n+1) p) : bounded n (tailP p) := by
  intro i hi; exact h (i+1) (by omega)

theorem bounded_shift {p : Poly R} (h : bounded n p) : bounded (n+1) (shiftP p) := by
  intro i hi; cases i with
  | zero => rfl
  | succ i => exact h i (by omega)

theorem bounded_const (n : Nat) (a : R) : bounded n (constP a) := by
  intro i hi; cases i with
  | zero => omega
  | succ i => rfl

theorem bounded_add {p q : Poly R} (hp : bounded n p) (hq : bounded n q) : bounded n (addP p q) := by
  intro i hi; simp [hp i hi, hq i hi, Semiring.add_zero]

theorem bounded_sub {p q : Poly R} (hp : bounded n p) (hq : bounded n q) : bounded n (subP p q) := by
  intro i hi; simp only [subP_apply, hp i hi, hq i hi]; grind

theorem bounded_scale {p : Poly R} (hp : bounded n p) (a : R) : bounded n (scaleP a p) := by
  intro i hi; simp [hp i hi, Semiring.mul_zero]

theorem bounded_zero (n : Nat) : bounded n (zeroP : Poly R) := by
  intro i hi; rfl

theorem bounded_shiftN {p : Poly R} (h : bounded n p) (k : Nat) : bounded (n+k) (shiftN k p) := by
  induction k with
  | zero => exact h
  | succ k ih => exact bounded_shift ih

theorem bounded_j (n : Nat) (p : Poly R) : bounded n (j n p) := by
  intro i hi; simp [j, show ¬ i ≤ n by omega]

theorem bounded_u (n : Nat) (p : Poly R) : bounded n (u n p) := by
  induction n generalizing p with
  | zero => exact bounded_const 0 _
  | succ n ih =>
    exact bounded_add (bounded_const _ _) (bounded_add (bounded_mono (ih _) (by omega)) (bounded_shift (ih _)))

theorem j_j {p : Poly R} (hp : bounded n p) : j n (j n p) = p := by
  funext i; by_cases hi : i ≤ n
  · simp [j, hi, show n-i ≤ n by omega, show n-(n-i)=i by omega]
  · simp [j, hi, hp i (by omega)]

theorem j_add (n : Nat) (p q : Poly R) : j n (addP p q) = addP (j n p) (j n q) := by
  funext i; by_cases hi : i ≤ n <;> simp [j, hi, Semiring.add_zero]

theorem j_sub (n : Nat) (p q : Poly R) : j n (subP p q) = subP (j n p) (j n q) := by
  funext i; by_cases hi : i ≤ n <;> simp only [j, hi, ite_true, ite_false, subP_apply] <;> grind

theorem j_scale (n : Nat) (a : R) (p : Poly R) : j n (scaleP a p) = scaleP a (j n p) := by
  funext i; by_cases hi : i ≤ n <;> simp [j, hi, Semiring.mul_zero]

theorem u_zero (n : Nat) : u n (zeroP : Poly R) = zeroP := by
  induction n with
  | zero => funext i; cases i <;> rfl
  | succ n ih =>
    have ht : tailP (zeroP : Poly R) = zeroP := rfl
    simp only [u, ht, ih]; funext i; cases i <;> simp [Semiring.add_zero]

theorem u_add (n : Nat) (p q : Poly R) : u n (addP p q) = addP (u n p) (u n q) := by
  induction n generalizing p q with
  | zero => funext i; cases i <;> simp [u, Semiring.add_zero]
  | succ n ih =>
    have ht : tailP (addP p q) = addP (tailP p) (tailP q) := rfl
    simp only [u, ht, ih]; funext i; cases i <;> simp <;> grind

theorem u_scale (n : Nat) (a : R) (p : Poly R) : u n (scaleP a p) = scaleP a (u n p) := by
  induction n generalizing p with
  | zero => funext i; cases i <;> simp [u, Semiring.mul_zero]
  | succ n ih =>
    have ht : tailP (scaleP a p) = scaleP a (tailP p) := rfl
    simp only [u, ht, ih]; funext i; cases i <;> simp <;> grind

theorem u_sub (n : Nat) (p q : Poly R) : u n (subP p q) = subP (u n p) (u n q) := by
  have h (p q : Poly R) : subP p q = addP p (scaleP (-1) q) := by
    funext i; simp; grind
  rw [h, u_add, u_scale, h]

theorem u_shift (n : Nat) (p : Poly R) : u (n+1) (shiftP p) = addP (u n p) (shiftP (u n p)) := by
  simp only [u, shiftP_zero, tailP_shiftP]; funext i; cases i <;> simp <;> grind

theorem u_stable {p : Poly R} (hp : bounded n p) : u (n+1) p = u n p := by
  induction n generalizing p with
  | zero =>
    have ht : tailP p = zeroP := by funext i; exact hp (i+1) (by omega)
    change addP (constP (p 0)) (addP (constP (p 1)) (shiftP (constP (p 1)))) = constP (p 0)
    rw [hp 1 (by omega)]
    funext i; cases i with
    | zero => simp; grind
    | succ i => cases i <;> simp <;> grind
  | succ n ih =>
    rw [u, ih (bounded_tail hp), u]

theorem u_stable_more {p : Poly R} (hp : bounded n p) (k : Nat) : u (n+k) p = u n p := by
  induction k with
  | zero => rfl
  | succ k ih => rw [show n+(k+1)=n+k+1 by omega, u_stable (bounded_mono hp (by omega)), ih]

theorem ev_add (n : Nat) (p q : Poly R) (x y : R) : ev n (addP p q) x y = ev n p x y + ev n q x y := by
  induction n generalizing p q with
  | zero => rfl
  | succ n ih =>
    have ht : tailP (addP p q) = addP (tailP p) (tailP q) := rfl
    simp only [ev, addP_apply, ht, ih]; grind

theorem ev_scale (n : Nat) (a : R) (p : Poly R) (x y : R) : ev n (scaleP a p) x y = a * ev n p x y := by
  induction n generalizing p with
  | zero => rfl
  | succ n ih =>
    have ht : tailP (scaleP a p) = scaleP a (tailP p) := rfl
    simp only [ev, scaleP_apply, ht, ih]; grind

theorem ev_sub (n : Nat) (p q : Poly R) (x y : R) : ev n (subP p q) x y = ev n p x y - ev n q x y := by
  have h : subP p q = addP p (scaleP (-1) q) := by funext i; simp; grind
  rw [h, ev_add, ev_scale]; grind

theorem ev_zero (n : Nat) (x y : R) : ev n (zeroP : Poly R) x y = 0 := by
  induction n with
  | zero => rfl
  | succ n ih =>
    have ht : tailP (zeroP : Poly R) = zeroP := rfl
    simp only [ev, zeroP_apply, ht, ih]; grind

theorem ev_const (n : Nat) (a x y : R) : ev n (constP a) x y = a*x^n := by
  cases n with
  | zero => simp [ev, Semiring.pow_zero, Semiring.mul_one]
  | succ n => simp only [ev, constP_zero, tailP_constP, ev_zero]; grind

theorem ev_shift (n : Nat) (p : Poly R) (x y : R) : ev (n+1) (shiftP p) x y = y * ev n p x y := by
  simp only [ev, shiftP_zero, tailP_shiftP]; grind

theorem ev_mulx {p : Poly R} (hp : bounded n p) (x y : R) : ev (n+1) p x y = x * ev n p x y := by
  induction n generalizing p with
  | zero =>
    have ht : tailP p = zeroP := by funext i; exact hp (i+1) (by omega)
    change p 0 * x^1 + y * p 1 = x * p 0
    rw [hp 1 (by omega)]; grind
  | succ n ih =>
    rw [ev, ih (bounded_tail hp), ev, Semiring.pow_succ]; grind

theorem ev_u (n : Nat) (p : Poly R) (x y : R) : ev n (u n p) x y = ev n p x (x+y) := by
  induction n generalizing p with
  | zero => rfl
  | succ n ih =>
    rw [u, ev_add, ev_add, ev_const, ev_shift, ev_mulx (bounded_u _ _), ih, ev]; grind

theorem ev_at_zero (n : Nat) (p : Poly R) (x : R) : ev n p x 0 = p 0*x^n := by
  cases n <;> simp [ev, Semiring.pow_zero, Semiring.mul_one, Semiring.zero_mul, Semiring.add_zero]

theorem ev_at_inf (n : Nat) (p : Poly R) (y : R) : ev n p 0 y = p n*y^n := by
  induction n generalizing p with
  | zero => simp [ev, Semiring.pow_zero, Semiring.mul_one]
  | succ n ih => simp only [ev, Semiring.pow_succ, ih, tailP_apply]; grind

theorem pow_mul (a b : R) (n : Nat) : (a*b)^n = a^n*b^n := by
  induction n with
  | zero => simp [Semiring.pow_zero, Semiring.mul_one]
  | succ n ih => simp only [Semiring.pow_succ, ih]; grind

theorem ev_homogeneous (n : Nat) (p : Poly R) (a x y : R) : ev n p (a*x) (a*y) = a^n * ev n p x y := by
  induction n generalizing p with
  | zero => simp [ev, Semiring.pow_zero, Semiring.one_mul]
  | succ n ih => simp only [ev, ih, Semiring.pow_succ, pow_mul]; grind


theorem reconstruct (p : Poly R) : addP (constP (p 0)) (shiftP (tailP p)) = p := by
  funext i; cases i <;> simp <;> grind

theorem mono_zero (a : R) : mono 0 a = constP a := by
  funext i; cases i <;> simp [mono]

theorem mono_succ (n : Nat) (a : R) : mono (n+1) a = shiftP (mono n a) := by
  funext i; cases i <;> simp [mono]

theorem bounded_monomial (n : Nat) (a : R) : bounded n (mono n a) := by
  intro i hi; simp [mono, show i ≠ n by omega]

theorem j_const (n : Nat) (a : R) : j n (constP a) = mono n a := by
  funext i; by_cases h : i=n
  · subst i; simp [j, mono]
  · by_cases hi : i ≤ n
    · have hpos : n-i > 0 := by omega
      have hh : constP a (n-i) = 0 := by
        cases hni : n-i with
        | zero => omega
        | succ k => rfl
      simp [j, mono, h, hi, hh]
    · simp [j, mono, h, hi]

theorem j_shift (n : Nat) (p : Poly R) : j (n+1) (shiftP p) = j n p := by
  funext i; by_cases hi : i ≤ n
  · have hh : n+1-i = (n-i)+1 := by omega
    simp [j, hi, show i ≤ n+1 by omega, hh]
  · by_cases h : i = n+1
    · subst i; simp [j, hi]
    · simp [j, hi, show ¬ i ≤ n+1 by omega]

theorem j_stable {p : Poly R} (hp : bounded n p) : j (n+1) p = shiftP (j n p) := by
  funext i; cases i with
  | zero => simp [j, hp (n+1) (by omega)]
  | succ i =>
    by_cases hi : i ≤ n
    · simp [j, hi, show i+1 ≤ n+1 by omega, show n+1-(i+1)=n-i by omega]
    · simp [j, hi, show ¬i+1 ≤ n+1 by omega]

theorem ev_mono (n k : Nat) (hk : k ≤ n) (a x y : R) : ev n (mono k a) x y = a*x^(n-k)*y^k := by
  induction n generalizing k with
  | zero =>
    have hk0 : k=0 := by omega
    subst k
    simp [mono_zero, ev_const, Semiring.pow_zero, Semiring.mul_one]
  | succ n ih =>
    cases k with
    | zero => simp [mono_zero, ev_const, Semiring.pow_zero, Semiring.mul_one]
    | succ k =>
      rw [mono_succ, ev_shift, ih k (by omega), show n+1-(k+1)=n-k by omega, Semiring.pow_succ]; grind

theorem ev_j {p : Poly R} (hp : bounded n p) (x y : R) : ev n (j n p) x y = ev n p y x := by
  induction n generalizing p with
  | zero => simp [j, ev]
  | succ n ih =>
    have he : j (n+1) p = addP (mono (n+1) (p 0)) (j n (tailP p)) := by
      calc
        j (n+1) p = j (n+1) (addP (constP (p 0)) (shiftP (tailP p))) := congrArg (j (n+1)) (reconstruct p).symm
        _ = _ := by rw [j_add, j_const, j_shift]
    rw [he, ev_add, ev_mono _ _ (by omega), ev_mulx (bounded_j _ _), ih (bounded_tail hp), ev]
    simp only [Nat.sub_self, Semiring.pow_zero, Semiring.mul_one]

theorem ev_l {p : Poly R} (hp : bounded n p) (x y : R) : ev n (l n p) x y = ev n p (x+y) y := by
  rw [l, ev_j (bounded_u _ _), ev_u, ev_j hp]
  congr 1; grind

theorem ev_one (n : Nat) (p : Poly R) (t : R) : ev (n+1) p 1 t = p 0 + t * ev n (tailP p) 1 t := by
  rw [ev]; have h : (1:R)^(n+1)=1 := by
    induction n with
    | zero => grind
    | succ n ih => simp only [Semiring.pow_succ, ih, Semiring.one_mul]
  rw [h, Semiring.mul_one]

theorem ev_at_one_stable {p : Poly R} (hp : bounded n p) (k : Nat) (t : R) : ev (n+k) p 1 t = ev n p 1 t := by
  induction k with
  | zero => rfl
  | succ k ih => rw [show n+(k+1)=n+k+1 by omega, ev_mulx (bounded_mono hp (by omega)), Semiring.one_mul, ih]

theorem ev_shiftN (n k : Nat) (p : Poly R) (x y : R) : ev (n+k) (shiftN k p) x y = y^k * ev n p x y := by
  induction k with
  | zero => simp [shiftN, Semiring.pow_zero, Semiring.one_mul]
  | succ k ih => rw [show n+(k+1)=n+k+1 by omega, shiftN, ev_shift, ih, Semiring.pow_succ]; grind


-- Multiplication by the alternating Dickson factor x*y^5 - x^5*y.
def dMul (p : Poly R) : Poly R := subP (shiftN 5 p) (shiftP p)

theorem shiftN_apply (p : Poly R) (k i : Nat) : shiftN k p i = if k ≤ i then p (i-k) else 0 := by
  induction k generalizing i with
  | zero => simp [shiftN]
  | succ k ih =>
    cases i with
    | zero => simp [shiftN]
    | succ i =>
      simp only [shiftN, shiftP_succ, ih, Nat.succ_le_succ_iff, Nat.succ_sub_succ_eq_sub]

theorem shiftN_add (k : Nat) (p q : Poly R) : shiftN k (addP p q) = addP (shiftN k p) (shiftN k q) := by
  funext i; by_cases h : k ≤ i <;> simp [shiftN_apply, h, Semiring.add_zero]

theorem shiftN_sub (k : Nat) (p q : Poly R) : shiftN k (subP p q) = subP (shiftN k p) (shiftN k q) := by
  funext i; by_cases h : k ≤ i <;> simp [shiftN_apply, h] <;> grind

theorem shiftN_scale (k : Nat) (a : R) (p : Poly R) : shiftN k (scaleP a p) = scaleP a (shiftN k p) := by
  funext i; by_cases h : k ≤ i <;> simp [shiftN_apply, h, Semiring.mul_zero]

theorem dMul_add (p q : Poly R) : dMul (addP p q) = addP (dMul p) (dMul q) := by
  unfold dMul; rw [shiftN_add, show shiftP (addP p q) = addP (shiftP p) (shiftP q) by exact shiftN_add 1 p q]
  funext i; simp; grind

theorem dMul_scale (a : R) (p : Poly R) : dMul (scaleP a p) = scaleP a (dMul p) := by
  unfold dMul; rw [shiftN_scale, show shiftP (scaleP a p) = scaleP a (shiftP p) by exact shiftN_scale 1 a p]
  funext i; simp; grind

theorem dMul_zero : dMul (zeroP : Poly R) = zeroP := by
  funext i; simp only [dMul, subP_apply, shiftN_apply]; cases i <;> simp <;> grind

theorem dMul_bounded {p : Poly R} (hp : bounded n p) : bounded (n+5) (dMul p) := by
  exact bounded_sub (bounded_shiftN hp 5) (bounded_mono (bounded_shift hp) (by omega))

theorem dMul_injective (p q : Poly R) (h : dMul p = dMul q) : p = q := by
  have hi : ∀ i, p i = q i := by
    intro i; induction i using Nat.strongRecOn with
    | ind i ih =>
      have he := congrFun h (i+1)
      simp only [dMul, subP_apply, shiftP_succ, shiftN_apply] at he
      by_cases hh : 5 ≤ i+1
      · have hk : i+1-5 < i := by omega
        simp only [hh, ite_true, ih _ hk] at he
        grind
      · simp only [hh, ite_false] at he; grind
  exact funext hi

theorem j_shiftN (n k : Nat) (p : Poly R) : j (n+k) (shiftN k p) = j n p := by
  induction k with
  | zero => rfl
  | succ k ih => rw [show n+(k+1)=n+k+1 by omega, shiftN, j_shift, ih]

theorem j_stable_more {p : Poly R} (hp : bounded n p) (k : Nat) : j (n+k) p = shiftN k (j n p) := by
  induction k with
  | zero => rfl
  | succ k ih => rw [show n+(k+1)=n+k+1 by omega, j_stable (bounded_mono hp (by omega)), ih, shiftN]

theorem dMul_reversal {p : Poly R} (hp : bounded n p) : j (n+6) (dMul p) = scaleP (-1) (dMul (j n p)) := by
  unfold dMul
  rw [j_sub]
  have h1 : j (n+6) (shiftN 5 p) = shiftP (j n p) := by
    rw [show n+6=n+1+5 by omega, j_shiftN, j_stable hp]
  have h2 : j (n+6) (shiftP p) = shiftN 5 (j n p) := by
    rw [show n+6=n+5+1 by omega, j_shift, j_stable_more hp 5]
  rw [h1,h2]; funext i; simp; grind

theorem ev_dMul {p : Poly R} (hp : bounded n p) (x y : R) : ev (n+6) (dMul p) x y = (x*y^5-x^5*y)*ev n p x y := by
  unfold dMul; rw [ev_sub]
  have e1 : ev (n+6) (shiftN 5 p) x y = x*y^5*ev n p x y := by
    rw [show n+6=n+5+1 by omega, ev_mulx (bounded_shiftN hp 5), ev_shiftN]; grind
  have e2 : ev (n+6) (shiftP p) x y = x^5*y*ev n p x y := by
    have he (k : Nat) : ev (n+1+k) (shiftP p) x y = x^k * (y*ev n p x y) := by
      induction k with
      | zero => rw [Nat.add_zero, ev_shift, Semiring.pow_zero, Semiring.one_mul]
      | succ k ih => rw [show n+1+(k+1)=n+1+k+1 by omega, ev_mulx (bounded_mono (bounded_shift hp) (by omega)), ih, Semiring.pow_succ]; grind
    rw [show n+6=n+1+5 by omega, he]; grind
  rw [e1,e2]; grind

end Algebra

section Five

def pascalStep (p : Poly F) : Poly F := addP p (shiftP p)
def pascalN (k : Nat) (p : Poly F) : Poly F := match k with
  | 0 => p
  | k+1 => pascalStep (pascalN k p)

theorem u_shiftN (n k : Nat) (p : Poly F) : u (n+k) (shiftN k p) = pascalN k (u n p) := by
  induction k with
  | zero => rfl
  | succ k ih => rw [show n+(k+1)=n+k+1 by omega, shiftN, u_shift, ih, pascalN, pascalStep]

theorem frobenius_pascal (p : Poly F) : pascalN 5 p = addP p (shiftN 5 p) := by
  funext i
  -- All six coefficient positions see the same five-step binomial identity.
  cases i with
  | zero => simp [pascalN,pascalStep,shiftN] <;> grind
  | succ i =>
    cases i with
    | zero => simp [pascalN,pascalStep,shiftN] <;> grind
    | succ i =>
      cases i with
      | zero => simp [pascalN,pascalStep,shiftN] <;> grind
      | succ i =>
        cases i with
        | zero => simp [pascalN,pascalStep,shiftN] <;> grind
        | succ i =>
          cases i with
          | zero => simp [pascalN,pascalStep,shiftN] <;> grind
          | succ i => simp [pascalN,pascalStep,shiftN] <;> grind

theorem dMul_u {p : Poly F} (hp : bounded n p) : u (n+6) (dMul p) = dMul (u n p) := by
  unfold dMul
  rw [u_sub]
  have h1 : u (n+6) (shiftN 5 p) = addP (u n p) (shiftN 5 (u n p)) := by
    rw [show n+6=n+5+1 by omega, u_stable (bounded_shiftN hp 5), u_shiftN, frobenius_pascal]
  have h2 : u (n+6) (shiftP p) = addP (u n p) (shiftP (u n p)) := by
    rw [show n+6=n+1+5 by omega, u_stable_more (bounded_shift hp) 5, u_shift]
  rw [h1,h2]; funext i; simp; grind

theorem dMul_l {p : Poly F} (hp : bounded n p) : l (n+6) (dMul p) = dMul (l n p) := by
  rw [l, dMul_reversal hp, u_scale, dMul_u (bounded_j _ _), j_scale, dMul_reversal (bounded_u _ _)]
  unfold l
  funext i; simp; grind


def good (n : Nat) (e : F) : Prop := (n % 4 = 3 ∧ e = 1) ∨ (n % 4 = 1 ∧ e = -1)
def eig (n : Nat) (p : Poly F) : Prop := addP (u n p) (l n p) = scaleP 3 p
def symm (n : Nat) (e : F) (p : Poly F) : Prop := j n p = scaleP e p

theorem pow_addF (a : F) (n k : Nat) : a^(n+k)=a^n*a^k := by
  induction k with
  | zero => simp [Semiring.pow_zero, Semiring.mul_one]
  | succ k ih => rw [show n+(k+1)=n+k+1 by omega, Semiring.pow_succ, ih, Semiring.pow_succ]; grind

theorem one_powF (n : Nat) : (1:F)^n = 1 := by
  induction n with
  | zero => rfl
  | succ n ih => rw [Semiring.pow_succ, ih]; decide

theorem pow_mod4 (a : F) (ha : a^4=1) (n : Nat) : a^n = a^(n%4) := by
  induction n using Nat.strongRecOn with
  | ind n ih =>
    by_cases hn : n < 4
    · rw [Nat.mod_eq_of_lt hn]
    · have hlt : n-4<n := by omega
      have hn4 : n=(n-4)+4 := by omega
      calc
        a^n = a^((n-4)+4) := congrArg (fun k : Nat => a^k) hn4
        _ = a^(n-4) := by rw [pow_addF, ha, Semiring.mul_one]
        _ = a^((n-4)%4) := ih _ hlt
        _ = a^(n%4) := by congr 1; omega

theorem good_pow2 {e : F} (hg : good n e) : (2:F)^n = e*3 := by
  rw [pow_mod4 2 (by decide)]
  rcases hg with h|h <;> rw [h.1,h.2] <;> decide

theorem good_pow4 {e : F} (hg : good n e) : (4:F)^n = -1 := by
  rw [pow_mod4 4 (by decide)]
  rcases hg with h|h <;> rw [h.1] <;> decide

theorem projective_zero {p : Poly F} {e : F} (hp : bounded n p) (hg : good n e)
    (he : eig n p) (hs : symm n e p) : (∀ t : F, ev n p 1 t = 0) ∧ p n=0 := by
  have E (x y : F) : ev n p x (x+y)+ev n p (x+y) y = 3*ev n p x y := by
    have h := congrArg (fun q : Poly F => ev n q x y) he
    change ev n (addP (u n p) (l n p)) x y = ev n (scaleP 3 p) x y at h
    rw [ev_add, ev_u, ev_l hp, ev_scale] at h; exact h
  have J (x y : F) : ev n p y x = e*ev n p x y := by
    have h := congrArg (fun q : Poly F => ev n q x y) hs
    change ev n (j n p) x y = ev n (scaleP e p) x y at h
    rw [ev_j hp, ev_scale] at h; exact h
  have en : p n = e*p 0 := by
    have h := congrFun hs 0
    change j n p 0 = e*p 0 at h
    simpa [j] using h
  have epow : e*e=1 := by rcases hg with h|h <;> rw [h.2] <;> decide
  have h01 : ev n p 1 1 = 2*ev n p 1 0 := by
    have h := E 1 0
    rw [show (1:F)+0=1 by decide] at h; grind (ematch := 0)
  have h4 : 3*ev n p 1 4 = (1-e)*ev n p 1 0 := by
    have h := E 1 4
    rw [show (1:F)+4=0 by decide, ev_at_inf, good_pow4 hg, en] at h
    rw [ev_at_zero, one_powF, Semiring.mul_one] at h ⊢; grind (ematch := 0)
  have h40 : ev n p 1 4=0 := by
    rcases hg with h|h
    · rw [h.2] at h4; grind (ematch := 0)
    · have hh := J 1 1
      rw [h.2] at hh h4
      grind (ematch := 0)
  have h23 : ev n p 1 2 = 3*ev n p 1 3 := by
    have h := J 1 2
    have h' := ev_homogeneous n p (2:F) 1 3
    rw [show (2:F)*1=2 by decide, show (2:F)*3=1 by decide, good_pow2 hg] at h'
    grind (ematch := 0)
  have h2 : 3*ev n p 1 2 = ev n p 1 3 := by
    have h := E 1 2
    rw [show (1:F)+2=3 by decide] at h
    have h' := ev_homogeneous n p (3:F) 1 4
    rw [show (3:F)*1=3 by decide, show (3:F)*4=2 by decide, h40, Semiring.mul_zero] at h'
    grind (ematch := 0)
  have h20 : ev n p 1 2 = 0 := by grind (ematch := 0)
  have h30 : ev n p 1 3 = 0 := by grind (ematch := 0)
  have h10 : ev n p 1 1 = 0 := by
    have h := E 1 1
    rw [show (1:F)+1=2 by decide, h20] at h
    have hh := J 1 2
    rw [h20, Semiring.mul_zero] at hh
    grind (ematch := 0)
  have h00 : ev n p 1 0 = 0 := by grind (ematch := 0)
  constructor
  · intro t
    have hc : ∀ t : F, t=0 ∨ t=1 ∨ t=2 ∨ t=3 ∨ t=4 := by decide
    rcases hc t with h|h|h|h|h <;> subst t <;> assumption
  · rw [ev_at_zero, one_powF, Semiring.mul_one] at h00
    rw [en,h00,Semiring.mul_zero]

theorem dMul_decomp (n : Nat) (p : Poly F) (hp : bounded n p) :
    ∃ q r : Poly F, p = addP (dMul q) r ∧ bounded (n-5) q ∧ bounded 4 r := by
  induction n using Nat.strongRecOn generalizing p with
  | ind n ih =>
    by_cases hn : n < 5
    · refine ⟨zeroP,p,?_,bounded_zero _,bounded_mono hp (by omega)⟩
      rw [dMul_zero]; funext i; simp <;> grind
    · let q0 := mono (n-5) (p n)
      let p' := subP p (dMul q0)
      have hq0 : bounded (n-5) q0 := bounded_monomial _ _
      have hd : bounded n (dMul q0) := bounded_mono (dMul_bounded hq0) (by omega)
      have hp' : bounded (n-1) p' := by
        intro i hi
        by_cases hin : i=n
        · subst i
          have htop : dMul q0 n = p n := by
            unfold dMul
            rw [show shiftP q0 = shiftN 1 q0 by rfl]
            simp [shiftN_apply, q0, mono, show 5≤n by omega, show 1≤n by omega, show n-1 ≠ n-5 by omega, Semiring.add_zero]
            grind
          change p n - dMul q0 n = 0
          rw [htop]; grind
        · change p i - dMul q0 i = 0
          rw [hp i (by omega), hd i (by omega)]; grind
      obtain ⟨q,r,hqr,hq,hr⟩ := ih (n-1) (by omega) p' hp'
      refine ⟨addP q q0,r,?_, bounded_add (bounded_mono hq (by omega)) hq0, hr⟩
      rw [dMul_add]
      funext i
      have h := congrFun hqr i
      change p i - dMul q0 i = dMul q i + r i at h
      simp; grind

-- The interpolation check is exactly five coefficient positions, not a degree cutoff
-- on the theorem: the arbitrary-degree remainder is proved above.
theorem remainder_zero (p : Poly F) (hp : bounded 4 p) (h : ∀ t : F, ev 4 p 1 t = 0) : p = zeroP := by
  have h0 := h 0
  have h1 := h 1
  have h2 := h 2
  have h3 := h 3
  have h4 := h 4
  simp only [ev_one, ev, tailP_apply] at h0 h1 h2 h3 h4
  have c0 : p 0 = 0 := by grind
  have c1 : p 1 = 0 := by grind
  have c2 : p 2 = 0 := by grind
  have c3 : p 3 = 0 := by grind
  have c4 : p 4 = 0 := by grind
  funext i
  by_cases hi : i≤4
  · have hc : i=0 ∨ i=1 ∨ i=2 ∨ i=3 ∨ i=4 := by omega
    rcases hc with h|h|h|h|h <;> subst i <;> assumption
  · exact hp i (by omega)

theorem projective_divisibility {p : Poly F} (hp : bounded n p)
    (hval : ∀ t : F, ev n p 1 t = 0) (hinf : p n = 0) :
    p=zeroP ∨ (∃ k q, n=k+6 ∧ bounded k q ∧ p=dMul q) := by
  have hp' : bounded (n-1) p := by
    intro i hi
    by_cases h : i=n
    · subst i; exact hinf
    · exact hp i (by omega)
  by_cases hn : n < 6
  · left
    have hb : bounded 4 p := bounded_mono hp' (by omega)
    apply remainder_zero p hb
    intro t
    by_cases hn4 : n≤4
    · calc
        ev 4 p 1 t = ev (n+(4-n)) p 1 t := congrArg (fun k : Nat => ev k p 1 t) (by omega)
        _ = ev n p 1 t := ev_at_one_stable hp (4-n) t
        _ = 0 := hval t
    · have hh : n=5 := by omega
      have he := hval t
      rw [hh] at he
      have hstep := ev_at_one_stable hb 1 t
      exact hstep.symm.trans he
  · let k := n-6
    have nk : n=k+6 := by dsimp [k]; omega
    obtain ⟨q,r,he,hq,hr⟩ := dMul_decomp (n-1) p hp'
    have hq' : bounded k q := bounded_mono hq (by dsimp [k]; omega)
    have hz : r=zeroP := by
      apply remainder_zero r hr
      intro t
      have h := hval t
      rw [he, ev_add, nk, ev_dMul hq'] at h
      have ht : ∀ t : F, t^5=t := by decide
      rw [ht, show (1:F)^5=1 by decide, Semiring.one_mul] at h
      have h' : ev (k+6) r 1 t=0 := by grind
      rw [show k+6=4+(k+2) by omega, ev_at_one_stable hr] at h'
      exact h'
    right
    refine ⟨k,q,nk,hq',?_⟩
    rw [he,hz]; funext i; simp <;> grind

theorem modFive_exclusion (n : Nat) (p : Poly F) (e : F) (hp : bounded n p) (hg : good n e)
    (he : eig n p) (hs : symm n e p) : p = zeroP := by
  induction n using Nat.strongRecOn generalizing p e with
  | ind n ih =>
    obtain ⟨hval,hinf⟩ := projective_zero hp hg he hs
    rcases projective_divisibility hp hval hinf with hz | ⟨k,q,nk,hq,hp_eq⟩
    · exact hz
    · subst n; subst p
      have heg : eig k q := by
        apply dMul_injective
        change addP (u (k+6) (dMul q)) (l (k+6) (dMul q)) = scaleP 3 (dMul q) at he
        rw [dMul_u hq, dMul_l hq, ← dMul_add, ← dMul_scale] at he
        exact he
      have hsg : symm k (-e) q := by
        apply dMul_injective
        change j (k+6) (dMul q) = scaleP e (dMul q) at hs
        rw [dMul_reversal hq] at hs
        rw [dMul_scale]
        funext i
        have h := congrFun hs i
        simp only [scaleP_apply] at h ⊢
        grind
      have hgg : good k (-e) := by
        rcases hg with h|h
        · right; constructor
          · omega
          · rw [h.2]
        · left; constructor
          · omega
          · rw [h.2]; decide
      rw [ih k (by omega) q (-e) hq hgg heg hsg, dMul_zero]

#print axioms modFive_exclusion
end Five

section IntMap
variable {R : Type} [CommRing R]
attribute [local instance] Ring.intCast

def mapInt (p : Poly Int) : Poly R := fun i => (p i : R)

theorem mapInt_zero : mapInt (R:=R) zeroP = zeroP := by
  funext i; exact Ring.intCast_zero

theorem mapInt_const (a : Int) : mapInt (R:=R) (constP a) = constP (a:R) := by
  funext i; cases i with
  | zero => rfl
  | succ i => exact Ring.intCast_zero

theorem mapInt_add (p q : Poly Int) : mapInt (R:=R) (addP p q) = addP (mapInt p) (mapInt q) := by
  funext i; exact Ring.intCast_add _ _

theorem mapInt_scale (a : Int) (p : Poly Int) : mapInt (R:=R) (scaleP a p) = scaleP (a:R) (mapInt p) := by
  funext i; exact Ring.intCast_mul _ _

theorem mapInt_shift (p : Poly Int) : mapInt (R:=R) (shiftP p) = shiftP (mapInt p) := by
  funext i; cases i with
  | zero => exact Ring.intCast_zero
  | succ i => rfl

theorem mapInt_tail (p : Poly Int) : mapInt (R:=R) (tailP p) = tailP (mapInt p) := rfl

theorem mapInt_bounded {p : Poly Int} (hp : bounded n p) : bounded n (mapInt (R:=R) p) := by
  intro i hi; unfold mapInt; rw [hp i hi, Ring.intCast_zero]

theorem mapInt_u (n : Nat) (p : Poly Int) : mapInt (R:=R) (u n p) = u n (mapInt p) := by
  induction n generalizing p with
  | zero => exact mapInt_const _
  | succ n ih =>
    rw [u, mapInt_add, mapInt_add, mapInt_const, mapInt_shift, ih, mapInt_tail, u]
    rfl

theorem mapInt_j (n : Nat) (p : Poly Int) : mapInt (R:=R) (j n p) = j n (mapInt p) := by
  funext i; by_cases hi : i≤n <;> simp [j,hi,mapInt,Ring.intCast_zero]

theorem mapInt_l (n : Nat) (p : Poly Int) : mapInt (R:=R) (l n p) = l n (mapInt p) := by
  unfold l; rw [mapInt_j,mapInt_u,mapInt_j]

end IntMap

section Lifting
attribute [local instance] Ring.intCast

def goodInt (n : Nat) (e : Int) : Prop := (n % 4=3 ∧ e=1) ∨ (n%4=1 ∧ e=-1)
def eigR {R : Type} [CommRing R] (n : Nat) (p : Poly R) : Prop := addP (u n p) (l n p) = scaleP 3 p
def symmR {R : Type} [CommRing R] (n : Nat) (e : R) (p : Poly R) : Prop := j n p = scaleP e p

theorem l_scale {R : Type} [CommRing R] (n : Nat) (a : R) (p : Poly R) : l n (scaleP a p) = scaleP a (l n p) := by
  unfold l; rw [j_scale,u_scale,j_scale]

theorem goodInt_mod {n : Nat} {e : Int} (hg : goodInt n e) : good n (e:F) := by
  rcases hg with h|h
  · left; exact ⟨h.1,by rw [h.2]; decide⟩
  · right; exact ⟨h.1,by rw [h.2]; decide⟩

theorem integer_all_divisible {n : Nat} {p : Poly Int} {e : Int} (hp : bounded n p) (hg : goodInt n e)
    (he : eigR n p) (hs : symmR n e p) : ∀ i, p i % 5 = 0 := by
  have heF : eig n (mapInt (R:=F) p) := by
    have h := congrArg (mapInt (R:=F)) he
    change mapInt (R:=F) (addP (u n p) (l n p)) = mapInt (R:=F) (scaleP 3 p) at h
    rw [mapInt_add,mapInt_u,mapInt_l,mapInt_scale] at h
    exact h
  have hsF : symm n (e:F) (mapInt (R:=F) p) := by
    have h := congrArg (mapInt (R:=F)) hs
    change mapInt (R:=F) (j n p) = mapInt (R:=F) (scaleP e p) at h
    rw [mapInt_j,mapInt_scale] at h
    exact h
  have hzero := modFive_exclusion n (mapInt (R:=F) p) (e:F) (mapInt_bounded hp) (goodInt_mod hg) heF hsF
  intro i
  have h := congrFun hzero i
  change (p i : F) = 0 at h
  exact (IsCharP.intCast_eq_zero_iff 5 (p i)).mp h

theorem integer_exclusion (n : Nat) (e : Int) (p : Poly Int) (hp : bounded n p) (hg : goodInt n e)
    (he : eigR n p) (hs : symmR n e p) : p = zeroP := by
  funext i
  change p i = 0
  have aux (a : Nat) : ∀ q : Poly Int, bounded n q → eigR n q → symmR n e q → (q i).natAbs = a → q i = 0 := by
    induction a using Nat.strongRecOn with
    | ind a ih =>
      intro q hq heq hsq ha
      by_cases h0 : q i=0
      · exact h0
      · have hd := integer_all_divisible hq hg heq hsq
        let t : Poly Int := fun j => q j / 5
        have qt : q = scaleP 5 t := by
          funext j
          change q j = 5 * (q j / 5)
          have h := hd j
          omega
        have ht : bounded n t := by
          intro j hj; change q j / 5=0; rw [hq j hj]; decide
        have het : eigR n t := by
          change addP (u n q) (l n q) = scaleP 3 q at heq
          rw [qt,u_scale,l_scale] at heq
          funext j
          have h := congrFun heq j
          simp only [addP_apply,scaleP_apply] at h ⊢
          omega
        have hst : symmR n e t := by
          change j n q = scaleP e q at hsq
          rw [qt,j_scale] at hsq
          funext k
          have h := congrFun hsq k
          simp only [scaleP_apply] at h ⊢
          grind (ematch:=0)
        have hqabs : (q i).natAbs = 5 * (t i).natAbs := by
          have h := congrArg Int.natAbs (congrFun qt i)
          simpa [scaleP_apply, Int.natAbs_mul] using h
        have hlt : (t i).natAbs < a := by
          have ha0 : (q i).natAbs ≠ 0 := fun h => h0 (Int.natAbs_eq_zero.mp h)
          omega
        have hh := ih (t i).natAbs hlt t ht het hst rfl
        have h := congrFun qt i
        simp [scaleP_apply,hh] at h
        exact h
  exact aux (p i).natAbs p hp he hs rfl

-- Explicit common denominator for the finite coefficient list 0,...,n.
def commonDen (n : Nat) (p : Poly Rat) : Nat := match n with
  | 0 => (p 0).den
  | n+1 => commonDen n p * (p (n+1)).den

theorem commonDen_pos (n : Nat) (p : Poly Rat) : 0 < commonDen n p := by
  induction n with
  | zero => exact (p 0).den_pos
  | succ n ih => exact Nat.mul_pos ih (p (n+1)).den_pos

theorem commonDen_dvd (n : Nat) (p : Poly Rat) (i : Nat) (hi : i≤n) : (p i).den ∣ commonDen n p := by
  induction n with
  | zero =>
    have h : i=0 := by omega
    subst i
    exact Nat.dvd_refl _
  | succ n ih =>
    by_cases h : i≤n
    · exact Nat.dvd_trans (ih h) (Nat.dvd_mul_right _ _)
    · have h' : i=n+1 := by omega
      subst i; exact Nat.dvd_mul_left _ _

theorem clearDen (n : Nat) (p : Poly Rat) (hp : bounded n p) :
    ∃ (q : Poly Int) (d : Nat), 0<d ∧ bounded n q ∧ mapInt (R:=Rat) q = scaleP (d:Rat) p := by
  let d := commonDen n p
  let q : Poly Int := fun i => (p i).num * (Int.ofNat (d/(p i).den))
  refine ⟨q,d,commonDen_pos n p,?_,?_⟩
  · intro i hi; simp [q,hp i hi]
  · funext i
    have hd : (p i).den ∣ d := by
      by_cases hi : i≤n
      · exact commonDen_dvd n p i hi
      · rw [hp i (by omega),Rat.zero_den]; exact Nat.one_dvd _
    have hD := Nat.div_mul_cancel hd
    have hDInt : (Int.ofNat (d/(p i).den)) * (Int.ofNat (p i).den) = Int.ofNat d := by
      exact congrArg Int.ofNat hD
    change ((q i : Int) : Rat) = (d:Rat)*p i
    have hnz : (Int.ofNat (p i).den) ≠ 0 := Int.ofNat_ne_zero.mpr (p i).den_nz
    have hdiv : Rat.divInt (q i) 1 = Rat.divInt (Int.ofNat d * (p i).num) (Int.ofNat (p i).den) := by
      apply (Rat.divInt_eq_divInt_iff (by decide) hnz).mpr
      dsimp [q]; grind (ematch:=0)
    calc
      ((q i : Int) : Rat) = Rat.divInt (q i) 1 := by rw [Rat.divInt_eq_div]; grind
      _ = Rat.divInt (Int.ofNat d * (p i).num) (Int.ofNat (p i).den) := hdiv
      _ = Rat.divInt (Int.ofNat d) 1 * Rat.divInt (p i).num (Int.ofNat (p i).den) := by rw [Rat.divInt_mul_divInt]; simp
      _ = (d:Rat)*p i := by
        have h : Rat.divInt (p i).num (Int.ofNat (p i).den) = p i := Rat.num_divInt_den (p i)
        have h' : Rat.divInt (Int.ofNat d) 1 = (d:Rat) := by
          rw [Rat.divInt_eq_div]
          have hc : ((Int.ofNat d : Int):Rat) = (d:Rat) := Rat.intCast_natCast d
          rw [hc]
          grind
        rw [h,h']

theorem mapInt_injRat (p q : Poly Int) (h : mapInt (R:=Rat) p = mapInt (R:=Rat) q) : p=q := by
  funext i
  have hh := congrFun h i
  change (p i : Rat)=(q i : Rat) at hh
  exact Rat.intCast_inj.mp hh

theorem rational_exclusion (n : Nat) (e : Int) (p : Poly Rat) (hp : bounded n p) (hg : goodInt n e)
    (he : eigR n p) (hs : symmR n (e:Rat) p) : p = zeroP := by
  obtain ⟨q,d,hd,hq,hmap⟩ := clearDen n p hp
  have heq : eigR n q := by
    apply mapInt_injRat
    rw [mapInt_add,mapInt_u,mapInt_l,mapInt_scale,hmap,u_scale,l_scale]
    funext i
    have h := congrFun he i
    change u n p i + l n p i = 3*p i at h
    simp only [addP_apply,scaleP_apply]
    grind
  have hsq : symmR n e q := by
    apply mapInt_injRat
    rw [mapInt_j,mapInt_scale,hmap,j_scale]
    funext i
    have h := congrFun hs i
    change j n p i = (e:Rat)*p i at h
    simp only [scaleP_apply]
    grind
  have hz := integer_exclusion n e q hq hg heq hsq
  rw [hz,mapInt_zero] at hmap
  funext i
  have h := congrFun hmap i
  change (0:Rat) = (d:Rat)*p i at h
  have hd0 : (d:Rat) ≠ 0 := by exact_mod_cast (show d≠0 by omega)
  exact (Rat.mul_eq_zero.mp h.symm).resolve_left hd0

#print axioms integer_exclusion
#print axioms rational_exclusion
end Lifting
end OddCatalan35
