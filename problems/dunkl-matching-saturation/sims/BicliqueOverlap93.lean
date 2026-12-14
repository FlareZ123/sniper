import Std

set_option warningAsError true
set_option maxHeartbeats 0

namespace BicliqueOverlap93
variable {V : Type}

-- All cardinalities are counted over the same list of vertices. The abstract
-- argument is valid even for repeated entries; in the graph application the
-- list enumerates the distinct vertices exactly once.
def card (vs : List V) (A : V → Bool) : Nat := vs.countP A
def cap (A B : V → Bool) : V → Bool := fun x => A x && B x
def cup (A B : V → Bool) : V → Bool := fun x => A x || B x

theorem card_mono (vs : List V) (A B : V → Bool)
    (h : ∀ x, A x = true → B x = true) : card vs A ≤ card vs B := by
  induction vs with
  | nil => simp [card]
  | cons x xs ih =>
    unfold card at *
    simp only [List.countP_cons]
    have hx := h x
    cases ha : A x <;> cases hb : B x <;> simp_all <;> omega

theorem card_inter_union (vs : List V) (A B : V → Bool) :
    card vs (cap A B) + card vs (cup A B) = card vs A + card vs B := by
  induction vs with
  | nil => simp [card]
  | cons x xs ih =>
    unfold card at *
    simp only [List.countP_cons, cap, cup] at *
    by_cases ha : A x = true <;> by_cases hb : B x = true <;> simp [ha,hb] <;> omega

theorem triple_bound (vs : List V) (A B C : V → Bool) :
    card vs A + card vs B + card vs C ≤
      card vs (cap A (cap B C)) + card vs (cup A B) + card vs (cup B C) := by
  induction vs with
  | nil => simp [card]
  | cons x xs ih =>
    unfold card at *
    simp only [List.countP_cons, cap, cup] at *
    by_cases ha : A x = true <;> by_cases hb : B x = true <;> by_cases hc : C x = true <;>
      simp [ha,hb,hc] <;> omega

theorem positive_witness (vs : List V) (A : V → Bool) (h : 0 < card vs A) :
    ∃ x, A x = true := by
  induction vs with
  | nil => simp [card] at h
  | cons x xs ih =>
    cases ha : A x
    · apply ih
      simpa [card, List.countP_cons, ha] using h
    · exact ⟨x, ha⟩

structure Biclique (vs : List V) (adj : V → V → Bool) (d r : Nat) where
  A : V → Bool
  B : V → Bool
  amax : card vs A ≤ d
  bmax : card vs B ≤ d
  large : 2*d ≤ card vs A + card vs B + 2*r
  disjoint : ∀ x, A x = true → B x = false
  complete : ∀ x y, A x = true → B y = true → adj x y = true

def Meet (A B : V → Bool) : Prop := ∃ x, A x = true ∧ B x = true

def Overlap {vs : List V} {adj : V → V → Bool} {d r : Nat}
    (P Q : Biclique vs adj d r) : Prop := Meet P.A Q.A ∧ Meet P.B Q.B

variable {vs : List V} {adj : V → V → Bool} {d r : Nat}

theorem opposite_union_bound (deg : ∀ x, card vs (adj x) ≤ d)
    (P Q : Biclique vs adj d r) (h : Meet P.A Q.A) : card vs (cup P.B Q.B) ≤ d := by
  obtain ⟨x,hp,hq⟩ := h
  apply Nat.le_trans (card_mono vs (cup P.B Q.B) (adj x) ?_) (deg x)
  intro y hy
  simp [cup] at hy
  exact hy.elim (P.complete x y hp) (Q.complete x y hq)

theorem first_union_bound (sym : ∀ x y, adj x y = adj y x)
    (deg : ∀ x, card vs (adj x) ≤ d)
    (P Q : Biclique vs adj d r) (h : Meet P.B Q.B) : card vs (cup P.A Q.A) ≤ d := by
  obtain ⟨x,hp,hq⟩ := h
  apply Nat.le_trans (card_mono vs (cup P.A Q.A) (adj x) ?_) (deg x)
  intro y hy
  simp [cup] at hy
  rw [sym x y]
  exact hy.elim (fun h => P.complete y x h hp) (fun h => Q.complete y x h hq)

theorem first_meet_forces_overlap (deg : ∀ x, card vs (adj x) ≤ d)
    (hd : 4*r < d) (P Q : Biclique vs adj d r) (h : Meet P.A Q.A) : Overlap P Q := by
  refine ⟨h, ?_⟩
  have hu := opposite_union_bound deg P Q h
  have hi := card_inter_union vs P.B Q.B
  have hp := P.large
  have hq := Q.large
  have hpa := P.amax
  have hqa := Q.amax
  have hpos : 0 < card vs (cap P.B Q.B) := by omega
  obtain ⟨x,hx⟩ := positive_witness vs _ hpos
  exact ⟨x, by simpa [cap] using hx⟩

theorem second_meet_forces_overlap (sym : ∀ x y, adj x y = adj y x)
    (deg : ∀ x, card vs (adj x) ≤ d)
    (hd : 4*r < d) (P Q : Biclique vs adj d r) (h : Meet P.B Q.B) : Overlap P Q := by
  refine ⟨?_, h⟩
  have hu := first_union_bound sym deg P Q h
  have hi := card_inter_union vs P.A Q.A
  have hp := P.large
  have hq := Q.large
  have hpb := P.bmax
  have hqb := Q.bmax
  have hpos : 0 < card vs (cap P.A Q.A) := by omega
  obtain ⟨x,hx⟩ := positive_witness vs _ hpos
  exact ⟨x, by simpa [cap] using hx⟩

theorem overlap_symm (P Q : Biclique vs adj d r) (h : Overlap P Q) : Overlap Q P := by
  rcases h with ⟨⟨x,hx,hx'⟩,⟨y,hy,hy'⟩⟩
  exact ⟨⟨x,hx',hx⟩,⟨y,hy',hy⟩⟩

theorem overlap_trans (sym : ∀ x y, adj x y = adj y x)
    (deg : ∀ x, card vs (adj x) ≤ d)
    (hd : 4*r < d) (P Q R : Biclique vs adj d r)
    (hPQ : Overlap P Q) (hQR : Overlap Q R) : Overlap P R := by
  have aPQ := first_union_bound sym deg P Q hPQ.2
  have aQR := first_union_bound sym deg Q R hQR.2
  have bPQ := opposite_union_bound deg P Q hPQ.1
  have bQR := opposite_union_bound deg Q R hQR.1
  have ta := triple_bound vs P.A Q.A R.A
  have tb := triple_bound vs P.B Q.B R.B
  have p := P.large
  have q := Q.large
  have r' := R.large
  have h : 0 < card vs (cap P.A (cap Q.A R.A)) ∨
      0 < card vs (cap P.B (cap Q.B R.B)) := by omega
  rcases h with h | h
  · obtain ⟨x,hx⟩ := positive_witness vs _ h
    simp [cap] at hx
    exact first_meet_forces_overlap deg hd P R ⟨x,hx.1,hx.2.2⟩
  · obtain ⟨x,hx⟩ := positive_witness vs _ h
    simp [cap] at hx
    exact second_meet_forces_overlap sym deg hd P R ⟨x,hx.1,hx.2.2⟩

def Biclique.flip (sym : ∀ x y, adj x y = adj y x) (P : Biclique vs adj d r) : Biclique vs adj d r where
  A := P.B
  B := P.A
  amax := P.bmax
  bmax := P.amax
  large := by have h := P.large; omega
  disjoint := by intro x h; cases ha : P.A x; rfl; have hd := P.disjoint x ha; simp_all
  complete := by intro x y hx hy; rw [sym x y]; exact P.complete y x hy hx

theorem aligned_disjoint (sym : ∀ x y, adj x y = adj y x)
    (deg : ∀ x, card vs (adj x) ≤ d)
    (hd : 4*r < d) (P Q : Biclique vs adj d r)
    (h : Overlap P Q) : ¬ Meet P.A Q.B := by
  intro hcross
  have hf : Overlap P (Q.flip sym) := first_meet_forces_overlap deg hd P (Q.flip sym) hcross
  have hh := overlap_trans sym deg hd Q P (Q.flip sym) (overlap_symm P Q h) hf
  obtain ⟨x,hx,hy⟩ := hh.1
  have hz := Q.disjoint x hx
  change Q.B x = true at hy
  simp_all

theorem overlap_refl (hd : 4*r < d) (P : Biclique vs adj d r) : Overlap P P := by
  have h := P.large
  have ha := P.amax
  have hb := P.bmax
  have ha' : 0 < card vs P.A := by omega
  have hb' : 0 < card vs P.B := by omega
  obtain ⟨x,hx⟩ := positive_witness vs P.A ha'
  obtain ⟨y,hy⟩ := positive_witness vs P.B hb'
  exact ⟨⟨x,hx,hx⟩,⟨y,hy,hy⟩⟩

def Left (P : Biclique vs adj d r) (x : V) : Prop :=
  ∃ Q : Biclique vs adj d r, Overlap P Q ∧ Q.A x = true

def Right (P : Biclique vs adj d r) (x : V) : Prop :=
  ∃ Q : Biclique vs adj d r, Overlap P Q ∧ Q.B x = true

theorem classes_disjoint (sym : ∀ x y, adj x y = adj y x)
    (deg : ∀ x, card vs (adj x) ≤ d) (hd : 4*r < d)
    (P : Biclique vs adj d r) (x : V) : ¬ (Left P x ∧ Right P x) := by
  rintro ⟨⟨Q,hq,hx⟩,⟨R,hr,hy⟩⟩
  have hov := overlap_trans sym deg hd Q P R (overlap_symm P Q hq) hr
  exact aligned_disjoint sym deg hd Q R hov ⟨x,hx,hy⟩

def EdgeCover : Prop := ∀ x y, adj x y = true →
  ∃ Q : Biclique vs adj d r, Q.A x = true ∧ Q.B y = true

theorem step_left (sym : ∀ x y, adj x y = adj y x)
    (deg : ∀ x, card vs (adj x) ≤ d) (hd : 4*r < d)
    (cover : EdgeCover (vs:=vs) (adj:=adj) (d:=d) (r:=r))
    (P : Biclique vs adj d r) (x y : V) (he : adj x y = true)
    (hx : Left P x) : Right P y := by
  obtain ⟨Q,hq,hx⟩ := hx
  obtain ⟨R,hr,hy⟩ := cover x y he
  have hqr := first_meet_forces_overlap deg hd Q R ⟨x,hx,hr⟩
  exact ⟨R,overlap_trans sym deg hd P Q R hq hqr,hy⟩

theorem step_right (sym : ∀ x y, adj x y = adj y x)
    (deg : ∀ x, card vs (adj x) ≤ d) (hd : 4*r < d)
    (cover : EdgeCover (vs:=vs) (adj:=adj) (d:=d) (r:=r))
    (P : Biclique vs adj d r) (x y : V) (he : adj x y = true)
    (hx : Right P x) : Left P y := by
  obtain ⟨Q,hq,hx⟩ := hx
  obtain ⟨R,hr,hy⟩ := cover y x (by rwa [sym y x])
  have hqr := second_meet_forces_overlap sym deg hd Q R ⟨x,hx,hy⟩
  exact ⟨R,overlap_trans sym deg hd P Q R hq hqr,hr⟩

theorem boundary_arithmetic (d K r : Nat) (h : 2*d = K+1+r)
    (hd : 4*r < d) (h3 : 3*d < 2*K) : 2*K+2 ≤ 4*d ∧ 0 < K-d := by omega

#print axioms card_mono
#print axioms card_inter_union
#print axioms triple_bound
#print axioms positive_witness
#print axioms first_meet_forces_overlap
#print axioms second_meet_forces_overlap
#print axioms overlap_trans
#print axioms aligned_disjoint
#print axioms overlap_refl
#print axioms classes_disjoint
#print axioms step_left
#print axioms step_right
#print axioms boundary_arithmetic
end BicliqueOverlap93
