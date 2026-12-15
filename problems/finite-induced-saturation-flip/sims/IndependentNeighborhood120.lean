import Std

namespace IndependentNeighborhood120

/-- Boolean subsets of a finite enumerated universe. The cardinal counts
multiplicity in the list, so no classical finite-set library is needed. -/
abbrev Subset (V : Type) := V → Bool

def card {V : Type} (L : List V) (P : Subset V) : Nat := (L.filter P).length

def cap {V : Type} (P Q : Subset V) : Subset V := fun x => P x && Q x

def cup {V : Type} (P Q : Subset V) : Subset V := fun x => P x || Q x

def diff {V : Type} (P Q : Subset V) : Subset V := fun x => P x && !(Q x)

def univ {V : Type} : Subset V := fun _ => true

def outside {V : Type} (P : Subset V) : Subset V := fun x => !(P x)

/-- Cardinality lemmas on the literal finite list. -/
theorem card_mono {V : Type} (L : List V) (P Q : Subset V)
    (h : ∀ x ∈ L, P x = true → Q x = true) : card L P ≤ card L Q := by
  induction L with
  | nil => simp [card]
  | cons a L ih =>
    have ht : ∀ x ∈ L, P x = true → Q x = true := by
      intro x hx hp
      exact h x (List.mem_cons_of_mem _ hx) hp
    have hb := ih ht
    have ha := h a (by simp)
    cases hp : P a <;> cases hq : Q a <;>
      simp_all [card] <;> omega

theorem card_union_inter {V : Type} (L : List V) (P Q : Subset V) :
    card L (cup P Q) + card L (cap P Q) = card L P + card L Q := by
  induction L with
  | nil => simp [card]
  | cons a L ih =>
    cases hp : P a <;> cases hq : Q a <;>
      simp [card, cup, cap, hp, hq] at * <;> omega

theorem card_diff_add_inter {V : Type} (L : List V) (P Q : Subset V) :
    card L (diff P Q) + card L (cap P Q) = card L P := by
  induction L with
  | nil => simp [card]
  | cons a L ih =>
    cases hp : P a <;> cases hq : Q a <;>
      simp [card, diff, cap, hp, hq] at * <;> omega

theorem card_disjoint_union {V : Type} (L : List V) (P Q : Subset V)
    (h : ∀ x ∈ L, P x = true → Q x = false) :
    card L (cup P Q) = card L P + card L Q := by
  induction L with
  | nil => simp [card]
  | cons a L ih =>
    have ht : ∀ x ∈ L, P x = true → Q x = false := by
      intro x hx hp
      exact h x (List.mem_cons_of_mem _ hx) hp
    have hb := ih ht
    have ha := h a (by simp)
    cases hp : P a <;> cases hq : Q a <;>
      simp_all [card, cup] <;> omega

theorem card_outside {V : Type} (L : List V) (P : Subset V) :
    card L P + card L (outside P) = L.length := by
  induction L with
  | nil => simp [card]
  | cons a L ih => cases hp : P a <;>
    simp [card, outside, hp] at * <;> omega

theorem card_pos_mem {V : Type} (L : List V) (P : Subset V) (h : 0 < card L P) :
    ∃ x ∈ L, P x = true := by
  induction L with
  | nil => simp [card] at h
  | cons a L ih =>
    cases hp : P a
    · have h' : 0 < card L P := by simpa [card, hp] using h
      obtain ⟨x, hx, hx'⟩ := ih h'
      exact ⟨x, List.mem_cons_of_mem _ hx, hx'⟩
    · exact ⟨a, by simp, hp⟩

/-- Independent means that every pair of selected vertices is a nonedge. -/
def Independent {V : Type} (L : List V) (R : V → V → Bool) (P : Subset V) : Prop :=
    ∀ x ∈ L, ∀ y ∈ L, P x = true → P y = true → R x y = false

def nb {V : Type} (L : List V) (R : V → V → Bool) (P : Subset V) : Subset V :=
    fun v => L.any (fun w => P w && R w v)

def nbIn {V : Type} (L : List V) (R : V → V → Bool) (I P : Subset V) : Subset V :=
    cap I (nb L R P)

/-- Neighbor membership is exactly an existential over the universe. -/
theorem nb_true {V : Type} (L : List V) (R : V → V → Bool) (P : Subset V) (v : V) :
    nb L R P v = true ↔ ∃ w ∈ L, P w = true ∧ R w v = true := by
  simp [nb, List.any_eq_true]

theorem nb_false {V : Type} (L : List V) (R : V → V → Bool) (P : Subset V) (v : V)
    (h : nb L R P v = false) (w : V) (hw : w ∈ L) (hp : P w = true) : R w v = false := by
  cases hr : R w v
  · rfl
  · have hh := (nb_true L R P v).mpr ⟨w, hw, hp, hr⟩
    rw [h] at hh
    contradiction

theorem cap_independent {V : Type} (L : List V) (R : V → V → Bool) (P Q : Subset V)
    (h : Independent L R P) : Independent L R (cap P Q) := by
  intro x hx y hy hxp hyp
  exact h x hx y hy (by simpa [cap] using (Bool.and_eq_true_iff.mp hxp).1)
    (by simpa [cap] using (Bool.and_eq_true_iff.mp hyp).1)

theorem diff_independent {V : Type} (L : List V) (R : V → V → Bool) (P Q : Subset V)
    (h : Independent L R P) : Independent L R (diff P Q) := by
  intro x hx y hy hxp hyp
  exact h x hx y hy (Bool.and_eq_true_iff.mp hxp).1 (Bool.and_eq_true_iff.mp hyp).1

/-- Replace all neighbors in a maximum independent set by an independent
outside set. The replacement cannot have greater cardinality. -/
theorem maximum_neighbor_lower {V : Type} (L : List V) (R : V → V → Bool) (I U : Subset V)
    (sym : ∀ x y, R x y = R y x)
    (hI : Independent L R I) (hU : Independent L R U)
    (hOut : ∀ x ∈ L, U x = true → I x = false)
    (hMax : ∀ J : Subset V, Independent L R J → card L J ≤ card L I) :
    card L U ≤ card L (nbIn L R I U) := by
  let P := diff I (nb L R U)
  have hP : Independent L R P := diff_independent L R I _ hI
  have hDisj : ∀ x ∈ L, U x = true → P x = false := by
    intro x hx hu
    simp [P, diff, hOut x hx hu]
  have hCross : ∀ x ∈ L, ∀ y ∈ L, U x = true → P y = true → R x y = false := by
    intro x hx y _ hu hp
    have hn : nb L R U y = false := by
      simpa [P, diff] using (Bool.and_eq_true_iff.mp hp).2
    exact nb_false L R U y hn x hx hu
  have hUP : Independent L R (cup U P) := by
    intro x hx y hy hxp hyp
    rcases Bool.or_eq_true_iff.mp hxp with hu | hp <;>
      rcases Bool.or_eq_true_iff.mp hyp with hv | hq
    · exact hU x hx y hy hu hv
    · exact hCross x hx y hy hu hq
    · rw [sym x y]
      exact hCross y hy x hx hv hp
    · exact hP x hx y hy hp hq
  have hm := hMax _ hUP
  have hadd := card_disjoint_union L U P hDisj
  have hsub := card_diff_add_inter L I (nb L R U)
  change card L P + card L (nbIn L R I U) = card L I at hsub
  omega

/-- A q-element independent witness has at most its allowed deficit in the
neighborhood of its outside part. -/
theorem witness_neighbor_upper {V : Type} (L : List V) (R : V → V → Bool)
    (I J : Subset V) (q : Nat) (hq : q ≤ card L J)
    (hJ : Independent L R J) :
    card L (nbIn L R I (diff J I)) + q ≤ card L I + card L (diff J I) := by
  let U := diff J I
  have hs : ∀ x ∈ L, cap J I x = true → diff I (nb L R U) x = true := by
    intro x hx hxi
    have hj : J x = true := (Bool.and_eq_true_iff.mp hxi).1
    have hi : I x = true := (Bool.and_eq_true_iff.mp hxi).2
    have hn : nb L R U x = false := by
      cases hh : nb L R U x
      · rfl
      · obtain ⟨w, hw, huw, hr⟩ := (nb_true L R U x).mp hh
        have hjw : J w = true := (Bool.and_eq_true_iff.mp huw).1
        rw [hJ w hw x hx hjw hj] at hr
        contradiction
    simp [diff, hi, hn]
  have hmono := card_mono L (cap J I) (diff I (nb L R U)) hs
  have h1 := card_diff_add_inter L J I
  change card L U + card L (cap J I) = card L J at h1
  have h2 := card_diff_add_inter L I (nb L R U)
  change card L (diff I (nb L R U)) + card L (nbIn L R I U) = card L I at h2
  change card L (nbIn L R I U) + q ≤ card L I + card L U
  omega

/-- Two allowed outside witnesses cannot cover a maximum independent set if
the universe is smaller than twice the witness size. -/
theorem twoWitnessesMiss {V : Type} (L : List V) (R : V → V → Bool)
    (I J K : Subset V) (q : Nat)
    (sym : ∀ x y, R x y = R y x) (hI : Independent L R I)
    (hMax : ∀ P : Subset V, Independent L R P → card L P ≤ card L I)
    (hJ : Independent L R J) (hK : Independent L R K)
    (hqJ : q ≤ card L J) (hqK : q ≤ card L K) (hn : L.length < 2*q) :
    ∃ x ∈ L, I x = true ∧ nb L R (cup (diff J I) (diff K I)) x = false := by
  classical
  let U := diff J I
  let W := diff K I
  let A := nbIn L R I U
  let B := nbIn L R I W
  by_cases hnone : ∃ x ∈ L, I x = true ∧ nb L R (cup U W) x = false
  · exact hnone
  exfalso
  have hUnion : card L I ≤ card L (cup A B) := by
    apply card_mono L I
    intro x hx hi
    have hu : nb L R (cup U W) x = true := by
      cases hh : nb L R (cup U W) x
      · exact False.elim (hnone ⟨x, hx, hi, hh⟩)
      · rfl
    obtain ⟨w, hw, huw, hr⟩ := (nb_true L R _ x).mp hu
    rcases Bool.or_eq_true_iff.mp huw with hu | hw'
    · have hnu := (nb_true L R U x).mpr ⟨w, hw, hu, hr⟩
      simp [cup, A, nbIn, cap, hi, hnu]
    · have hnw := (nb_true L R W x).mpr ⟨w, hw, hw', hr⟩
      simp [cup, B, nbIn, cap, hi, hnw]
  have hInter : card L (nbIn L R I (cap U W)) ≤ card L (cap A B) := by
    apply card_mono L
    intro x _ hx
    have hi : I x = true := (Bool.and_eq_true_iff.mp hx).1
    obtain ⟨w, hw, huw, hr⟩ := (nb_true L R _ x).mp (Bool.and_eq_true_iff.mp hx).2
    have hu : U w = true := (Bool.and_eq_true_iff.mp huw).1
    have hw' : W w = true := (Bool.and_eq_true_iff.mp huw).2
    have hnu := (nb_true L R U x).mpr ⟨w, hw, hu, hr⟩
    have hnw := (nb_true L R W x).mpr ⟨w, hw, hw', hr⟩
    simp [cap, A, B, nbIn, hi, hnu, hnw]
  have hOutside : ∀ x ∈ L, cap U W x = true → I x = false := by
    intro x _ hx
    have hu : U x = true := (Bool.and_eq_true_iff.mp hx).1
    simpa [U, diff] using (Bool.and_eq_true_iff.mp hu).2
  have hLower := maximum_neighbor_lower L R I (cap U W) sym hI
    (cap_independent L R U W (diff_independent L R J I hJ)) hOutside hMax
  have hUpperA := witness_neighbor_upper L R I J q hqJ hJ
  have hUpperB := witness_neighbor_upper L R I K q hqK hK
  change card L A + q ≤ card L I + card L U at hUpperA
  change card L B + q ≤ card L I + card L W at hUpperB
  have hSize : card L (cup U W) ≤ card L (outside I) := by
    apply card_mono L
    intro x _ hx
    rcases Bool.or_eq_true_iff.mp hx with hu | hw
    · exact (Bool.and_eq_true_iff.mp hu).2
    · exact (Bool.and_eq_true_iff.mp hw).2
  have hComplement := card_outside L I
  have hSum1 := card_union_inter L A B
  have hSum2 := card_union_inter L U W
  omega

/-- Large independent witnesses cannot each supply q/3 neighbors of every
vertex of a maximum independent set in a universe of size < 2q.
This theorem is on literal finite graphs (represented by their adjacency
function and enumerating list), not an assumed cardinality axiom system. -/
theorem independentNeighborhoodObstruction {V : Type} (L : List V)
    (R : V → V → Bool) (I : Subset V) (q r : Nat)
    (sym : ∀ x y, R x y = R y x)
    (hI : Independent L R I)
    (hMax : ∀ P : Subset V, Independent L R P → card L P ≤ card L I)
    (hq : 0 < q) (hqI : q ≤ card L I) (hr : q ≤ 3*r)
    (hn : L.length < 2*q)
    (hWitness : ∀ x ∈ L, I x = true → ∃ J : Subset V,
      Independent L R J ∧ q ≤ card L J ∧
      r ≤ card L (fun v => J v && R v x)) : False := by
  classical
  obtain ⟨x, hx, hxi⟩ := card_pos_mem L I (by omega)
  obtain ⟨J, hJ, hqJ, hrJ⟩ := hWitness x hx hxi
  obtain ⟨y, hy, hyi, hyMiss⟩ := twoWitnessesMiss L R I J J q sym hI hMax hJ hJ hqJ hqJ hn
  obtain ⟨K, hK, hqK, hrK⟩ := hWitness y hy hyi
  obtain ⟨z, hz, hzi, hzMiss⟩ := twoWitnessesMiss L R I J K q sym hI hMax hJ hK hqJ hqK hn
  obtain ⟨M, hM, hqM, hrM⟩ := hWitness z hz hzi
  let U := diff J I
  let W := diff K I
  let T := diff M I
  have hU : r ≤ card L U := by
    apply Nat.le_trans hrJ
    apply card_mono L
    intro v hv h
    have hj : J v = true := (Bool.and_eq_true_iff.mp h).1
    have he : R v x = true := (Bool.and_eq_true_iff.mp h).2
    have hi : I v = false := by
      cases hh : I v
      · rfl
      · rw [hI v hv x hx hh hxi] at he
        contradiction
    simp [U, diff, hj, hi]
  have hW : r ≤ card L (diff W U) := by
    apply Nat.le_trans hrK
    apply card_mono L
    intro v hv h
    have hk : K v = true := (Bool.and_eq_true_iff.mp h).1
    have he : R v y = true := (Bool.and_eq_true_iff.mp h).2
    have hi : I v = false := by
      cases hh : I v
      · rfl
      · rw [hI v hv y hy hh hyi] at he
        contradiction
    have hu : U v = false := by
      cases hh : U v
      · rfl
      · have hb : cup U U v = true := by simp [cup, hh]
        have hbad := nb_false L R (cup U U) y hyMiss v hv hb
        rw [he] at hbad
        contradiction
    simp [W, diff, hk, hi, hu]
  have hT : r ≤ card L (diff T (cup U W)) := by
    apply Nat.le_trans hrM
    apply card_mono L
    intro v hv h
    have hm : M v = true := (Bool.and_eq_true_iff.mp h).1
    have he : R v z = true := (Bool.and_eq_true_iff.mp h).2
    have hi : I v = false := by
      cases hh : I v
      · rfl
      · rw [hI v hv z hz hh hzi] at he
        contradiction
    have hu : cup U W v = false := by
      cases hh : cup U W v
      · rfl
      · have hbad := nb_false L R (cup U W) z hzMiss v hv hh
        rw [he] at hbad
        contradiction
    simp [T, diff, hm, hi, hu]
  have h2 := card_union_inter L U W
  have h2' := card_diff_add_inter L W U
  have hSwap : card L (cap W U) = card L (cap U W) := by
    apply Nat.le_antisymm <;> apply card_mono L <;> intro v _ hv <;>
      simpa [cap, Bool.and_comm] using hv
  have h3 := card_union_inter L (cup U W) T
  have h3' := card_diff_add_inter L T (cup U W)
  have hSwap' : card L (cap T (cup U W)) = card L (cap (cup U W) T) := by
    apply Nat.le_antisymm <;> apply card_mono L <;> intro v _ hv <;>
      simpa [cap, Bool.and_comm] using hv
  have hSize : card L (cup (cup U W) T) ≤ card L (outside I) := by
    apply card_mono L
    intro v _ hv
    rcases Bool.or_eq_true_iff.mp hv with huv | ht
    · rcases Bool.or_eq_true_iff.mp huv with hu | hw
      · exact (Bool.and_eq_true_iff.mp hu).2
      · exact (Bool.and_eq_true_iff.mp hw).2
    · exact (Bool.and_eq_true_iff.mp ht).2
  have hComplement := card_outside L I
  omega

#print axioms maximum_neighbor_lower
#print axioms witness_neighbor_upper
#print axioms twoWitnessesMiss
#print axioms independentNeighborhoodObstruction

end IndependentNeighborhood120
