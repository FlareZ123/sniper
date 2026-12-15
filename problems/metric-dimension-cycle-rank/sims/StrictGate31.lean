import Std

namespace StrictGate

/-- The integer shortest-path metric and one rooted BFS tree of a connected
unit-edge graph. The explicit height bound is automatic for finite graphs. -/
structure Model (V : Type) where
  d : V → V → Nat
  r : V
  b : V
  p : V → V
  mark : V → Prop
  bound : Nat
  zero : ∀ u v, d u v = 0 ↔ u = v
  symm : ∀ u v, d u v = d v u
  tri : ∀ u v w, d u w ≤ d u v + d v w
  step : ∀ u v, u ≠ v → ∃ w, d u w = 1 ∧ d w v + 1 = d u v
  root_parent : p r = r
  parent : ∀ u, u ≠ r → d u (p u) = 1 ∧ d r (p u) + 1 = d r u
  height_bound : ∀ u, d r u ≤ bound
  deg_two : ∀ u, ∃ v w, v ≠ w ∧ d u v = 1 ∧ d u w = 1
  root_mark : mark r
  gate_mark : mark b
  cover : ∀ u v, d u v = 1 → p u ≠ v → p v ≠ u → mark u ∨ mark v
  shared : ∀ a c z, d a c = 1 → p a ≠ c → p c ≠ a →
    d z c = 1 → p z ≠ c → p c ≠ z → ¬ mark a → ¬ mark z → a = z

namespace Model

variable {V : Type} (G : Model V)

abbrev h (u : V) := G.d G.r u
abbrev db (u : V) := G.d G.b u

def Tight (x u : V) : Prop := G.d x u + G.d G.r x = G.d G.r u

def Cotree (u v : V) : Prop := G.d u v = 1 ∧ G.p u ≠ v ∧ G.p v ≠ u

/-- Equal normalized distance signatures at all chosen landmarks. -/
def Collision (x y : V) : Prop :=
  ∀ s, G.mark s → G.d x s + G.d G.r y = G.d y s + G.d G.r x

/-- The gate potential is d(b,u)-d(r,u). Cross sums avoid subtraction. -/
def StrictLocal : Prop := ∀ u v, G.Cotree u v → ¬ G.mark u →
  G.d G.b u + G.d G.r v < G.d G.b v + G.d G.r u

def DownStrict : Prop := ∀ u v, G.Cotree u v → ¬ G.mark u →
  G.d G.r u = G.d G.r v + 1 →
  G.d G.b u + G.d G.r v < G.d G.b v + G.d G.r u

/-- The omitted endpoint has lexicographically minimal (gate potential,height)
against each cotree neighbor. The usual component-minimum rule implies this. -/
def LexLocal : Prop := ∀ u v, G.Cotree u v → ¬ G.mark u →
  G.d G.b u + G.d G.r v < G.d G.b v + G.d G.r u ∨
  (G.d G.b u + G.d G.r v = G.d G.b v + G.d G.r u ∧ G.d G.r u ≤ G.d G.r v)

theorem self_dist (u : V) : G.d u u = 0 := (G.zero u u).2 rfl

theorem h_root : G.d G.r G.r = 0 := G.self_dist G.r

theorem tight_self (u : V) : G.Tight u u := by
  unfold Tight; rw [G.self_dist]; omega

theorem cotree_symm {u v : V} (e : G.Cotree u v) : G.Cotree v u :=
  ⟨by rw [G.symm]; exact e.1, e.2.2, e.2.1⟩

theorem cover_edge {u v : V} (e : G.Cotree u v) (hu : ¬ G.mark u) : G.mark v := by
  rcases G.cover u v e.1 e.2.1 e.2.2 with hm | hm
  · exact False.elim (hu hm)
  · exact hm

theorem strict_edge (st : G.StrictLocal) {u v : V} (e : G.Cotree u v) (hu : ¬ G.mark u) :
    G.d G.b u + G.d G.r v < G.d G.b v + G.d G.r u := st u v e hu

theorem height_lipschitz {u v : V} (e : G.d u v = 1) :
    G.d G.r u ≤ G.d G.r v + 1 ∧ G.d G.r v ≤ G.d G.r u + 1 := by
  have t1 := G.tri G.r u v
  have t2 := G.tri G.r v u
  rw [G.symm v u, e] at t2
  rw [e] at t1
  exact ⟨t2,t1⟩

theorem tight_rise {x u v : V} (hu : G.Tight x u) (e : G.d u v = 1)
    (hr : G.d G.r v = G.d G.r u + 1) : G.Tight x v := by
  unfold Tight at *
  have t1 := G.tri x u v
  have t2 := G.tri G.r x v
  rw [e] at t1
  omega

theorem tight_predecessor {x v : V} (ht : G.Tight x v) (hne : v ≠ x) :
    ∃ u, G.Tight x u ∧ G.d u v = 1 ∧ G.d G.r u + 1 = G.d G.r v := by
  obtain ⟨u, e, hs⟩ := G.step v x hne
  have t1 := G.tri G.r x u
  have t2 := G.tri G.r u v
  have e' : G.d u v = 1 := by rw [G.symm]; exact e
  rw [e'] at t2
  rw [G.symm u x, G.symm v x] at hs
  unfold Tight at *
  exact ⟨u, by omega, e', by omega⟩

theorem parent_lower {u v : V} (e : G.d u v = 1) (hr : G.d G.r u + 1 = G.d G.r v) :
    G.p u ≠ v := by
  intro hp
  by_cases hu : u = G.r
  · subst u
    rw [G.root_parent] at hp
    subst v
    omega
  · have hpar := (G.parent u hu).2
    rw [hp] at hpar
    omega

theorem horizontal_cotree {u v : V} (e : G.d u v = 1)
    (he : G.d G.r u = G.d G.r v) : G.Cotree u v := by
  refine ⟨e,?_,?_⟩
  · intro hp
    have ur : u ≠ G.r := by
      intro hr; subst u; rw [G.root_parent] at hp; subst v
      rw [G.self_dist] at e; omega
    have hh := (G.parent u ur).2
    rw [hp] at hh; omega
  · intro hp
    have vr : v ≠ G.r := by
      intro hr; subst v; rw [G.root_parent] at hp; subst u
      rw [G.self_dist] at e; omega
    have hh := (G.parent v vr).2
    rw [hp] at hh; omega

theorem rising_cotree_lower_mark (st : G.StrictLocal) {u v : V} (e : G.Cotree u v)
    (hr : G.d G.r u + 1 = G.d G.r v) : G.mark u := by
  apply Classical.byContradiction
  intro hu
  have hs := G.strict_edge st e hu
  have t := G.tri G.b u v
  rw [e.1] at t
  omega

theorem collision_symm {x y : V} (hc : G.Collision x y) : G.Collision y x := by
  intro s hm; exact (hc s hm).symm

theorem collision_gate {x y : V} (hc : G.Collision x y) :
    G.d G.b x + G.d G.r y = G.d G.b y + G.d G.r x := by
  have hh := hc G.b G.gate_mark
  rw [G.symm x G.b, G.symm y G.b] at hh
  exact hh

/-- A shortest path from an interior point of a tight cone to an exterior
point has a first exiting edge, with the exact additive distance identity. -/
theorem exit_tight {x s z : V} (hs : G.Tight x s) (hz : ¬ G.Tight x z) :
    ∃ a c, G.Tight x a ∧ ¬ G.Tight x c ∧ G.d a c = 1 ∧
      G.d s z = G.d s a + 1 + G.d c z := by
  let P (k : Nat) := ∀ s : V, G.d s z = k → G.Tight x s →
    ∃ a c, G.Tight x a ∧ ¬ G.Tight x c ∧ G.d a c = 1 ∧
      G.d s z = G.d s a + 1 + G.d c z
  have H (k : Nat) : P k := by
    induction k using Nat.strongRecOn with
    | ind k ih =>
      intro s hk hs
      have hne : s ≠ z := by intro e; subst s; exact hz hs
      obtain ⟨t,e,hd⟩ := G.step s z hne
      by_cases ht : G.Tight x t
      · have htlt : G.d t z < k := by omega
        obtain ⟨a,c,ha,hc,eac,hd2⟩ := ih (G.d t z) htlt t rfl ht
        have t1 := G.tri s t a
        have t2 := G.tri s a z
        have t3 := G.tri a c z
        rw [e] at t1
        rw [eac] at t3
        exact ⟨a,c,ha,hc,eac,by omega⟩
      · exact ⟨s,t,hs,ht,e,by rw [G.self_dist]; omega⟩
  exact H (G.d s z) s rfl hs

/-- If no marked vertex belongs to a cone, rising edges in it are tree edges;
more generally it suffices to exclude all cotree lower endpoints in the cone. -/
theorem tight_parent {x a : V} (ha : G.Tight x a) (hne : a ≠ x)
    (noRise : ∀ u v, G.Tight x u → G.d G.r u + 1 = G.d G.r v → ¬ G.Cotree u v) :
    G.Tight x (G.p a) := by
  obtain ⟨u,hu,e,hr⟩ := G.tight_predecessor ha hne
  have hpu := G.parent_lower e hr
  by_cases hp : G.p a = u
  · rwa [hp]
  · exact False.elim ((noRise u a hu hr) ⟨e,hpu,hp⟩)

theorem tree_exit {x a c : V} (ha : G.Tight x a) (hc : ¬ G.Tight x c)
    (e : G.d a c = 1) (ht : ¬ G.Cotree a c)
    (noRise : ∀ u v, G.Tight x u → G.d G.r u + 1 = G.d G.r v → ¬ G.Cotree u v) :
    a = x ∧ c = G.p x := by
  have hac : a ≠ c := by intro he; subst c; exact hc ha
  have hepar : G.p a = c ∨ G.p c = a := by
    apply Classical.byContradiction
    intro hn
    exact ht ⟨e,fun hp => hn (Or.inl hp),fun hp => hn (Or.inr hp)⟩
  rcases hepar with hp | hp
  · have ax : a = x := by
      apply Classical.byContradiction
      intro hne
      have hh := G.tight_parent ha hne noRise
      rw [hp] at hh
      exact hc hh
    subst a
    exact ⟨rfl,hp.symm⟩
  · have hcr : c ≠ G.r := by
      intro hr; subst c; rw [G.root_parent] at hp; exact hac hp.symm
    have hh := (G.parent c hcr).2
    rw [hp] at hh
    exact False.elim (hc (G.tight_rise ha e (by omega)))

/-- Every tight cone contains a vertex incident with a cotree edge.  This uses
only the height bound and the minimum-degree-two condition. -/
theorem cone_contact (x : V) : ∃ a c, G.Tight x a ∧ G.Cotree a c := by
  let P (k : Nat) := ∀ u : V, G.Tight x u → G.bound - G.d G.r u = k →
    ∃ a c, G.Tight x a ∧ G.Cotree a c
  have H (k : Nat) : P k := by
    induction k using Nat.strongRecOn with
    | ind k ih =>
      intro u hu hk
      by_cases hh : ∃ v, G.d u v = 1 ∧ G.d G.r u + 1 = G.d G.r v
      · obtain ⟨v,e,hr⟩ := hh
        have hb := G.height_bound v
        have hlt : G.bound - G.d G.r v < k := by omega
        exact ih (G.bound - G.d G.r v) hlt v (G.tight_rise hu e (by omega)) rfl
      · obtain ⟨v,w,hvw,ev,ew⟩ := G.deg_two u
        have no_child (t : V) (et : G.d u t = 1) : G.p t ≠ u := by
          intro hp
          have tr : t ≠ G.r := by
            intro ht; subst t; rw [G.root_parent] at hp; subst u
            rw [G.self_dist] at et; omega
          have hpar := (G.parent t tr).2
          rw [hp] at hpar
          exact hh ⟨t,et,hpar⟩
        by_cases hp : G.p u = v
        · have hpw : G.p u ≠ w := by intro he; exact hvw (hp.symm.trans he)
          exact ⟨u,w,hu,ew,hpw,no_child w ew⟩
        · exact ⟨u,v,hu,ev,hp,no_child v ev⟩
  exact H (G.bound - G.d G.r x) x (G.tight_self x) rfl

/-- All tight-cone contacts are unmarked on the inside, marked outside,
provided the cone contains no mark. -/
theorem contact_outside {x a c : V} (ha : G.Tight x a) (e : G.Cotree a c)
    (noMark : ∀ u, G.Tight x u → ¬ G.mark u) :
    ¬ G.Tight x c ∧ G.mark c := by
  have hm := G.cover_edge e (noMark a ha)
  exact ⟨fun ht => noMark c ht hm,hm⟩

theorem no_rise_of_no_mark {x u v : V} (noMark : ∀ a, G.Tight x a → ¬ G.mark a)
    (hu : G.Tight x u) (hr : G.d G.r u + 1 = G.d G.r v) : ¬ G.Cotree u v := by
  intro e
  have hv := G.tight_rise hu e.1 (by omega)
  exact noMark v hv (G.cover_edge e (noMark u hu))

/-- If a cone contains no marks, every cotree contact is non-rising. Strict
potential minima prevent shortest paths from the gate entering via such a
contact. Hence the gate reaches every cone vertex through the root's parent. -/
theorem gate_entry {x a : V} (ha : G.Tight x a)
    (noMark : ∀ u, G.Tight x u → ¬ G.mark u)
    (contactStrict : ∀ u v, G.Tight x u → G.Cotree u v →
      G.d G.b u + G.d G.r v < G.d G.b v + G.d G.r u) :
    G.d G.b a = G.d G.b x + G.d x a ∧ G.d G.b x = G.d G.b (G.p x) + 1 := by
  have hb : ¬ G.Tight x G.b := fun ht => noMark G.b ht G.gate_mark
  obtain ⟨u,v,hu,hv,e,hd⟩ := G.exit_tight ha hb
  have hn : ¬ G.Cotree u v := by
    intro ec
    have hh := G.height_lipschitz e
    have hge : G.d G.r v ≤ G.d G.r u := by
      apply Classical.byContradiction
      intro hgt
      exact G.no_rise_of_no_mark noMark hu (by omega) ec
    have hstrict := contactStrict u v hu ec
    have t1 := G.tri a u G.b
    have t2 := G.tri u v G.b
    rw [e] at t2
    rw [G.symm u G.b, G.symm v G.b] at t2
    rw [G.symm a G.b, G.symm v G.b] at hd
    rw [G.symm a G.b, G.symm u G.b] at t1
    omega
  obtain ⟨he,hp⟩ := G.tree_exit hu hv e hn (fun u v hu hr => G.no_rise_of_no_mark noMark hu hr)
  subst u
  subst v
  rw [G.symm a G.b, G.symm a x, G.symm (G.p x) G.b] at hd
  have t1 := G.tri G.b x a
  have t2 := G.tri G.b (G.p x) x
  rw [G.symm (G.p x) x] at t2
  have xr : x ≠ G.r := by intro he; subst x; exact noMark G.r (G.tight_self G.r) G.root_mark
  rw [(G.parent x xr).1] at t2
  omega

/-- Unequal BFS depths cannot have equal signatures. -/
theorem unequal_height (ds : G.DownStrict) {x y : V} (hc : G.Collision x y) (hi : G.d G.r y < G.d G.r x) : False := by
  have noMark (u : V) (hu : G.Tight x u) : ¬ G.mark u := by
    intro hm
    have hh := hc u hm
    have t := G.tri G.r y u
    unfold Tight at hu
    omega
  have downContact (a c : V) (ha : G.Tight x a) (e : G.Cotree a c) :
      G.d G.r a = G.d G.r c + 1 := by
    have hm := G.cover_edge e (noMark a ha)
    have hh := hc c hm
    have hLip := G.height_lipschitz e.1
    have t1 := G.tri x a c
    rw [e.1] at t1
    have t2 := G.tri G.r y c
    unfold Tight at ha
    omega
  obtain ⟨a,c,ha,e⟩ := G.cone_contact x
  obtain ⟨hout,hm⟩ := G.contact_outside ha e noMark
  have hh := hc c hm
  have hLip := G.height_lipschitz e.1
  have t1 := G.tri x a c
  rw [e.1] at t1
  have t2 := G.tri G.r y c
  have ht := ha
  unfold Tight at ht
  have hdiff : G.d G.r x = G.d G.r y + 1 := by omega
  have hdown : G.d G.r a = G.d G.r c + 1 := by omega
  have hyc : G.d y c + G.d G.r y = G.d G.r c := by omega
  have hgate := G.collision_gate hc
  have hentry := G.gate_entry ha noMark
    (fun u v hu ec => ds u v ec (noMark u hu) (downContact u v hu ec))
  have t3 := G.tri G.b y c
  have hs := ds a c e (noMark a ha) hdown
  omega

/-- Equal-height colliding vertices have disjoint rising cones: a minimum
common-height vertex would have two distinct predecessors, one cotree lower
endpoint, which is marked by the strict potential rule. -/
theorem cones_disjoint (st : G.StrictLocal) {x y : V} (hc : G.Collision x y) (he : G.d G.r x = G.d G.r y)
    (hne : x ≠ y) : ∀ w, G.Tight x w → G.Tight y w → False := by
  let P (k : Nat) := ∀ w, G.d G.r w = k → G.Tight x w → G.Tight y w → False
  have H (k : Nat) : P k := by
    induction k using Nat.strongRecOn with
    | ind k ih =>
      intro w hk hx hy
      have wx : w ≠ x := by
        intro eq; subst w
        unfold Tight at hy
        have hz : G.d y x = 0 := by omega
        exact hne ((G.zero y x).1 hz).symm
      have wy : w ≠ y := by
        intro eq; subst w
        unfold Tight at hx
        have hz : G.d x y = 0 := by omega
        exact hne ((G.zero x y).1 hz)
      obtain ⟨a,ha,ea,hra⟩ := G.tight_predecessor hx wx
      obtain ⟨c,hc',ec,hrc⟩ := G.tight_predecessor hy wy
      have hac : a ≠ c := by
        intro eq; subst c
        exact ih (G.d G.r a) (by omega) a rfl ha hc'
      by_cases hpa : G.p w = a
      · have hpc : G.p w ≠ c := by intro h; exact hac (hpa.symm.trans h)
        have ect : G.Cotree c w := ⟨ec,G.parent_lower ec hrc,hpc⟩
        have hm := G.rising_cotree_lower_mark st ect hrc
        have hh := hc c hm
        have hxa : G.Tight x c := by unfold Tight at *; omega
        exact ih (G.d G.r c) (by omega) c rfl hxa hc'
      · have ect : G.Cotree a w := ⟨ea,G.parent_lower ea hra,hpa⟩
        have hm := G.rising_cotree_lower_mark st ect hra
        have hh := hc a hm
        have hya : G.Tight y a := by unfold Tight at *; omega
        exact ih (G.d G.r a) (by omega) a rfl ha hya
  intro w hx hy; exact H (G.d G.r w) w rfl hx hy

/-- The key equal-depth contradiction, using the lowest horizontal boundary
contact, then the lowest vertical boundary contact. -/
theorem equal_height (st : G.StrictLocal) {x y : V} (hc : G.Collision x y) (he : G.d G.r x = G.d G.r y)
    (hne : x ≠ y) : False := by
  have dj := G.cones_disjoint st hc he hne
  have noMarkX (u : V) (hu : G.Tight x u) : ¬ G.mark u := by
    intro hm
    have hh := hc u hm
    have hy : G.Tight y u := by unfold Tight at *; omega
    exact dj u hu hy
  have noMarkY (u : V) (hu : G.Tight y u) : ¬ G.mark u := by
    intro hm
    have hh := hc u hm
    have hx : G.Tight x u := by unfold Tight at *; omega
    exact dj u hx hu
  -- A horizontal contact cannot exist. Induct on the outside height.
  let P (k : Nat) := ∀ a c, G.d G.r c = k → G.Cotree a c → G.d G.r a = G.d G.r c →
    (G.Tight x a ∨ G.Tight y a) → False
  have noHorizAux (k : Nat) : P k := by
    induction k using Nat.strongRecOn with
    | ind k ih =>
      intro a c hk e hh ha
      -- Work symmetrically with the opposite cone.
      have aux (u v : V) (hEq : G.d G.r u = G.d G.r v) (hCol : G.Collision u v)
          (hu : G.Tight u a) (nmU : ∀ z, G.Tight u z → ¬ G.mark z)
          (nmV : ∀ z, G.Tight v z → ¬ G.mark z)
          (disj : ∀ z, G.Tight u z → G.Tight v z → False)
          (inV : ∀ z, G.Tight v z → G.Tight x z ∨ G.Tight y z) : False := by
        have hm := G.cover_edge e (nmU a hu)
        have hncU : ¬ G.Tight u c := fun ht => nmU c ht hm
        have hncV : ¬ G.Tight v c := fun ht => nmV c ht hm
        have hd := hCol c hm
        have t1 := G.tri u a c
        rw [e.1] at t1
        have t2 := G.tri G.r v c
        have hta := hu
        unfold Tight at hta hncV
        have hdc : G.d v c + G.d G.r v = G.d G.r c + 1 := by omega
        obtain ⟨z,w,hz,hw,ezw,hdv⟩ := G.exit_tight (G.tight_self v) hncV
        have hl := G.height_lipschitz ezw
        have noRise : G.d G.r w ≤ G.d G.r z := by
          apply Classical.byContradiction
          intro hn
          exact hw (G.tight_rise hz ezw (by omega))
        have htz := hz
        unfold Tight at htz
        have t3 := G.tri G.r w c
        have hwheight : G.d G.r w = G.d G.r z := by omega
        have ecot := G.horizontal_cotree ezw hwheight.symm
        have hle : G.d G.r w ≤ k := by omega
        by_cases hlt : G.d G.r w < k
        · exact ih (G.d G.r w) hlt z w rfl ecot (by omega) (inV z hz)
        · have dwc : G.d w c = 0 := by omega
          have eq : w = c := (G.zero w c).1 dwc
          subst w
          have hsame := G.shared a c z e.1 e.2.1 e.2.2 ecot.1 ecot.2.1 ecot.2.2 (nmU a hu) (nmV z hz)
          subst z
          exact disj a hu hz
      rcases ha with ha | ha
      · exact aux x y he hc ha noMarkX noMarkY dj (fun z hz => Or.inr hz)
      · exact aux y x he.symm (G.collision_symm hc) ha noMarkY noMarkX (fun z hz hx => dj z hx hz) (fun z hz => Or.inl hz)
  have noHoriz (a c : V) (e : G.Cotree a c) (hh : G.d G.r a = G.d G.r c)
      (ha : G.Tight x a ∨ G.Tight y a) : False :=
    noHorizAux (G.d G.r c) a c rfl e hh ha
  -- All remaining cotree contacts point downward from a cone.  Induct on
  -- the minimum outside height, and use the exact gate-entry lemma.
  let Q (k : Nat) := ∀ a c, G.d G.r c = k → G.Cotree a c →
    (G.Tight x a ∨ G.Tight y a) → False
  have noContact (k : Nat) : Q k := by
    induction k using Nat.strongRecOn with
    | ind k ih =>
      intro a c hk e ha
      have aux (u v : V) (hEq : G.d G.r u = G.d G.r v) (hCol : G.Collision u v)
          (hu : G.Tight u a) (nmU : ∀ z, G.Tight u z → ¬ G.mark z)
          (nmV : ∀ z, G.Tight v z → ¬ G.mark z)
          (disj : ∀ z, G.Tight u z → G.Tight v z → False)
          (inU : ∀ z, G.Tight u z → G.Tight x z ∨ G.Tight y z)
          (inV : ∀ z, G.Tight v z → G.Tight x z ∨ G.Tight y z) : False := by
        have hm := G.cover_edge e (nmU a hu)
        have hncV : ¬ G.Tight v c := fun ht => nmV c ht hm
        have hl := G.height_lipschitz e.1
        have hdown : G.d G.r a = G.d G.r c + 1 := by
          by_cases heq : G.d G.r a = G.d G.r c
          · exact False.elim (noHoriz a c e heq (inU a hu))
          · by_cases hr : G.d G.r a + 1 = G.d G.r c
            · exact False.elim (G.no_rise_of_no_mark nmU hu hr e)
            · omega
        have hd := hCol c hm
        have t1 := G.tri u a c
        rw [e.1] at t1
        have hta := hu
        unfold Tight at hta
        have hdc : G.d v c + G.d G.r v ≤ G.d G.r c + 2 := by omega
        obtain ⟨z,w,hz,hw,ezw,hdv⟩ := G.exit_tight (G.tight_self v) hncV
        have hlw := G.height_lipschitz ezw
        have hzdown : G.d G.r z = G.d G.r w + 1 := by
          by_cases heq : G.d G.r z = G.d G.r w
          · exact False.elim (noHoriz z w (G.horizontal_cotree ezw heq) heq (inV z hz))
          · by_cases hr : G.d G.r z + 1 = G.d G.r w
            · exact False.elim (hw (G.tight_rise hz ezw (by omega)))
            · omega
        have htz := hz
        unfold Tight at htz
        have t2 := G.tri G.r w c
        have htwc : G.Tight w c := by unfold Tight; omega
        have hle : G.d G.r w ≤ k := by unfold Tight at htwc; omega
        by_cases ecot : G.Cotree z w
        · by_cases hlt : G.d G.r w < k
          · exact ih (G.d G.r w) hlt z w rfl ecot (inV z hz)
          · have dwc : G.d w c = 0 := by unfold Tight at htwc; omega
            have eq : w = c := (G.zero w c).1 dwc
            subst w
            have hsame := G.shared a c z e.1 e.2.1 e.2.2 ecot.1 ecot.2.1 ecot.2.2 (nmU a hu) (nmV z hz)
            subst z
            exact disj a hu hz
        · obtain ⟨hzv,hwp⟩ := G.tree_exit hz hw ezw ecot
              (fun a c ha hr => G.no_rise_of_no_mark nmV ha hr)
          subst z
          subst w
          have geU := G.gate_entry hu nmU (fun a c ha e => st a c e (nmU a ha))
          have geV := G.gate_entry (G.tight_self v) nmV (fun a c ha e => st a c e (nmV a ha))
          have gb := G.collision_gate hCol
          have t3 := G.tri G.b (G.p v) c
          have hs := G.strict_edge st e (nmU a hu)
          unfold Tight at htwc
          omega
      rcases ha with ha | ha
      · exact aux x y he hc ha noMarkX noMarkY dj (fun z hz => Or.inl hz) (fun z hz => Or.inr hz)
      · exact aux y x he.symm (G.collision_symm hc) ha noMarkY noMarkX
          (fun z hz hx => dj z hx hz) (fun z hz => Or.inr hz) (fun z hz => Or.inl hz)
  obtain ⟨a,c,ha,e⟩ := G.cone_contact x
  exact noContact (G.d G.r c) a c rfl e (Or.inl ha)

/-- The complete strict-local-minimum endpoint selection theorem. -/
theorem strict_gate_resolves (st : G.StrictLocal) {x y : V} (hc : G.Collision x y) : x = y := by
  have ds : G.DownStrict := fun u v e hnm _ => st u v e hnm
  by_cases hlt : G.d G.r y < G.d G.r x
  · exact False.elim (G.unequal_height ds hc hlt)
  · by_cases hgt : G.d G.r x < G.d G.r y
    · exact False.elim (G.unequal_height ds (G.collision_symm hc) hgt)
    · apply Classical.byContradiction
      intro hne
      exact G.equal_height st hc (by omega) hne

/-- The lexicographic rule universally separates unequal heights, although
it need not separate equal heights (see the seven-vertex certificate). -/
theorem lex_height_separation (lex : G.LexLocal) {x y : V}
    (hc : G.Collision x y) : G.d G.r x = G.d G.r y := by
  have ds : G.DownStrict := by
    intro u v e hnm hd
    rcases lex u v e hnm with h | h
    · exact h
    · omega
  by_cases hlt : G.d G.r y < G.d G.r x
  · exact False.elim (G.unequal_height ds hc hlt)
  · by_cases hgt : G.d G.r x < G.d G.r y
    · exact False.elim (G.unequal_height ds (G.collision_symm hc) hgt)
    · omega

#print axioms lex_height_separation
#print axioms strict_gate_resolves
#print axioms unequal_height
#print axioms equal_height

end Model

namespace Examples

-- All graph distances are literal tables checked as shortest-path metrics:
-- triangle inequality gives a lower bound along every edge path, and the
-- strictly distance-decreasing neighbor witness constructs a matching path.

def d6 (u v : Fin 6) : Nat := (#[#[0, 1, 2, 3, 2, 1], #[1, 0, 1, 2, 3, 2], #[2, 1, 0, 1, 2, 3], #[3, 2, 1, 0, 1, 2], #[2, 3, 2, 1, 0, 1], #[1, 2, 3, 2, 1, 0]][u.val]!)[v.val]!
def p6 (u : Fin 6) : Fin 6 := #[0, 0, 1, 2, 5, 0][u.val]!
def m6 (u : Fin 6) : Prop := u = 0 ∨ u = 4 ∨ u = 5

instance (u : Fin 6) : Decidable (m6 u) := by unfold m6; infer_instance

def G6 : Model (Fin 6) where
  d := d6
  r := 0
  b := 5
  p := p6
  mark := m6
  bound := 5
  zero := by decide
  symm := by decide
  tri := by decide
  step := by decide
  root_parent := by decide
  parent := by decide
  height_bound := by decide
  deg_two := by decide
  root_mark := by decide
  gate_mark := by decide
  cover := by decide
  shared := by decide

def edges6 : List (Fin 6 × Fin 6) := [(0,1), (0,5), (1,2), (2,3), (3,4), (4,5)]
theorem literal_edges6 : ∀ u v : Fin 6, d6 u v = 1 ↔
    (u,v) ∈ edges6 ∨ (v,u) ∈ edges6 := by decide

theorem collision6 : G6.Collision 0 1 ∧ (0 : Fin 6) ≠ 1 := by
  constructor
  · unfold Model.Collision; simp only [G6]; decide
  · decide

-- Omitting 3 in the free component {3,4} is an allowed potential tie.
theorem potential_tie6 : G6.Cotree 3 4 ∧ ¬ G6.mark 3 ∧
    G6.mark 4 ∧ d6 5 3 + d6 0 4 = d6 5 4 + d6 0 3 := by
  unfold Model.Cotree; simp only [G6]; decide

def d7 (u v : Fin 7) : Nat := (#[#[0, 1, 2, 3, 2, 1, 2], #[1, 0, 1, 2, 3, 2, 1], #[2, 1, 0, 1, 2, 3, 2], #[3, 2, 1, 0, 1, 2, 3], #[2, 3, 2, 1, 0, 1, 2], #[1, 2, 3, 2, 1, 0, 1], #[2, 1, 2, 3, 2, 1, 0]][u.val]!)[v.val]!
def p7 (u : Fin 7) : Fin 7 := #[1, 1, 1, 2, 5, 0, 1][u.val]!
def m7 (u : Fin 7) : Prop := u = 1 ∨ u = 2 ∨ u = 4 ∨ u = 5

instance (u : Fin 7) : Decidable (m7 u) := by unfold m7; infer_instance

def G7 : Model (Fin 7) where
  d := d7
  r := 1
  b := 2
  p := p7
  mark := m7
  bound := 6
  zero := by decide
  symm := by decide
  tri := by decide
  step := by decide
  root_parent := by decide
  parent := by decide
  height_bound := by decide
  deg_two := by decide
  root_mark := by decide
  gate_mark := by decide
  cover := by decide
  shared := by decide

def edges7 : List (Fin 7 × Fin 7) := [(0,1), (0,5), (1,2), (1,6), (2,3), (3,4), (4,5), (5,6)]
theorem literal_edges7 : ∀ u v : Fin 7, d7 u v = 1 ↔
    (u,v) ∈ edges7 ∨ (v,u) ∈ edges7 := by decide

theorem collision7 : G7.Collision 0 6 ∧ (0 : Fin 7) ≠ 6 := by
  constructor
  · unfold Model.Collision; simp only [G7]; decide
  · decide

-- The free components are {3,4} and {5,6}. Both omitted vertices are
-- unique lexicographic minima (and equal-height 0 and 6 collide).
theorem lex7 : G7.LexLocal := by unfold Model.LexLocal Model.Cotree; simp only [G7]; decide
theorem lex_unique7 :
    G7.Cotree 3 4 ∧ G7.Cotree 6 5 ∧ ¬ G7.mark 3 ∧ ¬ G7.mark 6 ∧
    (d7 2 3 + d7 1 4 < d7 2 4 + d7 1 3 ∨
      (d7 2 3 + d7 1 4 = d7 2 4 + d7 1 3 ∧ d7 1 3 < d7 1 4)) ∧
    (d7 2 6 + d7 1 5 < d7 2 5 + d7 1 6 ∨
      (d7 2 6 + d7 1 5 = d7 2 5 + d7 1 6 ∧ d7 1 6 < d7 1 5)) := by
  unfold Model.Cotree; simp only [G7]; decide

#print axioms collision6
#print axioms collision7
#print axioms lex7
#print axioms lex_unique7
end Examples

end StrictGate
