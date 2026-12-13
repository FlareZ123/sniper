import Std

set_option maxHeartbeats 0
set_option maxRecDepth 10000

namespace LucasPal

abbrev Pair := Nat × Nat

def mul (u v : Pair) : Pair :=
  (u.1 * v.1 + 5 * u.2 * v.2, u.1 * v.2 + u.2 * v.1)

def power (u : Pair) : Nat → Pair
  | 0 => (1,0)
  | n+1 => mul (power u n) u

def luc (n : Nat) : Pair := power (2,1) n

theorem mul_assoc (u v w : Pair) : mul (mul u v) w = mul u (mul v w) := by
  apply Prod.ext <;> simp [mul] <;> grind

theorem mul_one (u : Pair) : mul u (1,0) = u := by
  apply Prod.ext <;> simp [mul]

theorem one_mul (u : Pair) : mul (1,0) u = u := by
  apply Prod.ext <;> simp [mul]

theorem power_add (u : Pair) (n k : Nat) : power u (n+k) = mul (power u n) (power u k) := by
  induction k with
  | zero => simp [power,mul_one]
  | succ k ih => rw [Nat.add_succ,power,ih,power,mul_assoc]

theorem power_mul (u : Pair) (n k : Nat) : power u (n*k) = power (power u n) k := by
  induction k with
  | zero => simp [power]
  | succ k ih => rw [Nat.mul_succ,power_add,ih,power]

theorem snd_dvd_power (u : Pair) (n : Nat) : u.2 ∣ (power u n).2 := by
  induction n with
  | zero => simp [power]
  | succ n ih =>
    unfold power mul
    obtain ⟨k,hk⟩ := ih
    refine ⟨(power u n).1+k*u.1,?_⟩
    rw [hk]
    grind

theorem luc_dvd {j n : Nat} (h : j ∣ n) : (luc j).2 ∣ (luc n).2 := by
  obtain ⟨k,rfl⟩ := h
  unfold luc
  rw [power_mul]
  exact snd_dvd_power _ _

theorem luc_step (n : Nat) : luc (n+1) = (2*(luc n).1+5*(luc n).2, (luc n).1+2*(luc n).2) := by
  apply Prod.ext <;> simp [luc,power,mul] <;> grind

theorem luc_four (n : Nat) : luc (n+4) = (161*(luc n).1+360*(luc n).2,72*(luc n).1+161*(luc n).2) := by
  unfold luc
  rw [power_add]
  change mul (power (2,1) n) (161,72) = _
  apply Prod.ext <;> simp [luc,mul] <;> grind

theorem luc_norm (n : Nat) :
    (n % 2 = 0 → (luc n).1^2 = 5*(luc n).2^2+1) ∧
    (n % 2 = 1 → (luc n).1^2+1 = 5*(luc n).2^2) := by
  induction n with
  | zero => decide
  | succ n ih =>
    rw [luc_step]
    simp only
    constructor
    · intro he
      have ho : n % 2 = 1 := by omega
      have := ih.2 ho
      grind
    · intro ho
      have he : n % 2 = 0 := by omega
      have := ih.1 he
      grind

theorem luc_cong (k : Nat) : (luc (4*k+1)).1 % 5 = 2 := by
  induction k with
  | zero => decide
  | succ k ih =>
    have he : 4*(k+1)+1 = (4*k+1)+4 := by omega
    rw [he,luc_four]
    simp only
    omega

theorem luc_grow (n : Nat) : n+1 ≤ (luc n).1 ∧ n ≤ (luc n).2 := by
  induction n with
  | zero => decide
  | succ n ih => rw [luc_step]; simp only; omega

/-- The arithmetic identity giving the all-positive reciprocal quadratic. -/
theorem anchor_quad (k : Nat) : ∃ a : Nat,
    5*a^2+6*a+5 = 16*(luc (4*k+1)).2^2 ∧
    5*a+3 = 4*(luc (4*k+1)).1 := by
  let n := 4*k+1
  let x := (luc n).1
  let t := (luc n).2
  have hc : x % 5 = 2 := luc_cong k
  let q := x / 5
  have hx : x = 5*q+2 := by omega
  have hn : n % 2 = 1 := by dsimp [n]; omega
  have hnorm : x^2+1 = 5*t^2 := (luc_norm n).2 hn
  refine ⟨4*q+1,?_,?_⟩
  · change 5*(4*q+1)^2+6*(4*q+1)+5 = 16*t^2
    rw [hx] at hnorm
    grind
  · change 5*(4*q+1)+3 = 4*x
    omega

def Pal5 (n b : Nat) : Prop := ∃ x y z : Nat,
  0 < x ∧ x < b ∧ y < b ∧ z < b ∧
  n = x*b^4+y*b^3+z*b^2+y*b+x

theorem anchor_five {a t : Nat} (ha : 86 < a) (h : 5*a^2+6*a+5 = 16*t^2) :
    Pal5 (256*t^4) a := by
  refine ⟨25,60,86,by decide,by omega,by omega,ha,?_⟩
  grind

theorem divisor_five {a t s b : Nat} (h : 5*a^2+6*a+5 = 16*t^2)
    (ha : 86 < a) (hs : 0 < s) (ht : t = s*(b+1)) (hb : 1536*s^4 < b) :
    b ≠ a ∧ Pal5 (256*t^4) b := by
  constructor
  · intro e
    subst b
    have hl : a+1 ≤ s*(a+1) := by
      have := Nat.mul_le_mul_right (a+1) (show 1 ≤ s by omega)
      simpa using this
    have hp := Nat.pow_le_pow_left (show a+1 ≤ t by omega) 2
    grind
  · refine ⟨256*s^4,1024*s^4,1536*s^4,?_,by omega,by omega,hb,?_⟩
    · have hp : 0 < s^4 := Nat.pow_pos hs
      omega
    · rw [ht,Nat.mul_pow]
      grind

theorem divisor_injective {t r s b c : Nat} (hr : 0 < r) (hs : 0 < s)
    (h1 : t = r*(b+1)) (h2 : t = s*(c+1)) (hne : r ≠ s) : b ≠ c := by
  intro h
  subst c
  apply hne
  exact Nat.mul_right_cancel (by omega) (h1.symm.trans h2)

#print axioms mul_assoc
#print axioms power_add
#print axioms power_mul
#print axioms luc_dvd
#print axioms luc_norm
#print axioms luc_cong
#print axioms luc_grow
#print axioms anchor_quad
#print axioms anchor_five
#print axioms divisor_five
#print axioms divisor_injective

end LucasPal
