import Std

namespace AffineCover121

-- Algebra of the frozen commuting shifts: a term is multiplied by
-- (1-z_j) when the j-th compensated shift has scalar multiplier z_j.
def prod (xs : List Int) : Int := xs.foldr (· * ·) 1

def inclExcl (xs : List Int) : Int :=
  match xs with
  | [] => 1
  | x :: rest => inclExcl rest - x * inclExcl rest

def nonemptySum (xs : List Int) : Int :=
  match xs with
  | [] => 0
  | x :: rest => x + nonemptySum rest - x * nonemptySum rest

theorem expansion (xs : List Int) :
    inclExcl xs = prod (xs.map (fun x => 1 - x)) := by
  induction xs with
  | nil => rfl
  | cons x xs ih =>
    simp [inclExcl, prod, ih, Int.sub_mul]

theorem nonempty_complement (xs : List Int) : nonemptySum xs = 1 - inclExcl xs := by
  induction xs with
  | nil => rfl
  | cons x xs ih =>
    simp only [nonemptySum, inclExcl, ih]
    rw [Int.mul_sub]
    omega

theorem vanishes (xs : List Int) (h : 1 ∈ xs) : inclExcl xs = 0 := by
  induction xs with
  | nil => simp at h
  | cons x xs ih =>
    simp only [List.mem_cons] at h
    rcases h with h | h
    · subst x
      simp [inclExcl]
    · simp [inclExcl, ih h]

theorem cover_reconstruction (xs : List Int) (h : 1 ∈ xs) : nonemptySum xs = 1 := by
  rw [nonempty_complement, vanishes xs h]
  omega

-- The numerical subset sum after taking absolute values is the
-- product of (1+x_j) less 1. This is the uniform-in-cover-size step.
def posSubset (xs : List Int) : Int :=
  match xs with
  | [] => 0
  | x :: rest => x + posSubset rest + x * posSubset rest

theorem positive_expansion (xs : List Int) :
    posSubset xs + 1 = prod (xs.map (fun x => 1+x)) := by
  induction xs with
  | nil => rfl
  | cons x xs ih =>
    simp only [posSubset, prod, List.map_cons, List.foldr_cons]
    change x + posSubset xs + x * posSubset xs + 1 = (1+x) * prod (List.map (fun x => 1+x) xs)
    rw [← ih, Int.add_mul, Int.one_mul, Int.mul_add, Int.mul_one]
    omega

#print axioms expansion
#print axioms nonempty_complement
#print axioms vanishes
#print axioms cover_reconstruction
#print axioms positive_expansion
end AffineCover121
