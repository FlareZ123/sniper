import Std

namespace TrackOverlap27

structure Interval where
  l : Int
  r : Int
  h : Int

def Valid (u : Interval) : Prop := u.l < u.r

def Bad (u v : Interval) : Prop := u.l < v.l ∧ v.r < u.r ∧ v.h < u.h

def ForwardEdge (u v : Interval) : Prop := u.l < v.l ∧ v.l < u.r ∧ u.h ≤ v.h

def Active (u : Interval) (p : Int) : Prop := u.l < p ∧ p < u.r

theorem bad_irrefl (u : Interval) : ¬ Bad u u := by
  simp [Bad]

theorem bad_trans {u v w : Interval} (a : Bad u v) (b : Bad v w) : Bad u w := by
  unfold Bad at *
  omega

theorem same_track_right_increases {u v : Interval}
    (hv : Valid v) (hl : u.l < v.l) (hr : u.r ≠ v.r)
    (hn : ¬ ForwardEdge u v) (ht : ¬ Bad u v) : u.r < v.r := by
  unfold Valid at hv
  unfold ForwardEdge at hn
  unfold Bad at ht
  omega

theorem earlier_active_implies_last_active {u w : Interval} {p : Int}
    (ha : Active u p) (hl : w.l < p) (hr : u.r ≤ w.r) : Active w p := by
  unfold Active at *
  omega

theorem earlier_active_height {u w : Interval} {p : Int}
    (ha : Active u p) (hl : u.l < w.l) (hp : w.l < p)
    (hn : ¬ ForwardEdge u w) : w.h < u.h := by
  unfold Active at ha
  unfold ForwardEdge at hn
  omega

theorem edge_dominated_by_last {u w v : Interval}
    (hl : u.l < w.l) (hl' : w.l < v.l)
    (hr : u.r ≤ w.r) (hn : ¬ ForwardEdge u w)
    (he : ForwardEdge u v) : ForwardEdge w v := by
  unfold ForwardEdge at *
  omega

-- A proper monochromatic prefix restricted to one antichain track.
theorem track_last_edge_iff {ι : Type} (V : ι → Interval) (S : ι → Prop)
    (w : ι) (v : Interval) (hw : S w)
    (hl : (V w).l < v.l)
    (last : ∀ i, S i → i ≠ w → (V i).l < (V w).l)
    (valid : Valid (V w))
    (distinct : ∀ i, S i → i ≠ w → (V i).r ≠ (V w).r)
    (proper : ∀ i, S i → i ≠ w → ¬ ForwardEdge (V i) (V w))
    (track : ∀ i, S i → i ≠ w → ¬ Bad (V i) (V w)) :
    (∃ i, S i ∧ ForwardEdge (V i) v) ↔ ForwardEdge (V w) v := by
  constructor
  · rintro ⟨i, hi, he⟩
    by_cases e : i = w
    · simpa [e] using he
    · have hright := same_track_right_increases valid (last i hi e) (distinct i hi e) (proper i hi e) (track i hi e)
      exact edge_dominated_by_last (last i hi e) hl (by omega) (proper i hi e) he
  · intro h
    exact ⟨w, hw, h⟩

theorem track_last_minimum {ι : Type} (V : ι → Interval) (S : ι → Prop)
    (w : ι) (p : Int) (hw : S w)
    (hl : (V w).l < p)
    (last : ∀ i, S i → i ≠ w → (V i).l < (V w).l)
    (valid : Valid (V w))
    (distinct : ∀ i, S i → i ≠ w → (V i).r ≠ (V w).r)
    (proper : ∀ i, S i → i ≠ w → ¬ ForwardEdge (V i) (V w))
    (track : ∀ i, S i → i ≠ w → ¬ Bad (V i) (V w)) :
    ((∃ i, S i ∧ Active (V i) p) ↔ Active (V w) p) ∧
      (∀ i, S i → Active (V i) p → (V w).h ≤ (V i).h) := by
  constructor
  · constructor
    · rintro ⟨i, hi, ha⟩
      by_cases e : i = w
      · simpa [e] using ha
      · have hright := same_track_right_increases valid (last i hi e) (distinct i hi e) (proper i hi e) (track i hi e)
        exact earlier_active_implies_last_active ha hl (by omega)
    · intro ha
      exact ⟨w, hw, ha⟩
  · intro i hi ha
    by_cases e : i = w
    · simp [e]
    · have hh := earlier_active_height ha (last i hi e) hl (proper i hi e)
      omega

theorem ranks_define_antichain {ι : Type} (V : ι → Interval) (rank : ι → Nat)
    (increases : ∀ i j, Bad (V i) (V j) → rank i < rank j)
    {i j : ι} (h : rank i = rank j) : ¬ Bad (V i) (V j) := by
  intro hb
  have := increases i j hb
  omega

theorem multicut_equivalence {ι : Type} (bad connected : ι → ι → Prop) (keep : ι → Prop) :
    (∀ i j, keep i → keep j → connected i j → ¬ bad i j) ↔
    (∀ i j, bad i j → keep i → keep j → ¬ connected i j) := by
  constructor <;> intro H i j <;> intro a b c d
  · exact H i j b c d a
  · exact H i j d a b c

#print axioms bad_trans
#print axioms same_track_right_increases
#print axioms edge_dominated_by_last
#print axioms track_last_edge_iff
#print axioms track_last_minimum
#print axioms ranks_define_antichain
#print axioms multicut_equivalence
end TrackOverlap27
