import Std

namespace SpanPoisson46

abbrev V (d : Nat) := BitVec d

def shifted (g : V d) (S : List (V d)) : List (V d) := S.map (fun x => g ^^^ x)

def closed (S : List (V d)) : Prop := 0#d ∈ S ∧ ∀ x ∈ S, ∀ y ∈ S, x ^^^ y ∈ S

theorem xor_cancel (g x : V d) : g ^^^ (g ^^^ x) = x := by
  rw [← BitVec.xor_assoc, BitVec.xor_self, BitVec.zero_xor]

theorem xor_reorder (g x y : V d) : (g ^^^ x) ^^^ (g ^^^ y) = x ^^^ y := by
  rw [BitVec.xor_assoc g x (g ^^^ y), ← BitVec.xor_assoc x g y, BitVec.xor_comm x g,
    BitVec.xor_assoc g x y, xor_cancel]

theorem mem_shifted (g x : V d) (S : List (V d)) : x ∈ shifted g S ↔ g ^^^ x ∈ S := by
  constructor
  · intro h
    obtain ⟨y,hy,rfl⟩ := List.mem_map.mp h
    rwa [xor_cancel]
  · intro h
    exact List.mem_map.mpr ⟨g ^^^ x,h,xor_cancel g x⟩

theorem shifted_nodup (g : V d) (S : List (V d)) (h : S.Nodup) : (shifted g S).Nodup := by
  induction S with
  | nil => simp [shifted]
  | cons x S ih =>
    rw [List.nodup_cons] at h
    change ((g ^^^ x) :: shifted g S).Nodup
    rw [List.nodup_cons, mem_shifted, xor_cancel]
    exact ⟨h.1, ih h.2⟩

theorem inside_shift (g x : V d) (S : List (V d)) (hc : closed S) (hg : g ∈ S) :
    x ∈ shifted g S ↔ x ∈ S := by
  rw [mem_shifted]
  constructor
  · intro hx
    have h := hc.2 g hg (g ^^^ x) hx
    rwa [xor_cancel] at h
  · exact fun hx => hc.2 g hg x hx

theorem outside_disjoint (g : V d) (S : List (V d)) (hc : closed S) (hg : g ∉ S) :
    ∀ x ∈ S, ∀ y ∈ shifted g S, x ≠ y := by
  intro x hx y hy he
  subst y
  have hy' := (mem_shifted g x S).mp hy
  have h := hc.2 (g ^^^ x) hy' x hx
  rw [BitVec.xor_assoc, BitVec.xor_self, BitVec.xor_zero] at h
  exact hg h

theorem extend_closed (g : V d) (S : List (V d)) (hc : closed S) : closed (S ++ shifted g S) := by
  refine ⟨List.mem_append.mpr (Or.inl hc.1), ?_⟩
  intro x hx y hy
  rw [List.mem_append, mem_shifted] at hx hy ⊢
  rcases hx with hx | hx <;> rcases hy with hy | hy
  · exact Or.inl (hc.2 x hx y hy)
  · right
    rw [← BitVec.xor_assoc, BitVec.xor_comm g x, BitVec.xor_assoc]
    exact hc.2 x hx (g ^^^ y) hy
  · right
    rw [← BitVec.xor_assoc]
    exact hc.2 (g ^^^ x) hx y hy
  · left
    have h := hc.2 (g ^^^ x) hx (g ^^^ y) hy
    rwa [xor_reorder] at h

def step (g : V d) (S : List (V d)) : List (V d) := if g ∈ S then S else S ++ shifted g S

def span : List (V d) → List (V d)
  | [] => [0#d]
  | g :: gs => step g (span gs)

def rank : List (V d) → Nat
  | [] => 0
  | g :: gs => if g ∈ span gs then rank gs else rank gs + 1

def sums : List (V d) → List (V d)
  | [] => [0#d]
  | g :: gs => sums gs ++ shifted g (sums gs)

def multiplicity : List (V d) → Nat
  | [] => 1
  | g :: gs => if g ∈ span gs then 2 * multiplicity gs else multiplicity gs

theorem span_closed (gs : List (V d)) : closed (span gs) := by
  induction gs with
  | nil => simp [span, closed]
  | cons g gs ih =>
    simp only [span, step]
    split
    · exact ih
    · exact extend_closed g _ ih

theorem span_nodup (gs : List (V d)) : (span gs).Nodup := by
  induction gs with
  | nil => simp [span]
  | cons g gs ih =>
    simp only [span, step]
    split
    · exact ih
    · rename_i h
      rw [List.nodup_append]
      exact ⟨ih, shifted_nodup g _ ih, outside_disjoint g _ (span_closed gs) h⟩

theorem span_length (gs : List (V d)) : (span gs).length = 2 ^ rank gs := by
  induction gs with
  | nil => rfl
  | cons g gs ih =>
    simp only [span, step, rank]
    split <;> rename_i h <;> simp [h, shifted, ih, Nat.pow_succ, Nat.mul_two]

theorem nodup_map_toNat (S : List (V d)) (h : S.Nodup) : (S.map BitVec.toNat).Nodup := by
  induction S with
  | nil => simp
  | cons x S ih =>
    rw [List.nodup_cons] at h
    simp only [List.map_cons, List.nodup_cons]
    refine ⟨?_,ih h.2⟩
    intro hx
    obtain ⟨y,hy,he⟩ := List.mem_map.mp hx
    have he' : y = x := BitVec.eq_of_toNat_eq he
    exact h.1 (he' ▸ hy)

theorem span_rank_le (gs : List (V d)) : rank gs ≤ d := by
  have hs : (span gs).map BitVec.toNat ⊆ List.range (2^d) := by
    intro n hn
    obtain ⟨x,_,rfl⟩ := List.mem_map.mp hn
    exact List.mem_range.mpr x.isLt
  have h := (nodup_map_toNat (span gs) (span_nodup gs)).length_le_of_subset hs
  rw [List.length_map, List.length_range, span_length] at h
  exact (Nat.pow_le_pow_iff_right (by decide : 1 < 2)).mp h

theorem count_shifted (g x : V d) (S : List (V d)) :
    (shifted g S).count x = S.count (g ^^^ x) := by
  induction S with
  | nil => rfl
  | cons y S ih =>
    simp only [shifted, List.map_cons, List.count_cons]
    change (shifted g S).count x + (if g ^^^ y == x then 1 else 0) = _
    rw [ih]
    have he : (g ^^^ y == x) = (y == g ^^^ x) := by
      apply Bool.eq_iff_iff.mpr
      simp only [beq_iff_eq]
      constructor
      · intro h
        rw [← h, xor_cancel]
      · intro h
        rw [h, xor_cancel]
    rw [he]

theorem span_count_uniform (gs : List (V d)) (x : V d) :
    (sums gs).count x = if x ∈ span gs then multiplicity gs else 0 := by
  induction gs generalizing x with
  | nil =>
    by_cases h : x = 0#d <;> simp [sums, span, multiplicity, h, eq_comm]
  | cons g gs ih =>
    simp only [sums, List.count_append, count_shifted, ih, span, step, multiplicity]
    by_cases hg : g ∈ span gs
    · simp only [hg, ite_true]
      have he := inside_shift g x (span gs) (span_closed gs) hg
      rw [mem_shifted] at he
      by_cases hx : x ∈ span gs
      · rw [ite_eq_left hx, ite_eq_left (he.mpr hx), ite_eq_left hx]
        omega
      · rw [ite_eq_right hx, ite_eq_right (fun h => hx (he.mp h)), ite_eq_right hx]
    · simp only [hg, ite_false, List.mem_append, mem_shifted]
      by_cases hx : x ∈ span gs <;> by_cases hy : g ^^^ x ∈ span gs <;> simp [hx,hy]
      have h := (span_closed gs).2 (g ^^^ x) hy x hx
      rw [BitVec.xor_assoc, BitVec.xor_self, BitVec.xor_zero] at h
      exact False.elim (hg h)

theorem multiplicity_identity (gs : List (V d)) :
    2 ^ rank gs * multiplicity gs = 2 ^ gs.length := by
  induction gs with
  | nil => rfl
  | cons g gs ih =>
    simp only [rank, multiplicity, List.length_cons]
    split <;> rename_i h <;> simp only [Nat.pow_succ] <;>
      rw [← ih] <;> ac_rfl

#print axioms span_closed
#print axioms span_nodup
#print axioms span_length
#print axioms span_rank_le
#print axioms span_count_uniform
#print axioms multiplicity_identity

end SpanPoisson46
