import Lean
open Lean.Grind
namespace TraceCover119
variable {R : Type} [CommRing R]

def sumN : Nat → (Nat → R) → R
  | 0, _ => 0
  | n+1, f => sumN n f + f n

theorem sumN_congr (n : Nat) (f g : Nat → R)
    (h : ∀ i, i < n → f i = g i) : sumN n f = sumN n g := by
  induction n with
  | zero => rfl
  | succ n ih =>
    simp only [sumN]
    rw [ih (fun i hi => h i (by omega)), h n (by omega)]

theorem sumN_zero (n : Nat) : sumN n (fun _ => (0:R)) = 0 := by
  induction n <;> simp only [sumN] <;> grind

theorem sumN_add (n : Nat) (f g : Nat → R) :
    sumN n (fun i => f i + g i) = sumN n f + sumN n g := by
  induction n <;> simp only [sumN] <;> grind

theorem sumN_sub (n : Nat) (f g : Nat → R) :
    sumN n (fun i => f i - g i) = sumN n f - sumN n g := by
  induction n <;> simp only [sumN] <;> grind

theorem sumN_mul (n : Nat) (c : R) (f : Nat → R) :
    sumN n (fun i => c * f i) = c * sumN n f := by
  induction n <;> simp only [sumN] <;> grind

theorem sumN_swap (n m : Nat) (f : Nat → Nat → R) :
    sumN n (fun i => sumN m (f i)) = sumN m (fun j => sumN n (fun i => f i j)) := by
  induction n with
  | zero => simp only [sumN, sumN_zero]
  | succ n ih =>
    simp only [sumN]
    rw [ih, sumN_add]

theorem delta_sum (n k : Nat) (f : Nat → R) :
    sumN n (fun i => if i = k then f i else 0) = if k < n then f k else 0 := by
  induction n with
  | zero => simp [sumN]
  | succ n ih =>
    simp only [sumN, ih]
    by_cases h : n = k
    · subst k
      simp
      grind
    · by_cases hk : k < n
      · have hk' : k < n+1 := by omega
        simp [h, hk, hk']
        grind
      · have hk' : ¬ k < n+1 := by omega
        simp [h, hk, hk']
        grind

def dot (n : Nat) (a b : Nat → R) : R := sumN n (fun i => a i * b i)

def squaredDistance (n : Nat) (a b : Nat → R) : R :=
  sumN n (fun i => (a i-b i)*(a i-b i))

theorem distance_identity (n : Nat) (a b : Nat → R) :
    squaredDistance n a b = dot n a a + dot n b b - 2*dot n a b := by
  unfold squaredDistance dot
  calc
    sumN n (fun i => (a i-b i)*(a i-b i)) =
        sumN n (fun i => a i*a i + b i*b i - 2*(a i*b i)) := by
      apply sumN_congr; intro i _; grind
    _ = _ := by rw [sumN_sub, sumN_add, sumN_mul]

theorem orthonormal_separation (n : Nat) (a b : Nat → R)
    (aa : dot n a a = 1) (bb : dot n b b = 1) (ab : dot n a b = 0) :
    squaredDistance n a b = 2 := by
  rw [distance_identity, aa, bb, ab]
  grind

theorem orthonormal_distinct (n : Nat) (a b : Nat → R)
    (aa : dot n a a = 1) (bb : dot n b b = 1) (ab : dot n a b = 0)
    (two_ne_zero : (2:R) ≠ 0) : ¬ (∀ i, i<n → a i=b i) := by
  intro h
  have hd := orthonormal_separation n a b aa bb ab
  have hz : squaredDistance n a b = 0 := by
    unfold squaredDistance
    calc
      _ = sumN n (fun _ => (0:R)) := by
        apply sumN_congr; intro i hi; rw [h i hi]; grind
      _ = 0 := sumN_zero n
  exact two_ne_zero (hd.symm.trans hz)

-- If the evaluated basis rows are orthonormal, their transposed
-- expansion reconstructs every vector of embedding values.
theorem trace_coordinate_reconstruction (n : Nat) (v : Nat → Nat → R)
    (x : Nat → R) (k : Nat) (hk : k<n)
    (orth : ∀ i, i<n → dot n (v k) (v i) = if i=k then 1 else 0) :
    sumN n (fun j => v k j * sumN n (fun i => x i * v i j)) = x k := by
  calc
    _ = sumN n (fun j => sumN n (fun i => v k j * (x i * v i j))) := by
      apply sumN_congr; intro j _; rw [sumN_mul]
    _ = sumN n (fun i => sumN n (fun j => v k j * (x i * v i j))) := sumN_swap n n _
    _ = sumN n (fun i => x i * dot n (v k) (v i)) := by
      apply sumN_congr; intro i _
      unfold dot
      rw [← sumN_mul]
      apply sumN_congr; intro j _; grind
    _ = sumN n (fun i => if i=k then x i else 0) := by
      apply sumN_congr; intro i hi; rw [orth i hi]
      split <;> grind
    _ = x k := by rw [delta_sum]; simp [hk]

#print axioms sumN_congr
#print axioms sumN_swap
#print axioms delta_sum
#print axioms distance_identity
#print axioms orthonormal_separation
#print axioms orthonormal_distinct
#print axioms trace_coordinate_reconstruction
end TraceCover119
