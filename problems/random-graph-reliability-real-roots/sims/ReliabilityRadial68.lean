import Std

/-! Finite algebraic support for the inverse-power-sum argument. The analytic
identity connecting graph reliability, its roots, and the Newton equations
is proved in the accompanying manuscript, not formalized here. -/
namespace ReliabilityRadial68

def fac : Nat → Nat
  | 0 => 1
  | n+1 => (n+1)*fac n

def binomSum : Nat → Nat → Nat
  | 0, _ => 1
  | _+1, 0 => 1
  | a+1, b+1 => binomSum a (b+1)+binomSum (a+1) b
termination_by a b => a+b

theorem fac_pos (n : Nat) : 0 < fac n := by
  induction n with
  | zero => decide
  | succ n ih => exact Nat.mul_pos (by omega) ih

theorem factorial_binom (a b : Nat) :
    fac a * fac b * binomSum a b = fac (a+b) := by
  induction a generalizing b with
  | zero => simp [fac, binomSum]
  | succ a iha =>
    induction b with
    | zero => simp [fac, binomSum]
    | succ b ihb =>
      rw [binomSum, Nat.mul_add]
      have h1 : fac (a+1) * fac (b+1) * binomSum a (b+1) =
          (a+1)*fac (a+(b+1)) := by
        rw [← iha (b+1), fac]
        ac_rfl
      have h2 : fac (a+1) * fac (b+1) * binomSum (a+1) b =
          (b+1)*fac (a+1+b) := by
        rw [← ihb, show fac (b+1) = (b+1)*fac b from rfl]
        ac_rfl
      rw [h1,h2]
      have h3 : a+1+b=a+(b+1) := by omega
      have h4 : a+1+(b+1)=(a+(b+1))+1 := by omega
      rw [h3,h4,fac,← Nat.add_mul]
      have h5 : a+1+(b+1)=a+(b+1)+1 := by omega
      rw [h5]

def coeffPrefix (a : Nat) : Nat → Nat
  | 0 => 0
  | k+1 => coeffPrefix a k + binomSum a k

-- Hockey-stick identity for the coefficients of (1-q)^(-(a+1)).
theorem prefix_binom (a k : Nat) :
    coeffPrefix a (k+1) = binomSum (a+1) k := by
  induction k with
  | zero => cases a <;> simp [coeffPrefix, binomSum]
  | succ k ih =>
    rw [coeffPrefix, ih, binomSum]
    exact Nat.add_comm _ _

-- Cross-multiplied identity: k*h_k=(a+1)*sum_{i<k} h_i.
theorem coefficient_derivative (a k : Nat) :
    k*binomSum a k = (a+1)*coeffPrefix a k := by
  cases k with
  | zero => simp [coeffPrefix]
  | succ k =>
    rw [prefix_binom]
    apply Nat.eq_of_mul_eq_mul_left (Nat.mul_pos (fac_pos a) (fac_pos k))
    calc
      fac a*fac k*((k+1)*binomSum a (k+1)) =
          fac a*fac (k+1)*binomSum a (k+1) := by
        rw [show fac (k+1)=(k+1)*fac k from rfl]
        ac_rfl
      _ = fac (a+(k+1)) := factorial_binom a (k+1)
      _ = fac ((a+1)+k) := by congr 1; omega
      _ = fac (a+1)*fac k*binomSum (a+1) k := (factorial_binom (a+1) k).symm
      _ = fac a*fac k*((a+1)*binomSum (a+1) k) := by
        rw [show fac (a+1)=(a+1)*fac a from rfl]
        ac_rfl

-- Integer convolution in Newton's identity at a positive index k.
def conv (a : Nat) (s : Nat → Int) (k : Nat) : Nat → Int
  | 0 => 0
  | i+1 => conv a s k i + (binomSum a i : Int)*s (k-i)

-- When every earlier power sum is c, isolate the single unknown s(k).
theorem conv_isolate (a : Nat) (s : Nat → Int) (k i : Nat) (c : Int)
    (hi : i<k) (hs : ∀ j, 0<j → j<k → s j=c) :
    conv a s k (i+1) = c*(coeffPrefix a (i+1) : Int)+s k-c := by
  induction i with
  | zero =>
    cases a <;> simp [conv, coeffPrefix, binomSum] <;> omega
  | succ i ih =>
    have hh : s (k-(i+1))=c := hs _ (by omega) (by omega)
    calc
      conv a s k (i+1+1) = conv a s k (i+1) + (binomSum a (i+1):Int)*s (k-(i+1)) := rfl
      _ = c*(coeffPrefix a (i+1):Int)+s k-c+(binomSum a (i+1):Int)*c := by rw [ih (by omega), hh]
      _ = c*(coeffPrefix a (i+1+1):Int)+s k-c := by
        rw [show coeffPrefix a (i+1+1) = coeffPrefix a (i+1)+binomSum a (i+1) from rfl, Int.natCast_add, Int.mul_add, Int.mul_comm (binomSum a (i+1):Int) c]
        omega

-- Unique solution of the truncated Newton system, for every k<=K.
-- In the application a=n-2 and s(k)=sum over roots of q_j^(-k).
theorem inverse_power_sums (a K : Nat) (s : Nat → Int)
    (h : ∀ k, 0<k → k≤K → (k:Int)*(binomSum a k:Int)+conv a s k k=0) :
    ∀ k, 0<k → k≤K → s k = -((a+1 : Nat):Int) := by
  intro k
  induction k using Nat.strongRecOn with
  | ind k ih =>
    intro hk hK
    obtain ⟨i, rfl⟩ : ∃ i, k=i+1 := ⟨k-1, by omega⟩
    have hs : ∀ j, 0<j → j<i+1 → s j = -((a+1:Nat):Int) := by
      intro j hj hjk
      exact ih j hjk hj (by omega)
    have hc := conv_isolate a s (i+1) i (-((a+1:Nat):Int)) (by omega) hs
    have hd := congrArg (fun x : Nat => (x:Int)) (coefficient_derivative a (i+1))
    simp only [Int.natCast_mul] at hd
    have hh := h (i+1) (by omega) hK
    rw [hc, hd, Int.neg_mul] at hh
    omega

#print axioms prefix_binom
#print axioms coefficient_derivative
#print axioms conv_isolate
#print axioms inverse_power_sums
end ReliabilityRadial68
