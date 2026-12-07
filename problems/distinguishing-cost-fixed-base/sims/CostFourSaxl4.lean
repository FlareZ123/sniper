import Std

set_option maxHeartbeats 0
set_option maxRecDepth 10000

namespace CostFourSaxl4

variable {V : Type} (adj : V → V → Bool)

def Auto (f : V → V) : Prop :=
  (∀ x y, f x = f y → x = y) ∧ (∀ y, ∃ x, f x = y) ∧
  (∀ x y, adj (f x) (f y) = adj x y)

def Fixes (f : V → V) : Prop := ∀ x, f x = x

def BP (a b : V) : Prop :=
  a ≠ b ∧ ∀ f, Auto adj f → f a = a → f b = b → Fixes f

def Active (a : V) : Prop := ∃ b, BP adj a b

def Orbit (a b : V) : Prop := ∃ f, Auto adj f ∧ f a = b

def Permutes (f : V → V) (s : List V) : Prop := ∀ x, x ∈ s ↔ f x ∈ s

def NoRegularPairs : Prop :=
  ∀ a b : V, a ≠ b → ∃ f, Auto adj f ∧ ¬ Fixes f ∧ Permutes f [a,b]

def NoRegularTriples : Prop :=
  ∀ a b c : V, a ≠ b → a ≠ c → b ≠ c →
    ∃ f, Auto adj f ∧ ¬ Fixes f ∧ Permutes f [a,b,c]

theorem auto_id : Auto adj (fun x => x) := by
  exact ⟨fun _ _ h => h, fun y => ⟨y,rfl⟩, fun _ _ => rfl⟩

theorem auto_comp {f g : V → V} (hf : Auto adj f) (hg : Auto adj g) :
    Auto adj (fun x => f (g x)) := by
  refine ⟨?_, ?_, ?_⟩
  · intro x y h
    exact hg.1 _ _ (hf.1 _ _ h)
  · intro y
    obtain ⟨z,hz⟩ := hf.2.1 y
    obtain ⟨x,hx⟩ := hg.2.1 z
    exact ⟨x, by simp [hx,hz]⟩
  · intro x y
    rw [hf.2.2,hg.2.2]

noncomputable def inv (f : V → V) (hf : Auto adj f) (y : V) : V :=
  Classical.choose (hf.2.1 y)

theorem inv_right (f : V → V) (hf : Auto adj f) (y : V) :
    f (inv adj f hf y) = y := Classical.choose_spec (hf.2.1 y)

theorem inv_left (f : V → V) (hf : Auto adj f) (x : V) :
    inv adj f hf (f x) = x := hf.1 _ _ (inv_right adj f hf (f x))

theorem auto_inv {f : V → V} (hf : Auto adj f) : Auto adj (inv adj f hf) := by
  refine ⟨?_, ?_, ?_⟩
  · intro x y h
    simpa [inv_right] using congrArg f h
  · intro y
    exact ⟨f y,inv_left adj f hf y⟩
  · intro x y
    simpa [inv_right] using (hf.2.2 (inv adj f hf x) (inv adj f hf y)).symm

theorem bp_symm {a b : V} (h : BP adj a b) : BP adj b a := by
  exact ⟨Ne.symm h.1,fun f hf hb ha => h.2 f hf ha hb⟩

theorem bp_image {f : V → V} (hf : Auto adj f) {a b : V} (h : BP adj a b) :
    BP adj (f a) (f b) := by
  refine ⟨fun hab => h.1 (hf.1 _ _ hab),?_⟩
  intro g hg ha hb x
  let k := fun z => inv adj f hf (g (f z))
  have hk : Auto adj k := auto_comp adj (auto_inv adj hf) (auto_comp adj hg hf)
  have hka : k a = a := by simp [k,ha,inv_left]
  have hkb : k b = b := by simp [k,hb,inv_left]
  obtain ⟨z,rfl⟩ := hf.2.1 x
  have he := h.2 k hk hka hkb z
  have hh := congrArg f he
  simpa [k,inv_right] using hh

theorem bp_invariant {f : V → V} (hf : Auto adj f) (a b : V) :
    BP adj (f a) (f b) ↔ BP adj a b := by
  constructor
  · intro h
    simpa [inv_left] using bp_image adj (auto_inv adj hf) h
  · exact bp_image adj hf

theorem active_invariant {f : V → V} (hf : Auto adj f) (a : V) :
    Active adj (f a) ↔ Active adj a := by
  constructor
  · rintro ⟨c,hc⟩
    obtain ⟨b,rfl⟩ := hf.2.1 c
    exact ⟨b,(bp_invariant adj hf a b).mp hc⟩
  · rintro ⟨b,hb⟩
    exact ⟨f b,bp_image adj hf hb⟩

theorem base_unique_images {a b : V} (hab : BP adj a b) {f g : V → V}
    (hf : Auto adj f) (hg : Auto adj g) (ha : f a = g a) (hb : f b = g b) : f = g := by
  let k := fun x => inv adj g hg (f x)
  have hk : Auto adj k := auto_comp adj (auto_inv adj hg) hf
  have hka : k a = a := by simp [k,ha,inv_left]
  have hkb : k b = b := by simp [k,hb,inv_left]
  funext x
  have hh := congrArg g (hab.2 k hk hka hkb x)
  simpa [k,inv_right] using hh

theorem base_swap (hpair : NoRegularPairs adj) {a b : V} (h : BP adj a b) :
    ∃ f, Auto adj f ∧ f a = b ∧ f b = a := by
  obtain ⟨f,hf,hn,hp⟩ := hpair a b h.1
  have hfa : f a = a ∨ f a = b := by
    simpa using (hp a).mp (by simp)
  have hfb : f b = a ∨ f b = b := by
    simpa using (hp b).mp (by simp)
  rcases hfa with ha | ha <;> rcases hfb with hb | hb
  · exact False.elim (h.1 (hf.1 _ _ (ha.trans hb.symm)))
  · exact False.elim (hn (h.2 f hf ha hb))
  · exact ⟨f,hf,ha,hb⟩
  · exact False.elim (h.1 (hf.1 _ _ (ha.trans hb.symm)))

theorem base_swap_involution {a b : V} (hab : BP adj a b) {f : V → V}
    (hf : Auto adj f) (ha : f a = b) (hb : f b = a) : ∀ x, f (f x) = x := by
  exact hab.2 _ (auto_comp adj hf hf) (by rw [ha,hb]) (by rw [hb,ha])

-- A triple with exactly one base edge has only the base-swap as a possible nontrivial symmetry.
theorem unique_edge_triple (htriple : NoRegularTriples adj) {a b c : V}
    (hab : BP adj a b) (hac : a ≠ c) (hbc : b ≠ c)
    (hnac : ¬ BP adj a c) (hnbc : ¬ BP adj b c) :
    ∃ f, Auto adj f ∧ f a = b ∧ f b = a ∧ f c = c := by
  obtain ⟨f,hf,hn,hp⟩ := htriple a b c hab.1 hac hbc
  have ma : f a = a ∨ f a = b ∨ f a = c := by simpa using (hp a).mp (by simp)
  have mb : f b = a ∨ f b = b ∨ f b = c := by simpa using (hp b).mp (by simp)
  have mc : f c = a ∨ f c = b ∨ f c = c := by simpa using (hp c).mp (by simp)
  have hi := hf.1
  have hR := bp_image adj hf hab
  have hnca : ¬ BP adj c a := fun h => hnac (bp_symm adj h)
  have hncb : ¬ BP adj c b := fun h => hnbc (bp_symm adj h)
  have hfa : f a = a ∨ f a = b := by
    rcases ma with ha | ha | ha
    · exact Or.inl ha
    · exact Or.inr ha
    · rw [ha] at hR
      rcases mb with hb | hb | hb
      · exact False.elim (hnca (by simpa [hb] using hR))
      · exact False.elim (hncb (by simpa [hb] using hR))
      · exact False.elim (hab.1 (hi _ _ (ha.trans hb.symm)))
  have hfb : f b = a ∨ f b = b := by
    rcases mb with hb | hb | hb
    · exact Or.inl hb
    · exact Or.inr hb
    · rw [hb] at hR
      rcases hfa with ha | ha
      · exact False.elim (hnac (by simpa [ha] using hR))
      · exact False.elim (hnbc (by simpa [ha] using hR))
  have hfc : f c = c := by
    rcases mc with hc | hc | hc
    · exfalso
      rcases hfa with ha | ha
      · exact hac (hi _ _ (ha.trans hc.symm))
      · rcases hfb with hb | hb
        · exact hbc (hi _ _ (hb.trans hc.symm))
        · exact hab.1 (hi _ _ (ha.trans hb.symm))
    · exfalso
      rcases hfa with ha | ha
      · rcases hfb with hb | hb
        · exact hab.1 (hi _ _ (ha.trans hb.symm))
        · exact hbc (hi _ _ (hb.trans hc.symm))
      · exact hac (hi _ _ (ha.trans hc.symm))
    · exact hc
  rcases hfa with ha | ha <;> rcases hfb with hb | hb
  · exact False.elim (hab.1 (hi _ _ (ha.trans hb.symm)))
  · exact False.elim (hn (hab.2 f hf ha hb))
  · exact ⟨f,hf,ha,hb,hfc⟩
  · exact False.elim (hab.1 (hi _ _ (ha.trans hb.symm)))

-- A triple inducing a two-edge path in the base graph has a nontrivial endpoint swap.
theorem path_triple (htriple : NoRegularTriples adj) {a b c : V}
    (hab : BP adj a b) (hac : BP adj a c) (hbc : b ≠ c)
    (hn : ¬ BP adj b c) :
    ∃ f, Auto adj f ∧ f a = a ∧ f b = c ∧ f c = b := by
  obtain ⟨f,hf,hnot,hp⟩ := htriple a b c hab.1 hac.1 hbc
  have ma : f a = a ∨ f a = b ∨ f a = c := by simpa using (hp a).mp (by simp)
  have mb : f b = a ∨ f b = b ∨ f b = c := by simpa using (hp b).mp (by simp)
  have mc : f c = a ∨ f c = b ∨ f c = c := by simpa using (hp c).mp (by simp)
  have hi := hf.1
  have R1 := bp_image adj hf hab
  have R2 := bp_image adj hf hac
  have hn' : ¬ BP adj c b := fun h => hn (bp_symm adj h)
  have ha : f a = a := by
    rcases ma with ha | ha | ha
    · exact ha
    · exfalso
      rcases mb with hb | hb | hb
      · rcases mc with hc | hc | hc
        · exact hbc (hi _ _ (hb.trans hc.symm))
        · exact hac.1 (hi _ _ (ha.trans hc.symm))
        · exact hn (by simpa [ha,hc] using R2)
      · exact hab.1 (hi _ _ (ha.trans hb.symm))
      · exact hn (by simpa [ha,hb] using R1)
    · exfalso
      rcases mb with hb | hb | hb
      · rcases mc with hc | hc | hc
        · exact hbc (hi _ _ (hb.trans hc.symm))
        · exact hn' (by simpa [ha,hc] using R2)
        · exact hac.1 (hi _ _ (ha.trans hc.symm))
      · exact hn' (by simpa [ha,hb] using R1)
      · exact hab.1 (hi _ _ (ha.trans hb.symm))
  rcases mb with hb | hb | hb
  · exact False.elim (hab.1 (hi _ _ (ha.trans hb.symm)))
  · exact False.elim (hnot (hab.2 f hf ha hb))
  · rcases mc with hc | hc | hc
    · exact False.elim (hac.1 (hi _ _ (ha.trans hc.symm)))
    · exact ⟨f,hf,ha,hb,hc⟩
    · exact False.elim (hbc (hi _ _ (hb.trans hc.symm)))

theorem no_induced_two_edges (htriple : NoRegularTriples adj) {a b c d : V}
    (hab : BP adj a b) (hcd : BP adj c d)
    (hac : a ≠ c) (had : a ≠ d) (hbc : b ≠ c) (hbd : b ≠ d)
    (hnac : ¬ BP adj a c) (hnad : ¬ BP adj a d)
    (hnbc : ¬ BP adj b c) (hnbd : ¬ BP adj b d) : False := by
  obtain ⟨f,hf,fa,fb,fc⟩ := unique_edge_triple adj htriple hab hac hbc hnac hnbc
  obtain ⟨g,hg,ga,gb,gd⟩ := unique_edge_triple adj htriple hab had hbd hnad hnbd
  have hfg := base_unique_images adj hab hf hg (fa.trans ga.symm) (fb.trans gb.symm)
  have fd : f d = d := by rw [hfg,gd]
  have ha := hcd.2 f hf fc fd a
  exact hab.1 (ha.symm.trans fa)

theorem orbit_refl (a : V) : Orbit adj a a := ⟨_,auto_id adj,rfl⟩

theorem orbit_symm {a b : V} (h : Orbit adj a b) : Orbit adj b a := by
  obtain ⟨f,hf,he⟩ := h
  exact ⟨inv adj f hf,auto_inv adj hf,by rw [← he,inv_left]⟩

theorem orbit_trans {a b c : V} (h1 : Orbit adj a b) (h2 : Orbit adj b c) : Orbit adj a c := by
  obtain ⟨f,hf,ha⟩ := h1
  obtain ⟨g,hg,hb⟩ := h2
  exact ⟨fun x => g (f x),auto_comp adj hg hf,by simp [ha,hb]⟩

theorem base_orbit (hp : NoRegularPairs adj) {a b : V} (h : BP adj a b) : Orbit adj a b := by
  obtain ⟨f,hf,ha,_⟩ := base_swap adj hp h
  exact ⟨f,hf,ha⟩

-- No triangle-free hypothesis is needed for this strong transitivity theorem.
theorem active_one_orbit (hp : NoRegularPairs adj) (ht : NoRegularTriples adj)
    {a c : V} (ha : Active adj a) (hc : Active adj c) : Orbit adj a c := by
  classical
  obtain ⟨b,hab⟩ := ha
  obtain ⟨d,hcd⟩ := hc
  have Oab := base_orbit adj hp hab
  have Ocd := base_orbit adj hp hcd
  apply Classical.byContradiction
  intro hn
  have hac : a ≠ c := fun he => hn (he ▸ orbit_refl adj a)
  have had : a ≠ d := by
    intro he
    apply hn
    exact orbit_symm adj (he ▸ Ocd)
  have hbc : b ≠ c := by
    intro he
    exact hn (he ▸ Oab)
  have hbd : b ≠ d := by
    intro he
    apply hn
    exact orbit_trans adj Oab (orbit_symm adj (he ▸ Ocd))
  have hnac : ¬ BP adj a c := fun h => hn (base_orbit adj hp h)
  have hnad : ¬ BP adj a d := fun h => hn (orbit_trans adj (base_orbit adj hp h) (orbit_symm adj Ocd))
  have hnbc : ¬ BP adj b c := fun h => hn (orbit_trans adj Oab (base_orbit adj hp h))
  have hnbd : ¬ BP adj b d := fun h => hn (orbit_trans adj (orbit_trans adj Oab (base_orbit adj hp h)) (orbit_symm adj Ocd))
  exact no_induced_two_edges adj ht hab hcd hac had hbc hbd hnac hnad hnbc hnbd

-- A base-edge swap fixes every inactive vertex, even when the base graph has triangles.
theorem base_edge_module (ht : NoRegularTriples adj) {a b z : V}
    (hab : BP adj a b) (hz : ¬ Active adj z) : adj a z = adj b z := by
  have hac : a ≠ z := by intro h; exact hz ⟨b,h ▸ hab⟩
  have hbc : b ≠ z := by intro h; exact hz ⟨a,h ▸ bp_symm adj hab⟩
  have hnac : ¬ BP adj a z := fun h => hz ⟨a,bp_symm adj h⟩
  have hnbc : ¬ BP adj b z := fun h => hz ⟨b,bp_symm adj h⟩
  obtain ⟨f,hf,fa,_,fz⟩ := unique_edge_triple adj ht hab hac hbc hnac hnbc
  have h := hf.2.2 a z
  simpa [fa,fz] using h.symm

theorem active_module (ht : NoRegularTriples adj) {a c z : V}
    (ha : Active adj a) (hc : Active adj c) (hz : ¬ Active adj z) : adj a z = adj c z := by
  classical
  obtain ⟨b,hab⟩ := ha
  obtain ⟨d,hcd⟩ := hc
  have eab := base_edge_module adj ht hab hz
  have ecd := base_edge_module adj ht hcd hz
  apply Classical.byContradiction
  intro hn
  have hac : a ≠ c := by intro h; exact hn (congrArg (fun x => adj x z) h)
  have had : a ≠ d := by intro h; exact hn ((congrArg (fun x => adj x z) h).trans ecd.symm)
  have hbc : b ≠ c := by intro h; exact hn (eab.trans (congrArg (fun x => adj x z) h))
  have hbd : b ≠ d := by intro h; exact hn (eab.trans ((congrArg (fun x => adj x z) h).trans ecd.symm))
  have hnac : ¬ BP adj a c := fun h => hn (base_edge_module adj ht h hz)
  have hnad : ¬ BP adj a d := fun h => hn ((base_edge_module adj ht h hz).trans ecd.symm)
  have hnbc : ¬ BP adj b c := fun h => hn (eab.trans (base_edge_module adj ht h hz))
  have hnbd : ¬ BP adj b d := fun h => hn (eab.trans ((base_edge_module adj ht h hz).trans ecd.symm))
  exact no_induced_two_edges adj ht hab hcd hac had hbc hbd hnac hnad hnbc hnbd

-- Full graph automorphism group (rather than an arbitrary subgroup) is essential here.
noncomputable def exteriorPatch (f : V → V) (x : V) : V :=
  @ite V (Active adj x) (Classical.propDecidable _) x (f x)

theorem exteriorPatch_auto (hsym : ∀ a b, adj a b = adj b a)
    (ht : NoRegularTriples adj) {f : V → V} (hf : Auto adj f) :
    Auto adj (exteriorPatch adj f) := by
  classical
  refine ⟨?_,?_,?_⟩
  · intro x y he
    by_cases hx : Active adj x <;> by_cases hy : Active adj y
    · simpa [exteriorPatch,hx,hy] using he
    · have hxy : x = f y := by simpa [exteriorPatch,hx,hy] using he
      exact False.elim (hy ((active_invariant adj hf y).mp (hxy ▸ hx)))
    · have hxy : f x = y := by simpa [exteriorPatch,hx,hy] using he
      exact False.elim (hx ((active_invariant adj hf x).mp (hxy.symm ▸ hy)))
    · exact hf.1 _ _ (by simpa [exteriorPatch,hx,hy] using he)
  · intro y
    by_cases hy : Active adj y
    · exact ⟨y,by simp [exteriorPatch,hy]⟩
    · obtain ⟨x,hx⟩ := hf.2.1 y
      have hn : ¬ Active adj x := by
        intro h
        exact hy (hx ▸ (active_invariant adj hf x).mpr h)
      exact ⟨x,by simpa [exteriorPatch,hn] using hx⟩
  · intro x y
    by_cases hx : Active adj x <;> by_cases hy : Active adj y
    · simp [exteriorPatch,hx,hy]
    · have hfx : Active adj (f x) := (active_invariant adj hf x).mpr hx
      have hfy : ¬ Active adj (f y) := fun h => hy ((active_invariant adj hf y).mp h)
      have he := (active_module adj ht hx hfx hfy).trans (hf.2.2 x y)
      simpa [exteriorPatch,hx,hy] using he
    · have hfy : Active adj (f y) := (active_invariant adj hf y).mpr hy
      have hfx : ¬ Active adj (f x) := fun h => hx ((active_invariant adj hf x).mp h)
      have he := (active_module adj ht hy hfy hfx).trans (hsym (f y) (f x))
      have h := (hsym (f x) y).trans (he.trans (hf.2.2 x y))
      simpa [exteriorPatch,hx,hy] using h
    · simpa [exteriorPatch,hx,hy] using hf.2.2 x y

theorem inactive_fixed (hsym : ∀ a b, adj a b = adj b a)
    (ht : NoRegularTriples adj) {a b : V} (hab : BP adj a b)
    {f : V → V} (hf : Auto adj f) {z : V} (hz : ¬ Active adj z) : f z = z := by
  classical
  have ha : Active adj a := ⟨b,hab⟩
  have hb : Active adj b := ⟨a,bp_symm adj hab⟩
  have hg := exteriorPatch_auto adj hsym ht hf
  have hga : exteriorPatch adj f a = a := by simp [exteriorPatch,ha]
  have hgb : exteriorPatch adj f b = b := by simp [exteriorPatch,hb]
  have he := hab.2 _ hg hga hgb z
  simpa [exteriorPatch,hz] using he

-- The genuine active part is a module and one orbit, and everything else is fixed pointwise.
theorem active_core_structure (hsym : ∀ a b, adj a b = adj b a)
    (hp : NoRegularPairs adj) (ht : NoRegularTriples adj)
    (hbase : ∃ a b, BP adj a b) :
    (∀ a c, Active adj a → Active adj c → Orbit adj a c) ∧
    (∀ a c z, Active adj a → Active adj c → ¬ Active adj z → adj a z = adj c z) ∧
    (∀ f, Auto adj f → ∀ z, ¬ Active adj z → f z = z) := by
  obtain ⟨a,b,hab⟩ := hbase
  exact ⟨fun _ _ => active_one_orbit adj hp ht,
    fun _ _ _ => active_module adj ht, fun _ hf _ hz => inactive_fixed adj hsym ht hab hf hz⟩

def TriangleFreeBP : Prop := ∀ a b c, BP adj a b → BP adj a c → ¬ BP adj b c

-- The neighbor action is regular, since a base determines a permutation by two images.
theorem neighbor_swap (ht : NoRegularTriples adj) (htri : TriangleFreeBP adj)
    {a b c : V} (hab : BP adj a b) (hac : BP adj a c) (hbc : b ≠ c) :
    ∃ f, Auto adj f ∧ f a = a ∧ f b = c ∧ f c = b :=
  path_triple adj ht hab hac hbc (htri _ _ _ hab hac)

theorem stabilizer_involutions (ht : NoRegularTriples adj) (htri : TriangleFreeBP adj)
    {a b : V} (hab : BP adj a b) {f : V → V} (hf : Auto adj f) (ha : f a = a) :
    ∀ x, f (f x) = x := by
  by_cases hb : f b = b
  · have h := hab.2 f hf ha hb
    intro x
    rw [h (f x),h x]
  · have hac : BP adj a (f b) := by simpa [ha] using bp_image adj hf hab
    obtain ⟨g,hg,hga,hgb,hgc⟩ := neighbor_swap adj ht htri hab hac (Ne.symm hb)
    have he := base_unique_images adj hab hf hg (ha.trans hga.symm) hgb.symm
    have g2 : Fixes (fun x => g (g x)) := hab.2 _ (auto_comp adj hg hg)
      (by simp [hga]) (by simp [hgb,hgc])
    simpa [he,Fixes] using g2

theorem stabilizer_commutes (ht : NoRegularTriples adj) (htri : TriangleFreeBP adj)
    {a b : V} (hab : BP adj a b) {f g : V → V} (hf : Auto adj f) (hg : Auto adj g)
    (ha : f a = a) (ga : g a = a) : ∀ x, f (g x) = g (f x) := by
  have fi := stabilizer_involutions adj ht htri hab hf ha
  have gi := stabilizer_involutions adj ht htri hab hg ga
  have ci := stabilizer_involutions adj ht htri hab (auto_comp adj hf hg) (by simp [ha,ga])
  intro x
  have h := ci (g (f x))
  simp only [gi,fi] at h
  exact h

-- Every bijection locally agreeing with genuine graph automorphisms on each pair
-- preserves all adjacency entries, hence belongs to the FULL graph automorphism group.
theorem pair_gluing (f : V → V)
    (hi : ∀ x y, f x = f y → x = y) (hs : ∀ y, ∃ x, f x = y)
    (hloc : ∀ x y, ∃ g, Auto adj g ∧ g x = f x ∧ g y = f y) : Auto adj f := by
  refine ⟨hi,hs,?_⟩
  intro x y
  obtain ⟨g,hg,gx,gy⟩ := hloc x y
  simpa [gx,gy] using hg.2.2 x y

-- Whenever a partition gives a complete multipartite base graph, graph adjacency
-- is constant across two distinct parts. No assumption on actual graph edges is made.
theorem cross_adj_uniform (ht : NoRegularTriples adj) {a a' b b' : V}
    (hab : BP adj a b) (ha'b : BP adj a' b) (_hab' : BP adj a b')
    (ha'b' : BP adj a' b') (hnA : ¬ BP adj a a') (hnB : ¬ BP adj b b') :
    adj a b = adj a' b' := by
  have e1 : adj a b = adj a' b := by
    by_cases he : a = a'
    · rw [he]
    · obtain ⟨g,hg,gb,ga,_⟩ := path_triple adj ht (bp_symm adj hab) (bp_symm adj ha'b) he hnA
      simpa [gb,ga] using (hg.2.2 a b).symm
  have e2 : adj a' b = adj a' b' := by
    by_cases he : b = b'
    · rw [he]
    · obtain ⟨g,hg,ga,gb,_⟩ := path_triple adj ht ha'b ha'b' he hnB
      simpa [gb,ga] using (hg.2.2 a' b).symm
  exact e1.trans e2

-- Restriction and extension are for the literal induced graph, not an abstract action.
def Core := {x : V // Active adj x}

def coreAdj (x y : Core adj) : Bool := adj x.val y.val

def coreRestrict {f : V → V} (hf : Auto adj f) (x : Core adj) : Core adj :=
  ⟨f x.val,(active_invariant adj hf x.val).mpr x.property⟩

theorem coreRestrict_auto {f : V → V} (hf : Auto adj f) :
    Auto (coreAdj adj) (coreRestrict adj hf) := by
  refine ⟨?_,?_,?_⟩
  · intro x y he
    exact Subtype.ext (hf.1 _ _ (congrArg Subtype.val he))
  · intro y
    obtain ⟨x,hx⟩ := hf.2.1 y.val
    have ha : Active adj x := (active_invariant adj hf x).mp (hx.symm ▸ y.property)
    exact ⟨⟨x,ha⟩,Subtype.ext hx⟩
  · intro x y
    exact hf.2.2 x.val y.val

noncomputable def coreExtend (f : Core adj → Core adj) (x : V) : V := by
  classical
  exact if h : Active adj x then (f ⟨x,h⟩).val else x

theorem extend_on_core (f : Core adj → Core adj) (x : Core adj) :
    coreExtend adj f x.val = (f x).val := by
  classical
  rcases x with ⟨x,hx⟩
  simp [coreExtend,hx]

theorem extend_off_core (f : Core adj → Core adj) (x : V) (hx : ¬ Active adj x) :
    coreExtend adj f x = x := by
  classical
  simp [coreExtend,hx]

theorem coreExtend_auto (hsym : ∀ a b, adj a b = adj b a)
    (ht : NoRegularTriples adj) {f : Core adj → Core adj} (hf : Auto (coreAdj adj) f) :
    Auto adj (coreExtend adj f) := by
  classical
  let g := coreExtend adj f
  refine ⟨?_,?_,?_⟩
  · intro x y he
    by_cases hx : Active adj x <;> by_cases hy : Active adj y
    · have hxy : (f ⟨x,hx⟩).val = (f ⟨y,hy⟩).val := by simpa [g,coreExtend,hx,hy] using he
      exact congrArg Subtype.val (hf.1 _ _ (Subtype.ext hxy))
    · have hxy : (f ⟨x,hx⟩).val=y := by simpa [g,coreExtend,hx,hy] using he
      exact False.elim (hy (hxy ▸ (f ⟨x,hx⟩).property))
    · have hxy : x=(f ⟨y,hy⟩).val := by simpa [g,coreExtend,hx,hy] using he
      exact False.elim (hx (hxy.symm ▸ (f ⟨y,hy⟩).property))
    · simpa [g,coreExtend,hx,hy] using he
  · intro y
    by_cases hy : Active adj y
    · obtain ⟨x,hx⟩ := hf.2.1 ⟨y,hy⟩
      exact ⟨x.val,(extend_on_core adj f x).trans (congrArg Subtype.val hx)⟩
    · exact ⟨y,extend_off_core adj f y hy⟩
  · intro x y
    by_cases hx : Active adj x <;> by_cases hy : Active adj y
    · have he := hf.2.2 ⟨x,hx⟩ ⟨y,hy⟩
      simpa [g,coreExtend,hx,hy,coreAdj] using he
    · have he := active_module adj ht (f ⟨x,hx⟩).property hx hy
      simpa [g,coreExtend,hx,hy] using he
    · have he := active_module adj ht (f ⟨y,hy⟩).property hy hx
      have ee := (hsym x (f ⟨y,hy⟩).val).trans (he.trans (hsym y x))
      simpa [g,coreExtend,hx,hy] using ee
    · simp [coreExtend,hx,hy]

def RegularSet (S : V → Prop) : Prop :=
  ∀ f, Auto adj f → (∀ x, S x ↔ S (f x)) → Fixes f

-- The intersection with the core is regular iff the original subset is regular.
-- Thus fixed external vertices can never reduce the distinguishing cost.
theorem regular_core_iff (hsym : ∀ a b, adj a b = adj b a)
    (ht : NoRegularTriples adj) (hbase : ∃ a b, BP adj a b) (S : V → Prop) :
    RegularSet adj S ↔ RegularSet (coreAdj adj) (fun x => S x.val) := by
  classical
  constructor
  · intro h f hf hp x
    have ha := coreExtend_auto adj hsym ht hf
    have hpres : ∀ y, S y ↔ S (coreExtend adj f y) := by
      intro y
      by_cases hy : Active adj y
      · have he := hp ⟨y,hy⟩
        simpa [coreExtend,hy] using he
      · rw [extend_off_core adj f y hy]
    have he := h _ ha hpres x.val
    rw [extend_on_core adj f x] at he
    exact Subtype.ext he
  · intro h f hf hp x
    obtain ⟨a,b,hab⟩ := hbase
    by_cases hx : Active adj x
    · have hpres : ∀ y : Core adj, S y.val ↔ S (coreRestrict adj hf y).val := fun y => hp y.val
      have he := h _ (coreRestrict_auto adj hf) hpres ⟨x,hx⟩
      exact congrArg Subtype.val he
    · exact inactive_fixed adj hsym ht hab hf hx

-- The core is vertex-transitive and the same base pair remains determining.
theorem core_transitive (hp : NoRegularPairs adj) (ht : NoRegularTriples adj)
    (a b : Core adj) : Orbit (coreAdj adj) a b := by
  obtain ⟨f,hf,he⟩ := active_one_orbit adj hp ht a.property b.property
  exact ⟨coreRestrict adj hf,coreRestrict_auto adj hf,Subtype.ext he⟩

theorem core_base_pair (hsym : ∀ a b, adj a b = adj b a) (ht : NoRegularTriples adj)
    {a b : V} (hab : BP adj a b) : BP (coreAdj adj) ⟨a,⟨b,hab⟩⟩ ⟨b,⟨a,bp_symm adj hab⟩⟩ := by
  refine ⟨fun h => hab.1 (congrArg Subtype.val h),?_⟩
  intro f hf ha hb x
  have he := coreExtend_auto adj hsym ht hf
  have hfa : coreExtend adj f a=a := (extend_on_core adj f ⟨a,⟨b,hab⟩⟩).trans (congrArg Subtype.val ha)
  have hfb : coreExtend adj f b=b := (extend_on_core adj f ⟨b,⟨a,bp_symm adj hab⟩⟩).trans (congrArg Subtype.val hb)
  have ee := hab.2 _ he hfa hfb x.val
  rw [extend_on_core adj f x] at ee
  exact Subtype.ext ee

#print axioms coreRestrict_auto
#print axioms coreExtend_auto
#print axioms regular_core_iff
#print axioms core_transitive
#print axioms core_base_pair

#print axioms base_swap
#print axioms unique_edge_triple
#print axioms path_triple
#print axioms no_induced_two_edges
#print axioms active_one_orbit
#print axioms active_module
#print axioms active_core_structure
#print axioms neighbor_swap
#print axioms stabilizer_involutions
#print axioms stabilizer_commutes
#print axioms pair_gluing
#print axioms cross_adj_uniform

end CostFourSaxl4
