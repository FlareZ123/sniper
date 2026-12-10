import Std

namespace StrictSeedRank25

/-- Finite sum, defined without Mathlib. -/
def fsum : (n : Nat) -> (Fin n -> Int) -> Int
  | 0, _ => 0
  | n+1, f => f 0 + fsum n (fun i => f i.succ)

theorem fsum_add (n : Nat) (f g : Fin n -> Int) :
    fsum n (fun i => f i + g i) = fsum n f + fsum n g := by
  induction n with
  | zero => simp [fsum]
  | succ n ih =>
    simp only [fsum, ih]
    omega

theorem fsum_mul_left (n : Nat) (a : Int) (f : Fin n -> Int) :
    fsum n (fun i => a * f i) = a * fsum n f := by
  induction n with
  | zero => simp [fsum]
  | succ n ih => simp [fsum, ih, Int.mul_add]

theorem fsum_mul_right (n : Nat) (a : Int) (f : Fin n -> Int) :
    fsum n (fun i => f i * a) = fsum n f * a := by
  induction n with
  | zero => simp [fsum]
  | succ n ih => simp [fsum, ih, Int.add_mul]

theorem fsum_mono (n : Nat) (f g : Fin n -> Int) (h : forall i, f i <= g i) :
    fsum n f <= fsum n g := by
  induction n with
  | zero => simp [fsum]
  | succ n ih =>
    simp only [fsum]
    exact Int.add_le_add (h 0) (ih _ _ (fun i => h i.succ))

theorem fsum_nonneg (n : Nat) (f : Fin n -> Int) (h : forall i, 0 <= f i) :
    0 <= fsum n f := by
  induction n with
  | zero => simp [fsum]
  | succ n ih =>
    simp only [fsum]
    exact Int.add_nonneg (h 0) (ih _ (fun i => h i.succ))

theorem fsum_zero (n : Nat) : fsum n (fun _ => 0) = 0 := by
  induction n with
  | zero => rfl
  | succ n ih => simp [fsum, ih]

theorem fsum_swap (m n : Nat) (f : Fin m -> Fin n -> Int) :
    fsum m (fun i => fsum n (fun j => f i j)) =
    fsum n (fun j => fsum m (fun i => f i j)) := by
  induction m with
  | zero => simp [fsum, fsum_zero]
  | succ m ih =>
    simp only [fsum, ih, fsum_add]

/-- An exact nonnegative integer certificate disproves feasibility of any
    nonnegative integer assignment to the original linear inequalities.
    No reliance on a numerical solver's infeasibility status. -/
theorem certificate_sound (m n : Nat) (M : Fin m -> Fin n -> Int)
    (b y : Fin m -> Int)
    (hy : forall i, 0 <= y i)
    (hc : forall j, 0 <= fsum m (fun i => y i * M i j))
    (hr : fsum m (fun i => y i * b i) < 0) :
    Not (Exists fun x : Fin n -> Int =>
      (forall j, 0 <= x j) /\
      (forall i, fsum n (fun j => M i j * x j) <= b i)) := by
  intro h
  obtain ⟨x, hx, hM⟩ := h
  have hle : fsum m (fun i => y i * fsum n (fun j => M i j * x j)) <=
      fsum m (fun i => y i * b i) :=
    fsum_mono m _ _ (fun i => Int.mul_le_mul_of_nonneg_left (hM i) (hy i))
  have heq : fsum m (fun i => y i * fsum n (fun j => M i j * x j)) =
      fsum n (fun j => fsum m (fun i => y i * M i j) * x j) := by
    simp only [<- fsum_mul_left, <- fsum_mul_right, Int.mul_assoc]
    exact fsum_swap m n (fun i j => y i * (M i j * x j))
  have hn : 0 <= fsum n (fun j => fsum m (fun i => y i * M i j) * x j) :=
    fsum_nonneg n _ (fun j => Int.mul_nonneg (hc j) (hx j))
  omega

/-- The arithmetic forest-core contradiction used for a nonempty component:
    at most one marked vertex has minimum degree one; all others at least two. -/
theorem forest_core_impossible (n e mark : Nat) (_hn : 0 < n)
    (hm : mark <= 1) (htree : e + 1 = n) (hdegree : 2 * n <= 2 * e + mark) : False := by
  omega

/-- Forced complete join with given lower multiplicities. -/
theorem complete_join_bound (a b l r : Int) (ha : l <= a) (hb : r <= b) :
    r*a + l*b - l*r <= a*b := by
  have h := Int.mul_nonneg (Int.sub_nonneg.mpr ha) (Int.sub_nonneg.mpr hb)
  rw [Int.sub_mul, Int.mul_sub, Int.mul_sub] at h
  rw [Int.mul_comm a r] at h
  omega

#print axioms certificate_sound
#print axioms forest_core_impossible
#print axioms complete_join_bound
end StrictSeedRank25
