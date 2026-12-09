import Std

set_option maxRecDepth 100000
set_option maxHeartbeats 0
namespace UniformMultiplicity32
variable {α : Type}

/- Unbounded finite counting lemmas. These are over genuine finite lists;
   no bound on multiplicity or row count is imposed. -/
def total {β : Type} (L : List β) (f : β → Nat) : Nat := (L.map f).sum

@[simp] theorem total_nil {β : Type} (f : β → Nat) : total [] f = 0 := rfl
@[simp] theorem total_cons {β : Type} (x : β) (L : List β) (f : β → Nat) :
    total (x::L) f = f x + total L f := by simp [total]

theorem total_le {β : Type} (L : List β) (f g : β → Nat)
    (h : ∀ x ∈ L, f x ≤ g x) : total L f ≤ total L g := by
  induction L with
  | nil => simp
  | cons a L ih =>
    simp only [total_cons]
    exact Nat.add_le_add (h a (by simp)) (ih (fun x hx => h x (by simp [hx])))

theorem total_const {β : Type} (L : List β) (m : Nat) :
    total L (fun _ => m) = m * L.length := by
  induction L with
  | nil => simp
  | cons a L ih => simp [ih, Nat.mul_succ, Nat.add_comm]

theorem total_twice {β : Type} (L : List β) (f : β → Nat) :
    total L (fun x => 2 * f x) = 2 * total L f := by
  induction L with
  | nil => simp
  | cons a L ih => simp [ih, Nat.mul_add]

theorem total_eq_pointwise {β : Type} (L : List β) (f g : β → Nat)
    (h : ∀ x ∈ L, f x ≤ g x) (heq : total L f = total L g) :
    ∀ x ∈ L, f x = g x := by
  induction L with
  | nil => simp
  | cons a L ih =>
    have h1 := h a (by simp)
    have h2 : ∀ x ∈ L, f x ≤ g x := fun x hx => h x (by simp [hx])
    have h3 := total_le L f g h2
    simp only [total_cons] at heq
    have ea : f a = g a := by omega
    have eL : total L f = total L g := by omega
    intro x hx
    rcases List.mem_cons.mp hx with hx | hx
    · simpa [hx] using ea
    · exact ih h2 eL x hx

/-- The uniform-multiplicity exceptional-slot contradiction, with all
    quantities kept as natural counts rather than real fractions.
    `special` indexes chosen singleton-witness labels; `aux` is disjoint.
    j counts chosen witnesses; sx and sa count noncommon target incidences.
    D sums co-donor incidences over central auxiliaries. The final hypothesis
    is exactly the disjoint-auxiliary capacity when all donor triangles
    have only two occupied pair types. -/
theorem exceptional_count_zero {σ τ : Type} (special : List σ) (aux : List τ)
    (j sx D : σ → Nat) (sa : τ → Nat) (m J : Nat)
    (chosen : total special j = J)
    (witnessCap : ∀ x ∈ special, 2 * j x ≤ m)
    (specialSlots : ∀ x ∈ special, 2 * j x ≤ sx x)
    (auxDemand : ∀ x ∈ special, m ≤ D x)
    (auxSlots : total special D ≤ 2 * total aux sa)
    (slotCap : total special sx + total aux sa ≤ 3 * J)
    (twoTypeDisjoint : (∀ x ∈ special, D x = m) → m * special.length ≤ total aux sa) :
    J = 0 := by
  have a := total_le special (fun x => 2*j x) (fun _ => m) witnessCap
  have b := total_le special (fun x => 2*j x) sx specialSlots
  have c := total_le special (fun _ => m) D auxDemand
  rw [total_twice, total_const, chosen] at a
  rw [total_twice, chosen] at b
  rw [total_const] at c
  have eq : total special (fun _ => m) = total special D := by
    rw [total_const]
    omega
  have allTwo : ∀ x ∈ special, D x = m := by
    intro x hx
    exact (total_eq_pointwise special (fun _ => m) D auxDemand eq x hx).symm
  have e := twoTypeDisjoint allTwo
  omega

/-- Counting capacity for one auxiliary. If two distinct special labels
    constrain it, there are no common holders; otherwise all demand is
    bounded by the exceptional slots directly. -/
theorem auxiliary_capacity (m s demand : Nat)
    (single : demand ≤ s ∨ s = m) (twoSlots : demand ≤ 2*m) : demand ≤ 2*s := by
  omega

/-- Uniform multiplicity at a special label, a disjoint donor family and
    two distinct old rejected labels force both peripheral pair types. -/
theorem two_pair_types_positive (m rs rz sz : Nat)
    (hm : rs+rz+sz=m) (rCap : rs+rz+1≤m) (sCap : rs+sz+1≤m) :
    0 < rz ∧ 0 < sz := by omega

/-- Same-label duplicate alignment, expressed literally as holder equivalences.
    Each selected block is a full holder set at both endpoints. -/
theorem aligned_holder (X Y : α → α → Prop) (b : α → α)
    (holder : ∀ y i, Y i y ↔ X i (b y))
    (i j y : α) (h : Y i y) (same : ∀ a, X i a ↔ X j a) : Y j y :=
  (holder y j).mpr ((same (b y)).mp ((holder y i).mp h))

/- Literal finite row-incidence model. Rows are indexed separately, so
   duplicate triples count with their full multiplicity. -/
theorem total_add {β : Type} (L : List β) (f g : β → Nat) :
    total L (fun x => f x + g x) = total L f + total L g := by
  induction L with
  | nil => simp
  | cons a L ih => simp only [total_cons, ih]; omega

theorem total_comm {β γ : Type} (L : List β) (K : List γ) (f : β → γ → Nat) :
    total L (fun x => total K (f x)) = total K (fun y => total L (fun x => f x y)) := by
  induction L with
  | nil => simp [total_const]
  | cons a L ih =>
    simp only [total_cons]
    rw [ih, total_add]

def indicator (p : Prop) [Decidable p] : Nat := if p then 1 else 0

theorem total_indicator_filter {β : Type} (L : List β) (p : β → Bool) :
    total L (fun x => indicator (p x = true)) = (L.filter p).length := by
  induction L with
  | nil => simp
  | cons a L ih =>
    simp only [indicator] at ih
    cases h : p a <;> simp [indicator, h, ih, Nat.add_comm]

def occ {ι : Type} {α : Type} [DecidableEq α]
    (rows : List ι) (X : ι → List α) (a : α) : Nat :=
  total rows (fun i => indicator (a ∈ X i))

def coocc {ι : Type} {α : Type} [DecidableEq α]
    (rows : List ι) (X : ι → List α) (x y : α) : Nat :=
  total rows (fun i => indicator (x ∈ X i ∧ y ∈ X i))

def slots {α : Type} [DecidableEq α] (labels R : List α) : Nat :=
  total labels (fun a => indicator (a ∈ R))

theorem slots_le_length {α : Type} [DecidableEq α] (labels R : List α)
    (nodup : labels.Nodup) : slots labels R ≤ R.length := by
  have h := total_indicator_filter labels (fun a => decide (a ∈ R))
  simp [indicator] at h
  unfold slots
  simp only [indicator]
  rw [h]
  apply List.Nodup.length_le_of_subset (nodup.filter _)
  intro x hx
  exact of_decide_eq_true (List.mem_filter.mp hx).2

theorem coocc_row_bound {α : Type} [DecidableEq α] (labels R : List α) (y : α)
    (nodup : labels.Nodup) (ny : y ∉ labels) (len : R.length = 3) :
    total labels (fun x => indicator (x ∈ R ∧ y ∈ R)) ≤ 2 * indicator (y ∈ R) := by
  by_cases hy : y ∈ R
  · have eq : total labels (fun x => indicator (x ∈ R ∧ y ∈ R)) =
        slots labels (R.erase y) := by
      unfold slots
      apply Nat.le_antisymm <;> apply total_le <;> intro x hx
      all_goals
        have hxy : x ≠ y := fun h => ny (h ▸ hx)
        simp [indicator, hy, List.mem_erase_of_ne hxy]
    rw [eq]
    have h := slots_le_length labels (R.erase y) nodup
    have hl : (R.erase y).length = 2 := by simp [hy, len]
    simpa [indicator, hy, hl] using h
  · have h : total labels (fun x => indicator (x ∈ R ∧ y ∈ R)) = 0 := by
      simp [indicator, hy, total_const]
    rw [h]
    simp [indicator, hy]

/-- The two remaining slots of each actual y-donor bound the sum of
    co-donor incidences over any distinct labels other than y. -/
theorem co_donor_capacity {ι α : Type} [DecidableEq α]
    (rows : List ι) (X : ι → List α) (labels : List α) (y : α)
    (nodup : labels.Nodup) (ny : y ∉ labels)
    (len : ∀ i ∈ rows, (X i).length = 3) :
    total labels (fun x => coocc rows X x y) ≤ 2 * occ rows X y := by
  unfold coocc occ
  rw [← total_comm, ← total_twice]
  apply total_le
  intro i hi
  exact coocc_row_bound labels (X i) y nodup ny (len i hi)

/-- Target slots of a subset of row indices count at most three per row,
    for any list of distinct labels. -/
theorem target_slot_capacity {ι α : Type} [DecidableEq α]
    (rows : List ι) (Y : ι → List α) (labels : List α)
    (nodup : labels.Nodup) (len : ∀ i ∈ rows, (Y i).length = 3) :
    total labels (occ rows Y) ≤ 3 * rows.length := by
  unfold occ
  rw [← total_comm, ← total_const rows 3]
  apply total_le
  intro i hi
  simpa [slots, len i hi] using slots_le_length labels (Y i) nodup

theorem holder_eq_of_subset_equal {ι α : Type} [DecidableEq α]
    (rows : List ι) (X : ι → List α) (x y : α)
    (sub : ∀ i ∈ rows, x ∈ X i → y ∈ X i)
    (eq : occ rows X x = occ rows X y) :
    ∀ i ∈ rows, x ∈ X i ↔ y ∈ X i := by
  have h : ∀ i ∈ rows, indicator (x ∈ X i) ≤ indicator (y ∈ X i) := by
    intro i hi
    by_cases hx : x ∈ X i
    · simp [indicator, hx, sub i hi hx]
    · simp [indicator, hx]
  have he := total_eq_pointwise rows _ _ h eq
  intro i hi
  constructor
  · exact sub i hi
  · intro hy
    apply Classical.byContradiction
    intro hn
    have h' := he i hi
    simp [indicator, hn, hy] at h'

/-- If every donor of either special label also holds the same auxiliary,
    equal multiplicities force identical holder sets. Two different
    third labels then prevent the auxiliary from serving both specials. -/
theorem full_aux_unique {ι α : Type} [DecidableEq α]
    (rows : List ι) (X : ι → List α) (x x' y r s : α)
    (xx' : x ≠ x') (yx' : y ≠ x') (rs : r ≠ s)
    (sub' : ∀ i ∈ rows, x' ∈ X i → y ∈ X i)
    (eq' : occ rows X x' = occ rows X y)
    (i j : ι) (hi : i ∈ rows) (hj : j ∈ rows)
    (Xi : X i = [x,y,r]) (Xj : X j = [x,y,s]) : False := by
  have H := holder_eq_of_subset_equal rows X x' y sub' eq'
  have h1 : x' ∈ X i := (H i hi).mpr (by simp [Xi])
  have h2 : x' ∈ X j := (H j hj).mpr (by simp [Xj])
  have hr : x' = r := by simpa [Xi, Ne.symm xx', Ne.symm yx'] using h1
  have hs : x' = s := by simpa [Xj, Ne.symm xx', Ne.symm yx'] using h2
  exact rs (hr.symm.trans hs)

/-- Uniform three-label triangle has exactly m residual outside slots
    when the m donors of x each use two triangle labels. -/
theorem outside_triangle_capacity {ι α : Type} [DecidableEq α]
    (rows : List ι) (X : ι → List α) (H : List α) (x : α) (m : Nat)
    (hlen : H.length = 3) (hm : ∀ a ∈ H, occ rows X a = m)
    (mx : occ rows X x = m)
    (donor : ∀ i ∈ rows, x ∈ X i → slots H (X i) = 2) :
    total rows (fun i => if x ∈ X i then 0 else slots H (X i)) = m := by
  have a : total rows (fun i => slots H (X i)) = 3*m := by
    unfold slots
    rw [total_comm]
    have e : total H (occ rows X) = total H (fun _ => m) := by
      apply Nat.le_antisymm
      · exact total_le H _ _ (fun a ha => Nat.le_of_eq (hm a ha))
      · exact total_le H _ _ (fun a ha => Nat.le_of_eq (hm a ha).symm)
    change total H (occ rows X) = 3*m
    rw [e, total_const, hlen, Nat.mul_comm]
  have b : total rows (fun i => if x ∈ X i then slots H (X i) else 0) = 2*m := by
    have e : total rows (fun i => if x ∈ X i then slots H (X i) else 0) =
        total rows (fun i => 2 * indicator (x ∈ X i)) := by
      apply Nat.le_antisymm <;> apply total_le <;> intro i hi <;>
        by_cases hx : x ∈ X i <;> simp [indicator, hx, donor i hi]
    rw [e, total_twice]
    change 2 * occ rows X x = 2*m
    rw [mx]
  have c : total rows (fun i => if x ∈ X i then slots H (X i) else 0) +
      total rows (fun i => if x ∈ X i then 0 else slots H (X i)) =
      total rows (fun i => slots H (X i)) := by
    rw [← total_add]
    apply Nat.le_antisymm <;> apply total_le <;> intro i hi <;>
      by_cases hx : x ∈ X i <;> simp [hx]
  omega

/-- The literal outside-slot injection: chosen witnesses consume two
    triangle occurrences, common target holders one, on disjoint rows. -/
theorem witness_slot_capacity {ι α : Type} [DecidableEq α]
    (rows : List ι) (X : ι → List α) (H : List α) (x : α) (m : Nat)
    (J C : ι → Bool)
    (capacity : total rows (fun i => if x ∈ X i then 0 else slots H (X i)) = m)
    (disj : ∀ i ∈ rows, J i = true → C i = false)
    (witness : ∀ i ∈ rows, J i = true → x ∉ X i ∧ 2 ≤ slots H (X i))
    (common : ∀ i ∈ rows, C i = true → x ∉ X i ∧ 1 ≤ slots H (X i)) :
    2 * total rows (fun i => indicator (J i = true)) +
      total rows (fun i => indicator (C i = true)) ≤ m := by
  rw [← total_twice, ← total_add, ← capacity]
  apply total_le
  intro i hi
  cases hj : J i <;> cases hc : C i
  · simp [indicator]
  · have h := common i hi hc
    simp [indicator, h.1, h.2]
  · have h := witness i hi hj
    simp [indicator, h.1, h.2]
  · have h := disj i hi hj
    simp [hc] at h

/-- A used blocker is assigned to all its holders if any nonassigned
    holder is forced to contain the three target labels of an assigned
    row. This is the literal four-distinct-label obstruction. -/
theorem blocker_saturation {ι α : Type} [DecidableEq α]
    (rows : List ι) (X Y : ι → List α) (b : ι → α)
    (xlen : ∀ i ∈ rows, (X i).length = 3)
    (ylen : ∀ i ∈ rows, (Y i).length = 3)
    (ynodup : ∀ i ∈ rows, (Y i).Nodup)
    (blocker : ∀ i ∈ rows, b i ∈ X i)
    (wrong : ∀ i ∈ rows, ∀ a ∈ X i, a ∉ Y i)
    (forcing : ∀ i ∈ rows, ∀ j ∈ rows, b i ∈ X j → b j ≠ b i →
       ∀ y ∈ Y i, y ∈ X j) :
    ∀ i ∈ rows, ∀ j ∈ rows, b i ∈ X j → b j = b i := by
  intro i hi j hj h
  apply Classical.byContradiction
  intro hn
  have nd : (b i :: Y i).Nodup := List.nodup_cons.mpr ⟨wrong i hi _ (blocker i hi), ynodup i hi⟩
  have sub : (b i :: Y i) ⊆ X j := by
    intro y hy
    rcases List.mem_cons.mp hy with hy | hy
    · simpa [hy] using h
    · exact forcing i hi j hj h hn y hy
  have hlen := nd.length_le_of_subset sub
  simp [xlen j hj, ylen i hi] at hlen

#print axioms exceptional_count_zero
#print axioms auxiliary_capacity
#print axioms two_pair_types_positive
#print axioms aligned_holder
#print axioms co_donor_capacity
#print axioms target_slot_capacity
#print axioms full_aux_unique
#print axioms outside_triangle_capacity
#print axioms witness_slot_capacity
#print axioms blocker_saturation

end UniformMultiplicity32
