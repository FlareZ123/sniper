import Std

namespace CollapsePopulation77

universe u v

def sumN {α : Type u} (xs : List α) (f : α → Nat) : Nat := (xs.map f).sum

theorem sumN_congr {α : Type u} (xs : List α) (f g : α → Nat)
    (h : ∀ x ∈ xs, f x = g x) : sumN xs f = sumN xs g := by
  induction xs with
  | nil => rfl
  | cons x xs ih =>
    have hx := h x (by simp)
    have ht := ih (fun y hy => h y (by simp [hy]))
    simp only [sumN, List.map_cons, List.sum_cons] at *
    rw [hx, ht]

theorem sumN_add {α : Type u} (xs : List α) (f g : α → Nat) :
    sumN xs (fun x => f x + g x) = sumN xs f + sumN xs g := by
  induction xs with
  | nil => rfl
  | cons x xs ih => simp only [sumN, List.map_cons, List.sum_cons] at *; omega

theorem sumN_mono {α : Type u} (xs : List α) (f g : α → Nat)
    (h : ∀ x ∈ xs, f x ≤ g x) : sumN xs f ≤ sumN xs g := by
  induction xs with
  | nil => simp [sumN]
  | cons x xs ih =>
    have hx := h x (by simp)
    have ht := ih (fun y hy => h y (by simp [hy]))
    simp only [sumN, List.map_cons, List.sum_cons] at *
    omega

theorem sumN_member {α : Type u} (xs : List α) (f : α → Nat) {x : α}
    (hx : x ∈ xs) : f x ≤ sumN xs f := by
  induction xs with
  | nil => simp at hx
  | cons y ys ih =>
    simp only [List.mem_cons] at hx
    simp only [sumN, List.map_cons, List.sum_cons] at *
    rcases hx with rfl | hx
    · omega
    · have h := ih hx; omega

theorem sumN_zero {α : Type u} (xs : List α) : sumN xs (fun _ => 0) = 0 := by
  induction xs with
  | nil => rfl
  | cons x xs ih => simp only [sumN, List.map_cons, List.sum_cons] at *; omega

theorem sumN_single {α : Type u} [DecidableEq α] (xs : List α) (z : α) (k : Nat)
    (hn : xs.Nodup) (hz : z ∈ xs) : sumN xs (fun x => if x = z then k else 0) = k := by
  induction xs with
  | nil => simp at hz
  | cons x xs ih =>
    have hn' := List.nodup_cons.mp hn
    by_cases h : x = z
    · subst x
      have ht := sumN_congr xs (fun x => if x = z then k else 0) (fun _ => 0) (by
        intro y hy
        have hy' : y ≠ z := fun e => hn'.1 (e ▸ hy)
        simp [hy'])
      rw [sumN_zero] at ht
      simp only [sumN, List.map_cons, List.sum_cons, ite_true] at *
      omega
    · have hz' : z ∈ xs := by simpa [h, Ne.symm h] using hz
      have ht := ih hn'.2 hz'
      simp only [sumN, List.map_cons, List.sum_cons, ite_eq_right h] at *
      omega

variable {α : Type u} [DecidableEq α]

def rowCount (rows : List α) (op : α → α → α) (x z : α) : Nat :=
  rows.countP (fun y => decide (op x y = z))

def overlap (colors rows : List α) (op : α → α → α) (x y : α) : Nat :=
  sumN colors (fun z => min (rowCount rows op x z) (rowCount rows op y z))

theorem rowCount_append (A B : List α) (op : α → α → α) (x z : α) :
    rowCount (A++B) op x z = rowCount A op x z + rowCount B op x z := by
  simp [rowCount]

theorem collapsed_count (B : List α) (op : α → α → α) (x z star : α)
    (hx : x ∈ B) (hc : ∀ a ∈ B, ∀ b ∈ B, op a b = star) :
    rowCount B op x z = if z = star then B.length else 0 := by
  by_cases hz : z = star
  · subst z
    simp only
    unfold rowCount
    exact List.countP_eq_length.mpr (fun b hb => by simp [hc x hx b hb])
  · simp only [ite_eq_right hz]
    exact List.countP_eq_zero.mpr (fun b hb => by simp [hc x hx b hb, Ne.symm hz])

theorem min_translate (a b c : Nat) : min (a+c) (b+c) = min a b+c := by omega

theorem overlap_split (A B : List α) (op : α → α → α) (x y star : α)
    (hn : B.Nodup) (hs : star ∈ B) (hx : x ∈ B) (hy : y ∈ B)
    (hc : ∀ a ∈ B, ∀ b ∈ B, op a b = star) :
    overlap B (A++B) op x y = overlap B A op x y + B.length := by
  unfold overlap
  have h := sumN_congr B
    (fun z => min (rowCount (A++B) op x z) (rowCount (A++B) op y z))
    (fun z => min (rowCount A op x z) (rowCount A op y z) + if z = star then B.length else 0) (by
      intro z _
      rw [rowCount_append, rowCount_append, collapsed_count B op x z star hx hc,
        collapsed_count B op y z star hy hc, min_translate])
  rw [h, sumN_add, sumN_single B star B.length hn hs]

theorem mixed_pair_bound (A B : List α) (op : α → α → α) (x y star : α) (R : Nat)
    (hn : B.Nodup) (hs : star ∈ B) (hx : x ∈ B) (hy : y ∈ B)
    (hc : ∀ a ∈ B, ∀ b ∈ B, op a b = star)
    (hfull : overlap B (A++B) op x y ≤ R) : overlap B A op x y ≤ R-B.length := by
  rw [overlap_split A B op x y star hn hs hx hy hc] at hfull
  omega

theorem no_shared_heavy (A B : List α) (op : α → α → α) (x y z : α) (q : Nat)
    (hz : z ∈ B) (hxy : overlap B A op x y ≤ q)
    (hx : q < rowCount A op x z) (hy : q < rowCount A op y z) : False := by
  have h := sumN_member B (fun c => min (rowCount A op x c) (rowCount A op y c)) hz
  change min (rowCount A op x z) (rowCount A op y z) ≤ overlap B A op x y at h
  omega

omit [DecidableEq α] in
theorem nodup_map_on {β : Type v} (xs : List α) (f : α → β) (hn : xs.Nodup)
    (hi : ∀ x ∈ xs, ∀ y ∈ xs, f x = f y → x=y) : (xs.map f).Nodup := by
  induction xs with
  | nil => simp
  | cons x xs ih =>
    have h := List.nodup_cons.mp hn
    simp only [List.map_cons, List.nodup_cons]
    constructor
    · intro hm
      obtain ⟨y,hy,he⟩ := List.mem_map.mp hm
      have hxy := hi y (by simp [hy]) x (by simp) he
      exact h.1 (hxy ▸ hy)
    · exact ih h.2 (fun y hy z hz he => hi y (by simp [hy]) z (by simp [hz]) he)

theorem same_size_surjective (B : List α) (owner : α → α) (hn : B.Nodup)
    (hi : ∀ x ∈ B, ∀ y ∈ B, owner x = owner y → x=y)
    (hr : ∀ b ∈ B, owner b ∈ B) : ∀ z ∈ B, ∃ b ∈ B, owner b=z := by
  intro z hz
  by_cases hm : z ∈ B.map owner
  · exact List.mem_map.mp hm
  exfalso
  have hnM := nodup_map_on B owner hn hi
  have hn' : (z :: B.map owner).Nodup := List.nodup_cons.mpr ⟨hm,hnM⟩
  have sub : z :: B.map owner ⊆ B := by
    intro x hx
    rcases List.mem_cons.mp hx with rfl | hx
    · exact hz
    · obtain ⟨b,hb,rfl⟩ := List.mem_map.mp hx
      exact hr b hb
  have hlen := hn'.length_le_of_subset sub
  simp at hlen
  omega

/-- The selected heavy owner of each B row is a bijection on B, and each row
    has no other heavy color. This justifies owner indexing in the census. -/
theorem unique_heavy_owners (A B : List α) (op : α → α → α) (q : Nat)
    (hn : B.Nodup)
    (hpair : ∀ x ∈ B, ∀ y ∈ B, x≠y → overlap B A op x y ≤ q)
    (owner : α → α)
    (hown : ∀ b ∈ B, owner b ∈ B ∧ q < rowCount A op b (owner b)) :
    (B.map owner).Perm B ∧
      (∀ b ∈ B, ∀ z ∈ B, q < rowCount A op b z → z=owner b) := by
  have hi : ∀ x ∈ B, ∀ y ∈ B, owner x = owner y → x=y := by
    intro x hx y hy he
    by_cases hne : x = y
    · exact hne
    exfalso
    have h1 := (hown x hx).2
    have h2 := (hown y hy).2
    rw [← he] at h2
    exact no_shared_heavy A B op x y (owner x) q (hown x hx).1 (hpair x hx y hy hne) h1 h2
  have hr : ∀ b ∈ B, owner b ∈ B := fun b hb => (hown b hb).1
  have hs := same_size_surjective B owner hn hi hr
  constructor
  · apply (List.perm_ext_iff_of_nodup (nodup_map_on B owner hn hi) hn).mpr
    intro z
    constructor
    · intro hz
      obtain ⟨b,hb,rfl⟩ := List.mem_map.mp hz
      exact hr b hb
    · intro hz
      exact List.mem_map.mpr (hs z hz)
  · intro b hb z hz hheavy
    obtain ⟨c,hc,he⟩ := hs z hz
    by_cases hne : z = owner b
    · exact hne
    exfalso
    have hbc : b≠c := fun h => hne (he.symm.trans (congrArg owner h.symm))
    have h2 := (hown c hc).2
    rw [he] at h2
    exact no_shared_heavy A B op b c z q hz (hpair b hb c hc hbc) hheavy h2

theorem sumN_indicator {β : Type v} (R : List β) (P : β → Bool) :
    sumN R (fun y => if P y then 1 else 0) = R.countP P := by
  induction R with
  | nil => rfl
  | cons y ys ih =>
    simp only [sumN,List.map_cons,List.sum_cons,List.countP_cons] at *
    omega

-- Literal mixed-column capacity; no histogram relaxation is used in this lemma.
omit [DecidableEq α] in
theorem count_transpose {β : Type v} (L : List α) (R : List β) (P : α → β → Bool) :
    sumN L (fun x => R.countP (P x)) = sumN R (fun y => L.countP (fun x => P x y)) := by
  induction L with
  | nil =>
    have h : sumN R (fun y => ([] : List α).countP (fun x => P x y)) = sumN R (fun _ => 0) := by rfl
    rw [h,sumN_zero]; rfl
  | cons x xs ih =>
    have h : (fun y => (x::xs).countP (fun z => P z y)) =
        fun y => xs.countP (fun z => P z y) + if P x y then 1 else 0 := by
      funext y; simp only [List.countP_cons]
    have hc : sumN R (fun y => if P x y then 1 else 0) = R.countP (P x) := by
      exact sumN_indicator R (P x)
    rw [h,sumN_add,← ih,hc]
    simp only [sumN,List.map_cons,List.sum_cons]
    omega

omit [DecidableEq α] in
theorem mixed_capacity (A J All : List α) (op : α → α → α) (P : α → Bool)
    (sub : J.Sublist All) (sym : ∀ x y, op x y=op y x) :
    sumN J (fun b => A.countP (fun x => P (op b x))) ≤
      sumN A (fun x => min J.length (All.countP (fun b => P (op x b)))) := by
  rw [count_transpose]
  apply sumN_mono
  intro x _
  have h : (fun b => P (op b x)) = (fun b => P (op x b)) := by
    funext b; rw [sym b x]
  rw [h]
  exact Nat.le_min.mpr ⟨List.countP_le_length, sub.countP_le⟩

-- Exact signed dual for any finite population and finite list of valid inequalities.
def sumI {β : Type v} (xs : List β) (f : β → Int) : Int := (xs.map f).sum

theorem sumI_mono {β : Type v} (xs : List β) (f g : β → Int)
    (h : ∀ x ∈ xs, f x ≤ g x) : sumI xs f ≤ sumI xs g := by
  induction xs with
  | nil => simp [sumI]
  | cons x xs ih =>
    have hx := h x (by simp)
    have ht := ih (fun y hy => h y (by simp [hy]))
    simp only [sumI,List.map_cons,List.sum_cons] at *; omega

theorem sumI_add {β : Type v} (xs : List β) (f g : β → Int) :
    sumI xs (fun x => f x + g x) = sumI xs f + sumI xs g := by
  induction xs with
  | nil => rfl
  | cons x xs ih => simp only [sumI,List.map_cons,List.sum_cons] at *; omega

theorem sumI_const {β : Type v} (xs : List β) (c : Int) : sumI xs (fun _ => c) = (xs.length : Int)*c := by
  induction xs with
  | nil => simp [sumI]
  | cons x xs ih =>
    simp only [sumI,List.map_cons,List.sum_cons,List.length_cons,Int.natCast_succ] at *
    rw [Int.add_mul,Int.one_mul]
    omega

theorem sumI_mul {β : Type v} (xs : List β) (c : Int) (f : β → Int) :
    sumI xs (fun x => c*f x) = c*sumI xs f := by
  induction xs with
  | nil => simp [sumI]
  | cons x xs ih => simp only [sumI,List.map_cons,List.sum_cons,Int.mul_add] at *; omega

theorem sumI_swap {β : Type v} {γ : Type u} (xs : List β) (ys : List γ) (f : β → γ → Int) :
    sumI xs (fun x => sumI ys (f x)) = sumI ys (fun y => sumI xs (fun x => f x y)) := by
  induction xs with
  | nil => simp only [sumI,List.map_nil,List.sum_nil]; exact (sumI_const ys 0).symm.trans (by simp [sumI])
  | cons x xs ih =>
    have h : (fun y => sumI (x::xs) (fun z => f z y)) =
        fun y => f x y + sumI xs (fun z => f z y) := by
      funext y; rfl
    rw [h,sumI_add,← ih]
    rfl

structure Constraint (β : Type v) where
  coeff : β → Int
  bound : Int
  weight : Int

def coverage {β : Type v} (cs : List (Constraint β)) (x : β) : Int :=
  sumI cs (fun c => c.weight*c.coeff x)

def cost {β : Type v} (cs : List (Constraint β)) : Int := sumI cs (fun c => c.weight*c.bound)

theorem exact_dual {β : Type v} (xs : List β) (cs : List (Constraint β)) (m : Int)
    (hn : xs.length = 19)
    (hvalid : ∀ c ∈ cs, 0 ≤ c.weight ∧ sumI xs c.coeff ≤ c.bound)
    (hcover : ∀ x ∈ xs, m ≤ coverage cs x)
    (hstrict : cost cs < 19*m) : False := by
  have hl := sumI_mono xs (fun _ => m) (coverage cs) hcover
  rw [sumI_const,hn] at hl
  unfold coverage at hl
  rw [sumI_swap] at hl
  have hu := sumI_mono cs (fun c => sumI xs (fun x => c.weight*c.coeff x))
    (fun c => c.weight*c.bound) (by
      intro c hc
      rw [sumI_mul]
      exact Int.mul_le_mul_of_nonneg_left (hvalid c hc).2 (hvalid c hc).1)
  change _ ≤ cost cs at hu
  omega

#print axioms overlap_split
#print axioms mixed_pair_bound
#print axioms no_shared_heavy
#print axioms same_size_surjective
#print axioms unique_heavy_owners
#print axioms mixed_capacity
#print axioms exact_dual
end CollapsePopulation77
