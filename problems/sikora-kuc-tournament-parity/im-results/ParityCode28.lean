import Std

namespace ParityCode28

-- The exact denominator-cleared weighted enumerator of all binary words.
def weights (p q : Int) : Nat → List Int
  | 0 => [1]
  | n+1 => (weights p q n).map (fun x => p*x) ++ (weights p q n).map (fun x => q*x)

def sqsum (l : List Int) : Int := (l.map (fun x => x*x)).sum

def prodSum (l : List (Int × Int)) : Int := (l.map (fun x => x.1*x.2)).sum

theorem pair_bound (a b : Int) : 2*(a*b) ≤ a*a+b*b := by
  have h := Int.sq_nonneg (a-b)
  grind

theorem sqsum_map_mul (a : Int) (l : List Int) :
    sqsum (l.map (fun x => a*x)) = a*a*sqsum l := by
  induction l with
  | nil => simp [sqsum]
  | cons x xs ih =>
    simp only [List.map_cons, sqsum, List.sum_cons] at ih ⊢
    grind

theorem sqsum_append (l r : List Int) : sqsum (l++r) = sqsum l + sqsum r := by
  simp [sqsum, List.sum_append]

theorem sqsum_weights (p q : Int) (d : Nat) :
    sqsum (weights p q d) = (p*p+q*q)^d := by
  induction d with
  | zero => simp [weights, sqsum]
  | succ n ih =>
    rw [weights, sqsum_append, sqsum_map_mul, sqsum_map_mul, ih, Int.pow_succ]
    grind

theorem sqsum_perm {l r : List Int} (h : l.Perm r) : sqsum l = sqsum r := by
  induction h with
  | nil => rfl
  | cons a _ ih => simp [sqsum] at ih ⊢; omega
  | swap a b l => simp [sqsum]; omega
  | trans _ _ ih1 ih2 => omega

theorem sum_pair_bound (l : List (Int × Int)) :
    2*prodSum l ≤ sqsum (l.map Prod.fst)+sqsum (l.map Prod.snd) := by
  induction l with
  | nil => simp [prodSum, sqsum]
  | cons x xs ih =>
    have hp := pair_bound x.1 x.2
    simp only [prodSum, sqsum, List.map_cons, List.sum_cons] at ih ⊢
    omega

-- If each of two disjoint coordinate projections is a bijection onto
-- all d-bit words, their denominator-cleared weight lists are permutations
-- of weights p q d. The elementary AM-GM inequality gives this bound.
theorem projection_product_bound (p q : Int) (d : Nat) (l : List (Int × Int))
    (h1 : (l.map Prod.fst).Perm (weights p q d))
    (h2 : (l.map Prod.snd).Perm (weights p q d)) :
    prodSum l ≤ (p*p+q*q)^d := by
  have h := sum_pair_bound l
  rw [sqsum_perm h1, sqsum_perm h2, sqsum_weights] at h
  omega

#print axioms pair_bound
#print axioms sqsum_map_mul
#print axioms sqsum_weights
#print axioms projection_product_bound

end ParityCode28
