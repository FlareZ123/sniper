import Std

namespace SokalCounters82

/-- Weak compositions of n into k+1 parts. -/
def C : Nat → Nat → Nat
  | 0, _ => 1
  | _+1, 0 => 1
  | k+1, n+1 => C k (n+1) + C (k+1) n

@[simp] theorem C_zero (k : Nat) : C k 0 = 1 := by cases k <;> simp [C]

theorem C_pos (k n : Nat) : 0 < C k n := by
  induction k with
  | zero => simp [C]
  | succ k ih =>
    induction n with
    | zero => simp
    | succ n ihn => simp only [C]; omega

theorem C_mono_step (k n : Nat) : C k n ≤ C k (n+1) := by
  cases k <;> simp [C, Nat.le_add_left]

theorem C_mono (k n m : Nat) (h : n ≤ m) : C k n ≤ C k m := by
  induction m with
  | zero =>
    have heq : n = 0 := by omega
    simp [heq]
  | succ m ih =>
    by_cases h' : n ≤ m
    · exact Nat.le_trans (ih h') (C_mono_step k m)
    · have heq : n = m+1 := by omega
      simp [heq]

-- Ratio identity, avoiding any division of natural numbers.
theorem C_ratio (k n : Nat) : (n+1) * C k (n+1) = (n+k+1) * C k n := by
  induction k generalizing n with
  | zero => simp [C]
  | succ k ih =>
    induction n with
    | zero =>
      have h := ih 0
      simp [C_zero] at h
      simp [C, h, Nat.add_comm, Nat.add_left_comm]
    | succ n ihn =>
      have h := ih (n+1)
      have hrec : C (k+1) (n+1) = C k (n+1) + C (k+1) n := by simp only [C]
      have hh : (n+1) * C k (n+1) = (k+1) * C (k+1) n := by
        rw [hrec, Nat.mul_add] at ihn
        simp only [Nat.add_mul] at ihn ⊢
        omega
      have hv : (n+k+2) * C k (n+1) = (k+1) * C (k+1) (n+1) := by
        rw [hrec, Nat.mul_add, show n+k+2 = (n+1)+(k+1) by omega, Nat.add_mul, hh]
        ac_rfl
      rw [show n+1+(k+1)+1 = n+k+3 by omega]
      change (n+2) * C (k+1) (n+2) = (n+k+3) * C (k+1) (n+1)
      rw [show C (k+1) (n+2) = C k (n+2) + C (k+1) (n+1) by simp only [C], Nat.mul_add]
      rw [show n+1+k+1 = n+k+2 by omega] at h
      change (n+2) * C k (n+2) = (n+k+2) * C k (n+1) at h
      rw [h, hv, ← Nat.add_mul]
      congr 1
      omega

theorem C_one (k : Nat) : C k 1 = k+1 := by
  have h := C_ratio k 0
  simpa using h

-- The key binomial majorant for the counter-necklace lemma.
-- S=s-2, T=s/d-1, so 2*T <= S whenever d>=2.
theorem C_double (S T k : Nat) (hST : 2*T ≤ S) :
    (S+1)*C T (k+1) ≤ C S (2*(k+1)) := by
  induction k with
  | zero =>
    simp only [Nat.zero_add, C_one]
    have h := C_ratio S 1
    rw [C_one, show 1+S+1=S+2 by omega] at h
    apply Nat.le_of_mul_le_mul_left (c := 2) _ (by decide)
    calc
      2*((S+1)*(T+1)) = (2*(T+1))*(S+1) := by ac_rfl
      _ ≤ (S+2)*(S+1) := Nat.mul_le_mul_right _ (by omega)
      _ = 2*C S 2 := h.symm
  | succ k ih =>
    let u := k+1
    change (S+1)*C T (u+1) ≤ C S (2*(u+1))
    change (S+1)*C T u ≤ C S (2*u) at ih
    have h1 := C_ratio S (2*u)
    have h2 := C_ratio S (2*u+1)
    rw [show 2*u+1+1 = 2*(u+1) by omega,
        show 2*u+1+S+1 = 2*u+S+2 by omega] at h2
    have h3 := C_ratio T u
    have hA : (2*(2*u+1))*(u+T+1) ≤ (2*u+S+2)*(2*u+S+1) := by
      calc
        (2*(2*u+1))*(u+T+1) = (2*(u+T+1))*(2*u+1) := by ac_rfl
        _ ≤ (2*u+S+2)*(2*u+S+1) := Nat.mul_le_mul (by omega) (by omega)
    have hB : ((2*u+1)*(2*(u+1)))*C S (2*(u+1)) =
        ((2*u+S+2)*(2*u+S+1))*C S (2*u) := by
      calc
        ((2*u+1)*(2*(u+1)))*C S (2*(u+1)) =
            (2*u+1)*((2*(u+1))*C S (2*(u+1))) := by ac_rfl
        _ = (2*u+1)*((2*u+S+2)*C S (2*u+1)) := by rw [h2]
        _ = (2*u+S+2)*((2*u+1)*C S (2*u+1)) := by ac_rfl
        _ = (2*u+S+2)*((2*u+S+1)*C S (2*u)) := by rw [h1]
        _ = _ := by ac_rfl
    apply Nat.le_of_mul_le_mul_left (c := (2*u+1)*(2*(u+1))) _ (Nat.mul_pos (by omega) (by omega))
    calc
      ((2*u+1)*(2*(u+1)))*((S+1)*C T (u+1)) =
          ((2*u+1)*2)*((S+1)*((u+1)*C T (u+1))) := by simp only [Nat.mul_assoc]; ac_rfl
      _ = ((2*(2*u+1))*(u+T+1))*((S+1)*C T u) := by rw [h3]; ac_rfl
      _ ≤ ((2*u+S+2)*(2*u+S+1))*C S (2*u) := Nat.mul_le_mul hA ih
      _ = _ := hB.symm

-- For any positive degree n and quotient d>=2, the absolute
-- correction coefficient (if nonzero) is at most 1/(s-1) of the main.
theorem C_dominates (S T n k : Nat) (hST : 2*T ≤ S)
    (hn : 0 < n) (hk : 2*k ≤ n) :
    (S+1)*C T k ≤ C S n := by
  cases k with
  | zero =>
    rw [C_zero, Nat.mul_one, ← C_one S]
    exact C_mono S 1 n (by omega)
  | succ k => exact Nat.le_trans (C_double S T k hST) (C_mono S _ _ hk)

-- Multivariate product and total correction bound: the positive coordinate
-- can be placed first, and every other coordinate contributes ratio <=1.
theorem product_le (xs : List (Nat × Nat))
    (h : ∀ p ∈ xs, p.1 ≤ p.2) :
    (xs.map Prod.fst).prod ≤ (xs.map Prod.snd).prod := by
  induction xs with
  | nil => simp
  | cons p xs ih =>
    simp only [List.map_cons, List.prod_cons]
    exact Nat.mul_le_mul (h p (by simp)) (ih (fun q hq => h q (by simp [hq])))

theorem scaled_product_le (K a b : Nat) (xs : List (Nat × Nat))
    (hab : K*a ≤ b) (h : ∀ p ∈ xs, p.1 ≤ p.2) :
    K*(a*(xs.map Prod.fst).prod) ≤ b*(xs.map Prod.snd).prod := by
  rw [← Nat.mul_assoc]
  exact Nat.mul_le_mul hab (product_le xs h)

theorem scaled_sum_le (K M : Nat) (xs : List Nat)
    (h : ∀ x ∈ xs, K*x ≤ M) : K*xs.sum ≤ xs.length*M := by
  induction xs with
  | nil => simp
  | cons x xs ih =>
    simp only [List.sum_cons, List.length_cons, Nat.mul_add, Nat.add_mul, Nat.one_mul]
    have hx := h x (by simp)
    have hs := ih (fun y hy => h y (by simp [hy]))
    omega

theorem correction_budget (K M : Nat) (xs : List Nat) (hK : 0 < K)
    (hlen : xs.length ≤ K) (h : ∀ x ∈ xs, K*x ≤ M) : xs.sum ≤ M := by
  apply Nat.le_of_mul_le_mul_left (c := K) _ hK
  exact Nat.le_trans (scaled_sum_le K M xs h) (Nat.mul_le_mul_right M hlen)

-- Exact initial coefficients from the original defining formal equation,
-- not a hard-coded list of known root or Euler coefficients.
def coeff (a : List Int) (n : Nat) : Int := a.getD n 0

def mulTrunc (N : Nat) (a b : List Int) : List Int :=
  (List.range (N+1)).map fun n =>
    ((List.range (n+1)).map fun k => coeff a k * coeff b (n-k)).sum

def powTrunc (N : Nat) (a : List Int) : Nat → List Int
  | 0 => [1]
  | j+1 => mulTrunc N a (powTrunc N a j)

def nextXi (a : List Int) : Int :=
  let n := a.length
  ((List.range (n+2)).map fun j =>
    let e := j*(j-1)/2
    if 2 ≤ j && e ≤ n then (-1 : Int)^j * coeff (powTrunc (n-e) a j) (n-e)
    else 0).sum

def xiPrefix : Nat → List Int
  | 0 => [1]
  | n+1 => let a := xiPrefix n; a ++ [nextXi a]

def derivPrefix (a : List Int) : Nat → List Int
  | 0 => [0]
  | n+1 => let b := derivPrefix a n
    b ++ [Int.ofNat (n+1)*coeff a (n+1) -
      ((List.range n).map fun j => coeff b (j+1)*coeff a (n-j)).sum]

def eulerPrefix (b : List Int) : Nat → List Int
  | 0 => [0]
  | n+1 => let c := eulerPrefix b n
    c ++ [(coeff b (n+1) - ((List.range n).map fun j =>
      if (n+1)%(j+1)=0 then Int.ofNat (j+1)*coeff c (j+1) else 0).sum) / Int.ofNat (n+1)]

def inversePrefix (a : List Int) : Nat → List Int
  | 0 => [1]
  | n+1 => let b := inversePrefix a n
    b ++ [-((List.range (n+1)).map fun j => coeff b j * coeff a (n+1-j)).sum]

def secondSeries (a : List Int) : List Int :=
  (List.range a.length).map fun n => if n=0 then 1 else -coeff (inversePrefix a (a.length-1)) n

def D4 (c : List Int) (n : Nat) : Int :=
  coeff c n - 4*coeff c (n-1) + 6*coeff c (n-2) - 4*coeff c (n-3) + coeff c (n-4)

def D2 (c : List Int) (n : Nat) : Int := coeff c n - 2*coeff c (n-1) + coeff c (n-2)

set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
theorem original_initial_c14 :
    let c := eulerPrefix (derivPrefix (xiPrefix 12) 12) 12
    c = [0,1,1,2,4,10,23,61,157,426,1163,3253,9172] ∧
    ((List.range 8).map fun n => D4 c (n+5)) = [3,0,15,15,82,180,590,1591] := by decide

set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
theorem original_initial_c15 :
    let c := eulerPrefix (derivPrefix (secondSeries (xiPrefix 5)) 5) 5
    c = [0,1,0,0,1,2] ∧ ((List.range 3).map fun n => D2 c (n+3)) = [1,1,0] := by decide

set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
theorem binary_baseline :
    let b := (List.range 28).map fun n => if n=0 then 0 else (2:Int)^n
    let p := eulerPrefix b 27
    (List.range 15).all (fun n => D4 p (n+13)>0) = true := by decide

#print axioms C_pos
#print axioms C_mono
#print axioms C_ratio
#print axioms C_one
#print axioms C_double
#print axioms C_dominates
#print axioms product_le
#print axioms scaled_product_le
#print axioms scaled_sum_le
#print axioms correction_budget
#print axioms original_initial_c14
#print axioms original_initial_c15
#print axioms binary_baseline

end SokalCounters82
