import Std

namespace MedialWeightedSupport5

-- A list counts the elements, including repetitions of a support.
def cnt {α : Type} (p : α → Bool) : List α → Nat
  | [] => 0
  | a::xs => (if p a then 1 else 0) + cnt p xs

theorem one_bit_partition {α : Type} (p : α → Bool) (xs : List α) :
    cnt p xs + cnt (fun x => !p x) xs = xs.length := by
  induction xs with
  | nil => rfl
  | cons a xs ih =>
    cases h : p a <;> simp [cnt, h] <;> omega

-- For a two-coordinate support the disjoint domain exceeds the full-support
-- target whenever both marginal counts are strictly below half.
theorem two_bit_partition {α : Type} (p q : α → Bool) (xs : List α) :
    cnt p xs + cnt q xs + cnt (fun x => !p x && !q x) xs =
      xs.length + cnt (fun x => p x && q x) xs := by
  induction xs with
  | nil => rfl
  | cons a xs ih =>
    cases hp : p a <;> cases hq : q a <;>
      simp [cnt, hp, hq] <;> omega

theorem no_small_support_one (n R inside outside : Nat)
    (hn : 2*R<n) (hf : inside<=R) (hp : inside+outside=n)
    (hi : outside<=inside) : False := by omega

theorem no_small_support_two (n R f g disjoint both : Nat)
    (hn : 2*R<n) (hf : f<=R) (hg : g<=R)
    (hp : f+g+disjoint=n+both) (hi : disjoint<=both) : False := by omega

-- A sorted pair of distinct coordinate columns has a directed witness.
theorem cnt_positive {α : Type} (p : α → Bool) (xs : List α) :
    0 < cnt p xs ↔ ∃ a ∈ xs, p a=true := by
  induction xs with
  | nil => simp [cnt]
  | cons a xs ih =>
    cases h : p a with
    | false => simpa [cnt,h,List.mem_cons] using ih
    | true =>
      constructor
      · intro _
        exact ⟨a,List.mem_cons_self,h⟩
      · intro _
        simp [cnt,h]
        omega

theorem opposite_counts {α : Type} (p q : α → Bool) (xs : List α) :
    cnt p xs + cnt (fun x => !p x && q x) xs =
      cnt q xs + cnt (fun x => p x && !q x) xs := by
  induction xs with
  | nil => rfl
  | cons a xs ih =>
    cases hp : p a <;> cases hq : q a <;>
      simp [cnt,hp,hq] <;> omega

theorem directed_witness {α : Type} (p q : α → Bool) (xs : List α)
    (hfreq : cnt p xs <= cnt q xs)
    (hdiff : ∃ a ∈ xs, p a ≠ q a) : ∃ a ∈ xs, p a=false ∧ q a=true := by
  have hpos : 0 < cnt (fun x => !p x && q x) xs := by
    have h := opposite_counts p q xs
    rcases hdiff with ⟨a,ha,hd⟩
    cases hp : p a <;> cases hq : q a
    · simp [hp,hq] at hd
    · exact (cnt_positive _ _).mpr ⟨a,ha,by simp [hp,hq]⟩
    · have h' : 0 < cnt (fun x => p x && !q x) xs :=
        (cnt_positive _ _).mpr ⟨a,ha,by simp [hp,hq]⟩
      omega
    · simp [hp,hq] at hd
  obtain ⟨a,ha,h⟩ := (cnt_positive _ _).mp hpos
  exact ⟨a,ha,by simpa using h⟩

-- Excess over three incidences. The final leaf capacity test uses a
-- corresponding lower bound on incidence in any chosen coordinate subset.
theorem sum_lower (q : Nat) (xs : List Nat) (h : ∀ a ∈ xs, q<=a) :
    q*xs.length<=xs.sum := by
  induction xs with
  | nil => simp
  | cons a xs ih =>
    have ha := h a List.mem_cons_self
    have hb := ih (fun b hb => h b (List.mem_cons_of_mem _ hb))
    simp [Nat.mul_succ]
    omega

theorem subset_capacity (q need budget : Nat) (costs : List Nat)
    (h : ∀ a ∈ costs, q<=a) (hn : need<=costs.length)
    (hb : costs.sum<=budget) : q*need<=budget := by
  exact Nat.le_trans (Nat.mul_le_mul_left q hn) (Nat.le_trans (sum_lower q costs h) hb)

theorem six_coordinate_barrier (n R extra : Nat)
    (hn : 2*R<n) (h : 3*(n-1)+extra<=6*R) (he : 0<extra) : False := by omega

#print axioms one_bit_partition
#print axioms two_bit_partition
#print axioms no_small_support_one
#print axioms no_small_support_two
#print axioms directed_witness
#print axioms sum_lower
#print axioms subset_capacity
#print axioms six_coordinate_barrier
end MedialWeightedSupport5
