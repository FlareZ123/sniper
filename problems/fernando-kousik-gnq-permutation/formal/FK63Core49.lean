import Std
open Lean.Grind
namespace FK63Core49
set_option maxHeartbeats 0
variable {F : Type} [Field F] [IsCharP F 2]

def Q : Nat → F → F
  | 0, x => x
  | k+1, x => (Q k x)^2

theorem Q_add (k : Nat) (x y : F) : Q k (x+y)=Q k x+Q k y := by
  induction k with
  | zero => rfl
  | succ k ih => simp only [Q, ih]; grind

theorem Q_inj (k : Nat) (x y : F) (h : Q k x = Q k y) : x=y := by
  induction k with
  | zero => exact h
  | succ k ih =>
    apply ih
    simp only [Q] at h
    have hz : (Q k x + Q k y)^2=0 := by grind
    grind

def T (k : Nat) (x : F) : F := x+Q k x+Q k (Q k x)+Q k (Q k (Q k x))
def D (k : Nat) (x : F) : F := Q k (Q k x)+Q k (Q k (Q k x))

-- Literal source Q6.3 at e=4, with q=2^k; only the finite-field closure is assumed.
theorem source_reduced (k : Nat) (x : F)
    (hc : Q k (Q k (Q k (Q k x)))=x) :
    Q k (Q k (x+Q k x+Q k (Q k x))) + T k x +
      T k x * (Q k (Q k (x+Q k x)))^(2^k-1)
    = Q k x + T k x * (D k x)^(2^k-1) := by
  simp only [Q_add, hc, T, D]
  grind

theorem D_zero_T_zero (k : Nat) (x : F) (hd : D k x=0) : T k x=0 := by
  have h : Q k (Q k x)=Q k (Q k (Q k x)) := by unfold D at hd; grind
  have h₁ := Q_inj k (Q k x) (Q k (Q k x)) h
  have h₂ := Q_inj k x (Q k x) h₁
  have h₃ : Q k (Q k x)=Q k x := h₁.symm
  unfold T
  rw [← h, h₃, ← h₂]
  grind

-- The exact moment exponent equals (q-1)(5q+1), not a fixed degree cutoff.
theorem exponent_identity (q : Nat) (hq : q≥8) :
    5*q*q-4*q-1 = (q-1)*(5*q+1) := by
  have hq1 : q-1+1=q := by omega
  have hh : q*q ≥ 8*q := Nat.mul_le_mul_right q hq
  have hsub : 4*q+1 ≤ 5*q*q := by rw [Nat.mul_assoc]; omega
  grind

theorem exponent_range (q : Nat) (hq : q≥8) :
    0 < (q-1)*(5*q+1) ∧ (q-1)*(5*q+1)<q^4-1 := by
  have hq1 : q-1+1=q := by omega
  have h : q*q ≥ 8*q := Nat.mul_le_mul_right q hq
  have h2 : q*q*q ≥ 8*(q*q) := by
    have := Nat.mul_le_mul_right (q*q) hq
    grind
  have h3 : 5*q+1 < q*q*q+q*q+q+1 := by omega
  have h4 := Nat.mul_lt_mul_of_pos_left h3 (by omega : 0<q-1)
  have he : (q-1)*(q*q*q+q*q+q+1)+1=q^4 := by grind
  constructor
  · exact Nat.mul_pos (by omega) (by omega)
  · omega

-- Borrow computation for each bit of qJ-J-M. The outgoing carry is -borrow.
theorem borrow_bit (a j b : Nat) (ha : a≤1) (hj : j≤1) (hb : b≤1) :
    let K := (a+j+b)%2
    let b' := if a<j+b then 1 else 0
    (a:Int)-(j:Int)-(b:Int)-(K:Int) = -2*(b':Int) := by
  dsimp
  omega

-- Endpoint maximum/minimum propagation for integral cyclic carry words.
theorem upper_extreme (hi x m : Int) (hx : x≤hi) (hm : m≤hi)
    (h : 2*hi=x+m) : x=hi ∧ m=hi := by omega

theorem lower_extreme (lo x m : Int) (hx : lo≤x) (hm : lo≤m)
    (h : 2*lo=x+m) : x=lo ∧ m=lo := by omega

-- Entire vector repetition implies a periodic tail, for any deterministic transfer.
def iterate {A : Type} (f : A → A) : Nat → A → A
  | 0, x => x
  | n+1, x => f (iterate f n x)

theorem period_shift {A : Type} (f : A → A) (x : A) (a p : Nat)
    (h : iterate f a x = iterate f (a+p) x) (t : Nat) :
    iterate f (a+t) x = iterate f (a+p+t) x := by
  induction t with
  | zero => simpa using h
  | succ t ih =>
    change f (iterate f (a+t) x) = f (iterate f (a+p+t) x)
    rw [ih]

theorem periodic_observation {A : Type} (f : A → A) (x : A) (obs : A → Bool)
    (a p : Nat) (hp : p>0) (v : Bool)
    (h : iterate f a x = iterate f (a+p) x)
    (base : ∀ n<a+p, obs (iterate f n x)=v) :
    ∀ n, obs (iterate f n x)=v := by
  intro n
  induction n using Nat.strongRecOn with
  | ind n ih =>
    by_cases hn : n<a+p
    · exact base n hn
    · have h₁ : a+(n-a-p)=n-p := by omega
      have h₂ : a+p+(n-a-p)=n := by omega
      have hh := period_shift f x a p h (n-a-p)
      rw [h₁,h₂] at hh
      rw [←hh]
      exact ih (n-p) (by omega)

#print axioms Q_add
#print axioms Q_inj
#print axioms source_reduced
#print axioms D_zero_T_zero
#print axioms exponent_identity
#print axioms exponent_range
#print axioms borrow_bit
#print axioms upper_extreme
#print axioms lower_extreme
#print axioms period_shift
#print axioms periodic_observation
end FK63Core49
