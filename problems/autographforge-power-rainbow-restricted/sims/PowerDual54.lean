import Std

set_option maxHeartbeats 0
set_option linter.unusedSectionVars false
set_option maxRecDepth 100000

namespace PowerDual54

universe u
variable {V : Type u} [DecidableEq V]

structure Graph (V : Type u) where
  adj : V → V → Prop
  symm : ∀ {x y}, adj x y → adj y x
  loopless : ∀ x, ¬ adj x x
  cut : ∀ F : V → Prop, (∃ x, F x) → (∃ x, ¬ F x) →
    ∃ a b, ¬ F a ∧ F b ∧ adj a b

variable (G : Graph V)

-- These are exactly the two forbidden induced subgraphs used by the proof.
def NoC4 : Prop := ∀ {x y a b : V}, x ≠ y → a ≠ b → ¬ G.adj x y →
  G.adj a x → G.adj a y → G.adj b x → G.adj b y → G.adj a b

def NoClaw : Prop := ∀ {u x y z : V}, x ≠ y → x ≠ z → y ≠ z →
  G.adj u x → G.adj u y → G.adj u z → ¬ G.adj x y →
  G.adj x z ∨ G.adj y z

-- A finite seed list need not be duplicate-free; its length is an upper
-- bound on the number of distinct PMUs.  Closed neighborhoods are literal.
def CN (S : List V) (v : V) : Prop := ∃ s ∈ S, s = v ∨ G.adj s v

inductive Obs (base : V → Prop) : V → Prop
| init {v} : base v → Obs base v
| force {u v} : Obs base u → G.adj u v →
    (∀ w, G.adj u w → w ≠ v → Obs base w) → Obs base v

theorem obs_mono {M N : V → Prop} (h : ∀ v, M v → N v) {x : V} :
    Obs G M x → Obs G N x := by
  intro p
  induction p with
  | init hm => exact Obs.init (h _ hm)
  | force hu had hall ihu ihall => exact Obs.force ihu had ihall

theorem obs_subst {M N : V → Prop} (h : ∀ v, M v → Obs G N v) {x : V} :
    Obs G M x → Obs G N x := by
  intro p
  induction p with
  | init hm => exact h _ hm
  | force hu had hall ihu ihall => exact Obs.force ihu had ihall

theorem cn_mem {S : List V} {v : V} (h : v ∈ S) : CN G S v := ⟨v,h,Or.inl rfl⟩

theorem cn_adj {S : List V} {s v : V} (h : s ∈ S) (e : G.adj s v) : CN G S v := ⟨s,h,Or.inr e⟩

theorem cn_mono {S T : List V} (h : ∀ v, v ∈ S → v ∈ T) {x : V} :
  CN G S x → CN G T x := by
  rintro ⟨s,hs,he⟩; exact ⟨s,h s hs,he⟩

def Base (X T : List V) (v : V) : Prop := v ∉ X ∨ CN G T v

def F (X T : List V) (v : V) : Prop := ¬ Obs G (Base G X T) v

theorem f_mem_X {X T : List V} {v : V} (h : F G X T v) : v ∈ X := by
  classical
  apply Classical.byContradiction; intro hn
  exact h (Obs.init (Or.inl hn))

theorem f_decreases {X T : List V} {s v : V} (h : F G X (s::T) v) : F G X T v := by
  intro h0
  apply h
  apply obs_mono G (M := Base G X T) (N := Base G X (s::T)) _ h0
  intro v hv
  rcases hv with hn|hc
  · exact Or.inl hn
  · exact Or.inr (cn_mono G (fun a ha => List.mem_cons_of_mem _ ha) hc)

theorem seed_observed {X T : List V} {s v : V} (h : s = v ∨ G.adj s v) :
    ¬ F G X (s::T) v := by
  intro hf
  exact hf (Obs.init (Or.inr ⟨s,by simp,h⟩))

theorem fort_pair {X T : List V} {a x : V} (ha : ¬ F G X T a)
    (hx : F G X T x) (e : G.adj a x) : ∃ y, F G X T y ∧ y ≠ x ∧ G.adj a y := by
  classical
  have hoa : Obs G (Base G X T) a := Classical.byContradiction ha
  apply Classical.byContradiction; intro hno
  apply hx
  refine Obs.force hoa e ?_
  intro y ey hne
  apply Classical.byContradiction; intro hy
  exact hno ⟨y,hy,hne,ey⟩

-- The invariant says every residual vertex is still available in S, and
-- previously omitted X-vertices have no edges to the residual fort.
def Safe (X T S : List V) : Prop :=
  (∀ v, F G X T v → v ∈ S) ∧
  (∀ z, z ∈ X → z ∉ S → ∀ v, F G X T v → ¬ G.adj z v)

theorem erase_keeps {S : List V} {x z : V} (hz : z ∈ S) (hne : z ≠ x) : z ∈ S.erase x := by
  exact List.mem_erase_of_ne hne |>.2 hz

theorem erase_len {S : List V} {x : V} (h : x ∈ S) : (S.erase x).length + 1 = S.length := by
  rw [List.length_erase_of_mem h]
  have hp : 0 < S.length := List.length_pos_iff.mpr (by intro he; subst S; simp at h)
  omega

-- A single removed vertex x is observed by the retained neighboring y.
-- All other old seed neighborhoods remain observed as well.
theorem edgeStep {X T S : List V} (hs : Safe G X T S)
    {x y : V} (hx : F G X T x) (hy : F G X T y) (e : G.adj x y) :
    Safe G X (x::T) (S.erase x) ∧
    (∀ v, CN G S v → Obs G (CN G (S.erase x)) v) ∧
    (S.erase x).length + 1 = S.length := by
  classical
  have hxy : x ≠ y := by intro h; subst y; exact G.loopless x e
  have hxm := hs.1 x hx
  have hym := hs.1 y hy
  have hykeep := erase_keeps hym (Ne.symm hxy)
  have hN : ∀ v, x = v ∨ G.adj x v → CN G (S.erase x) v := by
    intro v hv
    rcases hv with hv|ev
    · subst v; exact cn_adj G hykeep (G.symm e)
    by_cases hV : v ∈ X
    · have hVS : v ∈ S := by
        apply Classical.byContradiction; intro hnot
        exact hs.2 v hV hnot x hx (G.symm ev)
      have hne : v ≠ x := by intro h; subst v; exact G.loopless x ev
      exact cn_mem G (erase_keeps hVS hne)
    · have ha : ¬ F G X T v := by intro hf; exact hV (f_mem_X G hf)
      obtain ⟨z,hz,hne,ez⟩ := fort_pair G ha hx (G.symm ev)
      exact cn_adj G (erase_keeps (hs.1 z hz) hne) (G.symm ez)
  refine ⟨⟨?_,?_⟩,?_,erase_len hxm⟩
  · intro v hf
    have hv := f_decreases G hf
    have hne : v ≠ x := by intro h; subst v; exact seed_observed G (Or.inl rfl) hf
    exact erase_keeps (hs.1 v hv) hne
  · intro z hz hnot v hf e2
    by_cases hzS : z ∈ S
    · have hzEq : z = x := by
        apply Classical.byContradiction; intro hne
        exact hnot (erase_keeps hzS hne)
      subst z; exact seed_observed G (Or.inr e2) hf
    · exact hs.2 z hz hzS v (f_decreases G hf) e2
  · intro v hv
    rcases hv with ⟨z,hz,he⟩
    by_cases hzEq : z = x
    · subst z; exact Obs.init (hN v he)
    · exact Obs.init ⟨z,erase_keeps hz hzEq,he⟩

-- In the independent-fort case with no induced C4, replace x,y by a
-- common neighbor a.  Its domination covers every outside vertex that
-- loses both old witnesses; other outside vertices retain a fort neighbor.
theorem c4Step {X T S : List V} (hs : Safe G X T S) (hC : NoC4 G)
    (hind : ∀ v w, F G X T v → F G X T w → ¬ G.adj v w)
    {a x y : V} (hx : F G X T x) (hy : F G X T y) (hne : x ≠ y)
    (ex : G.adj a x) (ey : G.adj a y) :
    let S' := a :: (S.erase x).erase y
    Safe G X (a::T) S' ∧
    (∀ v, CN G S v → Obs G (CN G S') v) ∧ S'.length + 1 = S.length := by
  classical
  dsimp only
  have hxm := hs.1 x hx
  have hym := hs.1 y hy
  have hy1 := erase_keeps hym (Ne.symm hne)
  let U := (S.erase x).erase y
  let S' := a::U
  have keep : ∀ z, z ∈ S → z ≠ x → z ≠ y → z ∈ S' := by
    intro z hz hzx hzy; exact List.mem_cons_of_mem _ (erase_keeps (erase_keeps hz hzx) hzy)
  have ham : a ∈ S' := by simp [S']
  have hmark : ∀ v, (x = v ∨ G.adj x v) ∨ (y = v ∨ G.adj y v) → CN G S' v := by
    intro v hv
    by_cases hX : v = x
    · subst v; exact cn_adj G ham ex
    by_cases hY : v = y
    · subst v; exact cn_adj G ham ey
    have hxyv : G.adj x v ∨ G.adj y v := by
      rcases hv with (h|h)|(h|h)
      · exact False.elim (hX h.symm)
      · exact Or.inl h
      · exact False.elim (hY h.symm)
      · exact Or.inr h
    by_cases hV : v ∈ X
    · have hvs : v ∈ S := by
        apply Classical.byContradiction; intro hn
        rcases hxyv with h|h
        · exact hs.2 v hV hn x hx (G.symm h)
        · exact hs.2 v hV hn y hy (G.symm h)
      exact cn_mem G (keep v hvs hX hY)
    · have haV : ¬ F G X T v := by intro hf; exact hV (f_mem_X G hf)
      by_cases hBoth : G.adj v x ∧ G.adj v y
      · by_cases hva : v = a
        · subst v; exact cn_mem G ham
        · exact cn_adj G ham (hC hne (Ne.symm hva) (hind x y hx hy) ex ey hBoth.1 hBoth.2)
      · rcases hxyv with e|e
        · obtain ⟨z,hz,hzx,ez⟩ := fort_pair G haV hx (G.symm e)
          have hzy : z ≠ y := by intro h; subst z; exact hBoth ⟨G.symm e,ez⟩
          exact cn_adj G (keep z (hs.1 z hz) hzx hzy) (G.symm ez)
        · obtain ⟨z,hz,hzy,ez⟩ := fort_pair G haV hy (G.symm e)
          have hzx : z ≠ x := by intro h; subst z; exact hBoth ⟨ez,G.symm e⟩
          exact cn_adj G (keep z (hs.1 z hz) hzx hzy) (G.symm ez)
  refine ⟨⟨?_,?_⟩,?_,?_⟩
  · intro v hf
    have hv := f_decreases G hf
    have hX : v ≠ x := by intro h; subst v; exact seed_observed G (Or.inr ex) hf
    have hY : v ≠ y := by intro h; subst v; exact seed_observed G (Or.inr ey) hf
    exact keep v (hs.1 v hv) hX hY
  · intro z hz hnot v hf e
    have hv := f_decreases G hf
    by_cases hzS : z ∈ S
    · by_cases hzx : z = x
      · subst z; exact hind x v hx hv e
      · by_cases hzy : z = y
        · subst z; exact hind y v hy hv e
        · exact hnot (keep z hzS hzx hzy)
    · exact hs.2 z hz hzS v hv e
  · intro v hv
    rcases hv with ⟨z,hz,he⟩
    by_cases hzx : z = x
    · subst z; exact Obs.init (hmark v (Or.inl he))
    · by_cases hzy : z = y
      · subst z; exact Obs.init (hmark v (Or.inr he))
      · exact Obs.init ⟨z,keep z hz hzx hzy,he⟩
  · have h1 := erase_len hxm
    have h2 := erase_len hy1
    simp only [List.length_cons]; omega

-- In a claw-free graph retain x instead of replacing both.  All of a's
-- neighbors lie in N[x] union N[y]; after removing y from the seed list,
-- those neighborhoods are observed except possibly y itself, which a forces.
theorem clawStep {X T S : List V} (hs : Safe G X T S) (hC : NoClaw G)
    (hind : ∀ v w, F G X T v → F G X T w → ¬ G.adj v w)
    {a x y : V} (hx : F G X T x) (hy : F G X T y) (hne : x ≠ y)
    (ex : G.adj a x) (ey : G.adj a y) :
    Safe G X (a::T) (S.erase y) ∧
    (∀ v, CN G S v → Obs G (CN G (S.erase y)) v) ∧
    (S.erase y).length + 1 = S.length := by
  classical
  have hxm := hs.1 x hx
  have hym := hs.1 y hy
  have hxkeep := erase_keeps hxm hne
  have hN : ∀ v, G.adj y v → CN G (S.erase y) v := by
    intro v ev
    by_cases hV : v ∈ X
    · have hVS : v ∈ S := by
        apply Classical.byContradiction; intro hn
        exact hs.2 v hV hn y hy (G.symm ev)
      have hneV : v ≠ y := by intro h; subst v; exact G.loopless y ev
      exact cn_mem G (erase_keeps hVS hneV)
    · have haV : ¬ F G X T v := by intro hf; exact hV (f_mem_X G hf)
      obtain ⟨z,hz,hneZ,ez⟩ := fort_pair G haV hy (G.symm ev)
      exact cn_adj G (erase_keeps (hs.1 z hz) hneZ) (G.symm ez)
  have hyobs : Obs G (CN G (S.erase y)) y := by
    refine Obs.force (Obs.init (cn_adj G hxkeep (G.symm ex))) ey ?_
    intro z ez hzy
    by_cases hzx : z = x
    · subst z; exact Obs.init (cn_mem G hxkeep)
    · rcases hC hne (Ne.symm hzx) (Ne.symm hzy) ex ey ez (hind x y hx hy) with h|h
      · exact Obs.init (cn_adj G hxkeep h)
      · exact Obs.init (hN z h)
  refine ⟨⟨?_,?_⟩,?_,erase_len hym⟩
  · intro v hf
    have hv := f_decreases G hf
    have hneV : v ≠ y := by intro h; subst v; exact seed_observed G (Or.inr ey) hf
    exact erase_keeps (hs.1 v hv) hneV
  · intro z hz hnot v hf e
    have hv := f_decreases G hf
    by_cases hzS : z ∈ S
    · have hzy : z = y := by apply Classical.byContradiction; intro hn; exact hnot (erase_keeps hzS hn)
      subst z; exact hind y v hy hv e
    · exact hs.2 z hz hzS v hv e
  · intro v hv
    rcases hv with ⟨z,hz,he⟩
    by_cases hzy : z = y
    · subst z
      rcases he with h|h
      · subst v; exact hyobs
      · exact Obs.init (hN v h)
    · exact Obs.init ⟨z,erase_keeps hz hzy,he⟩

-- This induction supplies the complete finite repair and compression trace.
theorem go (X : List V) (hproper : ∃ v, v ∉ X) (hclass : NoC4 G ∨ NoClaw G)
    (fuel : Nat) : ∀ T S : List V, S.length = fuel → Safe G X T S →
    (∀ v, CN G X v → Obs G (CN G S) v) → S.length + T.length ≤ X.length →
    ∃ T' S' : List V, S'.length + T'.length ≤ X.length ∧
      (∀ v, CN G X v → Obs G (CN G S') v) ∧
      (∀ v, Obs G (Base G X T') v) := by
  classical
  induction fuel using Nat.strongRecOn with
  | ind fuel ih =>
    intro T S hlen hsafe hcover hbudget
    by_cases hd : ∀ v, Obs G (Base G X T) v
    · exact ⟨T,S,hbudget,hcover,hd⟩
    · have hF : ∃ v, F G X T v := by
        apply Classical.byContradiction; intro hno
        apply hd
        intro v
        apply Classical.byContradiction; intro hv
        exact hno ⟨v,hv⟩
      by_cases hedge : ∃ x y, F G X T x ∧ F G X T y ∧ G.adj x y
      · obtain ⟨x,y,hx,hy,e⟩ := hedge
        obtain ⟨hs,hc,hl⟩ := edgeStep G hsafe hx hy e
        have hlt : (S.erase x).length < fuel := by omega
        apply ih _ hlt (x::T) (S.erase x) rfl hs
        · intro v hv; exact obs_subst G hc (hcover v hv)
        · simp only [List.length_cons]; omega
      · have hind : ∀ x y, F G X T x → F G X T y → ¬ G.adj x y := by
          intro x y hx hy e; exact hedge ⟨x,y,hx,hy,e⟩
        have hNotF : ∃ v, ¬ F G X T v := by
          obtain ⟨v,hv⟩ := hproper; exact ⟨v,fun hf => hv (f_mem_X G hf)⟩
        obtain ⟨a,x,ha,hx,e⟩ := G.cut (F G X T) hF hNotF
        obtain ⟨y,hy,hyx,ey⟩ := fort_pair G ha hx e
        rcases hclass with hC|hC
        · obtain ⟨hs,hc,hl⟩ := c4Step G hsafe hC hind hx hy (Ne.symm hyx) e ey
          let S' := a :: (S.erase x).erase y
          have hl' : S'.length + 1 = S.length := hl
          have hlt : S'.length < fuel := by omega
          apply ih _ hlt (a::T) S' rfl hs
          · intro v hv; exact obs_subst G hc (hcover v hv)
          · change S'.length + (T.length + 1) ≤ X.length
            omega
        · obtain ⟨hs,hc,hl⟩ := clawStep G hsafe hC hind hx hy (Ne.symm hyx) e ey
          have hlt : (S.erase y).length < fuel := by omega
          apply ih _ hlt (a::T) (S.erase y) rfl hs
          · intro v hv; exact obs_subst G hc (hcover v hv)
          · simp only [List.length_cons]; omega

theorem dual (X : List V) (hproper : ∃ v, v ∉ X) (hclass : NoC4 G ∨ NoClaw G) :
    ∃ T S : List V, S.length + T.length ≤ X.length ∧
      (∀ v, CN G X v → Obs G (CN G S) v) ∧
      (∀ v, Obs G (Base G X T) v) := by
  apply go G X hproper hclass X.length [] X rfl
  · exact ⟨fun v h => f_mem_X G h,fun z hz hn => False.elim (hn hz)⟩
  · intro v hv; exact Obs.init hv
  · simp

-- Original singleton-rainbow consequence.  R and B are disjoint and every
-- other vertex has a neighbor of each color; the supplied list lengths
-- are the labeling weight.  No finite enumeration or minimum assumption.
def Rainbow (R B : List V) : Prop :=
  (∀ v, v ∈ R → v ∉ B) ∧
  (∀ v, v ∉ R → v ∉ B → (∃ r ∈ R, G.adj r v) ∧ (∃ b ∈ B, G.adj b v))

def PDS (S : List V) : Prop := ∀ v, Obs G (CN G S) v

theorem combine {X Y S T : List V}
    (hcover : ∀ v, v ∉ Y → CN G X v)
    (hc : ∀ v, CN G X v → Obs G (CN G S) v)
    (hr : ∀ v, Obs G (Base G Y T) v) : PDS G (S++T) := by
  intro v
  apply obs_subst G _ (hr v)
  intro w hw
  rcases hw with hn|ht
  · exact obs_mono G (fun z hz => cn_mono G (fun a ha => List.mem_append_left _ ha) hz) (hc w (hcover w hn))
  · exact Obs.init (cn_mono G (fun a ha => List.mem_append_right _ ha) ht)

theorem rainbowBound (R B : List V) (hR : R ≠ []) (hB : B ≠ [])
    (hrb : Rainbow G R B) (hclass : NoC4 G ∨ NoClaw G) :
    ∃ S : List V, PDS G S ∧ 2*S.length ≤ R.length+B.length := by
  classical
  have rproper : ∃ v, v ∉ R := by
    cases B with
    | nil => exact False.elim (hB rfl)
    | cons b bs =>
      refine ⟨b,?_⟩; intro hb; exact hrb.1 b hb (by simp)
  have bproper : ∃ v, v ∉ B := by
    cases R with
    | nil => exact False.elim (hR rfl)
    | cons r rs => exact ⟨r, hrb.1 r (by simp)⟩
  obtain ⟨TR,SR,hcr,hcovr,hrepR⟩ := dual G R rproper hclass
  obtain ⟨TB,SB,hcb,hcovb,hrepB⟩ := dual G B bproper hclass
  have rcover : ∀ v, v ∉ B → CN G R v := by
    intro v hv
    by_cases h : v ∈ R
    · exact cn_mem G h
    · obtain ⟨r,hr,e⟩ := (hrb.2 v h hv).1; exact cn_adj G hr e
  have bcover : ∀ v, v ∉ R → CN G B v := by
    intro v hv
    by_cases h : v ∈ B
    · exact cn_mem G h
    · obtain ⟨b,hb,e⟩ := (hrb.2 v hv h).2; exact cn_adj G hb e
  have p1 := combine G rcover hcovr hrepB
  have p2 := combine G bcover hcovb hrepR
  by_cases hh : 2*(SR.length+TB.length) ≤ R.length+B.length
  · exact ⟨SR++TB,p1,by simpa using hh⟩
  · exact ⟨SB++TR,p2,by simp only [List.length_append]; omega⟩

#print axioms fort_pair
#print axioms edgeStep
#print axioms c4Step
#print axioms clawStep
#print axioms go
#print axioms dual
#print axioms combine
#print axioms rainbowBound

end PowerDual54
