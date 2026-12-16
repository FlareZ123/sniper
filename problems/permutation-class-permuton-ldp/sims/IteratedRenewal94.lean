import WeightedGrid94

namespace IteratedRenewal94
open WeightedGrid94

/-- In a path inflated by s-point decreasing blocks internally and by
    (s+1)-point arbitrary endpoint gadgets, exactly the two near-end
    internal blocks have vertices of maximum possible degree 3*s.
    Here `endpointDegree` is the actual degree inside an endpoint gadget. -/
def BlockDegree (L s i endpointDegree : Nat) : Nat :=
  if i = 0 ∨ i + 1 = L then s + endpointDegree
  else if i = 1 ∨ i + 2 = L then 3*s
  else 3*s - 1

theorem high_degree_iff_hub {L s i d : Nat}
    (hL : 7 ≤ L) (hs : 0 < s) (hi : i < L) (hd : d ≤ s) :
    3*s ≤ BlockDegree L s i d ↔ i = 1 ∨ i + 2 = L := by
  unfold BlockDegree
  split
  · rename_i h
    constructor <;> intro H <;> omega
  · rename_i h
    split
    · rename_i hh
      simp [hh]
    · rename_i hh
      constructor <;> intro H <;> omega

/-- A walk along adjacent path-blocks cannot pass from one side of a
    missing intermediate block to the other. -/
def SmallSteps : List Nat → Prop
  | [] => True
  | [_] => True
  | a :: b :: t => (a ≤ b + 1 ∧ b ≤ a + 1) ∧ SmallSteps (b :: t)

theorem walk_crosses_cut (a : Nat) (t : List Nat) (c : Nat)
    (h : SmallSteps (a :: t)) (ha : a ≤ c)
    (hb : ∃ b ∈ a :: t, c < b) : c ∈ a :: t := by
  induction t generalizing a with
  | nil => simp at hb; omega
  | cons b t ih =>
    by_cases hac : a = c
    · simp [hac]
    · have hstep : a ≤ b + 1 ∧ b ≤ a + 1 := h.1
      have hbt : b ≤ c := by omega
      have hb' : ∃ z ∈ b :: t, c < z := by
        obtain ⟨z, hz, hzgt⟩ := hb
        rcases List.mem_cons.mp hz with he | hm
        · omega
        · exact ⟨z, hm, hzgt⟩
      exact List.mem_cons_of_mem _ (ih b h.2 hbt hb')

/-- A walk starting in a given block and ending in another needs at
    least their difference in edges. -/
theorem walk_distance_lower (a : Nat) (t : List Nat) (b : Nat)
    (h : SmallSteps (a :: t)) (hb : b ∈ a :: t) :
    b ≤ a + t.length ∧ a ≤ b + t.length := by
  induction t generalizing a with
  | nil => simp at hb; simp [hb]
  | cons z t ih =>
    rcases List.mem_cons.mp hb with he | hm
    · subst b; simp
    · have hstep : a ≤ z + 1 ∧ z ≤ a + 1 := h.1
      have hrest := ih z h.2 hm
      simp only [List.length_cons]
      omega

/-- The two hub blocks in the L-block path are distance L-3 apart.
    Preserving this distance forces the same total number of blocks. -/
theorem hub_distance_rigidity {L K : Nat} (hL : 7 ≤ L) (hK : 7 ≤ K)
    (h : L - 3 = K - 3) : L = K := by omega

theorem filter_partition_length {α : Type} (l : List α) (p : α → Bool) :
    (l.filter p).length + (l.filter (fun x => !p x)).length = l.length := by
  induction l with
  | nil => simp
  | cons a t ih =>
    cases h : p a <;> simp [h] <;> omega

/-- Each forbidden decreasing block has to be split by an x or y cut;
    pairwise disjoint x and y block windows cannot be hit by fewer cuts. -/
theorem disjoint_block_obstruction (is : List (Interval × Interval))
    (xc yc : List Nat)
    (hx : (is.map Prod.fst).Pairwise Disjoint)
    (hy : (is.map Prod.snd).Pairwise Disjoint)
    (hh : ∀ I ∈ is, Hits xc I.1 ∨ Hits yc I.2) :
    is.length ≤ xc.length + yc.length := by
  classical
  let xIs := is.filter (fun I => decide (Hits xc I.1))
  let yIs := is.filter (fun I => !decide (Hits xc I.1))
  have hxSub : List.Sublist xIs is := List.filter_sublist
  have hySub : List.Sublist yIs is := List.filter_sublist
  have hxP := hx.sublist (hxSub.map Prod.fst)
  have hyP := hy.sublist (hySub.map Prod.snd)
  have hxHits : ∀ X ∈ xIs.map Prod.fst, Hits xc X := by
    intro X hX
    obtain ⟨I, hI, rfl⟩ := List.mem_map.mp hX
    exact of_decide_eq_true (List.mem_filter.mp hI).2
  have hyHits : ∀ Y ∈ yIs.map Prod.snd, Hits yc Y := by
    intro Y hY
    obtain ⟨I, hI, rfl⟩ := List.mem_map.mp hY
    obtain ⟨hm, hnot⟩ := List.mem_filter.mp hI
    rcases hh I hm with hit | hit
    · simp [hit] at hnot
    · exact hit
  have hxBound := disjoint_hits_length _ xc hxP hxHits
  have hyBound := disjoint_hits_length _ yc hyP hyHits
  simp only [List.length_map] at hxBound hyBound
  have hlen : xIs.length + yIs.length = is.length := by
    unfold xIs yIs
    exact filter_partition_length _ _
  omega

/-- A decreasing subsequence is represented by distinct vertices in
    which every pair is an inversion.  In each cell its length is at
    most D. -/
def CellCliqueBound (pts : List Point) (xc yc : List Nat) (D : Nat) : Prop :=
  ∀ ns : List Point, ns.Nodup →
    (∀ p ∈ ns, p ∈ pts) → ns.Pairwise Inversion →
    (∀ p ∈ ns, ∀ q ∈ ns, SameCell xc yc p q) → ns.length ≤ D

theorem decreasing_marker_forces_cut {pts : List Point} {xc yc : List Nat}
    {D : Nat} {X Y : Interval} {ns : List Point}
    (hb : CellCliqueBound pts xc yc D) (hn : ns.Nodup)
    (hs : D < ns.length) (hp : ns.Pairwise Inversion)
    (hm : ∀ p ∈ ns, p ∈ pts ∧ Within X p.1 ∧ Within Y p.2)
    (hnx : ¬ Hits xc X) : Hits yc Y := by
  apply Classical.byContradiction
  intro hny
  have hle := hb ns hn (fun p h => (hm p h).1) hp (by
    intro p hp q hq
    exact ⟨same_strip_of_no_hit (hm p hp).2.1 (hm q hq).2.1 hnx,
      same_strip_of_no_hit (hm p hp).2.2 (hm q hq).2.2 hny⟩)
  omega

theorem robust_decreasing_boundary {pts : List Point} {xc yc : List Nat}
    {D : Nat} {X : Interval} {rows : List Interval}
    (hb : CellCliqueBound pts xc yc D)
    (hrows : rows.Pairwise Disjoint) (hc : yc.length < rows.length)
    (hm : ∀ Y ∈ rows, ∃ ns : List Point, ns.Nodup ∧ D < ns.length ∧
      ns.Pairwise Inversion ∧
      (∀ p ∈ ns, p ∈ pts ∧ Within X p.1 ∧ Within Y p.2)) : Hits xc X := by
  apply Classical.byContradiction
  intro hnx
  have hle := disjoint_hits_length rows yc hrows (by
    intro Y hY
    obtain ⟨ns, hn, hs, hp, hmem⟩ := hm Y hY
    exact decreasing_marker_forces_cut hb hn hs hp hmem hnx)
  omega

#print axioms high_degree_iff_hub
#print axioms walk_crosses_cut
#print axioms walk_distance_lower
#print axioms hub_distance_rigidity
#print axioms filter_partition_length
#print axioms disjoint_block_obstruction
#print axioms decreasing_marker_forces_cut
#print axioms robust_decreasing_boundary

end IteratedRenewal94
