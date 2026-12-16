import Std

/-! Exact lattice feasibility in the relative interior of a nondegenerate
prism slice. The ambient geometric fact (strict inequalities describe the
relative interior for 0 < k < sum c) is used in the paper, not axiomatized here. -/
namespace PrismCodegree54

def interior (m : Nat) : List Nat → List Nat → Prop
  | [], [] => True
  | c::cs, x::xs => 1 ≤ x ∧ x+1 ≤ m*c ∧ interior m cs xs
  | _, _ => False

theorem sum_nonempty_bounds (m : Nat) (caps : List Nat)
    (h : ∀ c ∈ caps, 2 ≤ m*c) : 2*caps.length ≤ m*caps.sum := by
  induction caps with
  | nil => simp
  | cons c cs ih =>
    have hc := h c (by simp)
    have ht := ih (fun d hd => h d (by simp [hd]))
    simp only [List.length_cons, List.sum_cons, Nat.mul_add, Nat.mul_one]
    omega

-- All sums between the lower and upper endpoints are attained integrally.
theorem feasible_sum (m : Nat) (caps : List Nat) (t : Nat) :
    (∃ xs, interior m caps xs ∧ xs.sum=t) ↔
    (∀ c ∈ caps, 2 ≤ m*c) ∧ caps.length ≤ t ∧ t+caps.length ≤ m*caps.sum := by
  induction caps generalizing t with
  | nil =>
    constructor
    · rintro ⟨xs,hx,rfl⟩
      cases xs with
      | nil => simp
      | cons x xs => simp [interior] at hx
    · intro h
      simp at h
      exact ⟨[], trivial, by simp; omega⟩
  | cons c cs ih =>
    constructor
    · rintro ⟨xs,hx,rfl⟩
      cases xs with
      | nil => simp [interior] at hx
      | cons x xs =>
        simp only [interior] at hx
        rcases hx with ⟨hx1,hx2,hxt⟩
        have ht := (ih xs.sum).mp ⟨xs,hxt,rfl⟩
        rcases ht with ⟨hcaps,hl,hu⟩
        constructor
        · intro d hd
          simp only [List.mem_cons] at hd
          rcases hd with rfl | hd
          · omega
          · exact hcaps d hd
        · simp only [List.length_cons, List.sum_cons, Nat.mul_add]
          omega
    · intro h
      rcases h with ⟨hcaps,hl,hu⟩
      have hc := hcaps c (by simp)
      have ht : ∀ d ∈ cs, 2 ≤ m*d := fun d hd => hcaps d (by simp [hd])
      have ht' := sum_nonempty_bounds m cs ht
      simp only [List.length_cons, List.sum_cons, Nat.mul_add] at hl hu
      let x := min (m*c-1) (t-cs.length)
      have hx1 : 1 ≤ x := by
        dsimp [x]
        exact Nat.le_min.mpr ⟨by omega,by omega⟩
      have hx2 : x+1 ≤ m*c := by
        have hx := Nat.min_le_left (m*c-1) (t-cs.length)
        dsimp [x]; omega
      have hx3 : x ≤ t-cs.length := Nat.min_le_right _ _
      have hx4 : x ≤ t := by omega
      have hsuf : t-x+cs.length ≤ m*cs.sum := by
        dsimp [x]
        rw [Nat.min_def]
        split <;> omega
      have hsuf' : cs.length ≤ t-x := by omega
      rcases (ih (t-x)).mpr ⟨ht,hsuf',hsuf⟩ with ⟨xs,hxs,hxsum⟩
      refine ⟨x::xs,⟨hx1,hx2,hxs⟩,?_⟩
      simp only [List.sum_cons, hxsum]
      omega

def ceilDiv (n k : Nat) := (n+k-1)/k

theorem ceilDiv_le (n k m : Nat) (hk : 0 < k) : ceilDiv n k ≤ m ↔ n ≤ m*k := by
  rw [ceilDiv, Nat.div_le_iff_le_mul hk]
  omega

theorem ceilDiv_pos (n k : Nat) (hn : 0 < n) (hk : 0 < k) : 0 < ceilDiv n k := by
  have h := ceilDiv_le n k 0 hk
  simp at h
  omega

theorem cap_bound (m : Nat) (caps : List Nat) (hm : 1 ≤ m)
    (hc : ∀ c ∈ caps, 1 ≤ c) :
    (∀ c ∈ caps, 2 ≤ m*c) ↔ (2 ≤ m ∨ ∀ c ∈ caps, 2 ≤ c) := by
  constructor
  · intro h
    by_cases h2 : 2 ≤ m
    · exact Or.inl h2
    · have h1 : m=1 := by omega
      exact Or.inr (by simpa [h1] using h)
  · intro h c hmem
    rcases h with h | h
    · have hp := Nat.mul_le_mul h (hc c hmem)
      simpa using hp
    · have hp := Nat.mul_le_mul hm (h c hmem)
      simpa using hp

def minIntervalDilate (caps : List Nat) : Nat := if caps.any (· == 1) then 2 else 1

theorem unit_gate (m : Nat) (caps : List Nat) (hm : 1 ≤ m)
    (hc : ∀ c ∈ caps, 1 ≤ c) :
    (∀ c ∈ caps, 2 ≤ m*c) ↔ minIntervalDilate caps ≤ m := by
  rw [cap_bound m caps hm hc]
  unfold minIntervalDilate
  by_cases h : caps.any (· == 1) = true
  · simp only [h, ite_true]
    have h' : ∃ c ∈ caps, c = 1 := by simpa [List.any_eq_true] using h
    rcases h' with ⟨c,hmem,he⟩
    constructor
    · rintro (h2|h2)
      · exact h2
      · have hh := h2 c hmem; omega
    · exact Or.inl
  · simp only [h, ite_false]
    constructor
    · intro _; exact hm
    · intro _
      apply Or.inr
      intro c hmem
      have hh := hc c hmem
      by_cases he : c=1
      · have ha : caps.any (· == 1) = true := List.any_eq_true.mpr ⟨c,hmem,by simp [he]⟩
        contradiction
      · omega

-- Exact least feasible dilation for positive capacities and nondegenerate sum.
def codegree (k : Nat) (caps : List Nat) : Nat :=
  max (ceilDiv caps.length k) (max (ceilDiv caps.length (caps.sum-k)) (minIntervalDilate caps))

theorem codegree_exact (m k : Nat) (caps : List Nat)
    (hk : 0 < k) (hs : k < caps.sum) (hm : 1 ≤ m)
    (hc : ∀ c ∈ caps, 1 ≤ c) :
    (∃ xs, interior m caps xs ∧ xs.sum=m*k) ↔ codegree k caps ≤ m := by
  rw [feasible_sum, unit_gate m caps hm hc, codegree, Nat.max_le, Nat.max_le,
      ceilDiv_le caps.length k m hk, ceilDiv_le caps.length (caps.sum-k) m (by omega)]
  have he : m*(caps.sum-k)=m*caps.sum-m*k := Nat.mul_sub_left_distrib _ _ _
  rw [he]
  have hmle : m*k ≤ m*caps.sum := Nat.mul_le_mul_left m (Nat.le_of_lt hs)
  omega

theorem capacity_sum_lower (caps : List Nat) (hc : ∀ c ∈ caps, 1 ≤ c) : caps.length ≤ caps.sum := by
  induction caps with
  | nil => simp
  | cons c cs ih =>
    have h1 := hc c (by simp)
    have h2 := ih (fun d hd => hc d (by simp [hd]))
    simp only [List.length_cons, List.sum_cons]
    omega

-- In the large-n range, the exact codegree depends on n,k only.
theorem uniform_codegree (k : Nat) (caps : List Nat) (hk : 0 < k)
    (hn : 2*k ≤ caps.length) (hc : ∀ c ∈ caps, 1 ≤ c) :
    codegree k caps = ceilDiv caps.length k := by
  let n := caps.length
  let m := ceilDiv n k
  have hs := capacity_sum_lower caps hc
  have hk2 : k ≤ caps.sum-k := by omega
  have hm : n ≤ m*k := (ceilDiv_le n k m hk).mp (Nat.le_refl _)
  have hm2 : 2 ≤ m := by
    by_cases h : 2 ≤ m
    · exact h
    · have h1 : m ≤ 1 := by omega
      have h2 := Nat.mul_le_mul_right k h1
      simp at h2
      omega
  have h2 : ceilDiv n (caps.sum-k) ≤ m := by
    apply (ceilDiv_le _ _ _ (by omega)).mpr
    exact Nat.le_trans hm (Nat.mul_le_mul_left m hk2)
  have h3 : minIntervalDilate caps ≤ m := by
    unfold minIntervalDilate; split <;> omega
  unfold codegree
  change max m (max (ceilDiv n (caps.sum-k)) (minIntervalDilate caps)) = m
  exact Nat.max_eq_left (Nat.max_le.mpr ⟨h2,h3⟩)

#print axioms feasible_sum
#print axioms ceilDiv_le
#print axioms unit_gate
#print axioms codegree_exact
#print axioms uniform_codegree
end PrismCodegree54
