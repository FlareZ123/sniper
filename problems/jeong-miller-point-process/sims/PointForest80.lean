import Std

namespace PointForest80

/-- Ordered subset lists, with the first element either omitted or prepended. -/
def subsets {α : Type} : List α → List (List α)
  | [] => [[]]
  | x :: xs => subsets xs ++ (subsets xs).map (List.cons x)

def paritySign {α : Type} (xs : List α) : Int :=
  if xs.length % 2 = 0 then 1 else -1

def term {α : Type} (ok : List α → Bool) (xs : List α) : Int :=
  if ok xs then paritySign xs else 0

def boundary {α : Type} (ok : List α → Bool) (x : α) (xs : List α) : Int :=
  if ok xs && !ok (x :: xs) then 1 else 0

theorem sign_cons {α : Type} (x : α) (xs : List α) :
    paritySign (x :: xs) = -paritySign xs := by
  unfold paritySign
  simp only [List.length_cons]
  split <;> split <;> omega

/-- Pair a set not containing x with its x-extension. A pair can contribute
only when its allowed member has a forbidden extension. -/
theorem paired_term_bound {α : Type} (ok : List α → Bool) (x : α)
    (xs : List α) (h : ok (x :: xs) = true → ok xs = true) :
    -(boundary ok x xs) ≤ term ok xs + term ok (x :: xs) ∧
    term ok xs + term ok (x :: xs) ≤ boundary ok x xs := by
  have hs : -1 ≤ paritySign xs ∧ paritySign xs ≤ 1 := by
    unfold paritySign
    split <;> omega
  cases h0 : ok xs <;> cases h1 : ok (x :: xs)
  · simp [term, boundary, h0, h1]
  · have hh := h h1
    simp [h0] at hh
  · simp [term, boundary, h0, h1]
    omega
  · simp [term, boundary, h0, h1, sign_cons]
    omega

theorem sum_pair_bounds {α : Type} (ok : List α → Bool) (x : α)
    (l : List (List α)) (down : ∀ xs, ok (x :: xs) = true → ok xs = true) :
    -((l.map (boundary ok x)).sum) ≤
      (l.map (term ok)).sum + (l.map (fun xs => term ok (x :: xs))).sum ∧
    (l.map (term ok)).sum + (l.map (fun xs => term ok (x :: xs))).sum ≤
      (l.map (boundary ok x)).sum := by
  induction l with
  | nil => simp
  | cons y ys ih =>
    have hp := paired_term_bound ok x y (down y)
    simp only [List.map_cons, List.sum_cons]
    omega

/-- Exact pointwise truncated inclusion-exclusion bound on a nonempty
active family. No bound on size or uniformity of the forbidden sets. -/
theorem downset_truncation_pairing {α : Type} (ok : List α → Bool)
    (x : α) (xs : List α) (down : ∀ ys, ok (x :: ys) = true → ok ys = true) :
    -(((subsets xs).map (boundary ok x)).sum) ≤
      ((subsets (x :: xs)).map (term ok)).sum ∧
    ((subsets (x :: xs)).map (term ok)).sum ≤
      ((subsets xs).map (boundary ok x)).sum := by
  have hp := sum_pair_bounds ok x (subsets xs) down
  simpa [subsets, List.map_append, List.map_map, List.sum_append, Function.comp_def] using hp

/-- One-bit outcomes of the first sample, with the fresh sample summed out.
 a/d is the occupation probability and denominator is d^2 per site. -/
def twoSampleWeight (a d : Nat) (bs : List Bool) : Nat :=
  (bs.map (fun b => if b then a*d else (d-a)*a)).prod

def masks : Nat → List (List Bool)
  | 0 => [[]]
  | n+1 => (masks n).map (List.cons true) ++ (masks n).map (List.cons false)

theorem sum_mul_map (a : Nat) (l : List Nat) :
    (l.map (fun x => a*x)).sum = a*l.sum := by
  induction l with
  | nil => simp
  | cons x xs ih => simp [Nat.mul_add, ih]

theorem two_sample_weight_sum (a d n : Nat) :
    ((masks n).map (twoSampleWeight a d)).sum = (a*d+(d-a)*a)^n := by
  induction n with
  | zero => simp [masks, twoSampleWeight]
  | succ n ih =>
    simp only [masks, List.map_append, List.map_map, List.sum_append, Function.comp_def]
    have ht : (fun bs => twoSampleWeight a d (true :: bs)) =
        (fun bs => (a*d) * twoSampleWeight a d bs) := by
      funext bs; simp [twoSampleWeight]
    have hf : (fun bs => twoSampleWeight a d (false :: bs)) =
        (fun bs => ((d-a)*a) * twoSampleWeight a d bs) := by
      funext bs; simp [twoSampleWeight]
    rw [ht, hf]
    rw [show (List.map (fun bs => (a*d)*twoSampleWeight a d bs) (masks n)) =
        (List.map (fun x => (a*d)*x) ((masks n).map (twoSampleWeight a d))) by simp [List.map_map, Function.comp_def]]
    rw [show (List.map (fun bs => ((d-a)*a)*twoSampleWeight a d bs) (masks n)) =
        (List.map (fun x => ((d-a)*a)*x) ((masks n).map (twoSampleWeight a d))) by simp [List.map_map, Function.comp_def]]
    rw [sum_mul_map, sum_mul_map, ih]
    rw [← Nat.add_mul, Nat.pow_succ, Nat.mul_comm]

/-- Exact augmentation numerator: probability all n sites lie in A union A'
is (2p-p^2)^n for p=a/d. This checks the finite independent product identity,
not an asymptotic or probability-measure library theorem. -/
theorem augmentation_numerator (a d n : Nat) (had : a ≤ d) :
    ((masks n).map (twoSampleWeight a d)).sum = (a*(2*d-a))^n := by
  rw [two_sample_weight_sum]
  have he : a*d+(d-a)*a = a*(2*d-a) := by
    rw [Nat.mul_comm (d-a) a, ← Nat.mul_add]
    congr 1
    omega
  rw [he]

#print axioms sign_cons
#print axioms paired_term_bound
#print axioms sum_pair_bounds
#print axioms downset_truncation_pairing
#print axioms two_sample_weight_sum
#print axioms augmentation_numerator
end PointForest80
