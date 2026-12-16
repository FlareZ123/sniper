import IndependentNeighborhood120

namespace NeighborhoodDeficitCritic
open IndependentNeighborhood120

-- All cardinalities are on the literal finite enumerating list. The only
-- imported facts are the set/graph lemmas of A120's pinned Lean source.
theorem equal_card_subset {V : Type} (L : List V) (P Q : Subset V)
    (hPQ : ∀ x ∈ L, P x = true → Q x = true)
    (he : card L P = card L Q) : ∀ x ∈ L, Q x = true → P x = true := by
  induction L with
  | nil => simp
  | cons a L ih =>
    have ht : ∀ x ∈ L, P x = true → Q x = true := by
      intro x hx hp
      exact hPQ x (List.mem_cons_of_mem _ hx) hp
    have hm := card_mono L P Q ht
    have ha := hPQ a (by simp)
    cases hp : P a <;> cases hq : Q a <;> simp [card, hp, hq] at he ha hm <;>
      try omega
    all_goals
      have he' : card L P = card L Q := by simp [card]; omega
      intro x hx hqx
      rcases List.mem_cons.mp hx with rfl | hx'
      · simp_all
      · exact ih ht he' x hx' hqx

theorem card_positive_of_mem {V : Type} (L : List V) (P : Subset V)
    (w : V) (hw : w ∈ L) (hp : P w = true) : 0 < card L P := by
  induction L with
  | nil => simp at hw
  | cons a L ih =>
    rcases List.mem_cons.mp hw with rfl | hw'
    · simp [card, hp]
    · have ht := ih hw'
      cases ha : P a <;> simp [card, ha] at * <;> omega

theorem cap_comm_card {V : Type} (L : List V) (P Q : Subset V) :
    card L (cap P Q) = card L (cap Q P) := by
  apply Nat.le_antisymm <;> apply card_mono L <;> intro x _ hx <;>
    simpa [cap, Bool.and_comm] using hx

theorem union_diff_card {V : Type} (L : List V) (P Q : Subset V) :
    card L (cup P Q) = card L P + card L (diff Q P) := by
  have h1 := card_union_inter L P Q
  have h2 := card_diff_add_inter L Q P
  have h3 := cap_comm_card L P Q
  omega

theorem twoWitnessBound {V : Type} (L : List V) (R : V → V → Bool)
    (I J K : Subset V) (q : Nat)
    (sym : ∀ x y, R x y = R y x) (hI : Independent L R I)
    (hMax : ∀ P : Subset V, Independent L R P → card L P ≤ card L I)
    (hJ : Independent L R J) (hK : Independent L R K)
    (hqJ : q ≤ card L J) (hqK : q ≤ card L K) :
    card L (nbIn L R I (cup (diff J I) (diff K I))) + 2*q ≤
      2*card L I + card L (cup (diff J I) (diff K I)) := by
  let U := diff J I
  let W := diff K I
  let A := nbIn L R I U
  let B := nbIn L R I W
  have hUnion : card L (nbIn L R I (cup U W)) ≤ card L (cup A B) := by
    apply card_mono L
    intro x _ hx
    have hi : I x = true := (Bool.and_eq_true_iff.mp hx).1
    obtain ⟨w, hw, huw, hr⟩ := (nb_true L R _ x).mp (Bool.and_eq_true_iff.mp hx).2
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
  have hSum1 := card_union_inter L A B
  have hSum2 := card_union_inter L U W
  change card L (nbIn L R I (cup U W)) + 2*q ≤ 2*card L I + card L (cup U W)
  omega

theorem fresh_neighbors {V : Type} (L : List V) (R : V → V → Bool)
    (I J P : Subset V) (v : V) (r : Nat) (hv : v ∈ L) (hi : I v = true)
    (hI : Independent L R I) (hr : r ≤ card L (fun w => J w && R w v))
    (hmiss : nb L R P v = false) : r ≤ card L (diff (diff J I) P) := by
  apply Nat.le_trans hr
  apply card_mono L
  intro w hw h
  have hj : J w = true := (Bool.and_eq_true_iff.mp h).1
  have he : R w v = true := (Bool.and_eq_true_iff.mp h).2
  have hwi : I w = false := by
    cases hh : I w
    · rfl
    · rw [hI w hw v hv hh hi] at he
      contradiction
  have hp : P w = false := by
    cases hh : P w
    · rfl
    · have hbad := nb_false L R P v hmiss w hw hh
      rw [he] at hbad
      contradiction
  simp [diff, hj, hwi, hp]

/-- The quantitative deficiency lemma, including its equality structure.
D can be any set of designated exceptions inside a maximum independent set.
The sharper packing assumption is |V\\I|<3r; in particular 3r>=q and
|V|<2q suffice. The second conjunct states each exception is isolated at equality. -/
theorem deficit_and_equality {V : Type} (L : List V) (R : V → V → Bool)
    (I D : Subset V) (q r : Nat)
    (sym : ∀ x y, R x y = R y x) (hI : Independent L R I)
    (hMax : ∀ P : Subset V, Independent L R P → card L P ≤ card L I)
    (hDI : ∀ x ∈ L, D x = true → I x = true)
    (hqI : q ≤ card L I) (hpack : card L (outside I) < 3*r)
    (hWitness : ∀ x ∈ L, I x = true → D x = false → ∃ J : Subset V,
      Independent L R J ∧ q ≤ card L J ∧ r ≤ card L (fun v => J v && R v x)) :
    2*q ≤ L.length + card L D ∧
      (2*q = L.length + card L D → ∀ v ∈ L, D v = true → ∀ w ∈ L, R w v = false) := by
  classical
  let G := diff I D
  have hID : card L (cap I D) = card L D := by
    apply Nat.le_antisymm <;> apply card_mono L
    · intro x _ hx
      exact (Bool.and_eq_true_iff.mp hx).2
    · intro x hx hd
      simp [cap, hDI x hx hd, hd]
  have hgd := card_diff_add_inter L I D
  change card L G + card L (cap I D) = card L I at hgd
  rw [hID] at hgd
  have hcomp := card_outside L I
  by_cases hg : card L G = 0
  · constructor
    · omega
    · intro he v hv hd w hw
      have hwo : card L (outside I) = 0 := by omega
      have hiw : I w = true := by
        by_cases hiw : I w = true
        · exact hiw
        · have hp : outside I w = true := by simp [outside, hiw]
          have hpos := card_positive_of_mem L (outside I) w hw hp
          omega
      exact hI w hw v hv hiw (hDI v hv hd)
  obtain ⟨x, hx, hxg⟩ := card_pos_mem L G (by omega)
  obtain ⟨J, hJ, hqJ, hrJ⟩ := hWitness x hx (Bool.and_eq_true_iff.mp hxg).1
    (by simpa using (Bool.and_eq_true_iff.mp hxg).2)
  let U := diff J I
  have hU : r ≤ card L U := by
    apply Nat.le_trans hrJ
    apply card_mono L
    intro w hw hh
    have hj : J w = true := (Bool.and_eq_true_iff.mp hh).1
    have he : R w x = true := (Bool.and_eq_true_iff.mp hh).2
    have hi : I w = false := by
      cases hi : I w
      · rfl
      · rw [hI w hw x hx hi (Bool.and_eq_true_iff.mp hxg).1] at he
        contradiction
    simp [U, diff, hj, hi]
  have hcover : ∃ K : Subset V, Independent L R K ∧ q ≤ card L K ∧
      (∀ v ∈ L, G v = true → nb L R (cup U (diff K I)) v = true) := by
    by_cases hmiss : ∃ y ∈ L, G y = true ∧ nb L R U y = false
    · obtain ⟨y, hy, hyg, hym⟩ := hmiss
      obtain ⟨K, hK, hqK, hrK⟩ := hWitness y hy (Bool.and_eq_true_iff.mp hyg).1
        (by simpa using (Bool.and_eq_true_iff.mp hyg).2)
      refine ⟨K,hK,hqK,?_⟩
      intro z hz hzg
      cases hzm : nb L R (cup U (diff K I)) z
      · exfalso
        obtain ⟨M, _, _, hrM⟩ := hWitness z hz (Bool.and_eq_true_iff.mp hzg).1
          (by simpa using (Bool.and_eq_true_iff.mp hzg).2)
        have hW := fresh_neighbors L R I K U y r hy (Bool.and_eq_true_iff.mp hyg).1 hI hrK hym
        have hT := fresh_neighbors L R I M (cup U (diff K I)) z r hz
          (Bool.and_eq_true_iff.mp hzg).1 hI hrM hzm
        have h1 := union_diff_card L U (diff K I)
        have h2 := union_diff_card L (cup U (diff K I)) (diff M I)
        have hsize : card L (cup (cup U (diff K I)) (diff M I)) ≤ card L (outside I) := by
          apply card_mono L
          intro v _ hv
          rcases Bool.or_eq_true_iff.mp hv with huv | ht
          · rcases Bool.or_eq_true_iff.mp huv with hu | hw
            · exact (Bool.and_eq_true_iff.mp hu).2
            · exact (Bool.and_eq_true_iff.mp hw).2
          · exact (Bool.and_eq_true_iff.mp ht).2
        omega
      · rfl
    · refine ⟨J,hJ,hqJ,?_⟩
      intro v hv hvg
      have hn : nb L R U v = true := by
        cases hh : nb L R U v
        · exact False.elim (hmiss ⟨v,hv,hvg,hh⟩)
        · rfl
      obtain ⟨w,hw,hu,hrw⟩ := (nb_true L R U v).mp hn
      exact (nb_true L R _ v).mpr ⟨w,hw,by simp [cup,hu],hrw⟩
  obtain ⟨K,hK,hqK,hcov⟩ := hcover
  let P := cup U (diff K I)
  let Q := nbIn L R I P
  have hGQ : ∀ v ∈ L, G v = true → Q v = true := by
    intro v hv hg'
    have hi : I v = true := (Bool.and_eq_true_iff.mp hg').1
    have hn := hcov v hv hg'
    simp [Q,nbIn,cap,hi, P, hn]
  have hPO : ∀ v ∈ L, P v = true → outside I v = true := by
    intro v _ hp
    rcases Bool.or_eq_true_iff.mp hp with hu | hw
    · exact (Bool.and_eq_true_iff.mp hu).2
    · exact (Bool.and_eq_true_iff.mp hw).2
  have hm := card_mono L G Q hGQ
  have hp := card_mono L P (outside I) hPO
  have hb := twoWitnessBound L R I J K q sym hI hMax hJ hK hqJ hqK
  change card L Q + 2*q ≤ 2*card L I + card L P at hb
  constructor
  · omega
  · intro he v hv hd w hw
    have hEqG : card L G = card L Q := by omega
    have hEqP : card L P = card L (outside I) := by omega
    have hiv := hDI v hv hd
    cases hiw : I w
    · have hwP := equal_card_subset L P (outside I) hPO hEqP w hw (by simp [outside,hiw])
      by_cases hrv : R w v = true
      · have hn := (nb_true L R P v).mpr ⟨w,hw,hwP,hrv⟩
        have hQ : Q v = true := by simp [Q,nbIn,cap,hiv,hn]
        have hG := equal_card_subset L G Q hGQ hEqG v hv hQ
        simp [G,diff,hd] at hG
      · simpa using hrv
    · exact hI w hw v hv hiw hiv

-- Scalar consequences used in the high-component minimum-degree argument.
theorem high_component_pack (t m alpha : Nat) (ht : 2 ≤ t)
    (hm : m ≤ 12*t-5) (ha : 6*t-1 ≤ alpha) :
    m < 2*(6*t-1) ∧ m-alpha < 3*(2*t-1) := by omega

theorem five_classes (q m large : Nat) (hq : 12 ≤ q)
    (hm : m = 2*q-4) (hdef : 2*q ≤ m+large) : 5 ≤ large+1 := by omega

theorem star_cover_count (t : Nat) (ht : 2 ≤ t) :
    12*t-2-(2*t-1) = 10*t-1 ∧ 2*t-1 < 2*t := by omega

#print axioms twoWitnessBound
#print axioms deficit_and_equality
#print axioms high_component_pack
#print axioms five_classes
#print axioms star_cover_count
end NeighborhoodDeficitCritic
