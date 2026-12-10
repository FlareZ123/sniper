import Std

namespace AntipodalBinary93

-- A coordinate of a vector over F_2.  Lists model a finite vertex set.
def xsum : List Bool -> Bool
  | [] => false
  | b :: bs => Bool.xor b (xsum bs)

def odd : List α -> Bool
  | [] => false
  | _ :: xs => !(odd xs)

private theorem xor_shift_step (u b p s : Bool) :
    Bool.xor (Bool.xor u b) (Bool.xor (if p then u else false) s) =
      Bool.xor (if !p then u else false) (Bool.xor b s) := by
  cases u <;> cases b <;> cases p <;> cases s <;> decide

theorem xsum_const_xor (u : Bool) (xs : List Bool) :
    xsum (xs.map (Bool.xor u)) =
      Bool.xor (if odd xs then u else false) (xsum xs) := by
  induction xs with
  | nil => cases u <;> rfl
  | cons b bs ih =>
    simp only [List.map_cons, xsum, odd, ih]
    exact xor_shift_step u b (odd bs) (xsum bs)

theorem odd_map (f : α -> β) (xs : List α) : odd (xs.map f) = odd xs := by
  induction xs with
  | nil => rfl
  | cons x xs ih => simp only [List.map_cons, odd, ih]

theorem odd_iff_length (xs : List α) : odd xs = true ↔ xs.length % 2 = 1 := by
  induction xs with
  | nil => simp [odd]
  | cons x xs ih =>
    simp only [odd, List.length_cons]
    cases h : odd xs <;> simp_all <;> omega

-- The root-potential argument that kills all double x odd-cycle classes.
-- The triangle identity and vanishing row sums are the only hypotheses.
theorem triangle_row_odd {α : Type} (V : List α) (hV : odd V = true)
    (r : α) (f : α -> α -> Bool)
    (htri : ∀ i j k, Bool.xor (Bool.xor (f i j) (f i k)) (f j k) = false)
    (hrow : ∀ i ∈ V, xsum (V.map (f i)) = false) :
    ∀ i ∈ V, ∀ j ∈ V, f i j = false := by
  let u := f r
  have hpot : ∀ i j, f i j = Bool.xor (u i) (u j) := by
    intro i j
    have h := htri r i j
    change Bool.xor (Bool.xor (u i) (u j)) (f i j) = false at h
    cases hi : u i <;> cases hj : u j <;> cases hij : f i j <;> simp_all
  have hconst : ∀ i ∈ V, u i = xsum (V.map u) := by
    intro i hi
    have hr := hrow i hi
    have hm : V.map (f i) = (V.map u).map (Bool.xor (u i)) := by
      simp only [List.map_map]
      apply congrArg (fun g => V.map g)
      funext j
      exact hpot i j
    rw [hm, xsum_const_xor, odd_map, hV] at hr
    simp only [ite_true] at hr
    cases hu : u i <;> cases hs : xsum (V.map u) <;> simp_all
  intro i hi j hj
  rw [hpot, hconst i hi, hconst j hj]
  cases xsum (V.map u) <;> rfl

-- A local adjacent transposition of a cycle; after multiplying by the
-- unchanged path, the correction is a double times the shorter cycle.
theorem adjacent_swap (a b c d : Int) :
    (a-b)*(b-c)*(c-d) + (a-c)*(c-b)*(b-d) =
      (b-c)*(b-c)*(d-a) := by
  grind

-- The exact identity above transports signs correctly over any ring;
-- in characteristic two subtraction and addition agree.
-- A finite sum of differences around a closed walk is zero.
def walkSum (h : α -> Bool) (x : α) : List α -> Bool
  | [] => false
  | y :: ys => Bool.xor (Bool.xor (h x) (h y)) (walkSum h y ys)

def last (x : α) : List α -> α
  | [] => x
  | y :: ys => last y ys

theorem walk_telescope (h : α -> Bool) (x : α) (xs : List α) :
    walkSum h x xs = Bool.xor (h x) (h (last x xs)) := by
  induction xs generalizing x with
  | nil => simp [walkSum, last]
  | cons y ys ih =>
    simp only [walkSum, ih, last]
    rw [Bool.xor_assoc, ← Bool.xor_assoc (h y), Bool.xor_self, Bool.false_xor]

#print axioms xsum_const_xor
#print axioms odd_iff_length
#print axioms triangle_row_odd
#print axioms adjacent_swap
#print axioms walk_telescope
end AntipodalBinary93
