import Std

namespace GirthSevenHigherActive

universe u
variable {V : Type u}

structure Graph (V : Type u) where
  adj : V -> V -> Prop
  symm : forall {a b}, adj a b -> adj b a
  loopless : forall a, Not (adj a a)

abbrev Sel (V : Type u) := V -> Prop

def Covered (G : Graph V) (D : Sel V) (x : V) : Prop :=
  Or (D x) (Exists fun d => And (D d) (G.adj d x))

def Indep (G : Graph V) (D : Sel V) : Prop :=
  forall {a b}, D a -> D b -> Not (G.adj a b)

def Isolates (G : Graph V) (D : Sel V) : Prop :=
  forall {a b}, G.adj a b -> Or (Covered G D a) (Covered G D b)

def Private (G : Graph V) (D : Sel V) (r x : V) : Prop :=
  And (D r) (And (G.adj r x) (forall s, D s -> G.adj s x -> s = r))

def Exchange (D R X : Sel V) : Sel V := fun x => Or (And (D x) (Not (R x))) (X x)

def NoSix (G : Graph V) : Prop :=
  forall a b c d e f, [a,b,c,d,e,f].Nodup ->
    G.adj a b -> G.adj b c -> G.adj c d ->
    G.adj d e -> G.adj e f -> G.adj f a -> False

theorem no_edge_to_hole {G : Graph V} {D : Sel V} {a z : V}
    (ha : D a) (hz : Not (Covered G D z)) : Not (G.adj a z) := by
  intro h
  exact hz (Or.inr (Exists.intro a (And.intro ha h)))

theorem private_not_selected {G : Graph V} {D : Sel V} {r p : V}
    (hi : Indep G D) (hp : Private G D r p) : Not (D p) := by
  intro h
  exact hi hp.1 h hp.2.1

/-- Centers with private neighbors at one hole have disjoint open neighborhoods. -/
theorem hole_centers_no_common {G : Graph V} {D : Sel V} {z r s p q : V}
    (hg : NoSix G) (hi : Indep G D) (hz : Not (Covered G D z))
    (hrs : Not (r = s)) (hp : Private G D r p) (hq : Private G D s q)
    (hpz : G.adj p z) (hqz : G.adj q z) :
    forall w, Not (And (G.adj r w) (G.adj s w)) := by
  intro w hw
  have hr := hp.1
  have hs := hq.1
  have hnp := private_not_selected hi hp
  have hnq := private_not_selected hi hq
  have hnz : Not (D z) := fun h => hz (Or.inl h)
  have hnw : Not (D w) := fun h => hi hr h hw.1
  have hpq : Not (p = q) := by
    intro h
    subst q
    exact hrs (hq.2.2 r hr hp.2.1)
  have hpz' : Not (p = z) := by intro h; subst p; exact G.loopless z hpz
  have hqz' : Not (q = z) := by intro h; subst q; exact G.loopless z hqz
  have hpw : Not (p = w) := by
    intro h
    subst w
    exact hrs (hp.2.2 s hs hw.2).symm
  have hqw : Not (q = w) := by
    intro h
    subst w
    exact hrs (hq.2.2 r hr hw.1)
  have hzw : Not (z = w) := by
    intro h
    subst w
    exact no_edge_to_hole hr hz hw.1
  have hrd : Not (r = p) := fun h => hnp (h ▸ hr)
  have hrz : Not (r = z) := fun h => hnz (h ▸ hr)
  have hrq : Not (r = q) := fun h => hnq (h ▸ hr)
  have hrw : Not (r = w) := fun h => hnw (h ▸ hr)
  have hsp : Not (s = p) := fun h => hnp (h ▸ hs)
  have hsz : Not (s = z) := fun h => hnz (h ▸ hs)
  have hsq : Not (s = q) := fun h => hnq (h ▸ hs)
  have hsw : Not (s = w) := fun h => hnw (h ▸ hs)
  have hnd : [r,p,z,q,s,w].Nodup := by
    simp [List.nodup_cons, hrd, hrz, hrq, hrs, hrw, hpz', hpq, Ne.symm hsp,
      hpw, Ne.symm hqz', Ne.symm hsz, hzw, Ne.symm hsq, hqw, hsw]
  exact hg r p z q s w hnd hp.2.1 hpz (G.symm hqz) (G.symm hq.2.1) hw.2 (G.symm hw.1)

/-- Deletion/insertion exchange: preserve private leaves and avoid uncovered shared neighbors. -/
theorem exchange_isolating {G : Graph V} {D R X : Sel V}
    (hi : Indep G D) (hd : Isolates G D)
    (hRD : forall r, R r -> D r)
    (hx : Indep G X)
    (hcross : forall a b, X a -> D b -> Not (R b) -> Not (G.adj a b))
    (hdisj : forall a b w, R a -> R b -> Not (a = b) ->
      Not (And (G.adj a w) (G.adj b w)))
    (hpriv : forall r w, R r -> Private G D r w -> Covered G X w) :
    And (Indep G (Exchange D R X)) (Isolates G (Exchange D R X)) := by
  classical
  have subX : forall w, Covered G X w -> Covered G (Exchange D R X) w := by
    intro w h
    rcases h with h | ⟨x,hx',ha⟩
    · exact Or.inl (Or.inr h)
    · exact Or.inr ⟨x,Or.inr hx',ha⟩
  have keep : forall w, Covered G D w -> Not (R w) -> Covered G (Exchange D R X) w := by
    intro w hw hnr
    rcases hw with hw | ⟨r,hr,ha⟩
    · exact Or.inl (Or.inl ⟨hw,hnr⟩)
    · by_cases hrr : R r
      · by_cases hother : Exists fun s => And (D s) (And (G.adj s w) (Not (s = r)))
        · obtain ⟨s,hs,hsw,hsr⟩ := hother
          have hns : Not (R s) := by
            intro h
            exact hdisj r s w hrr h (Ne.symm hsr) (And.intro ha hsw)
          exact Or.inr ⟨s,Or.inl ⟨hs,hns⟩,hsw⟩
        · have hp : Private G D r w := by
            refine ⟨hr,ha,?_⟩
            intro s hs hsw
            by_cases hn : s = r
            · exact hn
            · exact False.elim (hother ⟨s,hs,hsw,hn⟩)
          exact subX w (hpriv r w hrr hp)
      · exact Or.inr ⟨r,Or.inl ⟨hr,hrr⟩,ha⟩
  constructor
  · intro a b ha hb hab
    rcases ha with ⟨ha,har⟩ | ha <;> rcases hb with ⟨hb,hbr⟩ | hb
    · exact hi ha hb hab
    · exact hcross b a hb ha har (G.symm hab)
    · exact hcross a b ha hb hbr hab
    · exact hx ha hb hab
  · intro a b hab
    rcases hd hab with ha | hb
    · by_cases har : R a
      · have hbD : Covered G D b := Or.inr ⟨a,hRD a har,hab⟩
        have hbr : Not (R b) := fun h => hi (hRD a har) (hRD b h) hab
        exact Or.inr (keep b hbD hbr)
      · exact Or.inl (keep a ha har)
    · by_cases hbr : R b
      · have haD : Covered G D a := Or.inr ⟨b,hRD b hbr,G.symm hab⟩
        have har : Not (R a) := fun h => hi (hRD a h) (hRD b hbr) hab
        exact Or.inl (keep a haD har)
      · exact Or.inr (keep b hb hbr)



/-- External-coverage exchange: every neighbor of a removed center must either
    be covered by the inserted set or remain adjacent to a retained center.
    This permits shared neighborhoods between removed centers, unlike the
    pairwise-disjoint-neighborhood specialization above. -/
theorem exchange_isolating_external {G : Graph V} {D R X : Sel V}
    (hi : Indep G D) (hd : Isolates G D)
    (hRD : forall r, R r -> D r)
    (hx : Indep G X)
    (hcross : forall a b, X a -> D b -> Not (R b) -> Not (G.adj a b))
    (hcover : forall r w, R r -> G.adj r w ->
      Or (Covered G X w) (Exists fun s => And (D s) (And (Not (R s)) (G.adj s w)))) :
    And (Indep G (Exchange D R X)) (Isolates G (Exchange D R X)) := by
  classical
  have subX : forall w, Covered G X w -> Covered G (Exchange D R X) w := by
    intro w h
    rcases h with h | ⟨x,hx',ha⟩
    · exact Or.inl (Or.inr h)
    · exact Or.inr ⟨x,Or.inr hx',ha⟩
  constructor
  · intro a b ha hb hab
    rcases ha with ⟨ha,har⟩ | ha <;> rcases hb with ⟨hb,hbr⟩ | hb
    · exact hi ha hb hab
    · exact hcross b a hb ha har (G.symm hab)
    · exact hcross a b ha hb hbr hab
    · exact hx ha hb hab
  · intro a b hab
    rcases hd hab with ha | hb
    · rcases ha with haD | ⟨r,hr,hra⟩
      · by_cases har : R a
        · rcases hcover a b har hab with hxw | ⟨s,hs,hsr,hsw⟩
          · exact Or.inr (subX b hxw)
          · exact Or.inr (Or.inr ⟨s,Or.inl ⟨hs,hsr⟩,hsw⟩)
        · exact Or.inl (Or.inl ⟨haD,har⟩)
      · by_cases hrr : R r
        · rcases hcover r a hrr hra with hxw | ⟨s,hs,hsr,hsa⟩
          · exact Or.inl (subX a hxw)
          · exact Or.inl (Or.inr ⟨s,Or.inl ⟨hs,hsr⟩,hsa⟩)
        · exact Or.inl (Or.inr ⟨r,Or.inl ⟨hr,hrr⟩,hra⟩)
    · rcases hb with hbD | ⟨r,hr,hrb⟩
      · by_cases hbr : R b
        · rcases hcover b a hbr (G.symm hab) with hxw | ⟨s,hs,hsr,hsa⟩
          · exact Or.inl (subX a hxw)
          · exact Or.inl (Or.inr ⟨s,Or.inl ⟨hs,hsr⟩,hsa⟩)
        · exact Or.inr (Or.inl ⟨hbD,hbr⟩)
      · by_cases hrr : R r
        · rcases hcover r b hrr hrb with hxw | ⟨s,hs,hsr,hsb⟩
          · exact Or.inr (subX b hxw)
          · exact Or.inr (Or.inr ⟨s,Or.inl ⟨hs,hsr⟩,hsb⟩)
        · exact Or.inr (Or.inr ⟨r,Or.inl ⟨hr,hrr⟩,hrb⟩)

/-- Cardinality of a predicate on a finite, duplicate-free vertex enumeration. -/

/-- If a removed center and one of its neighbors both lose all coverage,
    their edge witnesses failure of isolation. -/
theorem exchange_external_coverage_obstruction {G : Graph V} {D R X : Sel V}
    {r w : V} (hi : Indep G D)
    (hRD : forall r, R r -> D r) (hr : R r) (hadj : G.adj r w)
    (hnotXr : Not (Covered G X r)) (hnotXw : Not (Covered G X w))
    (hnotRetw : forall s, D s -> Not (R s) -> Not (G.adj s w)) :
    Not (Isolates G (Exchange D R X)) := by
  intro hiso
  have hrD := hRD r hr
  have hrUncov : Not (Covered G (Exchange D R X) r) := by
    intro h
    rcases h with h | ⟨s,hs,hsr⟩
    · rcases h with ⟨hD,hR⟩ | hX
      · exact hR hr
      · exact hnotXr (Or.inl hX)
    · rcases hs with ⟨hsD,hsR⟩ | hsX
      · exact hi hsD hrD (G.symm hsr)
      · exact hnotXr (Or.inr ⟨s,hsX,hsr⟩)
  have hwUncov : Not (Covered G (Exchange D R X) w) := by
    intro h
    rcases h with h | ⟨s,hs,hsw⟩
    · rcases h with ⟨hD,hR⟩ | hX
      · exact hi hrD hD hadj
      · exact hnotXw (Or.inl hX)
    · rcases hs with ⟨hsD,hsR⟩ | hsX
      · exact hnotRetw s hsD hsR hsw
      · exact hnotXw (Or.inr ⟨s,hsX,hsw⟩)
  exact (hiso hadj).elim hrUncov hwUncov


/-- The common-hole/private-leaf exchange is a special case of the
    external-coverage criterion. -/
theorem exchange_isolating_via_external {G : Graph V} {D R X : Sel V}
    (hi : Indep G D) (hd : Isolates G D)
    (hRD : forall r, R r -> D r)
    (hx : Indep G X)
    (hcross : forall a b, X a -> D b -> Not (R b) -> Not (G.adj a b))
    (hdisj : forall a b w, R a -> R b -> Not (a = b) ->
      Not (And (G.adj a w) (G.adj b w)))
    (hpriv : forall r w, R r -> Private G D r w -> Covered G X w) :
    And (Indep G (Exchange D R X)) (Isolates G (Exchange D R X)) := by
  apply exchange_isolating_external hi hd hRD hx hcross
  intro r w hr hrw
  by_cases hprivate : forall s, D s -> G.adj s w -> s = r
  · have hp : Private G D r w := ⟨hRD r hr,hrw,hprivate⟩
    exact Or.inl (hpriv r w hr hp)
  · have hex : Exists fun s => And (D s) (And (G.adj s w) (Not (s = r))) := by
      classical
      by_contra hn
      apply hprivate
      intro s hs hsw
      by_contra hsr
      exact hn ⟨s,hs,hsw,hsr⟩
    obtain ⟨s,hs,hsw,hsr⟩ := hex
    have hns : Not (R s) := by
      intro hrs
      exact hdisj r s w hr hrs (Ne.symm hsr) ⟨hrw,hsw⟩
    exact Or.inr ⟨s,hs,hns,hsw⟩


/-- A vertex left uncovered by the deletion/insertion exchange. -/
def NewHole (G : Graph V) (D R X : Sel V) (w : V) : Prop :=
  And (Not (Covered G X w))
    (And (Not (And (D w) (Not (R w))))
      (forall s, D s -> G.adj s w -> R s))

theorem newHole_iff_uncovered {G : Graph V} {D R X : Sel V} {w : V} :
    NewHole G D R X w <-> Not (Covered G (Exchange D R X) w) := by
  classical
  constructor
  · intro h hc
    rcases hc with hs | ⟨s,hs,hsw⟩
    · rcases hs with ⟨hd,hnr⟩ | hx
      · exact h.2.1 ⟨hd,hnr⟩
      · exact h.1 (Or.inl hx)
    · rcases hs with ⟨hd,hnr⟩ | hx
      · exact h.2.2 s hd hsw hnr
      · exact h.1 (Or.inr ⟨s,hx,hsw⟩)
  · intro h
    have hnotX : Not (Covered G X w) := by
      intro hx
      have subX : Covered G (Exchange D R X) w := by
        rcases hx with hx | ⟨x,hx,ha⟩
        · exact Or.inl (Or.inr hx)
        · exact Or.inr ⟨x,Or.inr hx,ha⟩
      exact h subX
    have hnotSel : Not (And (D w) (Not (R w))) := by
      intro hs
      exact h (Or.inl (Or.inl hs))
    have hneigh : forall s, D s -> G.adj s w -> R s := by
      intro s hs hsw
      by_contra hnr
      exact h (Or.inr ⟨s,Or.inl ⟨hs,hnr⟩,hsw⟩)
    exact ⟨hnotX,hnotSel,hneigh⟩

/-- An exchange is isolating exactly when its newly uncovered vertices are
    independent. This is the precise multi-cycle rotation criterion. -/
theorem exchange_isolating_iff_new_holes_independent {G : Graph V}
    {D R X : Sel V} :
    Isolates G (Exchange D R X) <->
      forall a b, NewHole G D R X a -> NewHole G D R X b -> Not (G.adj a b) := by
  constructor
  · intro hi a b ha hb hadj
    exact (hi hadj).elim (newHole_iff_uncovered.mp ha) (newHole_iff_uncovered.mp hb)
  · intro h a b hab
    by_cases ha : Covered G (Exchange D R X) a
    · exact Or.inl ha
    · by_cases hb : Covered G (Exchange D R X) b
      · exact Or.inr hb
      · exact False.elim (h a b (newHole_iff_uncovered.mpr ha) (newHole_iff_uncovered.mpr hb) hab)


/-- A hole of the original isolating set. -/
def OldHole (G : Graph V) (D : Sel V) (w : V) : Prop :=
  Not (Covered G D w)

/-- A newly exposed boundary vertex: not originally selected, still uncovered,
    but originally adjacent to at least one selected center. -/
def ExposedBoundary (G : Graph V) (D R X : Sel V) (w : V) : Prop :=
  And (NewHole G D R X w)
    (And (Not (D w)) (Exists fun s => And (D s) (G.adj s w)))

theorem newHole_partition {G : Graph V} {D R X : Sel V} {w : V}
    (hRD : forall r, R r -> D r) (h : NewHole G D R X w) :
    Or (OldHole G D w) (Or (R w) (ExposedBoundary G D R X w)) := by
  classical
  by_cases hr : R w
  · exact Or.inr (Or.inl hr)
  · by_cases hd : D w
    · exact False.elim (h.2.1 ⟨hd,hr⟩)
    · by_cases hn : Exists fun s => And (D s) (G.adj s w)
      · exact Or.inr (Or.inr ⟨h,hd,hn⟩)
      · apply Or.inl
        intro hc
        rcases hc with hw | ⟨s,hs,hsw⟩
        · exact hd hw
        · exact hn ⟨s,hs,hsw⟩

theorem old_holes_independent {G : Graph V} {D : Sel V}
    (hd : Isolates G D) :
    forall a b, OldHole G D a -> OldHole G D b -> Not (G.adj a b) := by
  intro a b ha hb hab
  exact (hd hab).elim ha hb

theorem removed_centers_independent {G : Graph V} {D R : Sel V}
    (hi : Indep G D) (hRD : forall r, R r -> D r) :
    forall a b, R a -> R b -> Not (G.adj a b) := by
  intro a b ha hb hab
  exact hi (hRD a ha) (hRD b hb) hab

theorem removed_centers_antiholes {G : Graph V} {D R : Sel V}
    (hRD : forall r, R r -> D r) :
    forall r z, R r -> OldHole G D z -> Not (G.adj r z) := by
  intro r z hr hz hrz
  exact hz (Or.inr ⟨r,hRD r hr,hrz⟩)

noncomputable def cardSel (U : List V) (S : Sel V) : Nat := by
  classical
  exact (U.filter S).length

theorem length_filter_diff (U : List V) (D R : Sel V)
    (hRD : forall x, R x -> D x) :
    (U.filter (fun x => D x ∧ ¬ R x)).length
      = (U.filter D).length - (U.filter R).length := by
  classical
  induction U with
  | nil => simp
  | cons a U ih =>
      by_cases hd : D a
      · by_cases hr : R a
        · simp [hd, hr, ih] <;> omega
        · simp [hd, hr, ih] <;> omega
      · have hr : ¬ R a := by
          intro h
          exact hd (hRD a h)
        simp [hd, hr, ih] <;> omega

theorem length_filter_or_disjoint (U : List V) (P Q : Sel V)
    (hPQ : forall x, P x -> Q x -> False) :
    (U.filter (fun x => P x ∨ Q x)).length
      = (U.filter P).length + (U.filter Q).length := by
  classical
  induction U with
  | nil => simp
  | cons a U ih =>
      by_cases hp : P a
      · have hq : ¬ Q a := fun h => hPQ a hp h
        simp [hp, hq, ih]
      · by_cases hq : Q a
        · simp [hp, hq, ih]
        · simp [hp, hq, ih]

/-- The exchange cardinality identity on a finite enumeration. -/
theorem exchange_card_list (U : List V) (D R X : Sel V)
    (hRD : forall x, R x -> D x)
    (hXdisj : forall x, X x -> D x -> Not (R x)) :
    cardSel U (Exchange D R X)
      = cardSel U D - cardSel U R + cardSel U X := by
  classical
  have hdis : forall x, (D x ∧ ¬ R x) -> X x -> False := by
    intro x h hx
    exact hXdisj x hx h.1 h.2
  unfold cardSel Exchange
  rw [length_filter_or_disjoint U (fun x => D x ∧ ¬ R x) X hdis]
  rw [length_filter_diff U D R hRD]
  rfl

/-- The arithmetic deficit in the higher-active switch collapse. -/
theorem higher_active_count_deficit (k : Nat) (hk : 2 <= k) :
    2 * k < k * k + 1 := by
  have hmul : k * 2 <= k * k := Nat.mul_le_mul_left k hk
  omega

/-- A minimum isolating cardinality cannot survive deletion of k^2+1
    centers and insertion of 2k vertices when k >= 2. -/
theorem higher_active_exchange_contradiction (m k : Nat)
    (hk : 2 <= k) (hRle : k * k + 1 <= m)
    (hmin : m <= m - (k * k + 1) + 2 * k) : False := by
  have hlt := higher_active_count_deficit k hk
  omega

#print axioms hole_centers_no_common
#print axioms exchange_isolating
#print axioms higher_active_count_deficit
#print axioms higher_active_exchange_contradiction


/-- The graph exchange plus the finite cardinality identity contradicts
    minimality whenever k^2+1 centers are replaced by 2k vertices. -/
theorem exchange_minimality_contradiction {G : Graph V}
    (U : List V) (hU : U.Nodup) (D R X : Sel V) (m k : Nat)
    (hi : Indep G D) (hd : Isolates G D)
    (hRD : forall r, R r -> D r)
    (hx : Indep G X)
    (hcross : forall a b, X a -> D b -> Not (R b) -> Not (G.adj a b))
    (hdisj : forall a b w, R a -> R b -> Not (a = b) ->
      Not (And (G.adj a w) (G.adj b w)))
    (hpriv : forall r w, R r -> Private G D r w -> Covered G X w)
    (hXdisj : forall x, X x -> D x -> Not (R x))
    (hDsize : cardSel U D = m)
    (hRsize : cardSel U R = k * k + 1)
    (hXsize : cardSel U X = 2 * k)
    (hmin : forall S, Indep G S -> Isolates G S -> m <= cardSel U S)
    (hk : 2 <= k) : False := by
  have hex := exchange_isolating hi hd hRD hx hcross hdisj hpriv
  have hcard := exchange_card_list U D R X hRD hXdisj
  have hmin' := hmin (Exchange D R X) hex.1 hex.2
  rw [hcard, hDsize, hRsize, hXsize] at hmin'
  have hlt := higher_active_count_deficit k hk
  omega


#print axioms newHole_partition
#print axioms old_holes_independent
#print axioms removed_centers_independent
#print axioms removed_centers_antiholes
#print axioms newHole_iff_uncovered
#print axioms exchange_isolating_iff_new_holes_independent
#print axioms exchange_isolating_external
#print axioms exchange_external_coverage_obstruction
#print axioms exchange_isolating_via_external
#print axioms blocker_family_count
#print axioms exchange_card_list
#print axioms exchange_minimality_contradiction

end GirthSevenHigherActive