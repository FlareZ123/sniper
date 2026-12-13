import Std

namespace SignedMargin125

-- Transfer a polynomially weighted geometric inequality to all larger indices.
theorem ratio_step (p q k N n : Nat) (hN : 0 < N) (hn : N ≤ n)
    (hbase : p*(N+1)^k ≤ q*N^k) : p*(n+1)^k ≤ q*n^k := by
  have hl : (n+1)*N ≤ n*(N+1) := by
    simp only [Nat.add_mul, Nat.mul_add, Nat.one_mul, Nat.mul_one]
    omega
  have hp := Nat.pow_le_pow_left hl k
  simp only [Nat.mul_pow] at hp
  have h := calc
    p*(n+1)^k*N^k ≤ n^k*(p*(N+1)^k) := by
      simpa only [Nat.mul_assoc, Nat.mul_left_comm, Nat.mul_comm] using Nat.mul_le_mul_left p hp
    _ ≤ n^k*(q*N^k) := Nat.mul_le_mul_left (n^k) hbase
    _ = q*n^k*N^k := by ac_rfl
  exact Nat.le_of_mul_le_mul_right h (Nat.pow_pos hN)

theorem tail_all (C p q k N a n : Nat) (hN : 0 < N) (ha : a ≤ N)
    (hn : N ≤ n) (hstep : p*(N+1)^k ≤ q*N^k)
    (hbase : C*N^k*p^(N-a) ≤ q^(N-a)) :
    C*n^k*p^(n-a) ≤ q^(n-a) := by
  have aux : ∀ m : Nat, C*(N+m)^k*p^(N+m-a) ≤ q^(N+m-a) := by
    intro m
    induction m with
    | zero => simpa using hbase
    | succ m ih =>
      have hn' : N ≤ N+m := by omega
      have hs := ratio_step p q k N (N+m) hN hn' hstep
      have he : N+(m+1)-a = N+m-a+1 := by omega
      rw [he, Nat.pow_succ, Nat.pow_succ]
      calc
        C*(N+(m+1))^k*(p^(N+m-a)*p) = C*(p*(N+m+1)^k)*p^(N+m-a) := by
          rw [← Nat.add_assoc]; ac_rfl
        _ ≤ C*(q*(N+m)^k)*p^(N+m-a) := Nat.mul_le_mul_right _ (Nat.mul_le_mul_left C hs)
        _ = (C*(N+m)^k*p^(N+m-a))*q := by ac_rfl
        _ ≤ q^(N+m-a)*q := Nat.mul_le_mul_right _ ih
  have h := aux (n-N)
  have he : N+(n-N)=n := by omega
  rw [he] at h
  exact h

-- Original tail certificate, with its exact exponent n-1.
theorem original_tail (n : Nat) (hn : 300 ≤ n) :
    2^32*n^5*81^(n-1) ≤ 100^(n-1) := by
  exact tail_all (2^32) 81 100 5 300 1 n (by decide) (by decide) hn
    (by decide +kernel) (by decide +kernel)

-- Three error bounds for the sharp-margins proof.
theorem beta_tail (n : Nat) (hn : 2000 ≤ n) :
    4800*n^3*49^n ≤ 50^n := by
  simpa using tail_all 4800 49 50 3 2000 0 n (by decide) (by decide) hn
    (by decide +kernel) (by decide +kernel)

theorem mass_tail (n : Nat) (hn : 2000 ≤ n) :
    72000*n^2*49^n ≤ 50^n := by
  simpa using tail_all 72000 49 50 2 2000 0 n (by decide) (by decide) hn
    (by decide +kernel) (by decide +kernel)

theorem contour_tail (n : Nat) (hn : 2000 ≤ n) :
    77760000*n^6*81^(n-1) ≤ 100^(n-1) := by
  exact tail_all 77760000 81 100 6 2000 1 n (by decide) (by decide) hn
    (by decide +kernel) (by decide +kernel)

theorem derivative_ratio_bounds :
    (81/98 : Rat) < 5/6 ∧ 2*(1/50 : Rat)*(2550/2401) < 1/23 ∧
    (199/200 : Rat)^2*(1+2/207) < 1 ∧ (2550/2401 : Rat) < (33/32)^2 := by decide +kernel

theorem second_derivative_bound (j : Nat) (hj : 1 ≤ j) :
    j*5^(j+1) ≤ 2*6^(j+1) := by
  have aux : ∀ m : Nat, (6+m)*5^(6+m+1) ≤ 2*6^(6+m+1) := by
    intro m
    induction m with
    | zero => decide +kernel
    | succ m ih =>
      have hlin : (6+m+1)*5 ≤ (6+m)*6 := by omega
      have he : 6+(m+1)+1 = (6+m+1)+1 := by omega
      rw [he, Nat.pow_succ 5, Nat.pow_succ 6]
      calc
        (6+(m+1))*(5^(6+m+1)*5) = ((6+m+1)*5)*5^(6+m+1) := by rw [← Nat.add_assoc]; ac_rfl
        _ ≤ ((6+m)*6)*5^(6+m+1) := Nat.mul_le_mul_right _ hlin
        _ = ((6+m)*5^(6+m+1))*6 := by ac_rfl
        _ ≤ (2*6^(6+m+1))*6 := Nat.mul_le_mul_right _ ih
        _ = 2*(6^(6+m+1)*6) := by ac_rfl
  by_cases h : j < 6
  · have : j=1 ∨ j=2 ∨ j=3 ∨ j=4 ∨ j=5 := by omega
    rcases this with h|h|h|h|h <;> subst j <;> decide +kernel
  · have he : 6+(j-6)=j := by omega
    simpa only [he] using aux (j-6)

theorem density_constants :
    (199/200 : Rat)*(202/205)*(275/276) > 19/20 ∧
    (33/32 : Rat)*(50/49)*(98/97) < 27/25 := by decide +kernel

theorem beta_coefficient (n : Nat) (hn : 2000 ≤ n) :
    149*(2*n+5) ≤ 100*3*n := by omega

theorem final_scalar :
    (19/20 : Rat)^2*(149/100-1/100)-1/100 > (109/100)^2 := by decide +kernel

#print axioms ratio_step
#print axioms tail_all
#print axioms original_tail
#print axioms beta_tail
#print axioms mass_tail
#print axioms contour_tail
#print axioms derivative_ratio_bounds
#print axioms second_derivative_bound
#print axioms density_constants
#print axioms beta_coefficient
#print axioms final_scalar

-- Directly compute the two recursive species using their scalar recurrences.
def sumRange (n : Nat) (f : Nat → Nat) : Nat :=
  (List.range n).foldl (fun s i => s + f i) 0

def counts : Nat → List Nat × List Nat
  | 0 => ([1], [0])
  | n+1 =>
    let (f,t) := counts n
    let tv := (sumRange (n+1) (fun j => f[j]! * f[n-j]!) +
      (if n % 2 = 0 then f[n/2]! else 0))/2
    let t' := t ++ [tv]
    let fv := sumRange (n+1) (fun j =>
      f[n-j]! * sumRange (j+1) (fun d =>
        if (j+1) % (d+1) = 0 then (d+1)*t'[d+1]! else 0))/(n+1)
    (f ++ [fv], t')

def forestMargin (f : List Nat) (n : Nat) : Prop :=
  let a := 25*n*n*f[n-1]!*f[n+1]!
  let b := (25*n*n+9)*f[n]!^2
  if n=3 then a=b else b<a

def treeMargin (t : List Nat) (n : Nat) : Prop :=
  let a := t[n-1]!*t[n+1]!
  let b := t[n]!^2
  if n=3 then b=a+2 else if n=5 ∨ n=7 then b=a+21
  else if n=9 then 3794704*n*n*a=(3794704*n*n+3727701)*b
  else (3794704*n*n+3727701)*b<3794704*n*n*a

instance (f : List Nat) (n : Nat) : Decidable (forestMargin f n) := by
  unfold forestMargin
  split <;> infer_instance

instance (t : List Nat) (n : Nat) : Decidable (treeMargin t n) := by
  unfold treeMargin
  split
  · infer_instance
  · split
    · infer_instance
    · split <;> infer_instance

set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
theorem exact_prefix :
  (∀ n : Fin 23, forestMargin (counts 24).1 (n.val+1)) ∧
  (∀ n : Fin 22, treeMargin (counts 24).2 (n.val+2)) := by decide +kernel

#print axioms exact_prefix

end SignedMargin125
