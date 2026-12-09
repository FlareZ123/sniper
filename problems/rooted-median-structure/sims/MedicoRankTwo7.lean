import MedicoGuards7

/- Four-layer core of the arbitrary-dimensional rank-two exclusion.
   The oriented layer-transfer theorem supplies least points and the
   order-convexity fields. Boundary first-step isometry supplies TaggedStep.
   The two final fields are precisely the indicated literal puncture clauses. -/
namespace MedicoRankTwo7
open MedicoGuards7

abbrev BF (n : Nat) := Bits n

def Both {n} (P Q : Family n) : Family n := fun x => P x ∧ Q x
def Above {n} (P : Family n) (a : BF n) : Family n := fun x => P x ∧ incl a x
def Least {n} (P : Family n) (a : BF n) : Prop := P a ∧ ∀ x, P x → incl a x

def ConvexIn {n} (H C : Family n) : Prop := ∀ x y z, H x → H y → C z → incl x z → incl z y → H z

-- A first step in an isometric tagged boundary, toward a vertex in the
-- opposite layer, either crosses the tag or flips a differing outside bit.
def TaggedStep {n} (P Q : Family n) : Prop := ∀ x y, P x → Q y → Q x ∨ ∃ i, x i ≠ y i ∧ P (MedicoGuards7.flip x i)

theorem incl_trans {n} {x y z : BF n} (hxy : incl x y) (hyz : incl y z) : incl x z := by
  intro i hi; exact hyz i (hxy i hi)

theorem incl_antisymm {n} {x y : BF n} (hxy : incl x y) (hyx : incl y x) : x = y := by
  funext i
  have h1 := hxy i
  have h2 := hyx i
  cases hx : x i <;> cases hy : y i <;> simp_all

theorem incl_union_right {n} (x y : BF n) : incl y (union x y) := by
  intro i hi; simp [union,hi]

theorem union_le {n} {x y z : BF n} (hx : incl x z) (hy : incl y z) : incl (union x y) z := by
  intro i hi
  have h : x i = true ∨ y i = true := by simpa [union] using hi
  rcases h with h | h
  · exact hx i h
  · exact hy i h

-- The crossing context uses only coordinates of the two endpoints.
theorem crossing {n} (P Q : Family n) (step : TaggedStep P Q) (x y : BF n) (hx : P x) (hy : Q y) :
    ∃ z, P z ∧ Q z ∧ incl z (union x y) := by
  have go : ∀ m : Nat, ∀ u : BF n, wt (diff u y) = m → P u → incl u (union x y) → ∃ z, P z ∧ Q z ∧ incl z (union x y) := by
    intro m; induction m using Nat.strongRecOn with
    | ind m ih =>
      intro u hm hu hsub
      rcases step u y hu hy with hc | ⟨i,hi,hf⟩
      · exact ⟨u,hu,hc,hsub⟩
      · have hlt := distance_decreases u y i hi
        have hs : incl (MedicoGuards7.flip u i) (union x y) := by
          intro j hj
          by_cases e : j = i
          · subst j
            have huy : y i = true := by
              cases h1 : u i <;> cases h2 : y i <;> simp_all [MedicoGuards7.flip]
            simp [union,huy]
          · exact hsub j (by simpa [MedicoGuards7.flip,e] using hj)
        exact ih _ (by omega) _ rfl hf hs
  exact go _ x rfl hx (incl_union_left x y)

structure FourLayers {n} (C L R D : Family n) (A B U V : BF n) : Prop where
  stepC : FirstStep C
  minL : Least L A
  minR : Least R B
  minDA : Least (Above D A) U
  minDB : Least (Above D B) V
  AC : C A
  BC : C B
  UL : L U
  VR : R V
  U_noB : ∀ i, B i = true → U i = false
  V_noA : ∀ i, A i = true → V i = false
  A_nonempty : ∃ i, A i = true
  convexL : ConvexIn (Both C L) C
  convexR : ConvexIn (Both C R) C
  convexDB : ConvexIn (Above (Both R D) B) R
  crossB : TaggedStep (Both C R) (Both L D)
  crossA : TaggedStep (Both C L) (Both R D)
  -- At x all four layers present.  At its neighbor, the other
  -- three layers force D (missing tag bits 00, any outside bit).
  fillD : ∀ x i, C x → L x → R x → D x → C (MedicoGuards7.flip x i) → L (MedicoGuards7.flip x i) → R (MedicoGuards7.flip x i) → D (MedicoGuards7.flip x i)
  -- If the outside bit is deleted, missing L has free weight one.
  fillL : ∀ x i, x i = true → C x → L x → R x → D x → C (MedicoGuards7.flip x i) → R (MedicoGuards7.flip x i) → D (MedicoGuards7.flip x i) → L (MedicoGuards7.flip x i)

-- If both deletion branches have disjoint guards and the stipulated
-- least contexts, boundary paths give a common least four-layer context.
theorem common_context {n} (C L R D : Family n) (A B U V : BF n) (h : FourLayers C L R D A B U V) :
    ∃ K, C K ∧ L K ∧ R K ∧ D K ∧ K = union B U ∧ K = union A V ∧ incl U K ∧ incl V K := by
  obtain ⟨K,hK1,hK2,hKsub⟩ := crossing (Both C R) (Both L D) h.crossB B U ⟨h.BC,h.minR.1⟩ ⟨h.UL,h.minDA.1.1⟩
  obtain ⟨J,hJ1,hJ2,hJsub⟩ := crossing (Both C L) (Both R D) h.crossA A V ⟨h.AC,h.minL.1⟩ ⟨h.VR,h.minDB.1.1⟩
  have hAK := h.minL.2 K hK2.1
  have hBK := h.minR.2 K hK1.2
  have hUK := h.minDA.2 K ⟨hK2.2,hAK⟩
  have hVK := h.minDB.2 K ⟨hK2.2,hBK⟩
  have hAJ := h.minL.2 J hJ1.2
  have hBJ := h.minR.2 J hJ2.1
  have hUJ := h.minDA.2 J ⟨hJ2.2,hAJ⟩
  have hVJ := h.minDB.2 J ⟨hJ2.2,hBJ⟩
  have hKBU : K = union B U := incl_antisymm hKsub (union_le hBK hUK)
  have hJAV : J = union A V := incl_antisymm hJsub (union_le hAJ hVJ)
  have hUAV : incl U (union A V) := by rw [← hJAV]; exact hUJ
  have hKAV : incl K (union A V) := by
    rw [hKBU]
    exact union_le (incl_trans h.minDB.1.2 (incl_union_right A V)) hUAV
  have hAVK : incl (union A V) K := union_le hAK hVK
  exact ⟨K,hK1.1,hK2.1,hK1.2,hK2.2,hKBU,incl_antisymm hKAV hAVK,hUK,hVK⟩

-- The common context can start a downward path toward B only by deleting
-- a coordinate in A.  Order-convexity then gives three of the four lower
-- vertices, so fillL forces the fourth, contradicting the guard.
theorem rank_two_four_layer_impossible {n} (C L R D : Family n) (A B U V : BF n) (h : FourLayers C L R D A B U V) : False := by
  obtain ⟨K,hKC,hKL,hKR,hKD,hKBU,hKAV,hUK,hVK⟩ := common_context C L R D A B U V h
  have hAK := h.minL.2 K hKL
  have hBK := h.minR.2 K hKR
  obtain ⟨j,hAj⟩ := h.A_nonempty
  have hKj := hAK j hAj
  have hBj : B j = false := by
    have hVj := h.V_noA j hAj
    cases e : B j
    · rfl
    · have h1 := h.minDB.1.2 j e; simp_all
  have hne : K ≠ B := by
    intro e
    have he := congrFun e j
    rw [hKj,hBj] at he
    contradiction
  obtain ⟨i,hi,hC'⟩ := h.stepC K B hKC h.BC hne
  have hKi : K i = true := by
    have h := hBK i
    cases e : K i <;> cases e' : B i <;> simp_all
  have hBi : B i = false := by cases e : B i <;> simp_all
  let Z := MedicoGuards7.flip K i
  have hZi : Z i = false := by simp [Z,MedicoGuards7.flip,hKi]
  have hZK : incl Z K := by
    intro t ht; by_cases e : t = i
    · subst t; simp_all
    · simpa [Z,MedicoGuards7.flip,e] using ht
  have hBZ : incl B Z := by
    intro t ht; by_cases e : t = i
    · subst t; simp_all
    · simpa [Z,MedicoGuards7.flip,e] using hBK t ht
  have hRZ : R Z := (h.convexR B K Z ⟨h.BC,h.minR.1⟩ ⟨hKC,hKR⟩ hC' hBZ hZK).2
  by_cases hAi : A i = true
  · have hVi := h.V_noA i hAi
    have hVZ : incl V Z := by
      intro t ht; by_cases e : t = i
      · subst t; simp_all
      · simpa [Z,MedicoGuards7.flip,e] using hVK t ht
    have hDZ := (h.convexDB V K Z ⟨⟨h.VR,h.minDB.1.1⟩,h.minDB.1.2⟩ ⟨⟨hKR,hKD⟩,hBK⟩ hRZ hVZ hZK).1.2
    have hLZ := h.fillL K i hKi hKC hKL hKR hKD hC' hRZ hDZ
    have hf := h.minL.2 Z hLZ i hAi
    rw [hZi] at hf
    contradiction
  · have hAZ : incl A Z := by
      intro t ht; by_cases e : t = i
      · subst t; contradiction
      · simpa [Z,MedicoGuards7.flip,e] using hAK t ht
    have hLZ := (h.convexL A K Z ⟨h.AC,h.minL.1⟩ ⟨hKC,hKL⟩ hC' hAZ hZK).2
    have hDZ := h.fillD K i hKC hKL hKR hKD hC' hLZ hRZ
    have hUZ := h.minDA.2 Z ⟨hDZ,hAZ⟩
    have hUi : U i = true := by
      have he := congrFun hKBU i
      simp [union,hBi,hKi] at he
      exact he
    have hf := hUZ i hUi
    rw [hZi] at hf
    contradiction


-- Layer transfer can be used after fixing all coordinates of the upper
-- least support p to one. The lower layer is accordingly restricted.
def Transfer {n} (P Q : Family n) : Prop := ∀ p, Least P p → (∃ x, Above Q p x) →
  ∃ q, Least (Above Q p) q ∧ P q ∧ ConvexIn (Above (Both P Q) p) P

def zero {n} : BF n := fun _ => false
theorem zero_le {n} (x : BF n) : incl zero x := by intro i hi; contradiction

theorem transfer_zero {n} (P Q : Family n) (tr : Transfer P Q) (hp : P zero) (hq : ∃ x, Q x) :
    ∃ q, Least Q q ∧ P q ∧ ConvexIn (Both P Q) P := by
  obtain ⟨x,hx⟩ := hq
  obtain ⟨q,hqmin,hpq,hcv⟩ := tr zero ⟨hp,fun x _ => zero_le x⟩ ⟨x,hx,zero_le x⟩
  refine ⟨q,⟨hqmin.1.1,fun x hx => hqmin.2 x ⟨hx,zero_le x⟩⟩,hpq,?_⟩
  intro x y z hx hy hz hxz hzy
  exact (hcv x y z ⟨hx,zero_le x⟩ ⟨hy,zero_le y⟩ hz hxz hzy).1

theorem nonzero_support {n} (x : BF n) (h : x ≠ zero) : ∃ i, x i = true := by
  classical
  apply Classical.byContradiction
  intro hn
  apply h
  funext i
  cases e : x i
  · rfl
  · exact False.elim (hn ⟨i,e⟩)

structure RankTwoData {n} (C L R D : Family n) : Prop where
  stepC : FirstStep C
  top : C zero
  notL0 : ¬ L zero
  notR0 : ¬ R zero
  hasD : ∃ x, D x
  pairA : ∀ i, ∃ x, (L x ∨ D x) ∧ x i = false
  pairB : ∀ i, ∃ x, (R x ∨ D x) ∧ x i = false
  -- First step from layer 11 toward 00. Either a tag is deleted
  -- or a differing outside coordinate is flipped within layer 11.
  escape : ∀ x y, C x → D y → (L x ∨ R x) ∨ ∃ i, x i ≠ y i ∧ C (MedicoGuards7.flip x i)
  transferCL : Transfer C L
  transferCR : Transfer C R
  transferLD : Transfer L D
  transferRD : Transfer R D
  crossB : TaggedStep (Both C R) (Both L D)
  crossA : TaggedStep (Both C L) (Both R D)
  fillD : ∀ x i, C x → L x → R x → D x → C (MedicoGuards7.flip x i) → L (MedicoGuards7.flip x i) → R (MedicoGuards7.flip x i) → D (MedicoGuards7.flip x i)
  fillL : ∀ x i, x i = true → C x → L x → R x → D x → C (MedicoGuards7.flip x i) → R (MedicoGuards7.flip x i) → D (MedicoGuards7.flip x i) → L (MedicoGuards7.flip x i)

theorem first_tag_deleted {n} (C L R D : Family n) (h : RankTwoData C L R D) (y : BF n) (hy : D y) :
    ∃ z, (L z ∨ R z) ∧ incl z y := by
  have go : ∀ m : Nat, ∀ x : BF n, wt (diff x y) = m → C x → incl x y → ∃ z, (L z ∨ R z) ∧ incl z y := by
    intro m; induction m using Nat.strongRecOn with
    | ind m ih =>
      intro x hm hx hxy
      rcases h.escape x y hx hy with hz | ⟨i,hi,hf⟩
      · exact ⟨x,hz,hxy⟩
      · have hlt := distance_decreases x y i hi
        have hs : incl (MedicoGuards7.flip x i) y := by
          intro j hj
          by_cases e : j = i
          · subst j
            cases h1 : x i <;> cases h2 : y i <;> simp_all [MedicoGuards7.flip]
          · exact hxy j (by simpa [MedicoGuards7.flip,e] using hj)
        exact ih _ (by omega) _ rfl hf hs
  exact go _ zero rfl h.top (zero_le y)

theorem both_middle_nonempty {n} (C L R D : Family n) (h : RankTwoData C L R D) : (∃ x, L x) ∧ (∃ x, R x) := by
  classical
  obtain ⟨y,hy⟩ := h.hasD
  obtain ⟨z,hz,hzy⟩ := first_tag_deleted C L R D h y hy
  constructor
  · apply Classical.byContradiction
    intro hn
    have hr : R z := hz.resolve_left (fun hl => hn ⟨z,hl⟩)
    obtain ⟨B,hB,_,_⟩ := transfer_zero C R h.transferCR h.top ⟨z,hr⟩
    obtain ⟨i,hi⟩ := nonzero_support B (fun e => h.notR0 (e ▸ hB.1))
    obtain ⟨x,hx,hxi⟩ := h.pairB i
    rcases hx with hr' | hd
    · have he := hB.2 x hr' i hi; simp_all
    · obtain ⟨w,hw,hwx⟩ := first_tag_deleted C L R D h x hd
      have hr' := hw.resolve_left (fun hl => hn ⟨w,hl⟩)
      have he := hwx i (hB.2 w hr' i hi); simp_all
  · apply Classical.byContradiction
    intro hn
    have hl : L z := hz.resolve_right (fun hr => hn ⟨z,hr⟩)
    obtain ⟨A,hA,_,_⟩ := transfer_zero C L h.transferCL h.top ⟨z,hl⟩
    obtain ⟨i,hi⟩ := nonzero_support A (fun e => h.notL0 (e ▸ hA.1))
    obtain ⟨x,hx,hxi⟩ := h.pairA i
    rcases hx with hl' | hd
    · have he := hA.2 x hl' i hi; simp_all
    · obtain ⟨w,hw,hwx⟩ := first_tag_deleted C L R D h x hd
      have hl' := hw.resolve_right (fun hr => hn ⟨w,hr⟩)
      have he := hwx i (hA.2 w hl' i hi); simp_all

-- All least-guard and no-overlap premises of the four-layer core follow
-- from the exact pair-viability conditions, first steps, and layer transfer.
theorem rank_two_impossible {n} (C L R D : Family n) (h : RankTwoData C L R D) : False := by
  obtain ⟨hnL,hnR⟩ := both_middle_nonempty C L R D h
  obtain ⟨A,hA,hAC,hcvA⟩ := transfer_zero C L h.transferCL h.top hnL
  obtain ⟨B,hB,hBC,hcvB⟩ := transfer_zero C R h.transferCR h.top hnR
  obtain ⟨a,ha⟩ := nonzero_support A (fun e => h.notL0 (e ▸ hA.1))
  obtain ⟨b,hb⟩ := nonzero_support B (fun e => h.notR0 (e ▸ hB.1))
  have cover : ∀ y, D y → incl A y ∨ incl B y := by
    intro y hy
    obtain ⟨z,hz,hzy⟩ := first_tag_deleted C L R D h y hy
    rcases hz with hl | hr
    · exact Or.inl (incl_trans (hA.2 z hl) hzy)
    · exact Or.inr (incl_trans (hB.2 z hr) hzy)
  have witnessA : ∀ i, B i = true → ∃ x, D x ∧ incl A x ∧ x i = false := by
    intro i hi
    obtain ⟨x,hx,hxi⟩ := h.pairB i
    rcases hx with hr | hd
    · have he := hB.2 x hr i hi; simp_all
    · rcases cover x hd with hc | hc
      · exact ⟨x,hd,hc,hxi⟩
      · have he := hc i hi; simp_all
  have witnessB : ∀ i, A i = true → ∃ x, D x ∧ incl B x ∧ x i = false := by
    intro i hi
    obtain ⟨x,hx,hxi⟩ := h.pairA i
    rcases hx with hl | hd
    · have he := hA.2 x hl i hi; simp_all
    · rcases cover x hd with hc | hc
      · have he := hc i hi; simp_all
      · exact ⟨x,hd,hc,hxi⟩
  obtain ⟨y,hy,hAy,_⟩ := witnessA b hb
  obtain ⟨z,hz,hBz,_⟩ := witnessB a ha
  obtain ⟨U,hU,hUL,_⟩ := h.transferLD A hA ⟨y,hy,hAy⟩
  obtain ⟨V,hV,hVR,hcvDB⟩ := h.transferRD B hB ⟨z,hz,hBz⟩
  have hUno : ∀ i, B i = true → U i = false := by
    intro i hi
    obtain ⟨x,hx,hAx,hxi⟩ := witnessA i hi
    cases e : U i
    · rfl
    · have he := hU.2 x ⟨hx,hAx⟩ i e; simp_all
  have hVno : ∀ i, A i = true → V i = false := by
    intro i hi
    obtain ⟨x,hx,hBx,hxi⟩ := witnessB i hi
    cases e : V i
    · rfl
    · have he := hV.2 x ⟨hx,hBx⟩ i e; simp_all
  exact rank_two_four_layer_impossible C L R D A B U V
    ⟨h.stepC,hA,hB,hU,hV,hAC,hBC,hUL,hVR,hUno,hVno,⟨a,ha⟩,hcvA,hcvB,hcvDB,h.crossB,h.crossA,h.fillD,h.fillL⟩

#print axioms crossing
#print axioms common_context
#print axioms rank_two_four_layer_impossible
#print axioms first_tag_deleted
#print axioms both_middle_nonempty
#print axioms rank_two_impossible
end MedicoRankTwo7
