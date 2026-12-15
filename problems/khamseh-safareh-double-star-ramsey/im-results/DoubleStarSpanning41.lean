import Std

/-! Literal spanning double-star semantics and a uniform 13-class obstruction.
    Only the finite 13-point template is checked by reduction. The unbounded
    blow-up and spanning-cardinality argument are ordinary Lean proofs. -/
namespace DoubleStarSpanning41

set_option maxRecDepth 100000
set_option maxHeartbeats 0

def residue (x : Nat) : Fin 13 := ⟨x % 13, Nat.mod_lt _ (by decide)⟩

def template (x y : Fin 13) : Fin 3 :=
  let d := (x.val + 13 - y.val) % 13
  if d = 1 ∨ d = 5 ∨ d = 8 ∨ d = 12 then 0
  else if d = 2 ∨ d = 3 ∨ d = 10 ∨ d = 11 then 1
  else 2

theorem template_symmetric : ∀ x y : Fin 13, template x y = template y x := by decide

theorem template_witness : ∀ x y : Fin 13, ∀ c : Fin 3,
    (x = y ∨ template x y ≠ c) →
    ∃ z : Fin 13, z ≠ x ∧ z ≠ y ∧ template x z = c ∧ template y z = c := by decide

def colour (x y : Nat) : Fin 3 := template (residue x) (residue y)

theorem colour_symmetric (x y : Nat) : colour x y = colour y x :=
  template_symmetric _ _

-- A copy on a complete graph: two centers, two lists of a distinct leaves,
-- all 2a+2 vertices distinct and bounded by n, and no edge of the omitted colour.
-- Lists are simply a representation of unordered leaf sets, not an extra restriction.
def AvoidingDoubleStar (a n : Nat) (C : Nat → Nat → Fin 3) : Prop :=
  ∃ (c : Fin 3) (u v : Nat) (L R : List Nat),
    (u :: v :: (L ++ R)).Nodup ∧
    (∀ x ∈ u :: v :: (L ++ R), x < n) ∧
    L.length = a ∧ R.length = a ∧ C u v ≠ c ∧
    (∀ x ∈ L, C u x ≠ c) ∧ (∀ x ∈ R, C v x ≠ c)

-- Constructive Nat-specific subset cardinality, avoiding the library lemma's
-- classical DecidableEq choice. Erase a head and use induction.
theorem nodup_length_subset (xs ys : List Nat) (hd : xs.Nodup) (hs : xs ⊆ ys) :
    xs.length ≤ ys.length := by
  induction xs generalizing ys with
  | nil => simp
  | cons a t ih =>
    rw [List.nodup_cons] at hd
    have ha : a ∈ ys := hs (List.mem_cons_self ..)
    have ht : t ⊆ ys.erase a := by
      intro x hx
      have hxa : x ≠ a := fun e => hd.1 (e ▸ hx)
      exact (List.mem_erase_of_ne hxa).2 (hs (List.mem_cons_of_mem _ hx))
    have hle := ih _ hd.2 ht
    have hpos : 1 ≤ ys.length := List.length_pos_of_mem ha
    rw [List.length_erase_of_mem ha] at hle
    simp only [List.length_cons]
    omega

-- Cardinality, not an assumed covering condition: every bounded vertex lies
-- in a duplicate-free list of length n.
theorem full_list_covers (n w : Nat) (xs : List Nat)
    (hw : w < n) (hd : xs.Nodup) (hl : xs.length = n)
    (hb : ∀ x ∈ xs, x < n) : w ∈ xs := by
  by_cases hn : w ∈ xs
  · exact hn
  exfalso
  have sub : xs ⊆ (List.range n).erase w := by
    intro x hx
    apply (List.mem_erase_of_ne (show x ≠ w from fun h => hn (h ▸ hx))).2
    exact List.mem_range.mpr (hb x hx)
  have hle := nodup_length_subset xs _ hd sub
  have hwm : w ∈ List.range n := List.mem_range.mpr hw
  rw [hl, List.length_erase_of_mem hwm, List.length_range] at hle
  omega

theorem common_neighbour (n u v : Nat) (c : Fin 3) (hn : 13 ≤ n)
    (hc : colour u v ≠ c) :
    ∃ w : Nat, w < n ∧ w ≠ u ∧ w ≠ v ∧ colour u w = c ∧ colour v w = c := by
  obtain ⟨z, hzu, hzv, hcu, hcv⟩ := template_witness (residue u) (residue v) c (Or.inr hc)
  have hz : residue z.val = z := by
    apply Fin.ext
    exact Nat.mod_eq_of_lt z.isLt
  refine ⟨z.val, by omega, ?_, ?_, ?_, ?_⟩
  · intro e
    apply hzu
    rw [← hz, e]
  · intro e
    apply hzv
    rw [← hz, e]
  · simpa [colour, hz] using hcu
  · simpa [colour, hz] using hcv

theorem no_spanning_double_star (a : Nat) (ha : 6 ≤ a) :
    ¬ AvoidingDoubleStar a (2*a+2) colour := by
  intro h
  obtain ⟨c,u,v,L,R,hd,hb,hL,hR,hc,hu,hv⟩ := h
  obtain ⟨w,hw,hwu,hwv,huw,hvw⟩ := common_neighbour (2*a+2) u v c (by omega) hc
  have hl : (u :: v :: (L ++ R)).length = 2*a+2 := by
    simp [hL,hR]
    omega
  have hm := full_list_covers (2*a+2) w (u :: v :: (L ++ R)) hw hd hl hb
  simp only [List.mem_cons, List.mem_append] at hm
  rcases hm with he | he | he | he
  · exact hwu he
  · exact hwv he
  · exact hu w he huw
  · exact hv w he hvw

-- The exact universal negative half of the source's question: for every
-- a>=6 there exists a symmetric 3-edge-colouring of K_(2a+2) avoiding D(a,a)
-- with any one colour missing. In the complete graph, off-diagonal colours
-- are the only relevant ones; the arbitrary diagonal is immaterial.
theorem lower_bound_family (a : Nat) (ha : 6 ≤ a) :
    ∃ C : Nat → Nat → Fin 3,
      (∀ u v, C u v = C v u) ∧ ¬ AvoidingDoubleStar a (2*a+2) C :=
  ⟨colour, colour_symmetric, no_spanning_double_star a ha⟩

#print axioms template_symmetric
#print axioms template_witness
#print axioms nodup_length_subset
#print axioms full_list_covers
#print axioms common_neighbour
#print axioms no_spanning_double_star
#print axioms lower_bound_family
end DoubleStarSpanning41
