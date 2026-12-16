import UniformMultiplicityGeometry32
import UniformMultiplicityCount32

set_option maxHeartbeats 0
set_option maxRecDepth 100000
namespace UniformMultiplicity32

variable {α ι : Type} {bad : α → α → α → Prop}

/-- A forbidden unordered triple is invariant under choosing its three
    distinct members in any order. -/
theorem bad_of_members (P : Packing bad) {a b c x y z : α}
    (H : bad a b c) (xy : x ≠ y) (xz : x ≠ z) (yz : y ≠ z)
    (hx : In3 x a b c) (hy : In3 y a b c) (hz : In3 z a b c) : bad x y z := by
  have h1 := P.swap _ _ _ H
  have h2 := P.rotate _ _ _ H
  have h3 := P.rotate _ _ _ h2
  have h4 := P.swap _ _ _ h2
  have h5 := P.swap _ _ _ h3
  unfold In3 at hx hy hz
  grind

/-- A membership-level row model; row order is immaterial. The forbidden
    triangle has distinct labels outside the distinguished donor label. -/
def TripleRow (X : ι → α → Prop) (i : ι) (x y z : α) : Prop :=
  ∀ a, X i a ↔ In3 a x y z

def TriangleAt (X : ι → α → Prop) (rows : List ι)
    (bad : α → α → α → Prop) (x r s z : α) : Prop :=
  bad r s z ∧ ¬In3 x r s z ∧
  ∀ i ∈ rows, X i x → ∀ a, X i a → a ≠ x → In3 a r s z

def Triangular (X : ι → α → Prop) (rows : List ι)
    (bad : α → α → α → Prop) (x : α) : Prop :=
  ∃ r s z, TriangleAt X rows bad x r s z

/-- Central auxiliary y of x has two different donor triples x,y,r and
    x,y,s, and the forbidden triangle y,r,s. -/
def Central (X : ι → α → Prop) (rows : List ι)
    (bad : α → α → α → Prop) (x y : α) : Prop :=
  ∃ r s i j, i ∈ rows ∧ j ∈ rows ∧ x ≠ y ∧ x ≠ r ∧ x ≠ s ∧
    bad r s y ∧ TripleRow X i x y r ∧ TripleRow X j x y s

/-- A central auxiliary cannot itself have a forbidden donor triangle,
    even if its multiplicity is not maximal. -/
theorem central_not_triangular (P : Packing bad) (X : ι → α → Prop)
    (rows : List ι) (x y : α) (h : Central X rows bad x y) :
    ¬Triangular X rows bad y := by
  rintro ⟨a,b,c,H,_,donors⟩
  obtain ⟨r,s,i,j,hi,hj,xy,xr,xs,F,Ti,Tj⟩ := h
  have hyi : X i y := (Ti y).mpr (Or.inr (Or.inl rfl))
  have hyj : X j y := (Tj y).mpr (Or.inr (Or.inl rfl))
  have hx : In3 x a b c := donors i hi hyi x ((Ti x).mpr (Or.inl rfl)) xy
  have hr : In3 r a b c := donors i hi hyi r ((Ti r).mpr (Or.inr (Or.inr rfl))) (P.distinct _ _ _ F).2.1
  have hs : In3 s a b c := donors j hj hyj s ((Tj s).mpr (Or.inr (Or.inr rfl))) (P.distinct _ _ _ F).2.2
  have G := bad_of_members P H (P.distinct _ _ _ F).1 xr.symm xs.symm hr hs hx
  exact xy (P.unique _ _ _ _ G F)

/-- If y occurs only with x, then central y cannot serve another label:
    its two donor rows would both have the same third label x. -/
theorem full_central_private (P : Packing bad) (X : ι → α → Prop)
    (rows : List ι) (x x' y : α) (xx' : x ≠ x') (xy : x ≠ y)
    (sub : ∀ i ∈ rows, X i y → X i x)
    (h : Central X rows bad x' y) : False := by
  obtain ⟨r,s,i,j,hi,hj,_,_,_,F,Ti,Tj⟩ := h
  have hyi : X i y := (Ti y).mpr (Or.inr (Or.inl rfl))
  have hyj : X j y := (Tj y).mpr (Or.inr (Or.inl rfl))
  have hxi := (Ti x).mp (sub i hi hyi)
  have hxj := (Tj x).mp (sub j hj hyj)
  have hr : x = r := by
    rcases hxi with h | h | h
    · exact False.elim (xx' h)
    · exact False.elim (xy h)
    · exact h
  have hs : x = s := by
    rcases hxj with h | h | h
    · exact False.elim (xx' h)
    · exact False.elim (xy h)
    · exact h
  exact (P.distinct _ _ _ F).1 (hr.symm.trans hs)

def MaxTriShape (X : ι → α → Prop) (rows : List ι)
    (bad : α → α → α → Prop) (x : α) : Prop :=
  (∀ i ∈ rows, X i x → ∀ a, X i a → a ≠ x → Central X rows bad x a) ∨
  ∃ y, Central X rows bad x y ∧ (∀ i ∈ rows, X i x ↔ X i y)

theorem central_distinct {X : ι → α → Prop} {rows : List ι} {x y : α}
    (h : Central X rows bad x y) : x ≠ y := by
  obtain ⟨_,_,_,_,_,_,h,_,_,_,_,_⟩ := h
  exact h

/-- The two regular triangular shapes force disjoint donor holder sets.
    Uses the literal three-slot row length, not an incidence axiom. -/
theorem regular_triangles_disjoint (P : Packing bad) [DecidableEq α]
    (rows : List ι) (X : ι → List α) (x z : α) (xz : x ≠ z)
    (tx : Triangular (fun i a => a ∈ X i) rows bad x)
    (tz : Triangular (fun i a => a ∈ X i) rows bad z)
    (sx : MaxTriShape (fun i a => a ∈ X i) rows bad x)
    (sz : MaxTriShape (fun i a => a ∈ X i) rows bad z)
    (i : ι) (hi : i ∈ rows) (len : (X i).length = 3)
    (hx : x ∈ X i) (hz : z ∈ X i) : False := by
  rcases sx with all | ⟨y,cy,hy⟩
  · exact central_not_triangular P _ rows x z (all i hi hx z hz xz.symm) tz
  rcases sz with all | ⟨w,cw,hw⟩
  · exact central_not_triangular P _ rows z x (all i hi hz x hx xz) tx
  have xy := central_distinct cy
  have zw := central_distinct cw
  have zy : z ≠ y := by
    intro eq
    subst z
    exact central_not_triangular P _ rows x y cy tz
  have xw : x ≠ w := by
    intro eq
    subst x
    exact central_not_triangular P _ rows z w cw tx
  have eyw : y = w := by
    apply Classical.byContradiction
    intro yw
    have nd : ([x,z,y,w] : List α).Nodup := by simp [xz,xy,xw,zy,zw,yw]
    have sub : ([x,z,y,w] : List α) ⊆ X i := by
      intro a ha
      simp only [List.mem_cons, List.not_mem_nil, or_false] at ha
      rcases ha with h | h | h | h
      · simpa [h] using hx
      · simpa [h] using hz
      · simpa [h] using (hy i hi).mp hx
      · simpa [h] using (hw i hi).mp hz
    have l := nd.length_le_of_subset sub
    simp [len] at l
  subst w
  exact full_central_private P _ rows x z y xz xy (fun j hj h => (hy j hj).mpr h) cw

/-- Stronger capacity than two residual slots: if a list of distinct
    special labels has pairwise disjoint source holder sets, each row can
    charge at most one special occurrence, including in an auxiliary donor. -/
theorem one_special_row {α : Type} [DecidableEq α] (special R : List α)
    (nd : special.Nodup)
    (disj : ∀ x ∈ special, ∀ z ∈ special, x ∈ R → z ∈ R → x = z) :
    slots special R ≤ 1 := by
  have h := total_indicator_filter special (fun x => decide (x ∈ R))
  simp [indicator] at h
  unfold slots
  simp only [indicator]
  rw [h]
  cases he : special.filter (fun x => decide (x ∈ R)) with
  | nil => simp
  | cons a rest =>
    cases rest with
    | nil => simp
    | cons b tail =>
      have hn := nd.filter (fun x => decide (x ∈ R))
      rw [he] at hn
      have ha : a ∈ special.filter (fun x => decide (x ∈ R)) := by simp [he]
      have hb : b ∈ special.filter (fun x => decide (x ∈ R)) := by simp [he]
      have ea := List.mem_filter.mp ha
      have eb := List.mem_filter.mp hb
      have eq := disj a ea.1 b eb.1 (of_decide_eq_true ea.2) (of_decide_eq_true eb.2)
      subst b
      simp at hn

theorem one_special_codoner_capacity {α ι : Type} [DecidableEq α]
    (rows : List ι) (X : ι → List α) (special : List α) (y : α)
    (nd : special.Nodup)
    (disj : ∀ i ∈ rows, ∀ x ∈ special, ∀ z ∈ special,
      x ∈ X i → z ∈ X i → x = z) :
    total special (fun x => coocc rows X x y) ≤ occ rows X y := by
  unfold coocc occ
  rw [← total_comm]
  apply total_le
  intro i hi
  by_cases hy : y ∈ X i
  · have eq : total special (fun x => indicator (x ∈ X i ∧ y ∈ X i)) = slots special (X i) := by
      unfold slots
      apply Nat.le_antisymm <;> apply total_le <;> intro x hx <;> simp [indicator, hy]
    rw [eq]
    simpa [indicator, hy] using one_special_row special (X i) nd (disj i hi)
  · simp [indicator, hy, total_const]

/-- All regular triangular labels: m times one or two central incidences.
    Count each regular auxiliary target slot only once; low special and
    low auxiliary labels are disjoint. -/
theorem dominant_bounds (M L Laux jR jL A r2 r3 s : Nat)
    (low : jL + Laux ≤ L)
    (special : 2*jR ≤ M*s)
    (ssub : s ≤ r2+r3)
    (demand : M*(r2+2*r3) ≤ A+Laux)
    (capacity : A+2*jR+jL ≤ 3*(jR+jL)) :
    jR ≤ 2*jL+Laux ∧ jR+jL ≤ 3*L ∧
      M*(r2+2*r3) ≤ jR+2*jL+Laux ∧ M*(r2+2*r3) ≤ 4*L := by
  have hs : s ≤ r2+2*r3 := by omega
  have hmul := Nat.mul_le_mul_left M hs
  omega

/-- M>=2L, L>0: all three-pair types disappear, and at most two
    two-pair types remain. If M>2L, even these disappear because a full
    auxiliary consumes M distinct noncommon target holders. -/
theorem dominant_cases (M L Laux jR jL A r2 r3 s : Nat)
    (pos : 0 < L) (dom : 2*L ≤ M)
    (low : jL + Laux ≤ L) (special : 2*jR ≤ M*s)
    (ssub : s ≤ r2+r3)
    (demand : M*(r2+2*r3) ≤ A+Laux)
    (capacity : A+2*jR+jL ≤ 3*(jR+jL))
    (full : 0 < r2 → M ≤ jR+jL) :
    r3 = 0 ∧ r2 ≤ 2 ∧ (2*L < M → r2 = 0) := by
  obtain ⟨_,_,sharp,bound⟩ := dominant_bounds M L Laux jR jL A r2 r3 s low special ssub demand capacity
  have n : r2+2*r3 ≤ 2 := by
    apply Classical.byContradiction
    intro hn
    have h : 3 ≤ r2+2*r3 := by omega
    have hm := Nat.mul_le_mul_left M h
    omega
  have h3 : r3 = 0 := by
    apply Classical.byContradiction
    intro h3
    have er : r3 = 1 ∧ r2 = 0 := by omega
    have hs : s ≤ 1 := by omega
    have hm := Nat.mul_le_mul_left M hs
    have e : r2+2*r3 = 2 := by omega
    rw [e] at sharp
    omega
  refine ⟨h3, by omega, ?_⟩
  intro strict
  apply Classical.byContradiction
  intro hn
  have hm : r2+2*r3 ≤ 1 := by
    apply Classical.byContradiction
    intro h
    have h' : 2 ≤ r2+2*r3 := by omega
    have hmul := Nat.mul_le_mul_left M h'
    omega
  have hs : s ≤ 1 := by omega
  have hmul := Nat.mul_le_mul_left M hs
  have hf := full (by omega)
  omega

theorem equality_one_triangle (L Laux jR jL A s : Nat)
    (low : jL+Laux ≤ L) (special : 2*jR ≤ (2*L)*s) (ssub : s ≤ 1)
    (full : 2*L ≤ jR+jL) (_demand : 2*L ≤ A+Laux)
    (_capacity : A+2*jR+jL ≤ 3*(jR+jL)) :
    jR = L ∧ jL = L ∧ Laux = 0 := by
  have hm := Nat.mul_le_mul_left (2*L) ssub
  omega

theorem equality_two_triangles (L Laux jR jL A s : Nat)
    (low : jL+Laux ≤ L) (special : 2*jR ≤ (2*L)*s) (ssub : s ≤ 2)
    (demand : 4*L ≤ A+Laux)
    (capacity : A+2*jR+jL ≤ 3*(jR+jL)) :
    jR = 2*L ∧ jL = L ∧ Laux = 0 ∧ A = 4*L := by
  have hm := Nat.mul_le_mul_left (2*L) ssub
  omega

/-- In a singleton-blocker class, regular targets have at least M-J
    common holders. If fewer than three associated regular labels, every
    assigned row needs a low slot. Those slots outside J are at most L-J. -/
theorem group_at_least_three (M L J c : Nat)
    (pos : 0 < L) (dom : 2*L ≤ M) (holder : M ≤ c+J)
    (low : c+J ≤ L) : False := by omega

/-- Four associated regular labels force exactly the extremal case. -/
theorem group_four_equality (M L J c n loss : Nat)
    (pos : 0 < L) (dom : 2*L ≤ M) (j : J ≤ L)
    (cc : c ≤ M) (nn : 4 ≤ n)
    (lossCap : loss ≤ 2*J) (cap : M*n ≤ 3*c+loss) :
    n = 4 ∧ M = 2*L ∧ J = L ∧ c = M ∧ loss = 2*L := by
  have h := Nat.mul_le_mul_left M nn
  have e : M = 2*L ∧ J = L ∧ c = M ∧ loss = 2*L := by omega
  have en : n = 4 := by
    apply Classical.byContradiction
    intro hn
    have h5 : 5 ≤ n := by omega
    have hm := Nat.mul_le_mul_left M h5
    omega
  exact ⟨en,e⟩

/-- A source row containing two labels from the exceptional four-label
    target group would have to contain the common blocker u as its filler.
    A disjoint three-label target drawn from those four labels is then
    impossible. This is the literal pigeonhole argument, not clone counts. -/
theorem four_group_no_two (P : Packing bad) [DecidableEq α]
    (p : List α) (Y : List α) (x y w u : α)
    (_nd : p.Nodup) (plen : p.length = 4)
    (yn : Y.Nodup) (yl : Y.length = 3) (ysub : Y ⊆ p)
    (hx : x ∈ p) (hy : y ∈ p) (xy : x ≠ y)
    (ux : u ≠ x) (uy : u ≠ y)
    (rx : Reject bad y w u) (ry : Reject bad x w u)
    (wrong : w = u → x ∉ Y ∧ y ∉ Y) : False := by
  have eq := grouped_common_blocker P xy ux uy rx ry
  obtain ⟨nx,ny⟩ := wrong eq.symm
  have sub : Y ⊆ (p.erase x).erase y := by
    intro a ha
    have ax : a ≠ x := fun e => nx (e ▸ ha)
    have ay : a ≠ y := fun e => ny (e ▸ ha)
    simp [List.mem_erase_of_ne ax, List.mem_erase_of_ne ay, ysub ha]
  have l := yn.length_le_of_subset sub
  have hp : y ∈ p.erase x := by simpa [List.mem_erase_of_ne xy.symm] using hy
  simp [hp,hx,plen,yl] at l

/-- Genuine rejection of a blocker makes every distinct noncolliding
    replacement legal at that retained pair. -/
theorem genuine_reject_frees (P : Packing bad) {p q u a : α}
    (H : bad p q u) (au : a ≠ u) (ap : a ≠ p) (aq : a ≠ q) :
    ¬Reject bad p q a := by
  rintro (h | h | h)
  · exact ap h
  · exact aq h
  · exact au (P.unique _ _ _ _ h H)

/-- A pure triple group has 3M target incidences. At most two incidences
    of the group occur in each low-containing row. With M>=2L, the pure
    part has strictly more rows than ALL low-containing source rows. -/
theorem pure_group_intersection (M L pure dirty : Nat)
    (pos : 0 < L) (dom : 2*L ≤ M) (d : dirty ≤ L)
    (count : 3*M ≤ 3*pure+2*dirty) : L < pure := by omega

#print axioms bad_of_members
#print axioms central_not_triangular
#print axioms full_central_private
#print axioms regular_triangles_disjoint
#print axioms one_special_row
#print axioms one_special_codoner_capacity
#print axioms dominant_bounds
#print axioms dominant_cases
#print axioms equality_one_triangle
#print axioms equality_two_triangles
#print axioms group_at_least_three
#print axioms group_four_equality
#print axioms four_group_no_two
#print axioms genuine_reject_frees
#print axioms pure_group_intersection

end UniformMultiplicity32
