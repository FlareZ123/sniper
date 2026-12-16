import Std

namespace WeightedGrid94

abbrev Interval := Nat × Nat
abbrev Point := Nat × Nat

def Hits (cuts : List Nat) (I : Interval) : Prop :=
  ∃ c ∈ cuts, I.1 ≤ c ∧ c < I.2

def Disjoint (I J : Interval) : Prop :=
  ∀ c : Nat, I.1 ≤ c → c < I.2 → J.1 ≤ c → c < J.2 → False

/-- A list of pairwise disjoint half-open intervals requires at least one
    cut per interval, without assuming that the cuts are distinct. -/
theorem disjoint_hits_length (is : List Interval) (cuts : List Nat)
    (hd : is.Pairwise Disjoint) (hh : ∀ I ∈ is, Hits cuts I) :
    is.length ≤ cuts.length := by
  induction is generalizing cuts with
  | nil => simp
  | cons I rest ih =>
    have hp := List.pairwise_cons.mp hd
    obtain ⟨c, hc, hcl, hcu⟩ := hh I (by simp)
    have hh' : ∀ J ∈ rest, Hits (cuts.erase c) J := by
      intro J hJ
      obtain ⟨d, hdm, hdl, hdu⟩ := hh J (by simp [hJ])
      have hne : d ≠ c := by
        intro he
        subst d
        exact hp.1 J hJ c hcl hcu hdl hdu
      exact ⟨d, (List.mem_erase_of_ne hne).2 hdm, hdl, hdu⟩
    have hr := ih (cuts.erase c) hp.2 hh'
    have hl := List.length_erase_of_mem hc
    have hpos : 0 < cuts.length := List.length_pos_iff.mpr (by
      intro hnil
      simp [hnil] at hc)
    simp only [List.length_cons]
    omega

def Within (I : Interval) (x : Nat) : Prop := I.1 ≤ x ∧ x ≤ I.2

def SameStrip (cuts : List Nat) (x y : Nat) : Prop :=
  ∀ c ∈ cuts, (x ≤ c ↔ y ≤ c)

def SameCell (xc yc : List Nat) (p q : Point) : Prop :=
  SameStrip xc p.1 q.1 ∧ SameStrip yc p.2 q.2

def Inversion (p q : Point) : Prop :=
  (p.1 < q.1 ∧ q.2 < p.2) ∨ (q.1 < p.1 ∧ p.2 < q.2)

theorem same_strip_of_no_hit {cuts : List Nat} {I : Interval} {x y : Nat}
    (hx : Within I x) (hy : Within I y) (hn : ¬ Hits cuts I) :
    SameStrip cuts x y := by
  intro c hc
  constructor
  · intro hxc
    apply Classical.byContradiction
    intro hyc
    exact hn ⟨c, hc, by unfold Within at hx; omega,
      by unfold Within at hy; omega⟩
  · intro hyc
    apply Classical.byContradiction
    intro hxc
    exact hn ⟨c, hc, by unfold Within at hy; omega,
      by unfold Within at hx; omega⟩

/-- A bound on the number of distinct inversion neighbours within any cell.
    This definition is exactly the local maximum-degree bound, phrased in
    terms of lists of distinct vertices so no counting API is trusted. -/
def CellDegreeBound (pts : List Point) (xc yc : List Nat) (M : Nat) : Prop :=
  ∀ p ∈ pts, ∀ ns : List Point, ns.Nodup →
    (∀ q ∈ ns, q ∈ pts ∧ Inversion p q ∧ SameCell xc yc p q) →
    ns.length ≤ M

/-- A marked inversion star contained in an x-window and y-window forces
    one of these windows to contain a grid cut.  Unlike the ordinary
    monotone-cell argument, this permits up to M inversions per vertex. -/
theorem star_forces_cut {pts : List Point} {xc yc : List Nat} {M : Nat}
    {X Y : Interval} {p : Point} {ns : List Point}
    (hdeg : CellDegreeBound pts xc yc M)
    (hp : p ∈ pts) (hpx : Within X p.1) (hpy : Within Y p.2)
    (hnodup : ns.Nodup) (hsize : M < ns.length)
    (hns : ∀ q ∈ ns, q ∈ pts ∧ Inversion p q ∧ Within X q.1 ∧ Within Y q.2)
    (hnx : ¬ Hits xc X) : Hits yc Y := by
  apply Classical.byContradiction
  intro hny
  have hle := hdeg p hp ns hnodup (by
    intro q hq
    obtain ⟨hqm, hqi, hqx, hqy⟩ := hns q hq
    exact ⟨hqm, hqi, same_strip_of_no_hit hpx hqx hnx,
      same_strip_of_no_hit hpy hqy hny⟩)
  omega

/-- If every original row supplies a large inversion star near a common
    position boundary, then fewer y-cuts than original rows cannot replace
    the required x-cut, even when cells have degree bound M. -/
theorem robust_boundary_marker {pts : List Point} {xc yc : List Nat}
    {M : Nat} {X : Interval} {rows : List Interval}
    (hdeg : CellDegreeBound pts xc yc M)
    (hrows : rows.Pairwise Disjoint)
    (hcount : yc.length < rows.length)
    (hstars : ∀ Y ∈ rows, ∃ (p : Point) (ns : List Point),
      p ∈ pts ∧ Within X p.1 ∧ Within Y p.2 ∧ ns.Nodup ∧
      M < ns.length ∧ (∀ q ∈ ns, q ∈ pts ∧ Inversion p q ∧
        Within X q.1 ∧ Within Y q.2)) : Hits xc X := by
  apply Classical.byContradiction
  intro hnx
  have hle := disjoint_hits_length rows yc hrows (by
    intro Y hY
    obtain ⟨p, ns, hp, hpx, hpy, hnd, hsize, hns⟩ := hstars Y hY
    exact star_forces_cut hdeg hp hpx hpy hnd hsize hns hnx)
  omega

/-- Rank-displacement bound transfers a position marker to a value marker. -/
theorem first_marker_rank {pos rank L M : Nat}
    (h : rank ≤ pos + M) (hp : pos ≤ L) : rank ≤ L + M := by omega

theorem last_marker_rank {pos rank L M n : Nat}
    (h : pos ≤ rank + M) (hp : n < pos + L) : n < rank + (L + M) := by omega

/-- Symmetry of the inversion condition under transposition. -/
theorem inversion_swap (p q : Point) :
    Inversion (p.2, p.1) (q.2, q.1) ↔ Inversion p q := by
  unfold Inversion
  omega

#print axioms disjoint_hits_length
#print axioms same_strip_of_no_hit
#print axioms star_forces_cut
#print axioms robust_boundary_marker
#print axioms first_marker_rank
#print axioms last_marker_rank
#print axioms inversion_swap

end WeightedGrid94
