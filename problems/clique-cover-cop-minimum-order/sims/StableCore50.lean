import Std

/-! Stabilization of three-clique aligned losing cores. The abstract interface
    is supplied by the actual game restricted to the original admissible cores.
    No assumption that the original cores exhaust the graph is made. -/
namespace StableCore50

structure Model (V : Type) where
  C : List V
  color : V → Fin 3
  adj : V → V → Prop
  same : ∀ a b, color a = color b → adj a b
  sym : ∀ a b, adj a b → adj b a
  lose : V → V → V → Prop -- two ordered cops, then robber
  lose_swap : ∀ a b r, lose a b r → lose b a r
  distinct : ∀ a b r, lose a b r →
    color a ≠ color b ∧ color a ≠ color r ∧ color b ≠ color r
  safe : ∀ a b r, lose a b r → ¬ adj a r ∧ ¬ adj b r
  initial : ∀ a b, a ∈ C → b ∈ C → color a ≠ color b → ∃ r, lose a b r
  response : ∀ a b r x y, lose a b r → x ∈ C → y ∈ C →
    color x ≠ color y → adj a x → adj b y → ∃ s, lose x y s ∧ adj r s
  core_closed : ∀ a b r, a ∈ C → b ∈ C → lose a b r → r ∈ C
  core_nonempty : ∀ i, ∃ r ∈ C, color r = i
  core_cross : ∀ a ∈ C, ∀ i, color a ≠ i → ∃ x ∈ C, color x = i ∧ adj a x

variable {V : Type}

structure Good (g : Model V) (K : List V) : Prop where
  sub : K ⊆ g.C
  nonempty : ∀ i, ∃ r ∈ K, g.color r = i
  cross : ∀ a ∈ K, ∀ i, g.color a ≠ i → ∃ x ∈ K, g.color x = i ∧ g.adj a x
  closed : ∀ a b r, a ∈ K → b ∈ K → g.lose a b r → r ∈ K

noncomputable def step (g : Model V) (K : List V) : List V := by
  classical
  exact K.filter (fun r => decide (∃ a ∈ K, ∃ b ∈ K, g.lose a b r))

theorem mem_step (g : Model V) (K : List V) (r : V) :
    r ∈ step g K ↔ r ∈ K ∧ ∃ a ∈ K, ∃ b ∈ K, g.lose a b r := by
  classical
  simp [step]

theorem step_sublist (g : Model V) (K : List V) : (step g K).Sublist K := by
  unfold step
  exact List.filter_sublist

private theorem other_colors (i : Fin 3) : ∃ j k : Fin 3, j ≠ k ∧ j ≠ i ∧ k ≠ i := by
  by_cases h0 : i = 0
  · subst i; exact ⟨1,2,by decide,by decide,by decide⟩
  by_cases h1 : i = 1
  · subst i; exact ⟨0,2,by decide,by decide,by decide⟩
  have h2 : i = 2 := by omega
  subst i; exact ⟨0,1,by decide,by decide,by decide⟩

private theorem third_color {i j k t : Fin 3}
    (hij : i ≠ j) (hik : i ≠ k) (hjk : j ≠ k)
    (hti : t ≠ i) (htj : t ≠ j) : t = k := by omega

private theorem witness_in_color (g : Model V) (K : List V) {r : V}
    (hr : r ∈ step g K) (j : Fin 3) (hj : g.color r ≠ j) :
    ∃ a ∈ K, ∃ b ∈ K, g.lose a b r ∧ g.color a = j := by
  obtain ⟨_,a,ha,b,hb,hl⟩ := (mem_step g K r).mp hr
  obtain ⟨hab,har,hbr⟩ := g.distinct a b r hl
  by_cases hja : g.color a = j
  · exact ⟨a,ha,b,hb,hl,hja⟩
  have hjb : g.color b = j := by
    have hjb' : j = g.color b := third_color har hab hbr.symm (Ne.symm hja) (Ne.symm hj)
    exact hjb'.symm
  exact ⟨b,hb,a,ha,g.lose_swap a b r hl,hjb⟩

-- Given a witnessing pair in K and an arrival x, every choice of guard y
-- in the old guard's color yields a response in step K, not just in C.
theorem arrival (g : Model V) (K : List V) (G : Good g K)
    {a b r x y : V} (_ha : a ∈ K) (_hb : b ∈ K) (hl : g.lose a b r)
    (hx : x ∈ K) (hy : y ∈ K) (cx : g.color x = g.color r)
    (cy : g.color y = g.color b) (ex : g.adj a x) :
    ∃ s ∈ step g K, g.color s = g.color a ∧ g.adj r s ∧
      ¬ g.adj x s ∧ ¬ g.adj y s := by
  obtain ⟨hab,har,hbr⟩ := g.distinct a b r hl
  have hxy : g.color x ≠ g.color y := by simpa [cx,cy] using hbr.symm
  obtain ⟨s,ls,ers⟩ := g.response a b r x y hl (G.sub hx) (G.sub hy) hxy ex (g.same b y cy.symm)
  obtain ⟨_,hxs,hys⟩ := g.distinct x y s ls
  have hscol : g.color s = g.color a := by
    apply third_color hbr.symm har.symm hab.symm
    · simpa [cx] using hxs.symm
    · simpa [cy] using hys.symm
  exact ⟨s,(mem_step g K s).mpr ⟨G.closed x y s hx hy ls,x,hx,y,hy,ls⟩,hscol,ers,g.safe x y s ls⟩

-- A stronger induction invariant: EVERY vertex of step K has two
-- distinct neighbors in EVERY other color of step K.
theorem step_two (g : Model V) (K : List V) (G : Good g K)
    {r : V} (hr : r ∈ step g K) (j : Fin 3) (hj : g.color r ≠ j) :
    ∃ s ∈ step g K, ∃ t ∈ step g K,
      g.color s = j ∧ g.color t = j ∧ g.adj r s ∧ g.adj r t ∧ s ≠ t := by
  obtain ⟨a,ha,b,hb,hl,ca⟩ := witness_in_color g K hr j hj
  obtain ⟨hab,har,hbr⟩ := g.distinct a b r hl
  obtain ⟨x,hx,cx,ex⟩ := G.cross a ha (g.color r) har
  obtain ⟨s,hs,cs,ers,_,_⟩ := arrival g K G ha hb hl hx hb cx rfl ex
  have hsK : s ∈ K := (mem_step g K s).mp hs |>.1
  have hsb : g.color s ≠ g.color b := by simpa [cs] using hab
  obtain ⟨y,hy,cy,esy⟩ := G.cross s hsK (g.color b) hsb
  obtain ⟨t,ht,ct,ert,_,hyt⟩ := arrival g K G ha hb hl hx hy cx cy ex
  refine ⟨s,hs,t,ht,cs.trans ca,ct.trans ca,ers,ert,?_⟩
  intro heq; subst t
  exact hyt (g.sym s y esy)

theorem step_good (g : Model V) (K : List V) (G : Good g K) : Good g (step g K) := by
  have subK : step g K ⊆ K := (step_sublist g K).subset
  constructor
  · intro r hr; exact G.sub (subK hr)
  · intro i
    obtain ⟨j,k,hjk,hji,hki⟩ := other_colors i
    obtain ⟨a,ha,ca⟩ := G.nonempty j
    obtain ⟨b,hb,cb⟩ := G.nonempty k
    have hab : g.color a ≠ g.color b := by simpa [ca,cb] using hjk
    obtain ⟨r,hl⟩ := g.initial a b (G.sub ha) (G.sub hb) hab
    obtain ⟨_,har,hbr⟩ := g.distinct a b r hl
    have cr : g.color r = i := third_color hjk hji hki (by simpa [ca] using har.symm) (by simpa [cb] using hbr.symm)
    exact ⟨r,(mem_step g K r).mpr ⟨G.closed a b r ha hb hl,a,ha,b,hb,hl⟩,cr⟩
  · intro r hr j hj
    obtain ⟨s,hs,t,ht,cs,ct,ers,ert,hst⟩ := step_two g K G hr j hj
    exact ⟨s,hs,cs,ers⟩
  · intro a b r ha hb hl
    exact (mem_step g K r).mpr ⟨G.closed a b r (subK ha) (subK hb) hl,a,subK ha,b,subK hb,hl⟩

-- Well-founded descent: if filtering changes the list, length decreases.
theorem stabilize_from (g : Model V) (K : List V) (G : Good g K) :
    ∃ T : List V, Good g T ∧ T.Sublist K ∧ step g T = T := by
  by_cases he : step g K = K
  · exact ⟨K,G,List.Sublist.refl K,he⟩
  have hsub := step_sublist g K
  have hle := hsub.length_le
  have hlt : (step g K).length < K.length := by
    by_cases hn : (step g K).length < K.length
    · exact hn
    · have heq : (step g K).length = K.length := by omega
      exact False.elim (he (hsub.eq_of_length heq))
  obtain ⟨T,GT,hT,hfix⟩ := stabilize_from g (step g K) (step_good g K G)
  exact ⟨T,GT,hT.trans hsub,hfix⟩
termination_by K.length

theorem stable_core (g : Model V) :
    ∃ T : List V, Good g T ∧ T.Sublist g.C ∧ step g T = T ∧
      (∀ r ∈ T, ∃ a ∈ T, ∃ b ∈ T, g.lose a b r) ∧
      (∀ r ∈ T, ∀ j, g.color r ≠ j → ∃ s ∈ T, ∃ t ∈ T,
        g.color s = j ∧ g.color t = j ∧ g.adj r s ∧ g.adj r t ∧ s ≠ t) := by
  have GC : Good g g.C := ⟨fun _ h => h,g.core_nonempty,g.core_cross,g.core_closed⟩
  obtain ⟨T,GT,hsub,hfix⟩ := stabilize_from g g.C GC
  refine ⟨T,GT,hsub,hfix,?_,?_⟩
  · intro r hr
    rw [← hfix] at hr
    exact (mem_step g T r).mp hr |>.2
  · intro r hr j hj
    have hr' : r ∈ step g T := by simpa [hfix] using hr
    simpa [hfix] using step_two g T GT hr' j hj

#print axioms stable_core
end StableCore50
