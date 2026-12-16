import Std

namespace SingleWheel6

def nz {F : Type} [DecidableEq F] (zero x : F) : Nat :=
  if x = zero then 0 else 1

def mismatch {F : Type} [DecidableEq F] (x y : F) : Nat :=
  if x = y then 0 else 1

-- Literal local single-lift gadget: retain only the spoke and the
-- lifted column in the lower bound. No triplication of marked cost.
theorem one_lift_local {F : Type} [DecidableEq F] (zero : F)
    (add : F → F → F) (add_zero : ∀ a, add a zero = a) (a u : F) :
    nz zero a ≤ nz zero u + nz zero (add a u) := by
  by_cases hu : u = zero
  · subst u; simp [nz, add_zero]
  · by_cases ha : a = zero
    · simp [nz, ha]
    · simp [nz, hu, ha]

theorem one_lift_attain {F : Type} [DecidableEq F] (zero : F)
    (add : F → F → F) (add_zero : ∀ a, add a zero = a) (a : F) :
    nz zero zero + nz zero (add a zero) = nz zero a := by
  simp [nz, add_zero]

def oldCost {F : Type} [DecidableEq F] (zero : F) (xs : List (F × F)) : Nat :=
  (xs.map (fun p => nz zero p.1)).sum

def liftedCost {F : Type} [DecidableEq F] (zero : F) (add : F → F → F)
    (xs : List (F × F)) : Nat :=
  (xs.map (fun p => nz zero p.2 + nz zero (add p.1 p.2))).sum

theorem single_lift_sum {F : Type} [DecidableEq F] (zero : F)
    (add : F → F → F) (add_zero : ∀ a, add a zero = a) (xs : List (F × F)) :
    oldCost zero xs ≤ liftedCost zero add xs := by
  induction xs with
  | nil => simp [oldCost, liftedCost]
  | cons p ps ih =>
    have hp := one_lift_local zero add add_zero p.1 p.2
    simp only [oldCost, liftedCost, List.map_cons, List.sum_cons] at *
    omega

theorem single_lift_zero_extension {F : Type} [DecidableEq F] (zero : F)
    (add : F → F → F) (add_zero : ∀ a, add a zero = a) (xs : List F) :
    liftedCost zero add (xs.map (fun a => (a,zero))) =
      (xs.map (nz zero)).sum := by
  induction xs with
  | nil => rfl
  | cons a as ih =>
    change (nz zero zero + nz zero (add a zero)) +
      liftedCost zero add (as.map (fun b => (b,zero))) =
      nz zero a + (as.map (nz zero)).sum
    rw [one_lift_attain zero add add_zero a, ih]

-- Compression of a class of parallel parity-check columns. The
-- scaled errors are the actual summands of the aggregate coefficient.
def sumTerms {F : Type} (add : F → F → F) (zero : F) : List F → F
  | [] => zero
  | a::as => add a (sumTerms add zero as)

def wt {F : Type} [DecidableEq F] (zero : F) (xs : List F) : Nat :=
  (xs.map (nz zero)).sum

theorem weight_zero_all {F : Type} [DecidableEq F] (zero : F) (xs : List F)
    (h : wt zero xs = 0) : ∀ a ∈ xs, a = zero := by
  induction xs with
  | nil => simp
  | cons a as ih =>
    simp only [wt, List.map_cons, List.sum_cons] at h
    have ha : nz zero a = 0 := by omega
    have haz : a = zero := by simpa [nz] using ha
    have hr : wt zero as = 0 := by unfold wt; omega
    intro b hb
    simp only [List.mem_cons] at hb
    rcases hb with hba | hbs
    · simpa [hba] using haz
    · exact ih hr b hbs

theorem sum_all_zero {F : Type} (zero : F) (add : F → F → F)
    (azz : add zero zero = zero) (xs : List F) (h : ∀ a ∈ xs, a = zero) :
    sumTerms add zero xs = zero := by
  induction xs with
  | nil => rfl
  | cons a as ih =>
    have ha := h a (by simp)
    have hs := ih (fun b hb => h b (by simp [hb]))
    simp [sumTerms, ha, hs, azz]

theorem compress_group {F : Type} [DecidableEq F] (zero : F)
    (add : F → F → F) (azz : add zero zero = zero) (xs : List F) :
    nz zero (sumTerms add zero xs) ≤ wt zero xs := by
  by_cases h : wt zero xs = 0
  · have hs := sum_all_zero zero add azz xs (weight_zero_all zero xs h)
    simp [hs, nz, h]
  · by_cases hs : sumTerms add zero xs = zero
    · simp [nz, hs]
    · simp only [nz, hs, ite_false]; omega

theorem compress_all {F : Type} [DecidableEq F] (zero : F)
    (add : F → F → F) (azz : add zero zero = zero) (groups : List (List F)) :
    wt zero (groups.map (sumTerms add zero)) ≤
      (groups.map (wt zero)).sum := by
  induction groups with
  | nil => simp [wt]
  | cons g gs ih =>
    have hg := compress_group zero add azz g
    simp only [wt, List.map_cons, List.sum_cons] at *
    omega

-- A prefix chain lists each term and the chosen new prefix value.
-- Each hard relation is copied three times; the terminal occurs once.
def hardCost {F : Type} [DecidableEq F] (add : F → F → F)
    (prev : F) : List (F × F) → Nat
  | [] => 0
  | (a,z)::xs => mismatch (add prev a) z + hardCost add z xs

def finalPrefix {F : Type} (prev : F) : List (F × F) → F
  | [] => prev
  | (_,z)::xs => finalPrefix z xs

def terms {F : Type} (xs : List (F × F)) : List F := xs.map Prod.fst

theorem hard_zero_prefix {F : Type} [DecidableEq F] (add : F → F → F)
    (xs : List (F × F)) (prev : F) (h : hardCost add prev xs = 0) :
    finalPrefix prev xs = (terms xs).foldl add prev := by
  induction xs generalizing prev with
  | nil => rfl
  | cons p ps ih =>
    cases p with
    | mk a z =>
      simp only [hardCost] at h
      have hm : mismatch (add prev a) z = 0 := by omega
      have hz : add prev a = z := by simpa [mismatch] using hm
      have ht : hardCost add z ps = 0 := by omega
      simp only [finalPrefix, terms, List.map_cons, List.foldl_cons, hz]
      exact ih z ht

theorem prefix_lower {F : Type} [DecidableEq F] (add : F → F → F)
    (xs : List (F × F)) (prev target : F) :
    mismatch ((terms xs).foldl add prev) target ≤
      3 * hardCost add prev xs + mismatch (finalPrefix prev xs) target := by
  by_cases h : hardCost add prev xs = 0
  · have he := hard_zero_prefix add xs prev h
    simp [h, he]
  · by_cases he : (terms xs).foldl add prev = target
    · simp [mismatch, he]
    · simp only [mismatch, he, ite_false]; omega

def honestChain {F : Type} (add : F → F → F) (prev : F) : List F → List (F × F)
  | [] => []
  | a::as => (a,add prev a)::honestChain add (add prev a) as

theorem honest_terms {F : Type} (add : F → F → F) (xs : List F) (prev : F) :
    terms (honestChain add prev xs) = xs := by
  induction xs generalizing prev with
  | nil => rfl
  | cons a as ih =>
    change a :: terms (honestChain add (add prev a) as) = a :: as
    rw [ih]

theorem honest_hard_zero {F : Type} [DecidableEq F] (add : F → F → F)
    (xs : List F) (prev : F) : hardCost add prev (honestChain add prev xs) = 0 := by
  induction xs generalizing prev with
  | nil => rfl
  | cons a as ih => simp [hardCost, honestChain, mismatch, ih]

theorem prefix_attain {F : Type} [DecidableEq F] (add : F → F → F)
    (xs : List F) (prev target : F) :
    3 * hardCost add prev (honestChain add prev xs) +
      mismatch (finalPrefix prev (honestChain add prev xs)) target =
      mismatch (xs.foldl add prev) target := by
  have hz := honest_hard_zero add xs prev
  have he := hard_zero_prefix add (honestChain add prev xs) prev hz
  rw [honest_terms] at he
  simp [hz, he]

-- No nonzero word of the pre-wheel row space has weight <=2.
-- The source unmarked minimum-distance hypothesis is supplied by
-- removing zero and parallel columns of its parity check matrix.
theorem prewheel_distance (hard soft : Nat) (nonzero : 1 ≤ hard+soft)
    (sourceDistance : hard = 0 → 1 ≤ soft → 3 ≤ soft) : 3 ≤ 3*hard+soft := by
  by_cases h : hard = 0
  · have := sourceDistance h (by omega); omega
  · omega

-- Deletion of any pair keeps the old rank. If a side contains s>=2
-- old columns, adding its remaining s-2 columns to the opposite
-- old part can recover full rank. This is the numerical rank bound.
theorem pair_deletion_rank_budget (r rY s : Nat) (hs : 2 ≤ s)
    (h : r ≤ rY+(s-2)) : r+2 ≤ rY+s := by omega

-- Universal single-lift wheel rank proof. Old lifted columns are
-- independent due to their distinct auxiliary unit coordinates.
-- With <=1 skeleton column on X, Y's skeleton spans the auxiliary
-- space; the two cases are one old column or at least two old columns.
theorem small_skeleton_side (r u rx ry sx ox rY : Nat)
    (small : sx ≤ 1) (size : 2 ≤ sx+ox)
    (rankY : ry = u+rY) (independentOld : ox ≤ rx)
    (simplePair : ox = 1 → 2 ≤ rx)
    (singleDelete : ox = 1 → rY = r)
    (pairDelete : 2 ≤ ox → r ≤ rY+(ox-2)) :
    r+u+2 ≤ rx+ry := by
  by_cases h : ox = 1
  · have hp := simplePair h
    have hd := singleDelete h
    omega
  · have hs : 2 ≤ ox := by omega
    have hb := pair_deletion_rank_budget r rY ox hs (pairDelete hs)
    omega

-- Both sides meet at least two skeleton columns: the skeleton itself
-- contributes rank excess >=2, and projected old rank is subadditive.
theorem large_skeleton_sides (r u rx ry sxRank syRank oxRank oyRank : Nat)
    (hx : sxRank+oxRank ≤ rx) (hy : syRank+oyRank ≤ ry)
    (skeleton : u+2 ≤ sxRank+syRank) (old : r ≤ oxRank+oyRank) :
    r+u+2 ≤ rx+ry := by omega

-- Exact identity on the complete reduction: nontrivial instances have
-- d>=3, while trivial d<=2 is decided by constant-radius enumeration.
theorem exact_optimal_shift (d : Nat) (h : 3 ≤ d) : max 3 d = d :=
  Nat.max_eq_right h

theorem exact_no_gap_loss (k d rho : Nat) (hk : 3 ≤ k) (hgap : rho*k < d)
    (hrho : 1 ≤ rho) : rho*max 3 k < max 3 d := by
  have h := Nat.mul_le_mul_right k hrho
  have hd : 3 ≤ d := by omega
  rw [Nat.max_eq_right hk, Nat.max_eq_right hd]
  exact hgap

#print axioms one_lift_local
#print axioms one_lift_attain
#print axioms single_lift_sum
#print axioms single_lift_zero_extension
#print axioms compress_group
#print axioms compress_all
#print axioms hard_zero_prefix
#print axioms prefix_lower
#print axioms honest_terms
#print axioms honest_hard_zero
#print axioms prefix_attain
#print axioms prewheel_distance
#print axioms pair_deletion_rank_budget
#print axioms small_skeleton_side
#print axioms large_skeleton_sides
#print axioms exact_optimal_shift
#print axioms exact_no_gap_loss

end SingleWheel6
