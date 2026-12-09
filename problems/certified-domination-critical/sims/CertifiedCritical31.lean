import Std

namespace CertifiedCritical

variable {V : Type} (a : V → V → Prop)

def Symmetric : Prop := ∀ x y, a x y → a y x
def Loopless : Prop := ∀ x, ¬ a x x
def Dom (D : V → Prop) : Prop := ∀ u, ¬ D u → ∃ w, D w ∧ a u w
def HasTwo (D : V → Prop) (u : V) : Prop :=
  ∃ x y, x ≠ y ∧ a u x ∧ a u y ∧ ¬ D x ∧ ¬ D y
def Closed (D : V → Prop) (u : V) : Prop := ∀ x, a u x → D x
def Cert (D : V → Prop) : Prop :=
  Dom a D ∧ ∀ u, D u → Closed a D u ∨ HasTwo a D u
def OutsideOne (D : V → Prop) (z y : V) : Prop :=
  ¬ D y ∧ a z y ∧ ∀ x, a z x → ¬ D x → x = y
def Erase (D : V → Prop) (z : V) : V → Prop := fun u => D u ∧ u ≠ z
def Swap (D : V → Prop) (z y : V) : V → Prop := fun u => Erase D z u ∨ u = y
def DegTwo (u : V) : Prop := ∃ x y, x ≠ y ∧ a u x ∧ a u y
def PrivateWitness (D : V → Prop) (v : V) : Prop :=
  D v ∧ (∀ u, a v u → ¬ D u) ∧
  ∀ u, a v u → ∃ w, D w ∧ w ≠ v ∧ a u w

theorem other_neighbor {u v : V} (h : DegTwo a u) : ∃ w, w ≠ v ∧ a u w := by
  obtain ⟨x, y, hxy, hx, hy⟩ := h
  by_cases hv : x = v
  · exact ⟨y, fun e => hxy (hv.trans e.symm), hy⟩
  · exact ⟨x, hv, hx⟩

theorem erase_dom_of_other {D : V → Prop} {z y : V}
    (hs : Symmetric a) (hl : Loopless a) (hd : Dom a D) (hz : D z)
    (hone : OutsideOne a D z y) (hdeg : DegTwo a z)
    (hother : ∃ w, D w ∧ w ≠ z ∧ a y w) : Dom a (Erase D z) := by
  classical
  intro u hu
  by_cases huz : u = z
  · subst u
    obtain ⟨w, hwy, hw⟩ := other_neighbor a hdeg (v := y)
    have hwd : D w := by
      apply Classical.byContradiction; intro hn
      exact hwy (hone.2.2 w hw hn)
    have hwz : w ≠ z := by
      intro he
      subst w
      exact hl z hw
    exact ⟨w, ⟨hwd, hwz⟩, hw⟩
  · have hnot : ¬ D u := fun h => hu ⟨h,huz⟩
    obtain ⟨w, hw, huw⟩ := hd u hnot
    by_cases hwz : w = z
    · subst w
      have huy := hone.2.2 u (hs u z huw) hnot
      subst u
      obtain ⟨w, hw, hwz, hyw⟩ := hother
      exact ⟨w, ⟨hw,hwz⟩, hyw⟩
    · exact ⟨w, ⟨hw,hwz⟩, huw⟩


theorem unique_selected {D : V → Prop} {z y : V}
    (hs : Symmetric a) (hl : Loopless a) (hd : Dom a D) (hz : D z)
    (hone : OutsideOne a D z y) (hdeg : DegTwo a z)
    (hmin : ¬ Dom a (Erase D z)) : ∀ w, D w → a y w → w = z := by
  intro w hw hyw
  by_cases hwz : w = z
  · exact hwz
  · exact False.elim (hmin (erase_dom_of_other a hs hl hd hz hone hdeg ⟨w, hw, hwz, hyw⟩))

theorem swap_dom {D : V → Prop} {z y : V}
    (hs : Symmetric a) (hd : Dom a D) (hone : OutsideOne a D z y) :
    Dom a (Swap D z y) := by
  intro u hu
  by_cases huz : u = z
  · subst u
    exact ⟨y, Or.inr rfl, hone.2.1⟩
  · have hnot : ¬ D u := fun h => hu (Or.inl ⟨h,huz⟩)
    obtain ⟨w, hw, huw⟩ := hd u hnot
    by_cases hwz : w = z
    · subst w
      have huy := hone.2.2 u (hs u z huw) hnot
      exact False.elim (hu (Or.inr huy))
    · exact ⟨w, Or.inl ⟨hw,hwz⟩, huw⟩

theorem swap_new_two {D : V → Prop} {z y : V}
    (hs : Symmetric a) (hl : Loopless a) (hz : D z)
    (hone : OutsideOne a D z y) (hdeg : DegTwo a y)
    (huniq : ∀ w, D w → a y w → w = z) : HasTwo a (Swap D z y) y := by
  obtain ⟨w, hwz, hyw⟩ := other_neighbor a hdeg (v := z)
  have hzy : z ≠ y := fun e => hone.1 (e ▸ hz)
  refine ⟨z,w,Ne.symm hwz,hs z y hone.2.1,hyw,?_,?_⟩
  · intro h
    rcases h with ⟨_,h⟩ | h
    · exact h rfl
    · exact hzy h
  · intro h
    rcases h with ⟨h,_⟩ | h
    · exact hwz (huniq w h hyw)
    · exact hl y (h ▸ hyw)

theorem swap_old_outside {D : V → Prop} {z y u w : V}
    (hs : Symmetric a) (hu : D u) (huz : u ≠ z)
    (huniq : ∀ w, D w → a y w → w = z)
    (huw : a u w) (hwd : ¬ D w) : ¬ Swap D z y w := by
  intro h
  rcases h with ⟨hw,_⟩ | h
  · exact hwd hw
  · subst w
    exact huz (huniq u hu (hs u y huw))

theorem swap_old_two {D : V → Prop} {z y u : V}
    (hs : Symmetric a) (hu : D u) (huz : u ≠ z)
    (huniq : ∀ w, D w → a y w → w = z)
    (htwo : HasTwo a D u) : HasTwo a (Swap D z y) u := by
  obtain ⟨x,w,hxw,hux,huw,hx,hw⟩ := htwo
  exact ⟨x,w,hxw,hux,huw,swap_old_outside a hs hu huz huniq hux hx,
    swap_old_outside a hs hu huz huniq huw hw⟩

theorem swap_private {D : V → Prop} {z y v : V}
    (hs : Symmetric a) (hz : D z) (hone : OutsideOne a D z y)
    (hvdeg : DegTwo a v) (hp : PrivateWitness a D v)
    (huniq : ∀ w, D w → a y w → w = z) :
    PrivateWitness a (Swap D z y) v := by
  have hvz : v ≠ z := by
    intro h
    subst v
    obtain ⟨w, hwy, hw⟩ := other_neighbor a hvdeg (v := y)
    exact hwy (hone.2.2 w hw (hp.2.1 w hw))
  have hvyn : ¬ a v y := fun h => hvz (huniq v hp.1 (hs v y h))
  refine ⟨Or.inl ⟨hp.1,hvz⟩,?_,?_⟩
  · intro u hvu h
    rcases h with ⟨hu,_⟩ | h
    · exact hp.2.1 u hvu hu
    · exact hvyn (h ▸ hvu)
  · intro u hvu
    obtain ⟨w,hw,hwv,huw⟩ := hp.2.2 u hvu
    have hwz : w ≠ z := by
      intro h
      subst w
      have huy := hone.2.2 u (hs u z huw) (hp.2.1 u hvu)
      exact hvyn (huy ▸ hvu)
    exact ⟨w,Or.inl ⟨hw,hwz⟩,hwv,huw⟩

-- An outside vertex with exactly one selected neighbor, which is residual,
-- cannot be a support or leaf if the partition has the stated local properties.
theorem swap_residual {D S R L : V → Prop} {z y : V}
    (hpart : ∀ u, S u ∨ R u ∨ L u) (hS : ∀ u, S u → D u)
    (hL : ∀ u, L u → ∃ w, S w ∧ a u w)
    (hRdisj : ∀ u, R u → ¬ S u) (hzR : R z)
    (hone : OutsideOne a D z y)
    (huniq : ∀ w, D w → a y w → w = z) : R y := by
  rcases hpart y with hy | hy | hy
  · exact False.elim (hone.1 (hS y hy))
  · exact hy
  · obtain ⟨w,hw,hyw⟩ := hL y hy
    have hwz := huniq w (hS w hw) hyw
    exact False.elim (hRdisj z hzR (hwz ▸ hw))


open Classical
noncomputable def card (vs : List V) (P : V → Prop) : Nat :=
  (vs.filter (fun x => decide (P x))).length

theorem card_cons (x : V) (vs : List V) (P : V → Prop) :
    card (x::vs) P = card vs P + (if P x then 1 else 0) := by
  by_cases hx : P x <;> simp [card,hx]

theorem card_mono (vs : List V) {P Q : V → Prop} (h : ∀ x, P x → Q x) :
    card vs P ≤ card vs Q := by
  induction vs with
  | nil => simp [card]
  | cons x xs ih =>
    rw [card_cons,card_cons]
    by_cases hp : P x
    · simp [hp,h x hp]; omega
    · by_cases hq : Q x <;> simp [hp,hq] <;> omega

theorem card_congr (vs : List V) {P Q : V → Prop} (h : ∀ x, P x ↔ Q x) :
    card vs P = card vs Q := by
  exact Nat.le_antisymm (card_mono vs (fun x => (h x).mp)) (card_mono vs (fun x => (h x).mpr))

theorem card_strict (vs : List V) {P Q : V → Prop} {z : V}
    (h : ∀ x, P x → Q x) (hz : z ∈ vs) (hq : Q z) (hp : ¬ P z) :
    card vs P < card vs Q := by
  induction vs with
  | nil => simp at hz
  | cons x xs ih =>
    rw [card_cons,card_cons]
    rcases List.mem_cons.mp hz with he | hm
    · subst x
      have hm := card_mono xs h
      simp [hp,hq]; omega
    · have hlt := ih hm
      by_cases hpx : P x
      · simp [hpx,h x hpx]; omega
      · by_cases hqx : Q x <;> simp [hpx,hqx] <;> omega

theorem card_disjoint_union (vs : List V) {P Q : V → Prop}
    (h : ∀ x, P x → ¬ Q x) :
    card vs (fun x => P x ∨ Q x) = card vs P + card vs Q := by
  induction vs with
  | nil => simp [card]
  | cons x xs ih =>
    rw [card_cons,card_cons,card_cons,ih]
    by_cases hp : P x
    · simp [hp,h x hp]; omega
    · by_cases hq : Q x <;> simp [hp,hq] <;> omega

theorem card_zero (vs : List V) {P : V → Prop}
    (h : ∀ x, x ∈ vs → ¬ P x) : card vs P = 0 := by
  induction vs with
  | nil => simp [card]
  | cons x xs ih =>
    rw [card_cons,ih (fun y hy => h y (List.mem_cons.mpr (Or.inr hy)))]
    simp [h x (List.mem_cons.mpr (Or.inl rfl))]

theorem card_singleton (vs : List V) {z : V} (hn : vs.Nodup) (hz : z ∈ vs) :
    card vs (fun x => x = z) = 1 := by
  induction vs with
  | nil => simp at hz
  | cons x xs ih =>
    rw [card_cons]
    have ⟨hx, hxs⟩ := List.nodup_cons.mp hn
    rcases List.mem_cons.mp hz with he | hm
    · subst x
      have hzero := card_zero xs (P := fun x => x = z) (fun u hu he => hx (he ▸ hu))
      simp [hzero]
    · have hne : x ≠ z := fun e => hx (e.symm ▸ hm)
      simp [ih hxs hm,hne]

theorem card_erase (vs : List V) {D : V → Prop} {z : V}
    (hn : vs.Nodup) (hm : z ∈ vs) (hz : D z) :
    card vs D = card vs (Erase D z) + 1 := by
  have h := card_disjoint_union vs (P := Erase D z) (Q := fun x => x = z) (fun x hx => hx.2)
  have he : card vs D = card vs (fun x => Erase D z x ∨ x = z) := by
    apply card_congr
    intro x
    constructor
    · intro hx
      by_cases h : x = z
      · exact Or.inr h
      · exact Or.inl ⟨hx,h⟩
    · intro hx
      rcases hx with ⟨hx,_⟩ | he
      · exact hx
      · exact he.symm ▸ hz
  rw [he,h,card_singleton vs hn hm]

theorem card_swap (vs : List V) {D : V → Prop} {z y : V}
    (hn : vs.Nodup) (hzmem : z ∈ vs) (hymem : y ∈ vs) (hz : D z) (hy : ¬ D y) :
    card vs (Swap D z y) = card vs D := by
  unfold Swap
  rw [card_disjoint_union vs (P := Erase D z) (Q := fun x => x = y) (fun x hx e => hy (e ▸ hx.1)),
    card_singleton vs hn hymem,card_erase vs hn hzmem hz]


def LeafAt (l s : V) : Prop := a l s ∧ ∀ x, a l x → x = s
def Leaf (l : V) : Prop := ∃ s, LeafAt a l s
def Support (s : V) : Prop := ∃ l, LeafAt a l s
def Weak (s : V) : Prop := ∃ l, LeafAt a l s ∧ ∀ k, LeafAt a k s → k = l
def Residual (v : V) : Prop := ¬ Leaf a v ∧ ¬ Support a v

def GoodGraph : Prop := Symmetric a ∧ Loopless a ∧
  (∀ v, ∃ u, a v u) ∧ ∀ l s, LeafAt a l s → ¬ Leaf a s

def Valid (D : V → Prop) : Prop := Dom a D ∧
  (∀ s, Support a s → D s) ∧ ∀ l, Leaf a l → ¬ D l

def Mark (D : V → Prop) (s : V) : Prop := Weak a s ∧
  ∀ x, a s x → ¬ Leaf a x → D x

def Added (D : V → Prop) (l : V) : Prop := ∃ s, LeafAt a l s ∧ Mark a D s

def Lift (D : V → Prop) : V → Prop := fun x => D x ∨ Added a D x

noncomputable def Score (vs : List V) (D : V → Prop) : Nat :=
  card vs D + card vs (Added a D)

def Optimal (vs : List V) (D : V → Prop) : Prop :=
  Valid a D ∧ ∀ E, Valid a E → Score a vs D ≤ Score a vs E

def Bad (D : V → Prop) (z : V) : Prop :=
  D z ∧ Residual a z ∧ ¬ HasTwo a D z

theorem leaf_at_unique {l s t : V} (hs : LeafAt a l s) (ht : LeafAt a l t) : t = s :=
  hs.2 t ht.1

theorem weak_support {s : V} (h : Weak a s) : Support a s := by
  obtain ⟨l,hl,_⟩ := h
  exact ⟨l,hl⟩

theorem support_not_leaf {s : V} (hg : GoodGraph a) (hs : Support a s) : ¬ Leaf a s := by
  obtain ⟨l,hl⟩ := hs
  exact hg.2.2.2 l s hl

theorem residual_degree {v : V} (hg : GoodGraph a) (hv : Residual a v) : DegTwo a v := by
  obtain ⟨x,hx⟩ := hg.2.2.1 v
  have hy : ∃ y, a v y ∧ y ≠ x := by
    apply Classical.byContradiction
    intro h
    apply hv.1
    refine ⟨x,hx,?_⟩
    intro y hy
    by_cases hxy : y = x
    · exact hxy
    · exact False.elim (h ⟨y,hy,hxy⟩)
  obtain ⟨y,hy,hyx⟩ := hy
  exact ⟨x,y,Ne.symm hyx,hx,hy⟩

theorem residual_no_leaf_neighbor {v l : V} (hs : Symmetric a)
    (hv : Residual a v) (hl : Leaf a l) : ¬ a v l := by
  intro h
  obtain ⟨s,hls⟩ := hl
  have hvs := hls.2 v (hs v l h)
  exact hv.2 ⟨l,hvs.symm ▸ hls⟩

theorem selected_nonsupport_residual {D : V → Prop} {z : V}
    (hD : Valid a D) (hz : D z) (hs : ¬ Support a z) : Residual a z :=
  ⟨fun hl => hD.2.2 z hl hz,hs⟩

theorem added_leaf {D : V → Prop} {l : V} (h : Added a D l) : Leaf a l := by
  obtain ⟨s,hs,_⟩ := h
  exact ⟨s,hs⟩

theorem added_mono {D E : V → Prop} (h : ∀ x, D x → E x) :
    ∀ x, Added a D x → Added a E x := by
  intro l hl
  obtain ⟨s,hs,hm,hn⟩ := hl
  exact ⟨s,hs,hm,fun x hx hnl => h x (hn x hx hnl)⟩

theorem score_lift (vs : List V) {D : V → Prop} (hD : Valid a D) :
    Score a vs D = card vs (Lift a D) := by
  unfold Score Lift
  symm
  exact card_disjoint_union vs (fun x hx ha => hD.2.2 x (added_leaf a ha) hx)

theorem valid_erase {D : V → Prop} {z : V} (hD : Valid a D)
    (hz : Residual a z) (hd : Dom a (Erase D z)) : Valid a (Erase D z) := by
  refine ⟨hd,?_,?_⟩
  · intro s hs
    exact ⟨hD.2.1 s hs,fun e => hz.2 (e ▸ hs)⟩
  · intro l hl h
    exact hD.2.2 l hl h.1

theorem optimal_erase_forbidden (vs : List V) (hn : vs.Nodup) (hc : ∀ x, x ∈ vs)
    {D : V → Prop} {z : V} (hD : Optimal a vs D) (hz : Residual a z) (hdz : D z) :
    ¬ Dom a (Erase D z) := by
  intro hd
  have hvalid := valid_erase a hD.1 hz hd
  have hopt := hD.2 _ hvalid
  have hcard := card_erase vs hn (hc z) hdz
  have hadd := card_mono vs (added_mono a (D := Erase D z) (E := D) (fun _ hx => hx.1))
  unfold Score at hopt
  omega

theorem erase_closed_dom {D : V → Prop} {z : V}
    (hs : Symmetric a) (hl : Loopless a) (hd : Dom a D)
    (hdeg : DegTwo a z) (hclosed : Closed a D z) : Dom a (Erase D z) := by
  intro u hu
  by_cases huz : u = z
  · subst u
    obtain ⟨w,hwz,hw⟩ := other_neighbor a hdeg (v := z)
    exact ⟨w,⟨hclosed w hw,hwz⟩,hw⟩
  · have hnot : ¬ D u := fun h => hu ⟨h,huz⟩
    obtain ⟨w,hw,huw⟩ := hd u hnot
    have hwz : w ≠ z := by
      intro he
      subst w
      exact hnot (hclosed u (hs u z huw))
    exact ⟨w,⟨hw,hwz⟩,huw⟩

theorem bad_has_unique_outside (vs : List V) (hn : vs.Nodup) (hc : ∀ x, x ∈ vs)
    (hg : GoodGraph a) {D : V → Prop} {z : V}
    (hD : Optimal a vs D) (hz : Bad a D z) : ∃ y, OutsideOne a D z y := by
  have hnclosed : ¬ Closed a D z := fun h =>
    optimal_erase_forbidden a vs hn hc hD hz.2.1 hz.1
      (erase_closed_dom a hg.1 hg.2.1 hD.1.1 (residual_degree a hg hz.2.1) h)
  have he : ∃ y, a z y ∧ ¬ D y := by
    apply Classical.byContradiction
    intro h
    apply hnclosed
    intro y hy
    by_cases hyd : D y
    · exact hyd
    · exact False.elim (h ⟨y,hy,hyd⟩)
  obtain ⟨y,hy,hyd⟩ := he
  refine ⟨y,hyd,hy,?_⟩
  intro x hx hxd
  by_cases hxy : x = y
  · exact hxy
  · exact False.elim (hz.2.2 ⟨x,y,hxy,hx,hy,hxd,hyd⟩)

theorem valid_swap {D : V → Prop} {z y : V} (hg : GoodGraph a)
    (hD : Valid a D) (hzR : Residual a z) (hyR : Residual a y)
    (hone : OutsideOne a D z y) : Valid a (Swap D z y) := by
  refine ⟨swap_dom a hg.1 hD.1 hone,?_,?_⟩
  · intro s hs
    exact Or.inl ⟨hD.2.1 s hs,fun h => hzR.2 (h ▸ hs)⟩
  · intro l hl h
    rcases h with ⟨hd,_⟩ | he
    · exact hD.2.2 l hl hd
    · exact hyR.1 (he ▸ hl)

theorem added_swap_subset {D : V → Prop} {z y : V}
    (hD : Valid a D) (hzR : Residual a z)
    (huniq : ∀ w, D w → a y w → w = z) (hsym : Symmetric a) :
    ∀ l, Added a (Swap D z y) l → Added a D l := by
  intro l hl
  obtain ⟨s,hls,hw,hm⟩ := hl
  have hs : Support a s := ⟨l,hls⟩
  refine ⟨s,hls,hw,?_⟩
  intro x hsx hnl
  rcases hm x hsx hnl with ⟨hd,_⟩ | he
  · exact hd
  · subst x
    have hsz := huniq s (hD.2.1 s hs) (hsym s y hsx)
    exact False.elim (hzR.2 (hsz ▸ hs))

theorem optimal_swap_bad (vs : List V) (hn : vs.Nodup) (hc : ∀ x, x ∈ vs)
    (hg : GoodGraph a) {D : V → Prop} {z y : V}
    (hD : Optimal a vs D) (hz : Bad a D z) (hone : OutsideOne a D z y) :
    Optimal a vs (Swap D z y) ∧ Score a vs (Swap D z y) = Score a vs D ∧
    card vs (Bad a (Swap D z y)) < card vs (Bad a D) ∧
    (∀ l, Added a D l ↔ Added a (Swap D z y) l) ∧
    (∀ v, Residual a v → PrivateWitness a D v → PrivateWitness a (Swap D z y) v) := by
  have huniq := unique_selected a hg.1 hg.2.1 hD.1.1 hz.1 hone
    (residual_degree a hg hz.2.1) (optimal_erase_forbidden a vs hn hc hD hz.2.1 hz.1)
  have hyR : Residual a y := by
    refine ⟨?_,?_⟩
    · intro hl
      obtain ⟨s,hls⟩ := hl
      have hs : Support a s := ⟨y,hls⟩
      have hsz := huniq s (hD.1.2.1 s hs) hls.1
      exact hz.2.1.2 (hsz ▸ hs)
    · intro hs
      exact hone.1 (hD.1.2.1 y hs)
  have hvalid := valid_swap a hg hD.1 hz.2.1 hyR hone
  have hcard := card_swap vs hn (hc z) (hc y) hz.1 hone.1
  have hadd := card_mono vs (added_swap_subset a hD.1 hz.2.1 huniq hg.1)
  have hsle : Score a vs (Swap D z y) ≤ Score a vs D := by
    unfold Score; omega
  have hseq := Nat.le_antisymm hsle (hD.2 _ hvalid)
  have hnewtwo := swap_new_two a hg.1 hg.2.1 hz.1 hone (residual_degree a hg hyR) huniq
  have hbsub : ∀ u, Bad a (Swap D z y) u → Bad a D u := by
    intro u hu
    rcases hu.1 with ⟨hud,huz⟩ | huy
    · refine ⟨hud,hu.2.1,?_⟩
      intro ht
      exact hu.2.2 (swap_old_two a hg.1 hud huz huniq ht)
    · subst u
      exact False.elim (hu.2.2 hnewtwo)
  have hznbad : ¬ Bad a (Swap D z y) z := by
    intro hb
    rcases hb.1 with ⟨_,hne⟩ | he
    · exact hne rfl
    · exact hone.1 (he ▸ hz.1)
  have hmarks : ∀ l, Added a D l ↔ Added a (Swap D z y) l := by
    intro l
    constructor
    · intro hd
      by_cases hs : Added a (Swap D z y) l
      · exact hs
      · have hlt := card_strict vs (added_swap_subset a hD.1 hz.2.1 huniq hg.1) (hc l) hd hs
        unfold Score at hseq
        omega
    · exact added_swap_subset a hD.1 hz.2.1 huniq hg.1 l
  refine ⟨⟨hvalid,fun E hE => Nat.le_trans hsle (hD.2 E hE)⟩,hseq,
    card_strict vs hbsub (hc z) hz hznbad,hmarks,?_⟩
  intro v hvR hp
  exact swap_private a hg.1 hz.1 hone (residual_degree a hg hvR) hp huniq

theorem repair_optimum (vs : List V) (hn : vs.Nodup) (hc : ∀ x, x ∈ vs)
    (hg : GoodGraph a) {D : V → Prop} (hD : Optimal a vs D) :
    ∃ E, Optimal a vs E ∧ Score a vs E = Score a vs D ∧
      (∀ z, E z → Residual a z → HasTwo a E z) ∧
      (∀ l, Added a D l ↔ Added a E l) ∧
      (∀ v, Residual a v → PrivateWitness a D v → PrivateWitness a E v) := by
  classical
  let P := fun n : Nat => ∀ D, Optimal a vs D → card vs (Bad a D) = n →
    ∃ E, Optimal a vs E ∧ Score a vs E = Score a vs D ∧
      (∀ z, E z → Residual a z → HasTwo a E z) ∧
      (∀ l, Added a D l ↔ Added a E l) ∧
      (∀ v, Residual a v → PrivateWitness a D v → PrivateWitness a E v)
  have hall : ∀ n, P n := by
    intro n
    induction n using Nat.strongRecOn with
    | ind n ih =>
      intro D hD hnD
      by_cases hbad : ∃ z, Bad a D z
      · obtain ⟨z,hz⟩ := hbad
        obtain ⟨y,hy⟩ := bad_has_unique_outside a vs hn hc hg hD hz
        obtain ⟨hO,hEq,hLt,hMarks,hPriv⟩ := optimal_swap_bad a vs hn hc hg hD hz hy
        have hltn : card vs (Bad a (Swap D z y)) < n := hnD ▸ hLt
        obtain ⟨E,hE,hES,hTwo,hME,hPE⟩ := ih _ hltn _ hO rfl
        exact ⟨E,hE,hES.trans hEq,hTwo,fun l => (hMarks l).trans (hME l),fun v hv hp => hPE v hv (hPriv v hv hp)⟩
      · refine ⟨D,hD,rfl,?_,fun _ => Iff.rfl,fun _ _ hp => hp⟩
        intro z hz hR
        by_cases ht : HasTwo a D z
        · exact ht
        · exact False.elim (hbad ⟨z,hz,hR,ht⟩)
  exact hall _ D hD rfl


theorem dom_mono {D E : V → Prop} (hd : Dom a D) (h : ∀ x, D x → E x) : Dom a E := by
  intro u hu
  obtain ⟨w,hw,huw⟩ := hd u (fun hd => hu (h u hd))
  exact ⟨w,h w hw,huw⟩

theorem leaf_not_added_if_unmarked {D : V → Prop} {l s : V}
    (hl : LeafAt a l s) (hm : ¬ Mark a D s) : ¬ Added a D l := by
  intro h
  obtain ⟨t,ht,htm⟩ := h
  exact hm (leaf_at_unique a hl ht ▸ htm)

theorem lift_leaf_outside {D : V → Prop} {l s : V} (hD : Valid a D)
    (hl : LeafAt a l s) (hm : ¬ Mark a D s) : ¬ Lift a D l := by
  intro h
  rcases h with hd | ha
  · exact hD.2.2 l ⟨s,hl⟩ hd
  · exact leaf_not_added_if_unmarked a hl hm ha

theorem lift_support_cert {D : V → Prop} {s : V} (hg : GoodGraph a)
    (hD : Valid a D) (hs : Support a s) : Closed a (Lift a D) s ∨ HasTwo a (Lift a D) s := by
  classical
  by_cases hw : Weak a s
  · obtain ⟨l,hl,huniq⟩ := hw
    by_cases hm : Mark a D s
    · left
      intro x hx
      by_cases hleaf : Leaf a x
      · obtain ⟨t,hxt⟩ := hleaf
        have hts : t = s := (hxt.2 s (hg.1 s x hx)).symm
        have hxs : LeafAt a x s := hts ▸ hxt
        have hxl := huniq x hxs
        exact Or.inr ⟨s,hxs,hm⟩
      · exact Or.inl (hm.2 x hx hleaf)
    · right
      have he : ∃ x, a s x ∧ ¬ Leaf a x ∧ ¬ D x := by
        apply Classical.byContradiction
        intro h
        apply hm
        refine ⟨⟨l,hl,huniq⟩,?_⟩
        intro x hx hnl
        by_cases hd : D x
        · exact hd
        · exact False.elim (h ⟨x,hx,hnl,hd⟩)
      obtain ⟨x,hx,hnl,hxd⟩ := he
      refine ⟨l,x,?_,hg.1 l s hl.1,hx,lift_leaf_outside a hD hl hm,?_⟩
      · intro he
        exact hnl (he ▸ (show Leaf a l from ⟨s,hl⟩))
      · intro h
        rcases h with hd | ha
        · exact hxd hd
        · exact hnl (added_leaf a ha)
  · right
    obtain ⟨l,hl⟩ := hs
    have he : ∃ k, LeafAt a k s ∧ k ≠ l := by
      apply Classical.byContradiction
      intro h
      apply hw
      refine ⟨l,hl,?_⟩
      intro k hk
      by_cases he : k = l
      · exact he
      · exact False.elim (h ⟨k,hk,he⟩)
    obtain ⟨k,hk,hkl⟩ := he
    have hm : ¬ Mark a D s := fun h => hw h.1
    exact ⟨l,k,Ne.symm hkl,hg.1 l s hl.1,hg.1 k s hk.1,
      lift_leaf_outside a hD hl hm,lift_leaf_outside a hD hk hm⟩

theorem lift_residual_two {D : V → Prop} {z : V} (hg : GoodGraph a)
    (hz : Residual a z) (htwo : HasTwo a D z) : HasTwo a (Lift a D) z := by
  obtain ⟨x,y,hxy,hzx,hzy,hxd,hyd⟩ := htwo
  refine ⟨x,y,hxy,hzx,hzy,?_,?_⟩
  · intro h
    rcases h with hd | ha
    · exact hxd hd
    · exact residual_no_leaf_neighbor a hg.1 hz (added_leaf a ha) hzx
  · intro h
    rcases h with hd | ha
    · exact hyd hd
    · exact residual_no_leaf_neighbor a hg.1 hz (added_leaf a ha) hzy

theorem lift_cert {D : V → Prop} (hg : GoodGraph a) (hD : Valid a D)
    (htwo : ∀ z, D z → Residual a z → HasTwo a D z) : Cert a (Lift a D) := by
  refine ⟨dom_mono a hD.1 (fun _ hx => Or.inl hx),?_⟩
  intro x hx
  rcases hx with hd | ha
  · by_cases hs : Support a x
    · exact lift_support_cert a hg hD hs
    · exact Or.inr (lift_residual_two a hg (selected_nonsupport_residual a hD hd hs)
        (htwo x hd (selected_nonsupport_residual a hD hd hs)))
  · left
    obtain ⟨s,hls,_⟩ := ha
    intro y hxy
    exact Or.inl (hls.2 y hxy ▸ hD.2.1 s ⟨x,hls⟩)

theorem cert_forces_support {C : V → Prop} {s : V} (hC : Cert a C)
    (hs : Support a s) : C s := by
  classical
  by_cases hcs : C s
  · exact hcs
  · obtain ⟨l,hls⟩ := hs
    have hcl : C l := by
      by_cases hcl : C l
      · exact hcl
      · obtain ⟨w,hw,hlw⟩ := hC.1 l hcl
        exact False.elim (hcs (hls.2 w hlw ▸ hw))
    rcases hC.2 l hcl with hclo | htwo
    · exact False.elim (hcs (hclo s hls.1))
    · obtain ⟨x,y,hxy,hlx,hly,_,_⟩ := htwo
      exact False.elim (hxy ((hls.2 x hlx).trans (hls.2 y hly).symm))

def DropLeaves (C : V → Prop) : V → Prop := fun x => C x ∧ ¬ Leaf a x

theorem drop_leaves_valid {C : V → Prop} (hg : GoodGraph a) (hC : Cert a C) :
    Valid a (DropLeaves a C) := by
  have hsup : ∀ s, Support a s → DropLeaves a C s :=
    fun s hs => ⟨cert_forces_support a hC hs,support_not_leaf a hg hs⟩
  refine ⟨?_,hsup,fun l hl hd => hd.2 hl⟩
  intro u hu
  by_cases hl : Leaf a u
  · obtain ⟨s,hls⟩ := hl
    exact ⟨s,hsup s ⟨u,hls⟩,hls.1⟩
  · have hnot : ¬ C u := fun h => hu ⟨h,hl⟩
    obtain ⟨w,hw,huw⟩ := hC.1 u hnot
    have hwnl : ¬ Leaf a w := by
      intro hwl
      obtain ⟨s,hws⟩ := hwl
      have hus : u = s := hws.2 u (hg.1 u w huw)
      exact hu (hsup u ⟨w,hus ▸ hws⟩)
    exact ⟨w,⟨hw,hwnl⟩,huw⟩

theorem drop_leaves_added_subset {C : V → Prop} (hg : GoodGraph a)
    (hC : Cert a C) : ∀ x, Added a (DropLeaves a C) x → C x := by
  intro l hl
  obtain ⟨s,hls,hw,hm⟩ := hl
  have hs : C s := cert_forces_support a hC ⟨l,hls⟩
  by_cases hcl : C l
  · exact hcl
  · rcases hC.2 s hs with hclosed | htwo
    · exact False.elim (hcl (hclosed l (hg.1 l s hls.1)))
    · obtain ⟨x,y,hxy,hsx,hsy,hxd,hyd⟩ := htwo
      have only : ∀ u, a s u → ¬ C u → u = l := by
        intro u hsu hcu
        by_cases hnl : Leaf a u
        · obtain ⟨t,hut⟩ := hnl
          have hst := hut.2 s (hg.1 s u hsu)
          have hus : LeafAt a u s := hst.symm ▸ hut
          obtain ⟨k,hk,huniq⟩ := hw
          exact (huniq u hus).trans (huniq l hls).symm
        · exact False.elim (hcu (hm u hsu hnl).1)
      exact False.elim (hxy ((only x hsx hxd).trans (only y hsy hyd).symm))

theorem drop_leaves_lower (vs : List V) {C : V → Prop} (hg : GoodGraph a)
    (hC : Cert a C) : Score a vs (DropLeaves a C) ≤ card vs C := by
  rw [score_lift a vs (drop_leaves_valid a hg hC)]
  apply card_mono
  intro x hx
  rcases hx with hd | ha
  · exact hd.1
  · exact drop_leaves_added_subset a hg hC x ha

theorem exists_min_cost {T : Type} (P : T → Prop) (cost : T → Nat)
    (h : ∃ x, P x) : ∃ x, P x ∧ ∀ y, P y → cost x ≤ cost y := by
  obtain ⟨x,hx⟩ := h
  let Q := fun n : Nat => ∀ x, P x → cost x = n →
    ∃ z, P z ∧ ∀ y, P y → cost z ≤ cost y
  have hall : ∀ n, Q n := by
    intro n
    induction n using Nat.strongRecOn with
    | ind n ih =>
      intro x hx hxn
      by_cases hlt : ∃ y, P y ∧ cost y < n
      · obtain ⟨y,hy,hylt⟩ := hlt
        exact ih (cost y) hylt y hy rfl
      · refine ⟨x,hx,?_⟩
        intro y hy
        have hnlt : ¬ cost y < n := fun h => hlt ⟨y,hy,h⟩
        omega
  exact hall (cost x) x hx rfl

theorem valid_all_nonleaves (hg : GoodGraph a) : Valid a (fun x => ¬ Leaf a x) := by
  refine ⟨?_,fun s hs => support_not_leaf a hg hs,fun l hl h => h hl⟩
  intro u hu
  have hl : Leaf a u := Classical.byContradiction hu
  obtain ⟨s,hls⟩ := hl
  exact ⟨s,hg.2.2.2 u s hls,hls.1⟩

theorem optimum_exists (vs : List V) (hg : GoodGraph a) : ∃ D, Optimal a vs D :=
  exists_min_cost (Valid a) (Score a vs) ⟨_,valid_all_nonleaves a hg⟩

def MinCert (vs : List V) (C : V → Prop) : Prop :=
  Cert a C ∧ ∀ E, Cert a E → card vs C ≤ card vs E

theorem minimum_from_optimum (vs : List V) (hn : vs.Nodup) (hc : ∀ x, x ∈ vs)
    (hg : GoodGraph a) {D : V → Prop} (hD : Optimal a vs D) :
    ∃ C, MinCert a vs C ∧ card vs C = Score a vs D ∧
      (∀ v, Residual a v → PrivateWitness a D v → PrivateWitness a C v) := by
  obtain ⟨E,hE,hES,hTwo,_hME,hPE⟩ := repair_optimum a vs hn hc hg hD
  have hcert := lift_cert a hg hE.1 hTwo
  have hscore : card vs (Lift a E) = Score a vs D := (score_lift a vs hE.1).symm.trans hES
  refine ⟨Lift a E,⟨hcert,?_⟩,hscore,?_⟩
  · intro F hF
    rw [hscore]
    exact Nat.le_trans (hD.2 _ (drop_leaves_valid a hg hF)) (drop_leaves_lower a vs hg hF)
  · intro v hvR hp
    have hpr := hPE v hvR hp
    refine ⟨Or.inl hpr.1,?_,?_⟩
    · intro u hvu hu
      rcases hu with he | ha
      · exact hpr.2.1 u hvu he
      · exact residual_no_leaf_neighbor a hg.1 hvR (added_leaf a ha) hvu
    · intro u hvu
      obtain ⟨w,hw,hwv,huw⟩ := hpr.2.2 u hvu
      exact ⟨w,Or.inl hw,hwv,huw⟩

theorem minimum_drop_optimal (vs : List V) (hn : vs.Nodup) (hc : ∀ x, x ∈ vs)
    (hg : GoodGraph a) {C : V → Prop} (hC : MinCert a vs C) :
    Optimal a vs (DropLeaves a C) ∧ Score a vs (DropLeaves a C) = card vs C := by
  obtain ⟨D,hD⟩ := optimum_exists a vs hg
  obtain ⟨E,hE,hES,_⟩ := minimum_from_optimum a vs hn hc hg hD
  have hCD := hC.2 E hE.1
  rw [hES] at hCD
  have hlow := drop_leaves_lower a vs hg hC.1
  have hvalid := drop_leaves_valid a hg hC.1
  have hmin := hD.2 _ hvalid
  have heq : Score a vs (DropLeaves a C) = card vs C := by omega
  refine ⟨⟨hvalid,?_⟩,heq⟩
  intro F hF
  rw [heq]
  exact Nat.le_trans hCD (hD.2 F hF)


-- Literal induced deletion, with the original vertex enumeration retained.
def DomDelete (v : V) (D : V → Prop) : Prop :=
  ∀ u, u ≠ v → ¬ D u → ∃ w, D w ∧ a u w

def ClosedDelete (v : V) (D : V → Prop) (u : V) : Prop :=
  ∀ x, x ≠ v → a u x → D x

def TwoDelete (v : V) (D : V → Prop) (u : V) : Prop :=
  ∃ x y, x ≠ y ∧ x ≠ v ∧ y ≠ v ∧ a u x ∧ a u y ∧ ¬ D x ∧ ¬ D y

def CertDelete (v : V) (D : V → Prop) : Prop :=
  ¬ D v ∧ DomDelete a v D ∧
  ∀ u, D u → ClosedDelete a v D u ∨ TwoDelete a v D u

def MinCertDelete (vs : List V) (v : V) (D : V → Prop) : Prop :=
  CertDelete a v D ∧ ∀ E, CertDelete a v E → card vs D ≤ card vs E

def Critical (vs : List V) (v : V) : Prop :=
  ∃ C D, MinCert a vs C ∧ CertDelete a v D ∧ card vs D < card vs C

def Stable (vs : List V) (v : V) : Prop := ¬ Critical a vs v

def Insert (D : V → Prop) (v : V) : V → Prop := fun u => D u ∨ u = v

theorem card_insert (vs : List V) {D : V → Prop} {v : V} (hn : vs.Nodup)
    (hv : v ∈ vs) (hD : ¬ D v) : card vs (Insert D v) = card vs D + 1 := by
  unfold Insert
  rw [card_disjoint_union vs (P := D) (Q := fun x => x = v) (fun x hx he => hD (he ▸ hx)),
    card_singleton vs hn hv]

theorem min_cert_exists (vs : List V) : ∃ C, MinCert a vs C := by
  apply exists_min_cost (Cert a) (card vs)
  exact ⟨fun _ => True,⟨fun _ h => False.elim (h trivial),fun _ _ => Or.inl (fun _ _ => trivial)⟩⟩

theorem min_cert_delete_exists (vs : List V) (v : V) : ∃ C, MinCertDelete a vs v C := by
  apply exists_min_cost (CertDelete a v) (card vs)
  refine ⟨fun x => x ≠ v, ?_, ?_, ?_⟩
  · exact fun h => h rfl
  · intro u huv hn
    exact False.elim (hn huv)
  · intro u hu
    exact Or.inl (fun x hx _ => hx)

theorem critical_minimum_values (vs : List V) {v : V} {C D : V → Prop}
    (hC : MinCert a vs C) (hD : MinCertDelete a vs v D) :
    Critical a vs v ↔ card vs D < card vs C := by
  constructor
  · intro h
    obtain ⟨C',D',hC',hD',hlt⟩ := h
    have he := Nat.le_antisymm (hC.2 C' hC'.1) (hC'.2 C hC.1)
    exact Nat.lt_of_le_of_lt (hD.2 D' hD') (he.symm ▸ hlt)
  · exact fun h => ⟨C,D,hC,hD.1,h⟩

theorem cert_delete_forces_old_support {v s l : V} {D : V → Prop}
    (hD : CertDelete a v D) (hls : LeafAt a l s) (hsv : s ≠ v) (hlv : l ≠ v) : D s := by
  classical
  by_cases hs : D s
  · exact hs
  · have hl : D l := by
      by_cases hl : D l
      · exact hl
      · obtain ⟨w,hw,hlw⟩ := hD.2.1 l hlv hl
        exact False.elim (hs (hls.2 w hlw ▸ hw))
    rcases hD.2.2 l hl with hcl | htwo
    · exact False.elim (hs (hcl s hsv hls.1))
    · obtain ⟨x,y,hxy,_,_,hlx,hly,_,_⟩ := htwo
      exact False.elim (hxy ((hls.2 x hlx).trans (hls.2 y hly).symm))

theorem residual_delete_old_supports {v : V} {D : V → Prop}
    (hv : Residual a v) (hD : CertDelete a v D) : ∀ s, Support a s → D s := by
  intro s hs
  obtain ⟨l,hls⟩ := hs
  exact cert_delete_forces_old_support a hD hls
    (fun h => hv.2 (h ▸ (show Support a s from ⟨l,hls⟩)))
    (fun h => hv.1 (h ▸ (show Leaf a l from ⟨s,hls⟩)))

theorem residual_delete_valid_if_neighbor {v : V} {D : V → Prop} (hg : GoodGraph a)
    (hv : Residual a v) (hD : CertDelete a v D) (hn : ∃ w, D w ∧ a v w) :
    Valid a (DropLeaves a D) := by
  have hs : ∀ s, Support a s → DropLeaves a D s := fun s h =>
    ⟨residual_delete_old_supports a hv hD s h,support_not_leaf a hg h⟩
  refine ⟨?_,hs,fun l hl hd => hd.2 hl⟩
  intro u hu
  by_cases hl : Leaf a u
  · obtain ⟨s,hls⟩ := hl
    exact ⟨s,hs s ⟨u,hls⟩,hls.1⟩
  · have hnot : ¬ D u := fun h => hu ⟨h,hl⟩
    have he : ∃ w, D w ∧ a u w := by
      by_cases huv : u = v
      · subst u; exact hn
      · exact hD.2.1 u huv hnot
    obtain ⟨w,hw,huw⟩ := he
    have hwnl : ¬ Leaf a w := by
      intro hwl
      obtain ⟨s,hws⟩ := hwl
      have hus : u = s := hws.2 u (hg.1 u w huw)
      exact hu (hs u ⟨w,hus ▸ hws⟩)
    exact ⟨w,⟨hw,hwnl⟩,huw⟩

theorem residual_delete_marks_subset {v : V} {D : V → Prop} (hg : GoodGraph a)
    (hv : Residual a v) (hD : CertDelete a v D) :
    ∀ x, Added a (DropLeaves a D) x → D x := by
  intro l hl
  obtain ⟨s,hls,hw,hm⟩ := hl
  have hs : D s := residual_delete_old_supports a hv hD s ⟨l,hls⟩
  by_cases hcl : D l
  · exact hcl
  · have hlv : l ≠ v := fun h => hv.1 (h ▸ (show Leaf a l from ⟨s,hls⟩))
    rcases hD.2.2 s hs with hclosed | htwo
    · exact False.elim (hcl (hclosed l hlv (hg.1 l s hls.1)))
    · obtain ⟨x,y,hxy,_,_,hsx,hsy,hxd,hyd⟩ := htwo
      have only : ∀ u, a s u → ¬ D u → u = l := by
        intro u hsu hcu
        by_cases hnl : Leaf a u
        · obtain ⟨t,hut⟩ := hnl
          have hst := hut.2 s (hg.1 s u hsu)
          have hus : LeafAt a u s := hst.symm ▸ hut
          obtain ⟨k,hk,huniq⟩ := hw
          exact (huniq u hus).trans (huniq l hls).symm
        · exact False.elim (hcu (hm u hsu hnl).1)
      exact False.elim (hxy ((only x hsx hxd).trans (only y hsy hyd).symm))

theorem residual_delete_neighbor_lower (vs : List V) (hg : GoodGraph a)
    {v : V} {D : V → Prop} (hv : Residual a v) (hD : CertDelete a v D)
    (hn : ∃ w, D w ∧ a v w) : Score a vs (DropLeaves a D) ≤ card vs D := by
  rw [score_lift a vs (residual_delete_valid_if_neighbor a hg hv hD hn)]
  apply card_mono
  intro x hx
  rcases hx with hd | ha
  · exact hd.1
  · exact residual_delete_marks_subset a hg hv hD x ha

theorem deletion_insert_cert {v : V} {D : V → Prop} (hs : Symmetric a)
    (hl : Loopless a) (hD : CertDelete a v D)
    (hv : DegTwo a v) (hn : ∀ w, a v w → ¬ D w) : Cert a (Insert D v) := by
  refine ⟨?_,?_⟩
  · intro u hu
    obtain ⟨w,hw,huw⟩ := hD.2.1 u (fun h => hu (Or.inr h)) (fun h => hu (Or.inl h))
    exact ⟨w,Or.inl hw,huw⟩
  · intro u hu
    rcases hu with hd | huv
    · rcases hD.2.2 u hd with hclosed | htwo
      · left
        intro x hux
        by_cases hxv : x = v
        · exact Or.inr hxv
        · exact Or.inl (hclosed x hxv hux)
      · right
        obtain ⟨x,y,hxy,hxv,hyv,hux,huy,hxd,hyd⟩ := htwo
        exact ⟨x,y,hxy,hux,huy,fun h => h.elim hxd hxv,fun h => h.elim hyd hyv⟩
    · subst u
      right
      obtain ⟨x,y,hxy,hvx,hvy⟩ := hv
      exact ⟨x,y,hxy,hvx,hvy,
        fun h => h.elim (hn x hvx) (fun e => hl v (e ▸ hvx)),
        fun h => h.elim (hn y hvy) (fun e => hl v (e ▸ hvy))⟩

theorem deletion_insert_private {v : V} {D : V → Prop} (hl : Loopless a)
    (hD : CertDelete a v D) (hn : ∀ w, a v w → ¬ D w) :
    PrivateWitness a (Insert D v) v := by
  refine ⟨Or.inr rfl,?_,?_⟩
  · intro u hvu h
    exact h.elim (hn u hvu) (fun e => hl v (e ▸ hvu))
  · intro u hvu
    have huv : u ≠ v := fun e => hl v (e ▸ hvu)
    obtain ⟨w,hw,huw⟩ := hD.2.1 u huv (hn u hvu)
    exact ⟨w,Or.inl hw,fun e => hD.1 (e ▸ hw),huw⟩

theorem private_drop_leaves {C : V → Prop} {v : V} (hg : GoodGraph a)
    (hv : Residual a v) (hC : Cert a C) (hp : PrivateWitness a C v) :
    PrivateWitness a (DropLeaves a C) v := by
  refine ⟨⟨hp.1,hv.1⟩,fun u hu hd => hp.2.1 u hu hd.1,?_⟩
  intro u hvu
  obtain ⟨w,hw,hwv,huw⟩ := hp.2.2 u hvu
  have hwnl : ¬ Leaf a w := by
    intro hwl
    obtain ⟨s,hws⟩ := hwl
    have hus : u = s := hws.2 u (hg.1 u w huw)
    exact hp.2.1 u hvu (cert_forces_support a hC ⟨w,hus ▸ hws⟩)
  exact ⟨w,⟨hw,hwnl⟩,hwv,huw⟩

theorem private_cert_delete {C : V → Prop} {v : V} (hs : Symmetric a)
    (hC : Cert a C) (hp : PrivateWitness a C v) : CertDelete a v (Erase C v) := by
  refine ⟨fun h => h.2 rfl,?_,?_⟩
  · intro u huv hu
    have hnu : ¬ C u := fun h => hu ⟨h,huv⟩
    obtain ⟨w,hw,huw⟩ := hC.1 u hnu
    by_cases hwv : w = v
    · subst w
      obtain ⟨w,hw,hwv,huw⟩ := hp.2.2 u (hs u v huw)
      exact ⟨w,⟨hw,hwv⟩,huw⟩
    · exact ⟨w,⟨hw,hwv⟩,huw⟩
  · intro u hu
    rcases hC.2 u hu.1 with hclosed | htwo
    · exact Or.inl (fun x hxv hux => ⟨hclosed x hux,hxv⟩)
    · right
      obtain ⟨x,y,hxy,hux,huy,hxd,hyd⟩ := htwo
      exact ⟨x,y,hxy,fun e => hxd (e.symm ▸ hp.1),fun e => hyd (e.symm ▸ hp.1),
        hux,huy,fun h => hxd h.1,fun h => hyd h.1⟩

-- Every quantifier in the right-hand side concerns the original graph only.
theorem residual_critical_iff (vs : List V) (hn : vs.Nodup) (hc : ∀ x, x ∈ vs)
    (hg : GoodGraph a) {v : V} (hv : Residual a v) :
    Critical a vs v ↔ ∃ D, Optimal a vs D ∧ PrivateWitness a D v := by
  constructor
  · intro h
    obtain ⟨C,D,hC,hD,hlt⟩ := h
    have hnbr : ∀ w, a v w → ¬ D w := by
      intro w hvw hdw
      have hvld := residual_delete_valid_if_neighbor a hg hv hD ⟨w,hdw,hvw⟩
      have hlow := residual_delete_neighbor_lower a vs hg hv hD ⟨w,hdw,hvw⟩
      obtain ⟨D',hD'⟩ := optimum_exists a vs hg
      obtain ⟨C',hC',hEq,_⟩ := minimum_from_optimum a vs hn hc hg hD'
      have h1 := hC.2 C' hC'.1
      have h2 := hD'.2 _ hvld
      omega
    have hCert := deletion_insert_cert a hg.1 hg.2.1 hD (residual_degree a hg hv) hnbr
    have hCard := card_insert vs hn (hc v) hD.1
    have hmin : MinCert a vs (Insert D v) := by
      refine ⟨hCert,?_⟩
      intro E hE
      have hCE := hC.2 E hE
      omega
    have hp := deletion_insert_private a hg.2.1 hD hnbr
    exact ⟨DropLeaves a (Insert D v),(minimum_drop_optimal a vs hn hc hg hmin).1,
      private_drop_leaves a hg hv hCert hp⟩
  · intro h
    obtain ⟨D,hD,hp⟩ := h
    obtain ⟨C,hC,_,hPC⟩ := minimum_from_optimum a vs hn hc hg hD
    have hpriv := hPC v hv hp
    refine ⟨C,Erase C v,hC,private_cert_delete a hg.1 hC.1 hpriv,?_⟩
    have hcard := card_erase vs hn (hc v) hpriv.1
    omega

theorem residual_critical_drop_one (vs : List V) (hn : vs.Nodup) (hc : ∀ x, x ∈ vs)
    (hg : GoodGraph a) {v : V} (hv : Residual a v)
    {C D : V → Prop} (hC : MinCert a vs C) (hD : MinCertDelete a vs v D)
    (hcrit : Critical a vs v) : card vs C = card vs D + 1 := by
  have hlt := (critical_minimum_values a vs hC hD).mp hcrit
  have hnbr : ∀ w, a v w → ¬ D w := by
    intro w hvw hdw
    have hvld := residual_delete_valid_if_neighbor a hg hv hD.1 ⟨w,hdw,hvw⟩
    have hlow := residual_delete_neighbor_lower a vs hg hv hD.1 ⟨w,hdw,hvw⟩
    obtain ⟨D',hD'⟩ := optimum_exists a vs hg
    obtain ⟨C',hC',hEq,_⟩ := minimum_from_optimum a vs hn hc hg hD'
    have h1 := hC.2 C' hC'.1
    have h2 := hD'.2 _ hvld
    omega
  have hCert := deletion_insert_cert a hg.1 hg.2.1 hD.1 (residual_degree a hg hv) hnbr
  have h1 := hC.2 _ hCert
  have h2 := card_insert vs hn (hc v) hD.1.1
  omega


-- A marked weak support remains marked throughout repair and becomes closed.
theorem mark_lift_closed {D : V → Prop} {s : V} (hs : Symmetric a)
    (hm : Mark a D s) : Closed a (Lift a D) s := by
  intro x hx
  by_cases hleaf : Leaf a x
  · obtain ⟨t,hxt⟩ := hleaf
    have hst := hxt.2 s (hs s x hx)
    exact Or.inr ⟨s,hst.symm ▸ hxt,hm⟩
  · exact Or.inl (hm.2 x hx hleaf)

theorem mark_from_added {D : V → Prop} {l s : V}
    (hl : LeafAt a l s) (ha : Added a D l) : Mark a D s := by
  obtain ⟨t,ht,hm⟩ := ha
  exact leaf_at_unique a hl ht ▸ hm

theorem optimal_mark_min_closed (vs : List V) (hn : vs.Nodup) (hc : ∀ x, x ∈ vs)
    (hg : GoodGraph a) {D : V → Prop} {s : V} (hD : Optimal a vs D)
    (hm : Mark a D s) : ∃ C, MinCert a vs C ∧ C s ∧ Closed a C s := by
  obtain ⟨E,hE,hES,hTwo,hME,_⟩ := repair_optimum a vs hn hc hg hD
  obtain ⟨l,hl,_⟩ := hm.1
  have hmark := mark_from_added a hl ((hME l).mp ⟨s,hl,hm⟩)
  have hcert := lift_cert a hg hE.1 hTwo
  have hscore : card vs (Lift a E) = Score a vs D := (score_lift a vs hE.1).symm.trans hES
  refine ⟨Lift a E,⟨hcert,?_⟩,Or.inl (hE.1.2.1 s ⟨l,hl⟩),mark_lift_closed a hg.1 hmark⟩
  intro F hF
  rw [hscore]
  exact Nat.le_trans (hD.2 _ (drop_leaves_valid a hg hF)) (drop_leaves_lower a vs hg hF)

theorem closed_cert_delete {C : V → Prop} {s : V} (hs : Symmetric a)
    (hC : Cert a C) (hcs : C s) (hclosed : Closed a C s) : CertDelete a s (Erase C s) := by
  refine ⟨fun h => h.2 rfl,?_,?_⟩
  · intro u hus hu
    have hnu : ¬ C u := fun h => hu ⟨h,hus⟩
    obtain ⟨w,hw,huw⟩ := hC.1 u hnu
    have hws : w ≠ s := by
      intro he
      subst w
      exact hnu (hclosed u (hs u s huw))
    exact ⟨w,⟨hw,hws⟩,huw⟩
  · intro u hu
    rcases hC.2 u hu.1 with hcl | htwo
    · exact Or.inl (fun x hx hux => ⟨hcl x hux,hx⟩)
    · right
      obtain ⟨x,y,hxy,hux,huy,hxd,hyd⟩ := htwo
      exact ⟨x,y,hxy,fun e => hxd (e.symm ▸ hcs),fun e => hyd (e.symm ▸ hcs),
        hux,huy,fun h => hxd h.1,fun h => hyd h.1⟩

-- Reinsert the removed support and discard its old leaves. If it has at
-- least two outside neighbors, this produces a certificate no larger than
-- the one for the deletion graph.
def SupportReplace (D : V → Prop) (s : V) : V → Prop :=
  fun x => (D x ∧ ¬ LeafAt a x s) ∨ x = s

theorem deletion_forces_isolated_leaf {s l : V} {D : V → Prop} (hl : Loopless a)
    (hD : CertDelete a s D) (hls : LeafAt a l s) : D l := by
  by_cases h : D l
  · exact h
  · have hlsne : l ≠ s := fun e => hl s (e ▸ hls.1)
    obtain ⟨w,hw,hlw⟩ := hD.2.1 l hlsne h
    exact False.elim (hD.1 (hls.2 w hlw ▸ hw))

theorem support_replace_cert {D : V → Prop} {s : V} (hg : GoodGraph a)
    (hD : CertDelete a s D) (htwo : HasTwo a (SupportReplace a D s) s) :
    Cert a (SupportReplace a D s) := by
  refine ⟨?_,?_⟩
  · intro u hu
    have hus : u ≠ s := fun e => hu (Or.inr e)
    by_cases hul : LeafAt a u s
    · exact ⟨s,Or.inr rfl,hul.1⟩
    · have hnu : ¬ D u := fun h => hu (Or.inl ⟨h,hul⟩)
      obtain ⟨w,hw,huw⟩ := hD.2.1 u hus hnu
      have hwnl : ¬ LeafAt a w s := fun h => hus (h.2 u (hg.1 u w huw))
      exact ⟨w,Or.inl ⟨hw,hwnl⟩,huw⟩
  · intro u hu
    rcases hu with ⟨hd,hul⟩ | he
    · have hus : u ≠ s := fun e => hD.1 (e ▸ hd)
      rcases hD.2.2 u hd with hclosed | ht
      · left
        intro x hux
        by_cases hxs : x = s
        · exact Or.inr hxs
        · have hxnl : ¬ LeafAt a x s := fun h => hus (h.2 u (hg.1 u x hux))
          exact Or.inl ⟨hclosed x hxs hux,hxnl⟩
      · right
        obtain ⟨x,y,hxy,hxs,hys,hux,huy,hxd,hyd⟩ := ht
        exact ⟨x,y,hxy,hux,huy,fun h => h.elim (fun h => hxd h.1) hxs,
          fun h => h.elim (fun h => hyd h.1) hys⟩
    · subst u
      exact Or.inr htwo

theorem support_replace_card (vs : List V) (hn : vs.Nodup) (hc : ∀ x, x ∈ vs)
    {D : V → Prop} {s l : V} (hD : CertDelete a s D)
    (hl : D l) (hls : LeafAt a l s) : card vs (SupportReplace a D s) ≤ card vs D := by
  let E := fun x => D x ∧ ¬ LeafAt a x s
  have hlt : card vs E < card vs D :=
    card_strict vs (fun _ hx => hx.1) (hc l) hl (fun h => h.2 hls)
  have hins := card_insert vs hn (hc s) (D := E) (fun h => hD.1 h.1)
  have heq : card vs (SupportReplace a D s) = card vs E + 1 := hins
  omega

theorem support_replace_outside_leaf {D : V → Prop} {s l : V} (hl : Loopless a)
    (hls : LeafAt a l s) : ¬ SupportReplace a D s l := by
  intro h
  rcases h with ⟨_,hn⟩ | he
  · exact hn hls
  · exact hl s (he ▸ hls.1)

theorem support_critical_forces_weak_closed (vs : List V) (hn : vs.Nodup) (hc : ∀ x, x ∈ vs)
    (hg : GoodGraph a) {s : V} {C D : V → Prop} (hs : Support a s)
    (hC : MinCert a vs C) (hD : CertDelete a s D) (hlt : card vs D < card vs C) :
    Weak a s ∧ ∀ x, a s x → D x := by
  obtain ⟨l,hls⟩ := hs
  have hdl := deletion_forces_isolated_leaf a hg.2.1 hD hls
  have hnotwo : ¬ HasTwo a (SupportReplace a D s) s := by
    intro ht
    have hcert := support_replace_cert a hg hD ht
    have hmin := hC.2 _ hcert
    have hcard := support_replace_card a vs hn hc hD hdl hls
    omega
  refine ⟨⟨l,hls,?_⟩,?_⟩
  · intro k hks
    by_cases hkl : k = l
    · exact hkl
    · exact False.elim (hnotwo ⟨l,k,Ne.symm hkl,hg.1 l s hls.1,hg.1 k s hks.1,
        support_replace_outside_leaf a hg.2.1 hls,support_replace_outside_leaf a hg.2.1 hks⟩)
  · intro x hsx
    by_cases hdx : D x
    · exact hdx
    · have hxl : x ≠ l := fun e => hdx (e.symm ▸ hdl)
      have hxout : ¬ SupportReplace a D s x := by
        intro h
        rcases h with ⟨hd,_⟩ | he
        · exact hdx hd
        · exact hg.2.1 s (he ▸ hsx)
      exact False.elim (hnotwo ⟨l,x,Ne.symm hxl,hg.1 l s hls.1,hsx,
        support_replace_outside_leaf a hg.2.1 hls,hxout⟩)

theorem deletion_insert_closed_cert {D : V → Prop} {s : V}
    (hD : CertDelete a s D) (hclosed : ∀ x, a s x → D x) : Cert a (Insert D s) := by
  refine ⟨?_,?_⟩
  · intro u hu
    obtain ⟨w,hw,huw⟩ := hD.2.1 u (fun h => hu (Or.inr h)) (fun h => hu (Or.inl h))
    exact ⟨w,Or.inl hw,huw⟩
  · intro u hu
    rcases hu with hd | he
    · rcases hD.2.2 u hd with hcl | ht
      · left
        intro x hux
        by_cases hxs : x = s
        · exact Or.inr hxs
        · exact Or.inl (hcl x hxs hux)
      · right
        obtain ⟨x,y,hxy,hxs,hys,hux,huy,hxd,hyd⟩ := ht
        exact ⟨x,y,hxy,hux,huy,fun h => h.elim hxd hxs,fun h => h.elim hyd hys⟩
    · subst u
      exact Or.inl (fun x hx => Or.inl (hclosed x hx))

theorem support_critical_iff (vs : List V) (hn : vs.Nodup) (hc : ∀ x, x ∈ vs)
    (hg : GoodGraph a) {s : V} (hs : Support a s) :
    Critical a vs s ↔ ∃ D, Optimal a vs D ∧ Mark a D s := by
  constructor
  · intro h
    obtain ⟨C,D,hC,hD,hlt⟩ := h
    obtain ⟨hweak,hclosed⟩ := support_critical_forces_weak_closed a vs hn hc hg hs hC hD hlt
    have hcert := deletion_insert_closed_cert a hD hclosed
    have hcard := card_insert vs hn (hc s) hD.1
    have hmin : MinCert a vs (Insert D s) := by
      refine ⟨hcert,?_⟩
      intro F hF
      have h := hC.2 F hF
      omega
    exact ⟨DropLeaves a (Insert D s),(minimum_drop_optimal a vs hn hc hg hmin).1,
      hweak,fun x hx hnl => ⟨Or.inl (hclosed x hx),hnl⟩⟩
  · intro h
    obtain ⟨D,hD,hm⟩ := h
    obtain ⟨C,hC,hcs,hclosed⟩ := optimal_mark_min_closed a vs hn hc hg hD hm
    refine ⟨C,Erase C s,hC,closed_cert_delete a hg.1 hC.1 hcs hclosed,?_⟩
    have h := card_erase vs hn (hc s) hcs
    omega

theorem support_critical_drop_one (vs : List V) (hn : vs.Nodup) (hc : ∀ x, x ∈ vs)
    (hg : GoodGraph a) {s : V} (hs : Support a s)
    {C D : V → Prop} (hC : MinCert a vs C) (hD : MinCertDelete a vs s D)
    (hcrit : Critical a vs s) : card vs C = card vs D + 1 := by
  have hlt := (critical_minimum_values a vs hC hD).mp hcrit
  obtain ⟨_,hclosed⟩ := support_critical_forces_weak_closed a vs hn hc hg hs hC hD.1 hlt
  have hcert := deletion_insert_closed_cert a hD.1 hclosed
  have h1 := hC.2 _ hcert
  have h2 := card_insert vs hn (hc s) hD.1.1
  omega


-- A second, uniform original-graph certificate for *all* vertices, with no
-- restriction on components, isolates, support structure, or minimum degree.
def CertBad (D : V → Prop) (u : V) : Prop := D u ∧
  ¬ (Closed a D u ∨ HasTwo a D u)
def RedundantOutside (D : V → Prop) (v : V) : Prop := D v ∧
  ∀ u, ¬ D u → ∃ w, D w ∧ w ≠ v ∧ a u w
def LiftCandidate (D : V → Prop) (v : V) : Prop :=
  RedundantOutside a D v ∧ ∀ u, CertBad a D u → u = v

theorem erase_insert_pointwise {D : V → Prop} {v : V} (hD : ¬ D v) :
    ∀ x, Erase (Insert D v) v x ↔ D x := by
  intro x
  constructor
  · intro h
    exact h.1.elim id (fun e => False.elim (h.2 e))
  · intro h
    exact ⟨Or.inl h,fun e => hD (e ▸ h)⟩

theorem insert_erase_pointwise {D : V → Prop} {v : V} (hD : D v) :
    ∀ x, Insert (Erase D v) v x ↔ D x := by
  intro x
  constructor
  · intro h
    exact h.elim And.left (fun e => e.symm ▸ hD)
  · intro h
    by_cases he : x = v
    · exact Or.inr he
    · exact Or.inl ⟨h,he⟩

theorem candidate_dom {D : V → Prop} {v : V} (h : LiftCandidate a D v) : Dom a D := by
  intro u hu
  obtain ⟨w,hw,_,huw⟩ := h.1.2 u hu
  exact ⟨w,hw,huw⟩

theorem candidate_cert_erase {D : V → Prop} {v : V} (h : LiftCandidate a D v) :
    CertDelete a v (Erase D v) := by
  refine ⟨fun h => h.2 rfl,?_,?_⟩
  · intro u huv hu
    obtain ⟨w,hw,hwv,huw⟩ := h.1.2 u (fun h => hu ⟨h,huv⟩)
    exact ⟨w,⟨hw,hwv⟩,huw⟩
  · intro u hu
    have hc : Closed a D u ∨ HasTwo a D u := by
      apply Classical.byContradiction
      intro hno
      exact hu.2 (h.2 u ⟨hu.1,hno⟩)
    rcases hc with hcl | ht
    · exact Or.inl (fun x hxv hux => ⟨hcl x hux,hxv⟩)
    · right
      obtain ⟨x,y,hxy,hux,huy,hxd,hyd⟩ := ht
      exact ⟨x,y,hxy,fun e => hxd (e.symm ▸ h.1.1),fun e => hyd (e.symm ▸ h.1.1),
        hux,huy,fun hd => hxd hd.1,fun hd => hyd hd.1⟩

theorem cert_delete_candidate_insert {D : V → Prop} {v : V} (h : CertDelete a v D) :
    LiftCandidate a (Insert D v) v := by
  refine ⟨⟨Or.inr rfl,?_⟩,?_⟩
  · intro u hu
    obtain ⟨w,hw,huw⟩ := h.2.1 u (fun e => hu (Or.inr e)) (fun hd => hu (Or.inl hd))
    exact ⟨w,Or.inl hw,fun e => h.1 (e ▸ hw),huw⟩
  · intro u hb
    rcases hb.1 with hd | hv
    · exfalso
      apply hb.2
      rcases h.2.2 u hd with hcl | ht
      · left
        intro x hux
        by_cases hxv : x = v
        · exact Or.inr hxv
        · exact Or.inl (hcl x hxv hux)
      · right
        obtain ⟨x,y,hxy,hxv,hyv,hux,huy,hxd,hyd⟩ := ht
        exact ⟨x,y,hxy,hux,huy,fun h => h.elim hxd hxv,fun h => h.elim hyd hyv⟩
    · exact hv

theorem original_neighborhood_critical_iff (vs : List V) (hn : vs.Nodup)
    (hc : ∀ x, x ∈ vs) {v : V} {C : V → Prop} (hC : MinCert a vs C) :
    Critical a vs v ↔ ∃ D, LiftCandidate a D v ∧ card vs D ≤ card vs C := by
  constructor
  · intro h
    obtain ⟨C',D,hC',hD,hlt⟩ := h
    have he := Nat.le_antisymm (hC.2 C' hC'.1) (hC'.2 C hC.1)
    have hcard := card_insert vs hn (hc v) hD.1
    exact ⟨Insert D v,cert_delete_candidate_insert a hD,by omega⟩
  · intro h
    obtain ⟨D,hD,hle⟩ := h
    have hcard := card_erase vs hn (hc v) hD.1.1
    exact ⟨C,Erase D v,hC,candidate_cert_erase a hD,by omega⟩

theorem original_neighborhood_stable_iff (vs : List V) (hn : vs.Nodup)
    (hc : ∀ x, x ∈ vs) {v : V} {C : V → Prop} (hC : MinCert a vs C) :
    Stable a vs v ↔ ∀ D, LiftCandidate a D v → card vs C < card vs D := by
  unfold Stable
  rw [original_neighborhood_critical_iff a vs hn hc hC]
  constructor
  · intro h D hD
    exact Nat.lt_of_not_ge (fun hle => h ⟨D,hD,hle⟩)
  · intro h he
    obtain ⟨D,hD,hle⟩ := he
    exact Nat.not_lt_of_ge hle (h D hD)

theorem original_neighborhood_min_profile (vs : List V) (hn : vs.Nodup)
    (hc : ∀ x, x ∈ vs) {v : V} {D : V → Prop} (hD : MinCertDelete a vs v D) :
    ∃ E, LiftCandidate a E v ∧ card vs E = card vs D + 1 ∧
      ∀ F, LiftCandidate a F v → card vs E ≤ card vs F := by
  refine ⟨Insert D v,cert_delete_candidate_insert a hD.1,card_insert vs hn (hc v) hD.1.1,?_⟩
  intro F hF
  have hmin := hD.2 (Erase F v) (candidate_cert_erase a hF)
  have he := card_erase vs hn (hc v) hF.1.1
  have hins := card_insert vs hn (hc v) hD.1.1
  omega

-- The actual source weak inequality, not equality after deletion.
theorem stable_is_weak_inequality (vs : List V) {v : V} {C D : V → Prop}
    (hC : MinCert a vs C) (hD : MinCertDelete a vs v D) :
    Stable a vs v ↔ card vs C ≤ card vs D := by
  unfold Stable
  rw [critical_minimum_values a vs hC hD]
  exact Nat.not_lt

theorem leaf_candidate_defect_iff {D : V → Prop} {l s : V}
    (hl : LeafAt a l s) (h : D l) : CertBad a D l ↔ ¬ D s := by
  constructor
  · intro hb hds
    exact hb.2 (Or.inl (fun x hx => (hl.2 x hx).symm ▸ hds))
  · intro hds
    refine ⟨h,?_⟩
    intro hc
    rcases hc with hcl | ht
    · exact hds (hcl s hl.1)
    · obtain ⟨x,y,hxy,hlx,hly,_,_⟩ := ht
      exact hxy ((hl.2 x hlx).trans (hl.2 y hly).symm)

-- A certified lifted candidate always gives exactly a one-unit critical
-- drop if it witnesses criticality; a larger drop requires a genuine defect.
theorem large_drop_forces_defect (vs : List V) (hn : vs.Nodup) (hc : ∀ x, x ∈ vs)
    {v : V} {C D : V → Prop} (hC : MinCert a vs C)
    (hD : MinCertDelete a vs v D) (hlt : card vs D + 1 < card vs C) :
    CertBad a (Insert D v) v := by
  have hCand := cert_delete_candidate_insert a hD.1
  refine ⟨Or.inr rfl,?_⟩
  intro hcV
  have hcert : Cert a (Insert D v) := by
    refine ⟨candidate_dom a hCand,?_⟩
    intro u hu
    by_cases he : u = v
    · exact he.symm ▸ hcV
    · apply Classical.byContradiction
      intro hno
      exact he (hCand.2 u ⟨hu,hno⟩)
  have h := hC.2 _ hcert
  have hcard := card_insert vs hn (hc v) hD.1.1
  omega

#print axioms repair_optimum
#print axioms minimum_from_optimum
#print axioms minimum_drop_optimal
#print axioms residual_critical_iff
#print axioms residual_critical_drop_one
#print axioms support_critical_iff
#print axioms support_critical_drop_one
#print axioms original_neighborhood_critical_iff
#print axioms original_neighborhood_stable_iff
#print axioms original_neighborhood_min_profile
#print axioms stable_is_weak_inequality
#print axioms large_drop_forces_defect


-- Cardinality of a bijective relation between two predicates on the same
-- finite enumeration.  This identifies a counted added leaf with exactly
-- one marked weak support, rather than assuming that correspondence.
theorem card_bijective_relation (vs : List V) (hn : vs.Nodup) (hc : ∀ x, x ∈ vs)
    {P Q : V → Prop} (rel : V → V → Prop)
    (hP : ∀ x, P x → ∃ y, Q y ∧ rel x y ∧ ∀ z, Q z → rel x z → z = y)
    (hQ : ∀ y, Q y → ∃ x, P x ∧ rel x y ∧ ∀ z, P z → rel z y → z = x) :
    card vs P = card vs Q := by
  let H := fun n : Nat => ∀ P Q : V → Prop,
    card vs P = n →
    (∀ x, P x → ∃ y, Q y ∧ rel x y ∧ ∀ z, Q z → rel x z → z = y) →
    (∀ y, Q y → ∃ x, P x ∧ rel x y ∧ ∀ z, P z → rel z y → z = x) →
    card vs P = card vs Q
  have hall : ∀ n, H n := by
    intro n
    induction n using Nat.strongRecOn with
    | ind n ih =>
      intro P Q hPn hP hQ
      by_cases he : ∃ x, P x
      · obtain ⟨x,hx⟩ := he
        obtain ⟨y,hy,hxy,hyunique⟩ := hP x hx
        obtain ⟨x',hx',hx'y,hxunique⟩ := hQ y hy
        have hxx' := hxunique x hx hxy
        have h1 := card_erase vs hn (hc x) hx
        have h2 := card_erase vs hn (hc y) hy
        have hlt : card vs (Erase P x) < n := by omega
        have hEq := ih _ hlt (Erase P x) (Erase Q y) rfl (by
          intro u hu
          obtain ⟨v,hv,huv,huniq⟩ := hP u hu.1
          have hvy : v ≠ y := by
            intro e
            subst v
            exact hu.2 ((hxunique u hu.1 huv).trans hxx'.symm)
          exact ⟨v,⟨hv,hvy⟩,huv,fun z hz hr => huniq z hz.1 hr⟩) (by
          intro v hv
          obtain ⟨u,hu,huv,huniq⟩ := hQ v hv.1
          have hux : u ≠ x := by
            intro e
            subst u
            exact hv.2 (hyunique v hv.1 huv)
          exact ⟨u,⟨hu,hux⟩,huv,fun z hz hr => huniq z hz.1 hr⟩)
        omega
      · have hp0 := card_zero vs (P := P) (fun x _ hx => he ⟨x,hx⟩)
        have hq0 := card_zero vs (P := Q) (fun y _ hy => by
          obtain ⟨x,hx,_,_⟩ := hQ y hy
          exact he ⟨x,hx⟩)
        omega
  exact hall _ P Q rfl hP hQ

theorem marked_leaf_card (vs : List V) (hn : vs.Nodup) (hc : ∀ x, x ∈ vs)
    (D : V → Prop) : card vs (Mark a D) = card vs (Added a D) := by
  apply card_bijective_relation vs hn hc (fun s l => LeafAt a l s)
  · intro s hs
    obtain ⟨l,hl,huniq⟩ := hs.1
    exact ⟨l,⟨s,hl,hs⟩,hl,fun k _ hk => huniq k hk⟩
  · intro l hl
    obtain ⟨s,hs,hm⟩ := hl
    exact ⟨s,hm,hs,fun t _ ht => leaf_at_unique a hs ht⟩

def Transversal (X : V → Prop) : Prop :=
  (∀ x, X x → Residual a x) ∧
  ∀ u, Residual a u → (∀ s, Support a s → ¬ a u s) →
    X u ∨ ∃ w, X w ∧ a u w

def RelaxedSet (X : V → Prop) : V → Prop := fun x => Support a x ∨ X x

def ResidualMark (X : V → Prop) (s : V) : Prop := Weak a s ∧
  ∀ x, Residual a x → a s x → X x

theorem transversal_valid (hg : GoodGraph a) {X : V → Prop}
    (hX : Transversal a X) : Valid a (RelaxedSet a X) := by
  refine ⟨?_,fun _ hs => Or.inl hs,?_⟩
  · intro u hu
    by_cases hl : Leaf a u
    · obtain ⟨s,hls⟩ := hl
      exact ⟨s,Or.inl ⟨u,hls⟩,hls.1⟩
    · have hR : Residual a u := ⟨hl,fun hs => hu (Or.inl hs)⟩
      by_cases he : ∃ s, Support a s ∧ a u s
      · obtain ⟨s,hs,hus⟩ := he
        exact ⟨s,Or.inl hs,hus⟩
      · rcases hX.2 u hR (fun s hs hus => he ⟨s,hs,hus⟩) with hx | ⟨w,hw,huw⟩
        · exact False.elim (hu (Or.inr hx))
        · exact ⟨w,Or.inr hw,huw⟩
  · intro l hl hd
    rcases hd with hs | hx
    · exact support_not_leaf a hg hs hl
    · exact (hX.1 l hx).1 hl

theorem valid_transversal {D : V → Prop} (hD : Valid a D) :
    Transversal a (fun x => D x ∧ Residual a x) := by
  refine ⟨fun _ h => h.2,?_⟩
  intro u hu hn
  by_cases hd : D u
  · exact Or.inl ⟨hd,hu⟩
  · obtain ⟨w,hw,huw⟩ := hD.1 u hd
    exact Or.inr ⟨w,⟨hw,⟨fun h => hD.2.2 w h hw,fun hs => hn w hs huw⟩⟩,huw⟩

theorem valid_relaxed_recover {D : V → Prop} (hD : Valid a D) :
    ∀ x, RelaxedSet a (fun u => D u ∧ Residual a u) x ↔ D x := by
  intro x
  constructor
  · intro h
    exact h.elim (hD.2.1 x) And.left
  · intro hd
    by_cases hs : Support a x
    · exact Or.inl hs
    · exact Or.inr ⟨hd,selected_nonsupport_residual a hD hd hs⟩

theorem relaxed_mark_iff {X : V → Prop} (hX : Transversal a X) (s : V) :
    Mark a (RelaxedSet a X) s ↔ ResidualMark a X s := by
  constructor
  · intro hm
    refine ⟨hm.1,?_⟩
    intro x hx hsx
    rcases hm.2 x hsx hx.1 with hs | h
    · exact False.elim (hx.2 hs)
    · exact h
  · intro hm
    refine ⟨hm.1,?_⟩
    intro x hsx hnl
    by_cases hs : Support a x
    · exact Or.inl hs
    · exact Or.inr (hm.2 x ⟨hnl,hs⟩ hsx)

theorem original_residual_formula (vs : List V) (hn : vs.Nodup) (hc : ∀ x, x ∈ vs)
    (hg : GoodGraph a) {X : V → Prop} (hX : Transversal a X) :
    Score a vs (RelaxedSet a X) = card vs (Support a) + card vs X + card vs (ResidualMark a X) := by
  unfold Score RelaxedSet
  rw [card_disjoint_union vs (P := Support a) (Q := X) (fun x hs hx => (hX.1 x hx).2 hs)]
  rw [← marked_leaf_card a vs hn hc]
  have he := card_congr vs (relaxed_mark_iff a hX)
  change card vs (Support a) + card vs X + card vs (Mark a (RelaxedSet a X)) = _
  rw [he]

#print axioms marked_leaf_card
#print axioms original_residual_formula
#print axioms transversal_valid
#print axioms valid_transversal

end CertifiedCritical
