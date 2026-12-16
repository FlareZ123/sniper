import Std

namespace Nonheavy33

-- All finite histograms are lists of natural counts.
def compositions : Nat → Nat → List (List Nat)
  | 0, n => if n = 0 then [[]] else []
  | k+1, n => (List.range (n+1)).flatMap fun x =>
      (compositions k (n-x)).map (fun tail => x :: tail)

def overlap (x y : List Nat) : Nat := (List.zipWith min x y).sum

def pairCost (n : Nat) : Nat := n * (n-1) / 2

def cost (h : List Nat) : Nat := (h.map pairCost).sum

theorem composition_complete (v : List Nat) : v ∈ compositions v.length v.sum := by
  induction v with
  | nil => simp [compositions]
  | cons x xs ih =>
    simp only [List.length_cons, List.sum_cons, compositions, List.mem_flatMap]
    refine ⟨x, ?_, ?_⟩
    · simp; omega
    · apply List.mem_map.mpr
      refine ⟨xs, ?_, rfl⟩
      simpa using ih

-- Selection is ordered, not restricted to increasing indices. This relaxation
-- is complete for any list satisfying the pairwise overlap constraint.
def search (t : Nat) : Nat → List (List Nat) → Nat → Bool
  | 0, _, _ => true
  | k+1, candidates, budget => candidates.any fun x =>
      decide (cost x ≤ budget) &&
        search t k (candidates.filter fun y => decide (overlap x y ≤ t)) (budget - cost x)

theorem search_complete (t : Nat) (xs : List (List Nat)) (candidates : List (List Nat))
    (budget : Nat) (hc : ∀ x ∈ xs, x ∈ candidates)
    (hp : xs.Pairwise (fun x y => overlap x y ≤ t))
    (hb : (xs.map cost).sum ≤ budget) : search t xs.length candidates budget = true := by
  induction xs generalizing candidates budget with
  | nil => rfl
  | cons x xs ih =>
    simp only [List.length_cons, search, List.any_eq_true]
    refine ⟨x, hc x (by simp), ?_⟩
    apply Bool.and_eq_true_iff.mpr
    simp only [List.map_cons, List.sum_cons] at hb
    have hp' := List.pairwise_cons.mp hp
    refine ⟨decide_eq_true (by omega), ?_⟩
    apply ih
    · intro y hy
      apply List.mem_filter.mpr
      exact ⟨hc y (by simp [hy]), decide_eq_true (hp'.1 y hy)⟩
    · exact hp'.2
    · omega

-- Prune the composition enumeration by the nonheavy row's residual overlap budget.
def compatible (h : List Nat) (mass budget : Nat) : List (List Nat) :=
  match h with
  | [] => if mass = 0 then [[]] else []
  | z :: zs => ((List.range (mass+1)).filter fun x => decide (min z x ≤ budget)).flatMap fun x =>
      (compatible zs (mass-x) (budget-min z x)).map fun xs => x :: xs

theorem compatible_complete (h g : List Nat) (mass budget : Nat)
    (hl : g.length = h.length) (hm : g.sum = mass) (ho : overlap h g ≤ budget) :
    g ∈ compatible h mass budget := by
  induction h generalizing g mass budget with
  | nil =>
    have he : g = [] := List.eq_nil_of_length_eq_zero (by simpa using hl)
    subst g
    simp at hm
    simp [compatible, ← hm]
  | cons z zs ih =>
    cases g with
    | nil => simp at hl
    | cons x xs =>
      simp only [List.length_cons, Nat.succ.injEq] at hl
      simp only [List.sum_cons] at hm
      have hh : min z x + overlap zs xs ≤ budget := by simpa [overlap] using ho
      simp only [compatible, List.mem_flatMap, List.mem_filter, List.mem_range, decide_eq_true_eq]
      refine ⟨x, ⟨by omega, by omega⟩, ?_⟩
      apply List.mem_map.mpr
      exact ⟨xs, ih xs (mass-x) (budget-min z x) hl (by omega) (by omega), rfl⟩

def h7 : List Nat := [1,1,2,2,2,2,2]
def candidates7 : List (List Nat) := compatible h7 12 2

def cheap (g : List Nat) : Bool := decide (cost g < 66)
def owner (g : List Nat) : Nat := if 2 < g.headD 0 then 0 else 1

theorem owner_le_one (g : List Nat) : owner g ≤ 1 := by
  simp [owner]; split <;> omega

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem seven_single_certificate : candidates7.all (fun g => decide (30 ≤ cost g)) = true := by decide

-- All compatible cheap pairs have different owners in the two low colors,
-- and together cost at least 92. This checks only 28^2 finite cases.
def pairTest (x y : List Nat) : Bool :=
  if cheap x && cheap y && decide (overlap x y ≤ 2) then
    decide (owner x ≠ owner y ∧ 92 ≤ cost x + cost y) else true

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem seven_pair_certificate : candidates7.all (fun x => candidates7.all (pairTest x)) = true := by decide

theorem seven_cheap_pair (x y : List Nat) (hx : x ∈ candidates7) (hy : y ∈ candidates7)
    (cx : cheap x = true) (cy : cheap y = true) (ho : overlap x y ≤ 2) :
    owner x ≠ owner y ∧ 92 ≤ cost x + cost y := by
  have hh := List.all_eq_true.mp (List.all_eq_true.mp seven_pair_certificate x hx) y hy
  simpa [pairTest, cx, cy, ho] using hh

def deficit (g : List Nat) : Nat := 66 - cost g

theorem deficit_filter (xs : List (List Nat)) :
    (xs.map deficit).sum = ((xs.filter cheap).map deficit).sum := by
  induction xs with
  | nil => rfl
  | cons x xs ih =>
    by_cases hc : cost x < 66
    · simp [cheap, hc, ih]
    · have hz : deficit x = 0 := by simp [deficit]; omega
      simp [cheap, hc, hz, ih]

theorem cost_deficit_sum (xs : List (List Nat)) : 66*xs.length ≤ (xs.map cost).sum + (xs.map deficit).sum := by
  induction xs with
  | nil => simp
  | cons x xs ih =>
    simp only [List.length_cons, List.map_cons, List.sum_cons]
    have hx : 66 ≤ cost x + deficit x := by simp [deficit]; omega
    omega

theorem cheap_deficit_bound (ys : List (List Nat))
    (hc : ∀ g ∈ ys, g ∈ candidates7 ∧ cheap g = true)
    (hp : ys.Pairwise (fun x y => overlap x y ≤ 2)) : (ys.map deficit).sum ≤ 40 := by
  cases ys with
  | nil => simp
  | cons x xs =>
    have hx := hc x (by simp)
    have hx30 := of_decide_eq_true (List.all_eq_true.mp seven_single_certificate x hx.1)
    cases xs with
    | nil => simp [deficit]; omega
    | cons y ys =>
      have hy := hc y (by simp)
      have hxy := seven_cheap_pair x y hx.1 hy.1 hx.2 hy.2 ((List.pairwise_cons.mp hp).1 y (by simp))
      cases ys with
      | nil =>
        have hcx : cost x < 66 := of_decide_eq_true hx.2
        have hcy : cost y < 66 := of_decide_eq_true hy.2
        simp [deficit]; omega
      | cons z zs =>
        have hz := hc z (by simp)
        have hxz := seven_cheap_pair x z hx.1 hz.1 hx.2 hz.2 ((List.pairwise_cons.mp hp).1 z (by simp))
        have hyz := seven_cheap_pair y z hy.1 hz.1 hy.2 hz.2 ((List.pairwise_cons.mp (List.pairwise_cons.mp hp).2).1 z (by simp))
        have ox := owner_le_one x
        have oy := owner_le_one y
        have oz := owner_le_one z
        omega

-- Full finite mixed-family exclusion, independent of any search enumeration
-- of row families: the total cheap-row deficit is at most forty.
theorem seven_nonheavy_no_mixed_family (rows : List (List Nat))
    (hl : rows.length = 6)
    (hm : ∀ g ∈ rows, g.length = 7 ∧ g.sum = 12)
    (ho : ∀ g ∈ rows, overlap h7 g ≤ 2)
    (hp : rows.Pairwise (fun x y => overlap x y ≤ 2))
    (hb : cost h7 + (rows.map cost).sum ≤ 347) : False := by
  have hc : ∀ g ∈ rows, g ∈ candidates7 := by
    intro g hg
    have hg' := hm g hg
    exact compatible_complete h7 g 12 2 (by simpa [h7] using hg'.1) hg'.2 (ho g hg)
  have hd := cheap_deficit_bound (rows.filter cheap) (by
    intro g hg
    have hh := List.mem_filter.mp hg
    exact ⟨hc g hh.1, hh.2⟩) (hp.filter cheap)
  have hs := cost_deficit_sum rows
  rw [deficit_filter] at hs
  have hcost : cost h7 = 5 := by decide
  omega

def h6 : List Nat := [2,2,2,2,2,3]
def candidates6 : List (List Nat) := compatible h6 13 3

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem six_candidate_shape : candidates6.all (fun g => decide (g.any (fun v => decide (12 ≤ v)) = true ∧ 66 ≤ cost g)) = true := by decide

theorem six_nonheavy_other_row (g : List Nat) (hl : g.length = 6) (hm : g.sum = 13)
    (ho : overlap h6 g ≤ 3) : (∃ x ∈ g, 12 ≤ x) ∧ 66 ≤ cost g := by
  have hg : g ∈ candidates6 := by
    exact compatible_complete h6 g 13 3 (by simpa [h6] using hl) hm ho
  have hh := List.all_eq_true.mp six_candidate_shape g hg
  have hh' := of_decide_eq_true hh
  exact ⟨by simpa [List.any_eq_true] using hh'.1, hh'.2⟩

-- Exact arithmetic of the new subset-rank cap: for k >= 2, the sum of
-- same-column pair collisions in colors other than z bounds the common
-- multiplicity of z in all k selected rows.
theorem subset_rank_cap (den R u collision : Nat) (hd : 0 < den)
    (h : u * den + collision ≤ R * den) : u ≤ R ∧ collision ≤ (R-u)*den := by
  have hu : u ≤ R := by
    by_cases hn : u ≤ R
    · exact hn
    · have hlt : R < u := by omega
      have := Nat.mul_lt_mul_of_pos_right hlt hd
      omega
  refine ⟨hu, ?_⟩
  rw [Nat.sub_mul]
  omega

-- The linear combination used in the exact profile DP. S is residual slack,
-- P is the sum of nonnegative reduced slot costs, I is actual AA overlap
-- sum, U the total overlap against the nonheavy image row.
theorem coupled_profile_bound (S P I C U cap q w : Int)
    (hq : 0 ≤ q) (hw : 0 ≤ w)
    (hI : I ≤ C) (hU : U ≤ cap)
    (hslot : 2*(C-I)+P ≤ S) :
    2*P+(q-4)*I+w*U ≤ 2*S+(q-4)*C+w*cap := by
  have hqI := Int.mul_le_mul_of_nonneg_left hI hq
  have hwU := Int.mul_le_mul_of_nonneg_left hU hw
  simp only [Int.sub_mul] at *
  omega

-- All arithmetic constants use the literal six- and seven-image parameters.
theorem split_caps : 9*78 - 8 - 342 = (352 : Nat) ∧
    9*66 - 5 - 242 = (347 : Nat) ∧ cost h6 = 8 ∧ cost h7 = 5 := by decide

#print axioms composition_complete
#print axioms search_complete
#print axioms compatible_complete
#print axioms seven_single_certificate
#print axioms seven_pair_certificate
#print axioms seven_nonheavy_no_mixed_family
#print axioms six_candidate_shape
#print axioms six_nonheavy_other_row
#print axioms subset_rank_cap
#print axioms coupled_profile_bound
#print axioms split_caps

end Nonheavy33
