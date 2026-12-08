import MedicoBits41

namespace Medico41
namespace RootMetric
open Bits
variable {V : Type} (G : RootMetric V) (E : Enumerated V)

/-- Actual connected graph metrics have a first step on any nontrivial geodesic. -/
def Geodesic : Prop := ∀ x y, x ≠ y → ∃ p, G.d x p = 1 ∧ G.d x y = 1 + G.d p y

/-- For distinct endpoints there cannot be three distinct common neighbors.
    In a rooted-median graph (which is bipartite), this is exactly K2,3-freeness. -/
def NoK23 : Prop := ∀ u w p q r : V, u ≠ w → p ≠ q → p ≠ r → q ≠ r →
  G.d u p = 1 → G.d u q = 1 → G.d u r = 1 →
  G.d w p = 1 → G.d w q = 1 → G.d w r = 1 → False

theorem descending_first_step (hg : G.Geodesic) {w x : V} (hne : w ≠ x)
    (hh : G.h x ≤ G.h w) : ∃ p, G.Lower p w ∧ G.d w x = G.d p x + 1 := by
  obtain ⟨m,hm,_⟩ := G.medico w x
  have hwm : w ≠ m := by
    intro e
    subst m
    have hz : G.d w x ≠ 0 := fun h => hne (G.zero w x h)
    unfold h at hh
    have := hm.2.1
    omega
  obtain ⟨p,hwp,hwpm⟩ := hg w m hwm
  have hs1 := G.symm w m
  have hs2 := G.symm p m
  have hs3 := G.symm w p
  have ht1 := G.tri G.o m p
  have ht2 := G.tri G.o p w
  have ht3 := G.tri p m x
  have ht4 := G.tri w p x
  rcases hm with ⟨h1,h2,h3⟩
  refine ⟨p,⟨by omega,?_⟩,by omega⟩
  unfold h
  omega

/-- Invariant of an exact-distance labeling of an already processed set.
    The coordinate set is the enumerated vertex set itself, so a new vertex
    is an unused coordinate whenever it has a single predecessor. -/
structure Valid (P : V → Prop) (L : V → Label V) : Prop where
  weight : ∀ x, P x → card E.vertices (L x) = G.h x
  distance : ∀ x y, P x → P y → delta E.vertices (L x) (L y) = G.d x y
  support : ∀ x z, P x → L x z = true → P z

theorem Valid.inj {P L} (hv : G.Valid E P L) {x y : V} (hx : P x) (hy : P y)
    (he : L x = L y) : x = y := by
  have hd := hv.distance x y hx hy
  rw [he] at hd
  have hz : delta E.vertices (L y) (L y) = 0 := by
    unfold delta card
    apply List.countP_eq_zero.mpr
    simp [Bits.xor]
  exact G.zero x y (hd.symm.trans hz)

theorem Valid.lower_sub {P L} (hv : G.Valid E P L) {u x : V} (hu : P u) (hx : P x)
    (hl : G.Lower u x) : Sub (L u) (L x) := by
  apply sub_of_delta E
  rw [hv.distance u x hu hx,hv.weight u hu,hv.weight x hx]
  have := hl.1
  have := hl.2
  omega

theorem Valid.median_label {P L} (hv : G.Valid E P L) {x y m : V}
    (hx : P x) (hy : P y) (hm : P m) (hmn : Median G.d G.o x y m) :
    L m = meet (L x) (L y) := by
  have hsx : Sub (L m) (L x) := by
    apply sub_of_delta E
    rw [hv.distance m x hm hx,hv.weight m hm,hv.weight x hx]
    unfold h; have := hmn.1; omega
  have hsy : Sub (L m) (L y) := by
    apply sub_of_delta E
    rw [hv.distance m y hm hy,hv.weight m hm,hv.weight y hy]
    unfold h; have := hmn.2.1; omega
  apply eq_of_sub_card E (meet_sub hsx hsy)
  have hd := delta_eq E.vertices (L x) (L y)
  rw [hv.distance x y hx hy,hv.weight x hx,hv.weight y hy] at hd
  rw [hv.weight m hm]
  unfold h at hd ⊢
  have hs := G.symm x m
  rcases hmn with ⟨h1,h2,h3⟩
  omega

theorem pair_lower_label {P L} (hv : G.Valid E P L) {w p q : V}
    (hbelow : ∀ x, G.h x < G.h w → P x)
    (hp : G.Lower p w) (hq : G.Lower q w) (hne : p ≠ q) :
    ∃ u, G.Lower u p ∧ G.Lower u q ∧ P u ∧ L u = meet (L p) (L q) := by
  have hh : G.h p = G.h q := by have := hp.2; have := hq.2; omega
  obtain ⟨u,hup,huq,_⟩ := G.common_lower hne hh hp.1 hq.1
  have hPp := hbelow p (by have := hp.2; omega)
  have hPq := hbelow q (by have := hq.2; omega)
  have hPu := hbelow u (by have := hup.2; have := hp.2; omega)
  have hsub := meet_sub (hv.lower_sub G E hPu hPp hup) (hv.lower_sub G E hPu hPq huq)
  refine ⟨u,hup,huq,hPu,eq_of_sub_card E hsub ?_⟩
  have hd := delta_eq E.vertices (L p) (L q)
  rw [hv.distance p q hPp hPq,G.distance_two hne hh hp.1 hq.1,hv.weight p hPp,hv.weight q hPq] at hd
  rw [hv.weight u hPu]
  have := hup.2
  omega

theorem predecessor_top {P L} (hv : G.Valid E P L) (hk : G.NoK23) {w p q : V}
    (hbelow : ∀ x, G.h x < G.h w → P x)
    (hp : G.Lower p w) (hq : G.Lower q w) (hne : p ≠ q) :
    card E.vertices (join (L p) (L q)) = G.h w ∧
    ∀ r, G.Lower r w → Sub (L r) (join (L p) (L q)) := by
  have hPp := hbelow p (by have := hp.2; omega)
  have hPq := hbelow q (by have := hq.2; omega)
  have hpqheight : G.h p = G.h q := by have := hp.2; have := hq.2; omega
  have hpqdist := G.distance_two hne hpqheight hp.1 hq.1
  have hAB := hv.distance p q hPp hPq
  rw [hpqdist] at hAB
  have hABweight : card E.vertices (L p) = card E.vertices (L q) := by
    rw [hv.weight p hPp,hv.weight q hPq,hpqheight]
  constructor
  · have hd := delta_eq E.vertices (L p) (L q)
    have hc := card_union E.vertices (L p) (L q)
    have hw := hv.weight p hPp
    have := hp.2
    omega
  · intro r hr
    classical
    by_cases hpr : p = r
    · subst r; intro z hz; simp [join,hz]
    by_cases hqr : q = r
    · subst r; intro z hz; simp [join,hz]
    have hPr := hbelow r (by have := hr.2; omega)
    have hprheight : G.h p = G.h r := by have := hp.2; have := hr.2; omega
    have hqrheight : G.h q = G.h r := by omega
    have hAC := (hv.distance p r hPp hPr).trans (G.distance_two hpr hprheight hp.1 hr.1)
    have hBC := (hv.distance q r hPq hPr).trans (G.distance_two hqr hqrheight hq.1 hr.1)
    have hACweight : card E.vertices (L p) = card E.vertices (L r) := by
      rw [hv.weight p hPp,hv.weight r hPr,hprheight]
    rcases triangle_top_or_star E hABweight hACweight hAB hAC hBC with ht | hstar
    · exact ht
    · obtain ⟨u,hup,huq,hPu,huL⟩ := G.pair_lower_label E hv hbelow hp hq hne
      obtain ⟨v,hvp,hvr,hPv,hvL⟩ := G.pair_lower_label E hv hbelow hp hr hpr
      have huv : u = v := hv.inj G E hPu hPv (huL.trans (hstar.1.trans hvL.symm))
      subst v
      have huw : u ≠ w := by
        intro he; subst u; have := hup.2; have := hp.2; omega
      exact False.elim (hk u w p q r huw hne hpr hqr hup.1 huq.1 hvr.1
        ((G.symm w p).trans hp.1) ((G.symm w q).trans hq.1) ((G.symm w r).trans hr.1))

/-- A median on a predecessor geodesic lifts to the same rooted median
    for its successor, provided that geodesic also realizes the target distance. -/
theorem lift_median {p w x m : V} (hp : G.Lower p w)
    (hm : Median G.d G.o p x m) (hd : G.d w x = G.d p x + 1) :
    Median G.d G.o w x m := by
  have ht1 := G.tri m p w
  have ht2 := G.tri G.o m w
  have hs1 := G.symm w m
  have hs2 := G.symm p m
  rcases hm with ⟨h1,h2,h3⟩
  unfold Lower h at hp
  exact ⟨by omega,h2,by omega⟩

/-- Once a successor's label is a common top of all predecessor labels,
    exact distances to the earlier vertices follow from uniqueness of medians. -/
theorem distance_of_top [DecidableEq V] {P L} (hv : G.Valid E P L)
    (hg : G.Geodesic) {w p q : V} (hp : G.Lower p w) (hq : G.Lower q w) (hne : p ≠ q)
    (hbelow : ∀ x, G.h x < G.h w → P x) (hnew : ¬P w)
    (horder : ∀ x, P x → G.h x ≤ G.h w) {S : Label V}
    (hS : card E.vertices S = G.h w) (hsub : ∀ r, G.Lower r w → Sub (L r) S) :
    ∀ x, P x → delta E.vertices S (L x) = G.d w x := by
  intro x hx
  have hnwx : w ≠ x := fun he => hnew (he.symm ▸ hx)
  obtain ⟨r,hr,hrdist⟩ := G.descending_first_step hg hnwx (horder x hx)
  have hPr := hbelow r (by have := hr.2; omega)
  have hPp := hbelow p (by have := hp.2; omega)
  have hPq := hbelow q (by have := hq.2; omega)
  have hremove : ∀ s, G.Lower s w → ∃ c, S c = true ∧ L s c = false ∧ L s = erase S c := by
    intro s hs
    apply sub_diff_one E (hsub s hs)
    rw [hv.weight s (hbelow s (by have := hs.2; omega)),hS]
    exact hs.2
  have halt : ∀ s, G.Lower s w →
      delta E.vertices (L s) (L x) = delta E.vertices S (L x) + 1 ∨
      delta E.vertices (L s) (L x) + 1 = delta E.vertices S (L x) := by
    intro s hs
    obtain ⟨c,hc,_,he⟩ := hremove s hs
    have hh := erase_delta E (t := L x) hc
    rw [← he] at hh
    cases hxc : L x c <;> simp [hxc] at hh
    · exact Or.inr hh
    · exact Or.inl hh
  classical
  by_cases hex : ∃ s, G.Lower s w ∧ delta E.vertices (L s) (L x) + 1 = delta E.vertices S (L x)
  · obtain ⟨s,hs,hsd⟩ := hex
    have hPs := hbelow s (by have := hs.2; omega)
    have ht := G.tri w s x
    have hsym := G.symm w s
    have := hs.1
    have hsd' := hv.distance s x hPs hx
    have hrd' := hv.distance r x hPr hx
    rcases halt r hr with hh | hh <;> omega
  · have hall : ∀ s, G.Lower s w → delta E.vertices (L s) (L x) = delta E.vertices S (L x) + 1 := by
      intro s hs
      rcases halt s hs with h | h
      · exact h
      · exact False.elim (hex ⟨s,hs,h⟩)
    have hdist : ∀ s, G.Lower s w → G.d w x = G.d s x + 1 := by
      intro s hs
      have hrd := hv.distance r x hPr hx
      have hsd := hv.distance s x (hbelow s (by have := hs.2; omega)) hx
      have h1 := hall r hr
      have h2 := hall s hs
      omega
    obtain ⟨cp,hcp,_,hep⟩ := hremove p hp
    obtain ⟨cq,hcq,_,heq⟩ := hremove q hq
    have hpcq : cp ≠ cq := by
      intro he; subst cq
      exact hne (hv.inj G E hPp hPq (hep.trans heq.symm))
    have hxc : L x cp = true := by
      cases hh : L x cp
      · have he := erase_delta E (t := L x) hcp
        rw [← hep,hh] at he
        simp at he
        exact False.elim (hex ⟨p,hp,he⟩)
      · rfl
    obtain ⟨mp,hmp,_⟩ := G.medico p x
    obtain ⟨mq,hmq,_⟩ := G.medico q x
    have hPmp := hbelow mp (by unfold h; have := hmp.1; have := hp.2; unfold h at *; omega)
    have hPmq := hbelow mq (by unfold h; have := hmq.1; have := hq.2; unfold h at *; omega)
    have hmpL := hv.median_label G E hPp hx hPmp hmp
    have hmqL := hv.median_label G E hPq hx hPmq hmq
    have hmedp := G.lift_median hp hmp (hdist p hp)
    have hmedq := G.lift_median hq hmq (hdist q hq)
    have he := G.unique_median hmedp hmedq
    have hb : L mp cp = false := by rw [hmpL,hep]; simp [meet,erase]
    have hb' : L mq cp = true := by rw [hmqL,heq]; simp [meet,erase,hpcq,hcp,hxc]
    rw [he,hb'] at hb
    contradiction

/-- Add a new exact-distance label to the partial labeling. -/
theorem add_label [DecidableEq V] {P L} (hv : G.Valid E P L) {w : V} (hnew : ¬P w)
    (S : Label V) (hw : card E.vertices S = G.h w)
    (hs : ∀ z, S z = true → P z ∨ z = w)
    (hd : ∀ x, P x → delta E.vertices S (L x) = G.d w x) :
    ∃ M, G.Valid E (fun x => P x ∨ x = w) M := by
  let M := fun x => if x = w then S else L x
  have hmold : ∀ x, P x → M x = L x := by
    intro x hx
    have he : x ≠ w := fun h => hnew (h ▸ hx)
    simp [M,he]
  have hmnew : M w = S := by simp [M]
  refine ⟨M,⟨?_,?_,?_⟩⟩
  · intro x hx
    rcases hx with hx | hx
    · rw [hmold x hx]; exact hv.weight x hx
    · subst x; rw [hmnew]; exact hw
  · intro x y hx hy
    rcases hx with hx | hx <;> rcases hy with hy | hy
    · rw [hmold x hx,hmold y hy]; exact hv.distance x y hx hy
    · subst y; rw [hmold x hx,hmnew,delta_symm E.vertices (L x) S,G.symm x w]; exact hd x hx
    · subst x; rw [hmnew,hmold y hy]; exact hd y hy
    · subst x; subst y
      rw [G.self,hmnew]
      unfold delta card
      apply List.countP_eq_zero.mpr
      simp [Bits.xor]
  · intro x z hx hz
    rcases hx with hx | hx
    · rw [hmold x hx] at hz; exact Or.inl (hv.support x z hx hz)
    · subst x; rw [hmnew] at hz; exact hs z hz

theorem extend_label [DecidableEq V] {P L} (hv : G.Valid E P L) (hg : G.Geodesic) (hk : G.NoK23)
    {w : V} (hnew : ¬P w) (hbelow : ∀ x, G.h x < G.h w → P x)
    (horder : ∀ x, P x → G.h x ≤ G.h w) : ∃ M, G.Valid E (fun x => P x ∨ x = w) M := by
  classical
  by_cases hz : G.h w = 0
  · have how := G.zero G.o w hz
    apply G.add_label E hv hnew empty (by rw [card_empty,hz])
    · intro z hz'; simp [empty] at hz'
    · intro x hx
      have hox : G.h x = 0 := by have := horder x hx; omega
      have e := (G.zero G.o x hox).symm.trans how
      exact False.elim (hnew (e ▸ hx))
  · obtain ⟨p,hp⟩ := G.step w (by unfold h at hz; omega)
    have hpL : G.Lower p w := hp
    have hPp := hbelow p (by have := hpL.2; omega)
    by_cases htwo : ∃ q, G.Lower q w ∧ p ≠ q
    · obtain ⟨q,hq,hne⟩ := htwo
      obtain ⟨hS,hsub⟩ := G.predecessor_top E hv hk hbelow hpL hq hne
      apply G.add_label E hv hnew (join (L p) (L q)) hS
      · intro z hz'
        have hPq := hbelow q (by have := hq.2; omega)
        have h' : L p z = true ∨ L q z = true := by simpa [join] using hz'
        exact Or.inl (h'.elim (hv.support p z hPp) (hv.support q z hPq))
      · exact G.distance_of_top E hv hg hpL hq hne hbelow hnew horder hS hsub
    · have huniq : ∀ q, G.Lower q w → q = p := by
        intro q hq
        by_cases he : q = p
        · exact he
        · exact False.elim (htwo ⟨q,hq,Ne.symm he⟩)
      have hfresh : ∀ x, P x → L x w = false := by
        intro x hx
        cases h : L x w
        · rfl
        · exact False.elim (hnew (hv.support x w hx h))
      have hweight := insert_card E (hfresh p hPp)
      rw [hv.weight p hPp,hpL.2] at hweight
      apply G.add_label E hv hnew (insert (L p) w) hweight
      · intro z hz'
        by_cases he : z = w
        · exact Or.inr he
        · exact Or.inl (hv.support p z hPp (by simpa [Bits.insert,he] using hz'))
      · intro x hx
        have hnwx : w ≠ x := fun e => hnew (e.symm ▸ hx)
        obtain ⟨q,hq,hd⟩ := G.descending_first_step hg hnwx (horder x hx)
        have he := huniq q hq
        subst q
        rw [insert_delta E (hfresh p hPp) (hfresh x hx),hv.distance p x hPp hx,hd]

/-- Finite minimum-height extension; no sorted-list assumption is hidden. -/
theorem finite_extend [DecidableEq V] (hg : G.Geodesic) (hk : G.NoK23)
    (n : Nat) (rem : List V) (L : V → Label V)
    (hn : rem.length = n) (hnd : rem.Nodup)
    (hv : G.Valid E (fun x => x ∉ rem) L)
    (hord : ∀ x y, x ∉ rem → y ∈ rem → G.h x ≤ G.h y) :
    ∃ M, G.Valid E (fun _ => True) M := by
  classical
  induction n using Nat.strongRecOn generalizing rem L with
  | ind n ih =>
    by_cases hr : rem = []
    · subst rem
      exact ⟨L,⟨fun x _ => hv.weight x (by simp),fun x y _ _ => hv.distance x y (by simp) (by simp),fun _ _ _ _ => trivial⟩⟩
    · cases hmin : (rem.map G.h).min? with
      | none =>
        have he := List.min?_eq_none_iff.mp hmin
        have hz : rem.length = 0 := by simpa only [List.length_map,List.length_nil] using congrArg List.length he
        exact False.elim (hr (List.length_eq_zero_iff.mp hz))
      | some t =>
        have ht := List.min?_eq_some_iff.mp hmin
        obtain ⟨w,hw,het⟩ := List.mem_map.mp ht.1
        have hminw : ∀ y, y ∈ rem → G.h w ≤ G.h y := by
          intro y hy
          rw [het]
          exact ht.2 (G.h y) (List.mem_map.mpr ⟨y,hy,rfl⟩)
        have hb : ∀ x, G.h x < G.h w → x ∉ rem := by
          intro x h hx
          have := hminw x hx
          omega
        obtain ⟨M,hM⟩ := G.extend_label E hv hg hk (w := w) (by simpa using hw) hb (fun x hx => hord x w hx hw)
        have hmem : ∀ x, x ∉ rem.erase w ↔ x ∉ rem ∨ x = w := by
          intro x
          rw [hnd.mem_erase_iff]
          constructor
          · intro h
            by_cases hx : x ∈ rem
            · right
              apply Classical.byContradiction
              intro he
              exact h ⟨he,hx⟩
            · exact Or.inl hx
          · intro h hc
            exact h.elim (fun h => h hc.2) (fun h => hc.1 h)
        have hnew : G.Valid E (fun x => x ∉ rem.erase w) M :=
          ⟨fun x hx => hM.weight x ((hmem x).mp hx),
           fun x y hx hy => hM.distance x y ((hmem x).mp hx) ((hmem y).mp hy),
           fun x z hx hz => (hmem z).mpr (hM.support x z ((hmem x).mp hx) hz)⟩
        have hord' : ∀ x y, x ∉ rem.erase w → y ∈ rem.erase w → G.h x ≤ G.h y := by
          intro x y hx hy
          have hym := (hnd.mem_erase_iff.mp hy).2
          rcases (hmem x).mp hx with hx | hx
          · exact hord x y hx hym
          · subst x; exact hminw y hym
        have hlt : (rem.erase w).length < n := by
          rw [List.length_erase_of_mem hw,← hn]
          have := List.length_pos_iff.mpr hr
          omega
        exact ih (rem.erase w).length hlt (rem.erase w) M rfl (hnd.erase w) hnew hord'

/-- The full finite isometric embedding theorem, in the actual natural graph
    metric model. Coordinates are indexed by the enumerated vertices. -/
theorem partial_cube [DecidableEq V] (hg : G.Geodesic) (hk : G.NoK23) :
    ∃ L : V → Label V, (∀ x y, delta E.vertices (L x) (L y) = G.d x y) ∧
      (∀ x, card E.vertices (L x) = G.h x) ∧ (∀ x y, L x = L y → x = y) := by
  have hinit : G.Valid E (fun x => x ∉ E.vertices) (fun _ => empty) := by
    constructor <;> intro x <;> try intro y <;> try intro hx <;> try intro hy
    all_goals exact False.elim (‹x ∉ E.vertices› (E.complete x))
  obtain ⟨L,hL⟩ := G.finite_extend E hg hk E.vertices.length E.vertices (fun _ => empty) rfl E.nodup hinit
    (fun x _ hx _ => False.elim (hx (E.complete x)))
  exact ⟨L,fun x y => hL.distance x y trivial trivial,fun x => hL.weight x trivial,
    fun _ _ he => hL.inj G E trivial trivial he⟩

end RootMetric
#print axioms RootMetric.descending_first_step
#print axioms RootMetric.predecessor_top
#print axioms RootMetric.distance_of_top
#print axioms RootMetric.extend_label
#print axioms RootMetric.finite_extend
#print axioms RootMetric.partial_cube
end Medico41
