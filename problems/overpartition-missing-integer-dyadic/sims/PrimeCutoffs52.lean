import Std

namespace PrimeCutoffs52

def Per (f : Nat → Bool) (k : Nat) : Prop := ∀ n, f (n+k) = f n

def diff (f : Nat → Bool) (q : Nat) (n : Nat) : Bool := Bool.xor (f n) (f (n+q))

def win4 (f : Nat → Bool) (n : Nat) : Bool :=
  Bool.xor (Bool.xor (f n) (f (n+1))) (Bool.xor (f (n+2)) (f (n+3)))

theorem per_mul (f : Nat → Bool) (k : Nat) (h : Per f k) (t : Nat) : Per f (k*t) := by
  intro n
  induction t with
  | zero => simp
  | succ t ih =>
    rw [Nat.mul_succ, ← Nat.add_assoc, h, ih]

theorem per_add_cancel (f : Nat → Bool) (r s : Nat) (hr : Per f r) (hrs : Per f (r+s)) : Per f s := by
  intro n
  have z := hrs n
  rw [show n+(r+s) = n+s+r by omega, hr] at z
  exact z

theorem per_equal_mod (f : Nat → Bool) (k a b : Nat) (h : Per f k) (he : a % k = b % k) : f a = f b := by
  have ha : a % k + k * (a / k) = a := Nat.mod_add_div a k
  have hb : b % k + k * (b / k) = b := Nat.mod_add_div b k
  calc
    f a = f (a % k) := by exact Eq.trans (congrArg f ha.symm) (per_mul f k h (a/k) (a%k))
    _ = f (b % k) := by rw [he]
    _ = f b := by exact (Eq.trans (congrArg f hb.symm) (per_mul f k h (b/k) (b%k))).symm

theorem diff_per (f : Nat → Bool) (q k : Nat) (h : Per f k) : Per (diff f q) k := by
  intro n
  unfold diff
  rw [h, show n+k+q = n+q+k by omega, h]

theorem win_diff_zero (f : Nat → Bool) (q : Nat) (h : Per (win4 f) q) : ∀ n, win4 (diff f q) n = false := by
  intro n
  have he := h n
  unfold win4 at he ⊢
  unfold diff
  rw [show n+1+q = n+q+1 by omega, show n+2+q = n+q+2 by omega, show n+3+q = n+q+3 by omega]
  generalize f n = a at *
  generalize f (n+1) = b at *
  generalize f (n+2) = c at *
  generalize f (n+3) = d at *
  generalize f (n+q) = e at *
  generalize f (n+q+1) = g at *
  generalize f (n+q+2) = i at *
  generalize f (n+q+3) = j at *
  cases a <;> cases b <;> cases c <;> cases d <;> cases e <;> cases g <;> cases i <;> cases j <;> simp_all

theorem win_zero_per4 (f : Nat → Bool) (h : ∀ n, win4 f n = false) : Per f 4 := by
  intro n
  have h0 := h n
  have h1 := h (n+1)
  unfold win4 at h0 h1
  rw [show n+1+1 = n+2 by omega, show n+1+2 = n+3 by omega, show n+1+3 = n+4 by omega] at h1
  generalize f n = a at *
  generalize f (n+1) = b at *
  generalize f (n+2) = c at *
  generalize f (n+3) = d at *
  generalize f (n+4) = e at *
  cases a <;> cases b <;> cases c <;> cases d <;> cases e <;> simp_all

theorem diff_per_q_of_odd (f : Nat → Bool) (p q : Nat) (hp : p % 2 = 1)
    (hf : Per f (p*q)) (h4 : Per (diff f q) 4) : Per (diff f q) q := by
  have hbig := per_mul (diff f q) (p*q) (diff_per f q (p*q) hf) p
  intro n
  calc
    diff f q (n+q) = diff f q (n+(p*q)*p) := by
      apply per_equal_mod (diff f q) 4 _ _ h4
      have hp4 : (p*p)%4 = 1 := by
        have hs : p%4 = 1 ∨ p%4 = 3 := by omega
        rw [Nat.mul_mod]
        rcases hs with hs | hs <;> rw [hs] <;> decide
      rw [Nat.add_mod, Nat.add_mod n, show p*q*p = (p*p)*q by ac_rfl, Nat.mul_mod, hp4]
      simp
    _ = diff f q n := hbig n

theorem odd_diff_zero (f : Nat → Bool) (p q : Nat) (hp : p % 2 = 1)
    (hf : Per f (p*q)) (hd : Per (diff f q) q) : Per f q := by
  have h2 : Per f (2*q) := by
    intro n
    have he := hd n
    unfold diff at he
    rw [show n+q+q = n+2*q by omega] at he
    rw [Bool.xor_comm (f (n+q))] at he
    exact Bool.xor_left_inj.mp he
  have hpq : p*q = q + (2*q)*(p/2) := by
    have hdecomp : p = 2*(p/2)+1 := by omega
    calc
      p*q = (2*(p/2)+1)*q := congrArg (·*q) hdecomp
      _ = q + (2*q)*(p/2) := by rw [Nat.add_mul, Nat.one_mul]; ac_rfl
  have hbig := per_mul f (2*q) h2 (p/2)
  rw [hpq] at hf
  exact per_add_cancel f ((2*q)*(p/2)) q hbig (by simpa [Nat.add_comm] using hf)

theorem prime_window_no_loss (f : Nat → Bool) (p q : Nat) (hp : p%2 = 1)
    (hf : Per f (p*q)) (hw : Per (win4 f) q) : Per f q :=
  odd_diff_zero f p q hp hf (diff_per_q_of_odd f p q hp hf (win_zero_per4 (diff f q) (win_diff_zero f q hw)))

theorem competitor_factor (r A H l x y : Int)
    (h1 : A*H = 1+l*x) (h2 : r+A = l*y) : A*(r*H+1) = l*(r*x+y) := by
  calc
    A*(r*H+1) = r*(A*H)+A := by simp [Int.mul_add, Int.mul_left_comm]
    _ = r*(1+l*x)+A := by rw [h1]
    _ = r+A+l*(r*x) := by simp [Int.mul_add, Int.add_assoc, Int.add_comm, Int.add_left_comm, Int.mul_left_comm]
    _ = l*(r*x+y) := by rw [h2, Int.mul_add, Int.add_comm]

def xorSeq (f g : Nat → Bool) (n : Nat) : Bool := Bool.xor (f n) (g n)

theorem common_period_sum (f g : Nat → Bool) (P : Nat) (hf : Per f P) (hg : Per g P) : Per (xorSeq f g) P := by
  intro n
  unfold xorSeq; rw [hf, hg]

theorem common_period_recover (f g : Nat → Bool) (P : Nat) (hf : Per (xorSeq f g) P) (hg : Per g P) : Per f P := by
  intro n
  have h := hf n
  unfold xorSeq at h
  rw [hg] at h
  exact Bool.xor_left_inj.mp h

#print axioms prime_window_no_loss
#print axioms competitor_factor
#print axioms common_period_recover
end PrimeCutoffs52
