import Std

namespace WeylSource37

-- A coordinate of height b occurs at levels 1,...,k exactly min k b times.
def levelCount : Nat → Nat → Nat
  | 0, _ => 0
  | k+1, b => levelCount k b + if k+1 ≤ b then 1 else 0

theorem levelCount_eq_min (k b : Nat) : levelCount k b = min k b := by
  induction k with
  | zero => simp [levelCount]
  | succ k ih =>
    rw [levelCount, ih]
    split <;> omega

-- The output-coordinate image of an incidence row is controlled by its maximum.
def edgeHeight (bs : List Nat) : Nat := bs.foldr max 0

theorem edgeHeight_le (bs : List Nat) (k : Nat)
    (h : ∀ b ∈ bs, b ≤ k) : edgeHeight bs ≤ k := by
  induction bs with
  | nil => simp [edgeHeight]
  | cons b bs ih =>
    change max b (edgeHeight bs) ≤ k
    have hb := h b (by simp)
    have hs := ih (by intro a ha; exact h a (by simp [ha]))
    omega

theorem edgeHeight_ge_iff (bs : List Nat) (j : Nat) (hj : 0 < j) :
    j ≤ edgeHeight bs ↔ ∃ b ∈ bs, j ≤ b := by
  induction bs with
  | nil => simp [edgeHeight]; omega
  | cons b bs ih =>
    change (j ≤ max b (edgeHeight bs)) ↔ _
    have hm : j ≤ max b (edgeHeight bs) ↔ j ≤ b ∨ j ≤ edgeHeight bs := by omega
    rw [hm, ih]
    simp only [List.mem_cons]
    constructor
    · rintro (hb | ⟨a, ha, hja⟩)
      · exact ⟨b, Or.inl rfl, hb⟩
      · exact ⟨a, Or.inr ha, hja⟩
    · rintro ⟨a, (rfl | ha), hja⟩
      · exact Or.inl hja
      · exact Or.inr ⟨a, ha, hja⟩

-- All-level incidence coverage, for arbitrary edge and repeated vertices.
theorem edge_coverage (k : Nat) (bs : List Nat) (h : ∀ b ∈ bs, b ≤ k) :
    levelCount k (edgeHeight bs) = edgeHeight bs := by
  rw [levelCount_eq_min, Nat.min_eq_right (edgeHeight_le bs k h)]

-- A list of signed integer contributions.  For coordinates use positive
-- weights; for hyperedge heights use negative multiplicities.  The identity
-- proves the exponent bridge uniformly, with no bound on k, dimension or sign.
def weightedLevel (j : Nat) (terms : List (Int × Nat)) : Int :=
  (terms.map fun p => if j ≤ p.2 then p.1 else 0).sum

def totalLevel : Nat → List (Int × Nat) → Int
  | 0, _ => 0
  | k+1, terms => totalLevel k terms + weightedLevel (k+1) terms

def weightedHeight (k : Nat) (terms : List (Int × Nat)) : Int :=
  (terms.map fun p => p.1 * ((min k p.2 : Nat) : Int)).sum

theorem totalLevel_cons (k : Nat) (p : Int × Nat) (terms : List (Int × Nat)) :
    totalLevel k (p :: terms) = p.1 * (levelCount k p.2 : Int) + totalLevel k terms := by
  induction k with
  | zero => simp [totalLevel, levelCount]
  | succ k ih =>
    simp only [totalLevel, weightedLevel, List.map_cons, List.sum_cons, levelCount, Int.natCast_add]
    rw [ih]
    split <;> simp_all [Int.mul_add] <;> omega

theorem totalLevel_eq_weightedHeight (k : Nat) (terms : List (Int × Nat)) :
    totalLevel k terms = weightedHeight k terms := by
  induction terms with
  | nil =>
    induction k with
    | zero => rfl
    | succ k ih => simp [totalLevel, weightedLevel, weightedHeight, ih]
  | cons p terms ih =>
    rw [totalLevel_cons, levelCount_eq_min, ih]
    simp [weightedHeight]

theorem totalLevel_full (k : Nat) (terms : List (Int × Nat))
    (h : ∀ p ∈ terms, p.2 ≤ k) :
    totalLevel k terms = (terms.map fun p => p.1 * (p.2 : Int)).sum := by
  rw [totalLevel_eq_weightedHeight]
  induction terms with
  | nil => rfl
  | cons p terms ih =>
    simp only [weightedHeight, List.map_cons, List.sum_cons]
    rw [Nat.min_eq_right (h p (by simp))]
    have ht : ∀ a ∈ terms, a.2 ≤ k := by
      intro a ha
      exact h a (by simp [ha])
    simpa [weightedHeight] using congrArg (fun z => p.1 * (p.2 : Int) + z) (ih ht)

-- Sign expansions independently of profile sorting: each positive coordinate
-- contributes (1+w), and absent coordinates have already been omitted.
def signWeights : List Int → List Int
  | [] => [1]
  | w :: ws => signWeights ws ++ (signWeights ws).map (fun a => w*a)

def prodOnePlus : List Int → Int
  | [] => 1
  | w :: ws => (1+w) * prodOnePlus ws

theorem sum_map_mul (w : Int) (xs : List Int) :
    (xs.map (fun x => w*x)).sum = w*xs.sum := by
  induction xs with
  | nil => simp
  | cons x xs ih => simp [ih, Int.mul_add]

theorem signExpansion (ws : List Int) : (signWeights ws).sum = prodOnePlus ws := by
  induction ws with
  | nil => rfl
  | cons w ws ih =>
    simp only [signWeights, List.sum_append, sum_map_mul, ih, prodOnePlus, Int.add_mul, Int.one_mul]

#print axioms levelCount_eq_min
#print axioms edgeHeight_ge_iff
#print axioms edge_coverage
#print axioms totalLevel_full
#print axioms signExpansion

end WeylSource37
