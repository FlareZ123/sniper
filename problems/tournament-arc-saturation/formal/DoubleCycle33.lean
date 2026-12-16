import Std

namespace DoubleCycle33

universe u
variable {V : Type u}

-- A tournament is specified as an asymmetric total relation on distinct vertices.
def Tour (R : V → V → Prop) : Prop :=
  (∀ a, ¬ R a a) ∧ (∀ a b, R a b → ¬ R b a) ∧
  (∀ a b, a ≠ b → R a b ∨ R b a)

def Cyc (R : V → V → Prop) (a b c : V) : Prop := R a b ∧ R b c ∧ R c a

def Bad (R : V → V → Prop) : Prop :=
  ∃ c a b d e, a ≠ b ∧ d ≠ e ∧ R c a ∧ R c b ∧ R a d ∧ R a e ∧ R b d ∧ R b e ∧ R d c ∧ R e c

def Pair (u v a b : V) : Prop := (a = u ∧ b = v) ∨ (a = v ∧ b = u)

def Patch (R P : V → V → Prop) (a b : V) : Prop :=
  (P a b ∧ R b a) ∨ (¬ P a b ∧ R a b)

def Between (R : V → V → Prop) (a b c : V) : Prop := R a c ∧ R c b

def Cap (R : V → V → Prop) : Prop :=
  ∀ a b c d e, Cyc R a b c → Cyc R a b d → Cyc R a b e → c ≠ d → e = c ∨ e = d

def Second (R : V → V → Prop) : Prop :=
  ∀ a b c, Cyc R a b c → ∃ d, d ≠ c ∧ Cyc R a b d

variable {R : V → V → Prop}

theorem notArc (h : Tour R) {a b : V} (hab : R a b) : ¬ R b a := h.2.1 a b hab
theorem arcNe (h : Tour R) {a b : V} (hab : R a b) : a ≠ b := by
  intro e; subst b; exact h.1 a hab
theorem arcRev (h : Tour R) {a b : V} (hne : a ≠ b) (hn : ¬ R a b) : R b a :=
  (h.2.2 a b hne).resolve_left hn
theorem cycRotate {a b c : V} (h : Cyc R a b c) : Cyc R b c a := ⟨h.2.1,h.2.2,h.1⟩

-- Every cross arc of the forbidden cyclic double blow-up belongs to a cycle;
-- changing only internal double-block arcs cannot create it.
theorem cyclesSafe {S : V → V → Prop}
    (hc : ∀ a b c, Cyc S a b c → Cyc R a b c) (hf : ¬ Bad R) : ¬ Bad S := by
  rintro ⟨c,a,b,d,e,hab,hde,hca,hcb,had,hae,hbd,hbe,hdc,hec⟩
  have t1 := hc c a d ⟨hca,had,hdc⟩
  have t2 := hc c a e ⟨hca,hae,hec⟩
  have t3 := hc c b d ⟨hcb,hbd,hdc⟩
  have t4 := hc c b e ⟨hcb,hbe,hec⟩
  exact hf ⟨c,a,b,d,e,hab,hde,t1.1,t3.1,t1.2.1,t2.2.1,t3.2.1,t4.2.1,t1.2.2,t2.2.2⟩

theorem patchTour (h : Tour R) {P : V → V → Prop} (hp : ∀ a b, P a b ↔ P b a) : Tour (Patch R P) := by
  refine ⟨?_,?_,?_⟩
  · intro a; simp [Patch,h.1 a]
  · intro a b hab hba
    have hs := hp a b
    rcases hab with ⟨p,r⟩ | ⟨p,r⟩ <;> rcases hba with ⟨q,s⟩ | ⟨q,s⟩
    · exact h.2.1 b a r s
    · exact q (hs.mp p)
    · exact p (hs.mpr q)
    · exact h.2.1 a b r s
  · intro a b hn
    classical
    by_cases p : P a b
    · have q := (hp a b).mp p
      rcases h.2.2 a b hn with r|r
      · exact Or.inr (Or.inl ⟨q,r⟩)
      · exact Or.inl (Or.inl ⟨p,r⟩)
    · have q : ¬ P b a := fun x => p ((hp a b).mpr x)
      rcases h.2.2 a b hn with r|r
      · exact Or.inl (Or.inr ⟨p,r⟩)
      · exact Or.inr (Or.inr ⟨q,r⟩)

theorem pairSymm (u v a b : V) : Pair u v a b ↔ Pair u v b a := by
  simp only [Pair]; grind

theorem singleSafe (h : Tour R) (hf : ¬ Bad R) {u v : V} (huv : R u v)
    (hb : ∀ w, ¬ Between R u v w) : ¬ Bad (Patch R (Pair u v)) := by
  apply cyclesSafe _ hf
  intro a b c ht
  rcases ht with ⟨ha,hb',hc⟩
  have huv' := notArc h huv
  simp only [Patch,Pair] at ha hb' hc
  simp only [Between] at hb
  rcases ha with ⟨p,ha⟩|⟨p,ha⟩ <;>
    rcases hb' with ⟨q,hb'⟩|⟨q,hb'⟩ <;>
    rcases hc with ⟨r,hc⟩|⟨r,hc⟩
  all_goals first | exact ⟨ha,hb',hc⟩ | (exfalso; grind [Tour])

-- Heavy cyclic edge forces a vacant forward interval in an avoiding tournament.
theorem heavyVacant (h : Tour R) (hf : ¬ Bad R) {u v a b c : V}
    (ha : Cyc R u v a) (hb : Cyc R u v b) (hc : Cyc R u v c)
    (hab : a ≠ b) (hac : a ≠ c) (hbc : b ≠ c) : ∀ w, ¬ Between R u v w := by
  intro w hw
  have hwv := arcNe h hw.2
  have huw := arcNe h hw.1
  have hwa : w ≠ a := by intro e; subst w; exact notArc h ha.2.2 hw.1
  have hwb : w ≠ b := by intro e; subst w; exact notArc h hb.2.2 hw.1
  have hwc : w ≠ c := by intro e; subst w; exact notArc h hc.2.2 hw.1
  have f1 (x y : V) (hxy : x ≠ y) (hx : Cyc R u v x) (hy : Cyc R u v y)
      (rx : R w x) (ry : R w y) : False :=
    hf ⟨u,v,w,x,y,Ne.symm hwv,hxy,ha.1,hw.1,hx.2.1,hy.2.1,rx,ry,hx.2.2,hy.2.2⟩
  have f2 (x y : V) (hxy : x ≠ y) (hx : Cyc R u v x) (hy : Cyc R u v y)
      (rx : R x w) (ry : R y w) : False :=
    hf ⟨v,x,y,u,w,hxy,huw,hx.2.1,hy.2.1,hx.2.2,rx,hy.2.2,ry,ha.1,hw.2⟩
  rcases h.2.2 w a hwa with p|p <;> rcases h.2.2 w b hwb with q|q <;> rcases h.2.2 w c hwc with r|r
  all_goals first | exact f1 a b hab ha hb p q | exact f1 a c hac ha hc p r | exact f1 b c hbc hb hc q r | exact f2 a b hab ha hb p q | exact f2 a c hac ha hc p r | exact f2 b c hbc hb hc q r

-- A tournament in which every arc has a forward two-step witness and whose
-- cyclic edge codegrees are at most two has exactly two on each cyclic edge.
theorem secondOfBetween (h : Tour R) (hc : Cap R)
    (hb : ∀ a b, R a b → ∃ w, Between R a b w) : Second R := by
  intro a b c ht
  classical
  apply Classical.byContradiction
  intro hn
  obtain ⟨x,hx⟩ := hb a b ht.1
  obtain ⟨y,hy⟩ := hb b c ht.2.1
  obtain ⟨z,hz⟩ := hb c a ht.2.2
  have xyc : x ≠ y := by intro e; subst y; exact notArc h hx.2 hy.1
  have xzc : x ≠ z := by intro e; subst z; exact notArc h hx.1 hz.2
  have yzc : y ≠ z := by intro e; subst z; exact notArc h hy.2 hz.1
  have xc : x ≠ c := by intro e; subst x; exact notArc h ht.2.2 hx.1
  have ya : y ≠ a := by intro e; subst y; exact notArc h ht.1 hy.1
  have zb : z ≠ b := by intro e; subst z; exact notArc h ht.2.1 hz.1
  have hyx : y ≠ c := arcNe h hy.2
  have hzx : z ≠ c := (arcNe h hz.1).symm
  have hxb : x ≠ b := arcNe h hx.2
  have hxa : x ≠ a := (arcNe h hx.1).symm
  have hya : ¬ R y a := by
    intro r
    exact hn ⟨y,hyx,⟨ht.1,hy.1,r⟩⟩
  have hza : ¬ R b z := by
    intro r
    exact hn ⟨z,hzx,⟨ht.1,r,hz.2⟩⟩
  have hay := arcRev h ya hya
  have hzb := arcRev h (Ne.symm zb) hza
  -- y closes c->a and z closes b->c; x must close one of these too.
  rcases h.2.2 c x (Ne.symm xc) with cx|xc'
  · have eq := hc b c a z x (cycRotate ht) ⟨ht.2.1,hz.1,hzb⟩ ⟨ht.2.1,cx,hx.2⟩ (Ne.symm (arcNe h hz.2))
    exact eq.elim hxa xzc
  · have eq := hc c a b y x (cycRotate (cycRotate ht)) ⟨ht.2.2,hay,hy.2⟩ ⟨ht.2.2,hx.1,xc'⟩ (arcNe h hy.1)
    exact eq.elim hxb xyc


-- A safely reversible arc is sufficient; otherwise every arc has a forward
-- interval and the cyclic codegree is at most two.
def NoSingle (R : V → V → Prop) : Prop := ∀ a b, R a b → Bad (Patch R (Pair a b))

theorem noSingleBetween (h : Tour R) (hf : ¬ Bad R) (hn : NoSingle R) :
    ∀ a b, R a b → ∃ w, Between R a b w := by
  intro a b hab
  classical
  apply Classical.byContradiction
  intro hh
  exact singleSafe h hf hab (fun w hw => hh ⟨w,hw⟩) (hn a b hab)

theorem noSingleCap (h : Tour R) (hf : ¬ Bad R) (hn : NoSingle R) : Cap R := by
  intro a b c d e hc hd he hcd
  classical
  by_cases hec : e = c
  · exact Or.inl hec
  by_cases hed : e = d
  · exact Or.inr hed
  exact False.elim (singleSafe h hf hc.1 (heavyVacant h hf hc hd he hcd (Ne.symm hec) (Ne.symm hed)) (hn a b hc.1))

theorem thirdImpossible (hc : Cap R) {a b c d e : V}
    (h1 : Cyc R a b c) (h2 : Cyc R a b d) (h3 : Cyc R a b e)
    (hcd : c ≠ d) (hec : e ≠ c) (hed : e ≠ d) : False :=
  (hc a b c d e h1 h2 h3 hcd).elim hec hed

theorem oppositeSidesNe (h : Tour R) {v x y : V} (hx : R v x) (hy : R y v) : x ≠ y := by
  intro e; subst y; exact notArc h hx hy

theorem rowMiss (h : Tour R) (hc : Cap R) {v x y z w : V}
    (hy : Cyc R v x y) (hz : Cyc R v x z) (hyz : y ≠ z)
    (hw : R w v) (hwy : w ≠ y) (hwz : w ≠ z) : R w x :=
  arcRev h (oppositeSidesNe h hy.1 hw) (fun r => thirdImpossible hc hy hz ⟨hy.1,r,hw⟩ hyz hwy hwz)

-- Local propagation: a three-X/four-Y path in the degree-two link is
-- impossible. This formulation is the asymmetric half; exchange the two
-- ends to handle the reverse orientation.
theorem pathDirectionImpossible (h : Tour R) (hc : Cap R)
    {v x0 x1 x2 y0 y3 : V}
    (hv0 : R v x0) (hv1 : R v x1) (hv2 : R v x2)
    (hy0v : R y0 v) (hy3v : R y3 v)
    (hx0y0 : R x0 y0) (hx2y3 : R x2 y3)
    (hy3x0 : R y3 x0) (hy3x1 : R y3 x1) (hy0x2 : R y0 x2)
    (h01 : x0 ≠ x1) (h02 : x0 ≠ x2) (hx : R x1 x2) : False := by
  have t1 : Cyc R x2 y3 v := ⟨hx2y3,hy3v,hv2⟩
  have t2 : Cyc R x2 y3 x1 := ⟨hx2y3,hy3x1,hx⟩
  have nv1 := arcNe h hv1
  have nx0v := (arcNe h hv0).symm
  have hx20 : R x2 x0 := arcRev h h02 (fun r =>
    thirdImpossible hc t1 t2 ⟨hx2y3,hy3x0,r⟩ nv1 nx0v h01)
  have s1 : Cyc R x0 y0 v := ⟨hx0y0,hy0v,hv0⟩
  have s2 : Cyc R x0 y0 x2 := ⟨hx0y0,hy0x2,hx20⟩
  have hy03 : y0 ≠ y3 := by
    intro eq; subst y3; exact notArc h hx2y3 hy0x2
  have hy30 : R y3 y0 := arcRev h hy03 (fun r =>
    thirdImpossible hc s1 s2 ⟨hx0y0,r,hy3x0⟩ (arcNe h hv2)
      (arcNe h hy3v) (oppositeSidesNe h hv2 hy3v).symm)
  exact thirdImpossible hc t1 t2 ⟨hx2y3,hy30,hy0x2⟩ nv1
    (arcNe h hy0v) (oppositeSidesNe h hv1 hy0v).symm

-- A three-by-three link with perfect-matching nonedges has opposite
-- orientations on the two triples. This forces the triples to be cycles.
theorem oppositeOrientation (hc : Cap R) {v x x' y y' : V}
    (hvx : R v x) (hvx' : R v x') (hyv : R y v) (hy'v : R y' v)
    (_hxy' : R x y') (hx'y : R x' y) (hyx : R y x) (hy'x' : R y' x')
    (hxx' : R x x') (hyy' : R y y') (h : Tour R) : False :=
  thirdImpossible hc ⟨hx'y,hyv,hvx'⟩ ⟨hx'y,hyx,hxx'⟩ ⟨hx'y,hyy',hy'x'⟩
    (arcNe h hvx) (arcNe h hy'v) (oppositeSidesNe h hvx hy'v).symm

theorem oneOut (h : Tour R) (hc : Cap R) {v x x' x'' y y' : V}
    (hvx' : R v x') (hy'v : R y' v)
    (hyx : R y x) (hxx' : R x x') (hxx'' : R x x'')
    (hx'y : R x' y) (hx''y : R x'' y) (hxy' : R x y') (hy'y : R y' y)
    (hx'x'' : x' ≠ x'') (hvx'' : R v x'') : False :=
  thirdImpossible hc ⟨hyx,hxx',hx'y⟩ ⟨hyx,hxy',hy'y⟩ ⟨hyx,hxx'',hx''y⟩
    (oppositeSidesNe h hvx' hy'v) hx'x''.symm (oppositeSidesNe h hvx'' hy'v)


-- A one-arc reversal cannot create the four linked triangles from an
-- initially triangle-free tournament.
theorem triPatch {u v a b c : V} (ht : Cyc (Patch R (Pair u v)) a b c) :
    Cyc R a b c ∨ ((u = a ∨ u = b ∨ u = c) ∧ (v = a ∨ v = b ∨ v = c)) := by
  rcases ht with ⟨ha,hb,hc⟩
  simp only [Patch,Pair] at ha hb hc
  grind [Cyc]

theorem noTrianglesSafe (h : Tour R) (hn : ∀ a b c, ¬ Cyc R a b c)
    {u v : V} (huv : R u v) : ¬ Bad (Patch R (Pair u v)) := by
  rintro ⟨c,a,b,d,e,hab,hde,hca,hcb,had,hae,hbd,hbe,hdc,hec⟩
  have t1 : Cyc (Patch R (Pair u v)) c a d := ⟨hca,had,hdc⟩
  have t2 : Cyc (Patch R (Pair u v)) c a e := ⟨hca,hae,hec⟩
  have t3 : Cyc (Patch R (Pair u v)) c b d := ⟨hcb,hbd,hdc⟩
  have t4 : Cyc (Patch R (Pair u v)) c b e := ⟨hcb,hbe,hec⟩
  have h1 := (triPatch t1).resolve_left (hn c a d)
  have h2 := (triPatch t2).resolve_left (hn c a e)
  have h3 := (triPatch t3).resolve_left (hn c b d)
  have h4 := (triPatch t4).resolve_left (hn c b e)
  have hp := patchTour h (pairSymm u v)
  have hne := arcNe h huv
  have hcd := arcNe hp hdc
  have hce := arcNe hp hec
  have hca' := arcNe hp hca
  have hcb' := arcNe hp hcb
  have had' := arcNe hp had
  have hae' := arcNe hp hae
  have hbd' := arcNe hp hbd
  have hbe' := arcNe hp hbe
  grind

-- The degree-two link contains a three-by-three matching-complement
-- around every cyclic vertex, with both triples oppositely oriented.
theorem linkCloses (h : Tour R) (hf : ¬ Bad R) (hc : Cap R) (hs : Second R)
    {v x0 y0 : V} (ht : Cyc R v x0 y0) :
    ∃ x1 x2 y1 y2,
      x0 ≠ x1 ∧ x0 ≠ x2 ∧ x1 ≠ x2 ∧ y0 ≠ y1 ∧ y0 ≠ y2 ∧ y1 ≠ y2 ∧
      R v x0 ∧ R v x1 ∧ R v x2 ∧ R y0 v ∧ R y1 v ∧ R y2 v ∧
      R x0 y0 ∧ R x0 y1 ∧ R x1 y0 ∧ R x1 y2 ∧ R x2 y1 ∧ R x2 y2 ∧
      R y2 x0 ∧ R y1 x1 ∧ R y0 x2 := by
  obtain ⟨y1,hy1ne,ty1⟩ := hs v x0 y0 ht
  obtain ⟨x1,hx1ne,sx1⟩ := hs y0 v x0 (cycRotate (cycRotate ht))
  obtain ⟨x2,hx2ne,sx2⟩ := hs y1 v x0 (cycRotate (cycRotate ty1))
  have tx1 := cycRotate sx1
  have tx2 := cycRotate sx2
  have hx12 : x1 ≠ x2 := by
    intro eq
    subst x2
    exact hf ⟨v,x0,x1,y0,y1,hx1ne.symm,hy1ne.symm,ht.1,tx1.1,
      ht.2.1,ty1.2.1,tx1.2.1,tx2.2.1,ht.2.2,ty1.2.2⟩
  have hy1x1 : R y1 x1 := arcRev h (oppositeSidesNe h tx1.1 ty1.2.2)
    (fun r => thirdImpossible hc (cycRotate (cycRotate ty1)) sx2
      ⟨ty1.2.2,tx1.1,r⟩ hx2ne.symm hx1ne hx12)
  have hy0x2 : R y0 x2 := arcRev h (oppositeSidesNe h tx2.1 ht.2.2)
    (fun r => thirdImpossible hc (cycRotate (cycRotate ht)) sx1
      ⟨ht.2.2,tx2.1,r⟩ hx1ne.symm hx2ne hx12.symm)
  obtain ⟨y2,hy2ne,ty2⟩ := hs v x1 y0 tx1
  obtain ⟨y3,hy3ne,ty3⟩ := hs v x2 y1 tx2
  have hy21 : y2 ≠ y1 := by
    intro eq; subst y2; exact notArc h hy1x1 ty2.2.1
  have hy30 : y3 ≠ y0 := by
    intro eq; subst y3; exact notArc h hy0x2 ty3.2.1
  have hy2x0 := rowMiss h hc ht ty1 hy1ne.symm ty2.2.2 hy2ne hy21
  have hy3x0 := rowMiss h hc ht ty1 hy1ne.symm ty3.2.2 hy30 hy3ne
  have hsame : y2 = y3 := by
    classical
    apply Classical.byContradiction
    intro hdiff
    have hy3x1 := rowMiss h hc tx1 ty2 hy2ne.symm ty3.2.2 hy30 (Ne.symm hdiff)
    have hy2x2 := rowMiss h hc tx2 ty3 hy3ne.symm ty2.2.2 hy21 hdiff
    rcases h.2.2 x1 x2 hx12 with p|p
    · exact pathDirectionImpossible h hc ht.1 tx1.1 tx2.1 ht.2.2 ty3.2.2 ht.2.1 ty3.2.1
        hy3x0 hy3x1 hy0x2 hx1ne.symm hx2ne.symm p
    · exact pathDirectionImpossible h hc ht.1 tx2.1 tx1.1 ty1.2.2 ty2.2.2 ty1.2.1 ty2.2.1
        hy2x0 hy2x2 hy1x1 hx2ne.symm hx1ne.symm p
  subst y3
  exact ⟨x1,x2,y1,y2,hx1ne.symm,hx2ne.symm,hx12,hy1ne.symm,hy2ne.symm,hy21.symm,
    ht.1,tx1.1,tx2.1,ht.2.2,ty1.2.2,ty2.2.2,ht.2.1,ty1.2.1,tx1.2.1,ty2.2.1,
    tx2.2.1,ty3.2.1,hy2x0,hy1x1,hy0x2⟩


-- A Paley block is represented by seven named vertices, three outneighbors
-- and three inneighbors with perfect-matching missing link edges.
def P7 (i j : Fin 7) : Prop :=
  (j.val + 7 - i.val) % 7 = 1 ∨ (j.val + 7 - i.val) % 7 = 2 ∨ (j.val + 7 - i.val) % 7 = 4

instance (i j : Fin 7) : Decidable (P7 i j) := by
  unfold P7; infer_instance

def Block (R : V → V → Prop) (f : Fin 7 → V) : Prop :=
  (∀ i j, f i = f j → i = j) ∧ (∀ i j, R (f i) (f j) ↔ P7 i j)

-- Given matched labels with x0 -> x1, the remaining orientations are forced.
theorem tripleRigid (h : Tour R) (hc : Cap R) {v x0 x1 x2 y0 y1 y2 : V}
    (hx01 : x0 ≠ x1) (hx02 : x0 ≠ x2) (hx12 : x1 ≠ x2)
    (hy01 : y0 ≠ y1) (hy02 : y0 ≠ y2) (hy12 : y1 ≠ y2)
    (hv0 : R v x0) (hv1 : R v x1) (hv2 : R v x2)
    (hy0 : R y0 v) (hy1 : R y1 v) (hy2 : R y2 v)
    (h00 : R y0 x0) (h11 : R y1 x1) (h22 : R y2 x2)
    (h01 : R x0 y1) (h02 : R x0 y2) (h10 : R x1 y0)
    (h12 : R x1 y2) (h20 : R x2 y0) (h21 : R x2 y1)
    (hx : R x0 x1) :
    R x1 x2 ∧ R x2 x0 ∧ R y1 y0 ∧ R y2 y1 ∧ R y0 y2 := by
  have hy10 : R y1 y0 := arcRev h hy01 (fun r => oppositeOrientation hc hv0 hv1 hy0 hy1 h01 h10 h00 h11 hx r h)
  have hx20 : R x2 x0 := arcRev h hx02 (fun r => oneOut h hc hv1 hy1 h00 hx r h10 h20 h01 hy10 hx12 hv2)
  have hy02' : R y0 y2 := arcRev h hy02.symm (fun r => oppositeOrientation hc hv2 hv0 hy2 hy0 h20 h02 h22 h00 hx20 r h)
  have hx12' : R x1 x2 := arcRev h hx12.symm (fun r => oneOut h hc hv0 hy0 h22 hx20 r h02 h12 h20 hy02' hx01 hv1)
  have hy21 : R y2 y1 := arcRev h hy12 (fun r => oppositeOrientation hc hv1 hv2 hy1 hy2 h12 h21 h11 h22 hx12' r h)
  exact ⟨hx12',hx20,hy10,hy21,hy02'⟩

-- Build a literal seven-vertex isomorphism once the 21 oriented arcs are known.
def seven (v x0 x1 x2 y0 y1 y2 : V) (i : Fin 7) : V :=
  match i.val with
  | 0 => v
  | 1 => x0
  | 2 => x1
  | 3 => y2
  | 4 => x2
  | 5 => y1
  | _ => y0

theorem sevenBlock (h : Tour R) {v x0 x1 x2 y0 y1 y2 : V}
    (hv0 : R v x0) (hv1 : R v x1) (hv2 : R v x2)
    (hy0 : R y0 v) (hy1 : R y1 v) (hy2 : R y2 v)
    (h00 : R y0 x0) (h11 : R y1 x1) (h22 : R y2 x2)
    (h01 : R x0 y1) (h02 : R x0 y2) (h10 : R x1 y0)
    (h12 : R x1 y2) (h20 : R x2 y0) (h21 : R x2 y1)
    (hx01 : R x0 x1) (hx12 : R x1 x2) (hx20 : R x2 x0)
    (hy10 : R y1 y0) (hy21 : R y2 y1) (hy02 : R y0 y2) :
    Block R (seven v x0 x1 x2 y0 y1 y2) := by
  have ht (i j : Fin 7) : R (seven v x0 x1 x2 y0 y1 y2 i) (seven v x0 x1 x2 y0 y1 y2 j) ↔ P7 i j := by
    have hi : i.val = 0 ∨ i.val = 1 ∨ i.val = 2 ∨ i.val = 3 ∨ i.val = 4 ∨ i.val = 5 ∨ i.val = 6 := by omega
    have hj : j.val = 0 ∨ j.val = 1 ∨ j.val = 2 ∨ j.val = 3 ∨ j.val = 4 ∨ j.val = 5 ∨ j.val = 6 := by omega
    rcases hi with hi|hi|hi|hi|hi|hi|hi <;> rcases hj with hj|hj|hj|hj|hj|hj|hj <;>
      simp [seven, P7, hi, hj, h.1, hv0, hv1, hv2, hy0, hy1, hy2, h00, h11, h22, h01, h02, h10, h12, h20, h21, hx01, hx12, hx20, hy10, hy21, hy02, notArc h hv0, notArc h hv1, notArc h hv2, notArc h hy0, notArc h hy1, notArc h hy2, notArc h h00, notArc h h11, notArc h h22, notArc h h01, notArc h h02, notArc h h10, notArc h h12, notArc h h20, notArc h h21, notArc h hx01, notArc h hx12, notArc h hx20, notArc h hy10, notArc h hy21, notArc h hy02]
  refine ⟨?_,ht⟩
  intro i j he
  have hn : ¬ P7 i j := by
    intro p
    have q := (ht i j).mpr p
    rw [he] at q
    exact h.1 _ q
  have hn' : ¬ P7 j i := by
    intro p
    have q := (ht j i).mpr p
    rw [he] at q
    exact h.1 _ q
  have heq : ∀ i j : Fin 7, ¬ P7 i j → ¬ P7 j i → i = j := by decide
  exact heq i j hn hn'


-- The local isomorphism sends 0 to the chosen cyclic vertex.
theorem blockAt (h : Tour R) (hf : ¬ Bad R) (hc : Cap R) (hs : Second R)
    {v x y : V} (ht : Cyc R v x y) : ∃ f : Fin 7 → V, Block R f ∧ f 0 = v := by
  obtain ⟨x1,x2,y1,y2,h01,h02,h12,k01,k02,k12,hv0,hv1,hv2,hy0,hy1,hy2,
    h00,h01',h10,h12',h21,h22,hm0,hm1,hm2⟩ := linkCloses h hf hc hs ht
  -- matching is x -> y2, x1 -> y1, x2 -> y.
  rcases h.2.2 x x1 h01 with p|p
  · obtain ⟨q,r,s,t,u⟩ := tripleRigid h hc h01 h02 h12 k12.symm k02.symm k01.symm
      hv0 hv1 hv2 hy2 hy1 hy0 hm0 hm1 hm2 h01' h00 h12' h10 h22 h21 p
    exact ⟨seven v x x1 x2 y2 y1 y,sevenBlock h hv0 hv1 hv2 hy2 hy1 hy0 hm0 hm1 hm2
      h01' h00 h12' h10 h22 h21 p q r s t u,rfl⟩
  · -- Orient the canonical cycle x -> x2 -> x1 -> x.
    obtain ⟨hp,_,_,_,_⟩ := tripleRigid h hc h01.symm h12 h02 k12 k01.symm k02.symm
        hv1 hv0 hv2 hy1 hy2 hy0 hm1 hm0 hm2 h12' h10 h01' h00 h21 h22 p
    obtain ⟨q,r,s,t,u⟩ := tripleRigid h hc h02 h01 h12.symm k02.symm k12.symm k01
      hv0 hv2 hv1 hy2 hy0 hy1 hm0 hm2 hm1 h00 h01' h22 h21 h12' h10 hp
    exact ⟨seven v x x2 x1 y2 y y1,sevenBlock h hv0 hv2 hv1 hy2 hy0 hy1 hm0 hm2 hm1
      h00 h01' h22 h21 h12' h10 hp q r s t u,rfl⟩


instance (a b c : Fin 7) : Decidable (Cyc P7 a b c) := by unfold Cyc; infer_instance
instance : Decidable (Tour P7) := by unfold Tour; infer_instance
instance : Decidable (Bad P7) := by unfold Bad; infer_instance

theorem p7Tour : Tour P7 := by decide
theorem p7Free : ¬ Bad P7 := by decide
theorem p7Two : ∀ i j : Fin 7, P7 i j → ∃ k l, k ≠ l ∧ Cyc P7 i j k ∧ Cyc P7 i j l := by decide
theorem p7Path : ∀ i j : Fin 7, i ≠ j → P7 i j ∨ ∃ k, P7 i k ∧ P7 k j := by decide

def Inside (f : Fin 7 → V) (x : V) : Prop := ∃ i, f i = x

theorem blockCyc {f : Fin 7 → V} (hb : Block R f) {i j k : Fin 7}
    (hc : Cyc P7 i j k) : Cyc R (f i) (f j) (f k) :=
  ⟨(hb.2 i j).mpr hc.1,(hb.2 j k).mpr hc.2.1,(hb.2 k i).mpr hc.2.2⟩

theorem blockPairClosed (hc : Cap R) {f : Fin 7 → V} (hb : Block R f)
    {a b c : V} (ha : Inside f a) (hbb : Inside f b) (ht : Cyc R a b c) : Inside f c := by
  obtain ⟨i,rfl⟩ := ha
  obtain ⟨j,rfl⟩ := hbb
  obtain ⟨k,l,hn,hk,hl⟩ := p7Two i j ((hb.2 i j).mp ht.1)
  have neq : f k ≠ f l := fun he => hn (hb.1 k l he)
  rcases hc (f i) (f j) (f k) (f l) c (blockCyc hb hk) (blockCyc hb hl) ht neq with q|q
  · exact ⟨k,q.symm⟩
  · exact ⟨l,q.symm⟩

theorem blockUniform (h : Tour R) (hc : Cap R) {f : Fin 7 → V} (hb : Block R f)
    {z : V} (hz : ¬ Inside f z) : (∀ i, R z (f i)) ∨ (∀ i, R (f i) z) := by
  classical
  by_cases hh : ∀ i, R z (f i)
  · exact Or.inl hh
  · have hh' : ∃ j, ¬ R z (f j) := by
      apply Classical.byContradiction
      intro hn; exact hh (fun i => Classical.byContradiction (fun hr => hn ⟨i,hr⟩))
    obtain ⟨j,hj⟩ := hh'
    have hzj : z ≠ f j := fun he => hz ⟨j,he.symm⟩
    have hjz := arcRev h hzj hj
    apply Or.inr
    intro i
    have hzi : z ≠ f i := fun he => hz ⟨i,he.symm⟩
    apply arcRev h hzi
    intro hzi'
    have hinj : i ≠ j := by
      intro he; subst i; exact hj hzi'
    have step {k l : Fin 7} (hk : R z (f k)) (hl : R (f l) z) (hp : P7 k l) : False :=
      hz (blockPairClosed hc hb ⟨k,rfl⟩ ⟨l,rfl⟩ ⟨(hb.2 k l).mpr hp,hl,hk⟩)
    rcases p7Path i j hinj with hp|⟨k,hik,hkj⟩
    · exact step hzi' hjz hp
    · have hzk : z ≠ f k := fun he => hz ⟨k,he.symm⟩
      rcases h.2.2 z (f k) hzk with q|q
      · exact step q hjz hkj
      · exact step hzi' q hik

-- A triangle touching a block is contained in the block. The one-inside
-- case would yield seven witnesses on the exterior arc.
theorem blockAllClosed (h : Tour R) (hc : Cap R) {f : Fin 7 → V} (hb : Block R f)
    {a b c : V} (ha : Inside f a) (ht : Cyc R a b c) : Inside f b ∧ Inside f c := by
  classical
  by_cases hbb : Inside f b
  · exact ⟨hbb,blockPairClosed hc hb ha hbb ht⟩
  by_cases hcc : Inside f c
  · exact ⟨blockPairClosed hc hb hcc ha (cycRotate (cycRotate ht)),hcc⟩
  obtain ⟨i,hi⟩ := ha
  have hba := blockUniform h hc hb hbb
  have hca := blockUniform h hc hb hcc
  have h1 : ∀ j, R (f j) b := hba.resolve_left (fun hn => notArc h ht.1 (hi ▸ hn i))
  have h2 : ∀ j, R c (f j) := hca.resolve_right (fun hn => notArc h ht.2.2 (hi ▸ hn i))
  have neq (i j : Fin 7) (hn : i ≠ j) : f i ≠ f j := fun he => hn (hb.1 i j he)
  exact False.elim (thirdImpossible hc
    (show Cyc R b c (f 0) from ⟨ht.2.1,h2 0,h1 0⟩)
    (show Cyc R b c (f 1) from ⟨ht.2.1,h2 1,h1 1⟩)
    (show Cyc R b c (f 2) from ⟨ht.2.1,h2 2,h1 2⟩)
    (neq 0 1 (by decide)) (neq 2 0 (by decide)) (neq 2 1 (by decide)))

-- Existence of a block in every nontrivial avoiding tournament with no
-- safe single reversal; moreover every such block is homogeneous and
-- cyclically isolated by the previous two theorems.
theorem saturatedBlock (h : Tour R) (hf : ¬ Bad R) (hn : NoSingle R)
    (hne : ∃ a b : V, a ≠ b) : ∃ f : Fin 7 → V, Block R f := by
  classical
  have ht : ∃ a b c, Cyc R a b c := by
    apply Classical.byContradiction
    intro no
    have notri : ∀ a b c, ¬ Cyc R a b c := fun a b c hh => no ⟨a,b,c,hh⟩
    obtain ⟨a,b,hnab⟩ := hne
    rcases h.2.2 a b hnab with p|p
    · exact noTrianglesSafe h notri p (hn a b p)
    · exact noTrianglesSafe h notri p (hn b a p)
  obtain ⟨a,b,c,ht⟩ := ht
  have hc := noSingleCap h hf hn
  have hs := secondOfBetween h hc (noSingleBetween h hf hn)
  obtain ⟨f,hb,_⟩ := blockAt h hf hc hs ht
  exact ⟨f,hb⟩


-- Reverse exactly the three outgoing arcs at the distinguished vertex
-- of a Paley block, making that vertex a sink within the block.
def Three (f : Fin 7 → V) (a b : V) : Prop :=
  Pair (f 0) (f 1) a b ∨ Pair (f 0) (f 2) a b ∨ Pair (f 0) (f 4) a b

theorem threeSymm (f : Fin 7 → V) (a b : V) : Three f a b ↔ Three f b a := by
  simp only [Three,pairSymm _ _ a b]

theorem threeInside {f : Fin 7 → V} {a b : V} (hp : Three f a b) : Inside f a ∧ Inside f b := by
  rcases hp with p|p|p <;> rcases p with ⟨h1,h2⟩|⟨h1,h2⟩ <;> subst a <;> subst b
  all_goals first | exact ⟨⟨0,rfl⟩,⟨1,rfl⟩⟩ | exact ⟨⟨1,rfl⟩,⟨0,rfl⟩⟩ | exact ⟨⟨0,rfl⟩,⟨2,rfl⟩⟩ | exact ⟨⟨2,rfl⟩,⟨0,rfl⟩⟩ | exact ⟨⟨0,rfl⟩,⟨4,rfl⟩⟩ | exact ⟨⟨4,rfl⟩,⟨0,rfl⟩⟩

theorem p7Out0 : ∀ i : Fin 7, P7 0 i ↔ (i = 1 ∨ i = 2 ∨ i = 4) := by decide

theorem threeSink (h : Tour R) {f : Fin 7 → V} (hb : Block R f)
    {z : V} (hz : Inside f z) : ¬ Patch R (Three f) (f 0) z := by
  obtain ⟨i,rfl⟩ := hz
  intro ht
  rcases ht with ⟨hp,hr⟩|⟨hp,hr⟩
  · -- Every patched arc at f(0) originally goes out of f(0).
    have hp' : i = 1 ∨ i = 2 ∨ i = 4 := by
      rcases hp with p|p|p <;> rcases p with ⟨q,r⟩|⟨q,r⟩
      · exact Or.inl (hb.1 i 1 r)
      · exact False.elim ((by decide : (0 : Fin 7) ≠ 1) (hb.1 0 1 q))
      · exact Or.inr (Or.inl (hb.1 i 2 r))
      · exact False.elim ((by decide : (0 : Fin 7) ≠ 2) (hb.1 0 2 q))
      · exact Or.inr (Or.inr (hb.1 i 4 r))
      · exact False.elim ((by decide : (0 : Fin 7) ≠ 4) (hb.1 0 4 q))
    exact notArc h ((hb.2 0 i).mpr ((p7Out0 i).mpr hp')) hr
  · have hp' := (p7Out0 i).mp ((hb.2 0 i).mp hr)
    rcases hp' with q|q|q <;> subst i
    · exact hp (Or.inl (Or.inl ⟨rfl,rfl⟩))
    · exact hp (Or.inr (Or.inl (Or.inl ⟨rfl,rfl⟩)))
    · exact hp (Or.inr (Or.inr (Or.inl ⟨rfl,rfl⟩)))

theorem noNewBlockTriangles (h : Tour R) (hc : Cap R) {f : Fin 7 → V} (hb : Block R f) :
    ∀ a b c, Cyc (Patch R (Three f)) a b c → Cyc R a b c := by
  classical
  have noSinkCyc {u z : V} (hu : Inside f u) (ht : Cyc (Patch R (Three f)) u (f 0) z) : False := by
    by_cases hz : Inside f z
    · exact threeSink h hb hz ht.2.1
    · have hnot1 : ¬ Three f (f 0) z := fun hp => hz (threeInside hp).2
      have hnot2 : ¬ Three f z u := fun hp => hz (threeInside hp).1
      have h1 : R (f 0) z := by
        rcases ht.2.1 with ⟨p,_⟩|⟨_,r⟩
        · exact False.elim (hnot1 p)
        · exact r
      have h2 : R z u := by
        rcases ht.2.2 with ⟨p,_⟩|⟨_,r⟩
        · exact False.elim (hnot2 p)
        · exact r
      obtain ⟨i,rfl⟩ := hu
      rcases blockUniform h hc hb hz with p|p
      · exact notArc h h1 (p 0)
      · exact notArc h h2 (p i)
  have noChanged {a b c : V} (ht : Cyc (Patch R (Three f)) a b c) (hp : Three f a b) : False := by
    have hb' := (threeInside hp).2
    have ha' := (threeInside hp).1
    have he : a = f 0 ∨ b = f 0 := by
      unfold Three Pair at hp; grind
    rcases he with e|e
    · subst a; exact threeSink h hb hb' ht.1
    · subst b; exact noSinkCyc ha' ht
  intro a b c ht
  have strip {x y : V} (hp : Patch R (Three f) x y) (hn : ¬ Three f x y) : R x y := by
    rcases hp with ⟨p,_⟩|⟨_,r⟩
    · exact False.elim (hn p)
    · exact r
  exact ⟨strip ht.1 (noChanged ht),strip ht.2.1 (noChanged (cycRotate ht)),
    strip ht.2.2 (noChanged (cycRotate (cycRotate ht)))⟩

-- A literal 1-or-3 arc perturbation, for arbitrary cardinality. The second
-- disjunct includes the injection of the seven distinct Paley vertices.
theorem escapeOneOrThree (h : Tour R) (hf : ¬ Bad R) (hne : ∃ a b : V, a ≠ b) :
    (∃ u v, R u v ∧ Tour (Patch R (Pair u v)) ∧ ¬ Bad (Patch R (Pair u v))) ∨
    (∃ f : Fin 7 → V, Block R f ∧ Tour (Patch R (Three f)) ∧ ¬ Bad (Patch R (Three f))) := by
  classical
  by_cases hn : NoSingle R
  · obtain ⟨f,hb⟩ := saturatedBlock h hf hn hne
    exact Or.inr ⟨f,hb,patchTour h (threeSymm f),cyclesSafe (noNewBlockTriangles h (noSingleCap h hf hn) hb) hf⟩
  · apply Or.inl
    apply Classical.byContradiction
    intro no
    apply hn
    intro a b hab
    apply Classical.byContradiction
    intro hfree
    exact no ⟨a,b,hab,patchTour h (pairSymm a b),hfree⟩

#print axioms escapeOneOrThree
#print axioms blockAt
#print axioms blockUniform
#print axioms blockAllClosed
#print axioms noNewBlockTriangles
#print axioms p7Free


-- A vertex lies in a directed triangle iff it lies in a Paley block, when
-- every cyclic edge has a second witness and has at most two witnesses.
def CyclicVertex (R : V → V → Prop) (v : V) : Prop := ∃ x y, Cyc R v x y

theorem blockVertexCyclic {f : Fin 7 → V} (hb : Block R f) {v : V} (hv : Inside f v) : CyclicVertex R v := by
  obtain ⟨i,rfl⟩ := hv
  have hout : ∀ i : Fin 7, ∃ j, P7 i j := by decide
  obtain ⟨j,hij⟩ := hout i
  obtain ⟨k,_,_,hk,_⟩ := p7Two i j hij
  exact ⟨f j,f k,blockCyc hb hk⟩

theorem cyclicBlockCover (h : Tour R) (hf : ¬ Bad R) (hc : Cap R) (hs : Second R) {v : V} :
    CyclicVertex R v ↔ ∃ f : Fin 7 → V, Block R f ∧ Inside f v := by
  constructor
  · rintro ⟨x,y,ht⟩
    obtain ⟨f,hb,hv⟩ := blockAt h hf hc hs ht
    exact ⟨f,hb,0,hv⟩
  · rintro ⟨f,hb,hv⟩
    exact blockVertexCyclic hb hv

theorem sameBlockIfMeet (h : Tour R) (hc : Cap R) {f g : Fin 7 → V}
    (hf : Block R f) (hg : Block R g) {v : V} (hvf : Inside f v) (hvg : Inside g v) :
    ∀ z, Inside f z ↔ Inside g z := by
  have subset {f g : Fin 7 → V} (hf : Block R f) (hg : Block R g)
      (hvf : Inside f v) (hvg : Inside g v) {z : V} (hz : Inside f z) : Inside g z := by
    obtain ⟨i,hi⟩ := hvf
    obtain ⟨j,hj⟩ := hz
    by_cases hn : v = z
    · exact hn ▸ hvg
    · have hcyc {u w : V} (hu : Inside g u) (ht : Cyc R u w v) : Inside g w :=
        (blockAllClosed h hc hg hu ht).1
      have neq : i ≠ j := by intro e; subst j; exact hn (hi.symm.trans hj)
      rcases p7Tour.2.2 i j neq with p|p
      · obtain ⟨k,_,_,ht,_⟩ := p7Two i j p
        have tt : Cyc R v z (f k) := hi ▸ hj ▸ blockCyc hf ht
        exact (blockAllClosed h hc hg hvg tt).1
      · obtain ⟨k,_,_,ht,_⟩ := p7Two j i p
        have tt : Cyc R z v (f k) := hi ▸ hj ▸ blockCyc hf ht
        exact (blockAllClosed h hc hg hvg (cycRotate tt)).2
  intro z
  exact ⟨subset hf hg hvf hvg,subset hg hf hvg hvf⟩

-- If both endpoints lie in no old triangle, reversal of their pair is safe.
-- Any proposed H contains four triangles and each pair of distinct vertices
-- of H is separated by at least one of the triangle vertex sets.
theorem noncyclicPairSafe (h : Tour R) (hf : ¬ Bad R) {u v : V}
    (huv : R u v) (hu : ¬ CyclicVertex R u) (hv : ¬ CyclicVertex R v) :
    ¬ Bad (Patch R (Pair u v)) := by
  rintro ⟨c,a,b,d,e,hab,hde,hca,hcb,had,hae,hbd,hbe,hdc,hec⟩
  have t1 : Cyc (Patch R (Pair u v)) c a d := ⟨hca,had,hdc⟩
  have t2 : Cyc (Patch R (Pair u v)) c a e := ⟨hca,hae,hec⟩
  have t3 : Cyc (Patch R (Pair u v)) c b d := ⟨hcb,hbd,hdc⟩
  have t4 : Cyc (Patch R (Pair u v)) c b e := ⟨hcb,hbe,hec⟩
  have h1 := triPatch t1
  have h2 := triPatch t2
  have h3 := triPatch t3
  have h4 := triPatch t4
  have hs := patchTour h (pairSymm u v)
  have hne := arcNe h huv
  have ncd := arcNe hs hdc
  have nce := arcNe hs hec
  have nca := arcNe hs hca
  have ncb := arcNe hs hcb
  have nad := arcNe hs had
  have nae := arcNe hs hae
  have nbd := arcNe hs hbd
  have nbe := arcNe hs hbe
  have oldAvoid {x y z w : V} (ht : Cyc R x y z) (hw : ¬ CyclicVertex R w) : w ≠ x ∧ w ≠ y ∧ w ≠ z := by
    refine ⟨?_,?_,?_⟩
    · intro h; subst w; exact hw ⟨y,z,ht⟩
    · intro h; subst w; exact hw ⟨z,x,cycRotate ht⟩
    · intro h; subst w; exact hw ⟨x,y,cycRotate (cycRotate ht)⟩
  have eqMem {x y z : V} (ht : Cyc (Patch R (Pair u v)) x y z) :
      (u = x ∨ u = y ∨ u = z) ↔ (v = x ∨ v = y ∨ v = z) := by
    rcases triPatch ht with old|new
    · have hU := oldAvoid old hu
      have hV := oldAvoid old hv
      simp [hU.1,hU.2.1,hU.2.2,hV.1,hV.2.1,hV.2.2]
    · exact ⟨fun _ => new.2,fun _ => new.1⟩
  have m1 := eqMem t1
  have m2 := eqMem t2
  have m3 := eqMem t3
  have m4 := eqMem t4
  have huout : u ≠ c ∧ u ≠ a ∧ u ≠ b ∧ u ≠ d ∧ u ≠ e := by
    clear h hf huv hu hv hca hcb had hae hbd hbe hdc hec t1 t2 t3 t4 h1 h2 h3 h4 hs oldAvoid eqMem
    grind (splits := 20)
  have old {x y z : V} (ht : Cyc (Patch R (Pair u v)) x y z)
      (nx : u ≠ x) (ny : u ≠ y) (nz : u ≠ z) : Cyc R x y z := by
    exact (triPatch ht).resolve_right (fun hh => hh.1.elim nx (fun k => k.elim ny nz))
  have q1 := old t1 huout.1 huout.2.1 huout.2.2.2.1
  have q2 := old t2 huout.1 huout.2.1 huout.2.2.2.2
  have q3 := old t3 huout.1 huout.2.2.1 huout.2.2.2.1
  have q4 := old t4 huout.1 huout.2.2.1 huout.2.2.2.2
  exact hf ⟨c,a,b,d,e,hab,hde,q1.1,q3.1,q1.2.1,q2.2.1,q3.2.1,q4.2.1,q1.2.2,q2.2.2⟩

theorem atMostOneNoncyclic (h : Tour R) (hf : ¬ Bad R) (hn : NoSingle R) :
    ∀ u v, ¬ CyclicVertex R u → ¬ CyclicVertex R v → u = v := by
  intro u v hu hv
  classical
  apply Classical.byContradiction
  intro hne
  rcases h.2.2 u v hne with p|p
  · exact noncyclicPairSafe h hf p hu hv (hn u v p)
  · exact noncyclicPairSafe h hf p hv hu (hn v u p)

-- This is the structural content of the ordered-block theorem: the cyclic
-- vertices are covered by pairwise equal-or-disjoint homogeneous P7 blocks;
-- every triangle is internal to one block, and at most one vertex is noncyclic.
theorem saturatedRigidity (h : Tour R) (hf : ¬ Bad R) (hn : NoSingle R) :
    (∀ v, CyclicVertex R v ↔ ∃ f : Fin 7 → V, Block R f ∧ Inside f v) ∧
    (∀ f g : Fin 7 → V, Block R f → Block R g → (∃ v, Inside f v ∧ Inside g v) →
      ∀ z, Inside f z ↔ Inside g z) ∧
    (∀ f : Fin 7 → V, Block R f → ∀ z, ¬ Inside f z →
      (∀ i, R z (f i)) ∨ (∀ i, R (f i) z)) ∧
    (∀ f : Fin 7 → V, Block R f → ∀ a b c, Inside f a → Cyc R a b c → Inside f b ∧ Inside f c) ∧
    (∀ u v, ¬ CyclicVertex R u → ¬ CyclicVertex R v → u = v) := by
  have hc := noSingleCap h hf hn
  have hs := secondOfBetween h hc (noSingleBetween h hf hn)
  refine ⟨fun _ => cyclicBlockCover h hf hc hs,?_,?_,?_,atMostOneNoncyclic h hf hn⟩
  · rintro f g hbf hbg ⟨v,hvf,hvg⟩
    exact sameBlockIfMeet h hc hbf hbg hvf hvg
  · exact fun f hb z hz => blockUniform h hc hb hz
  · exact fun f hb a b c ha ht => blockAllClosed h hc hb ha ht

#print axioms saturatedRigidity
#print axioms noncyclicPairSafe


-- Exhaustive finite sharpness certificate. Reduce the first changed
-- unordered pair to {0,1}; a 49-entry witness table gives the second.
instance [DecidableEq V] (u v a b : V) : Decidable (Pair u v a b) := by unfold Pair; infer_instance
instance {R P : V → V → Prop} [DecidableRel R] [DecidableRel P] (a b : V) : Decidable (Patch R P a b) := by
  unfold Patch; infer_instance

abbrev W5 := Fin 7 × Fin 7 × Fin 7 × Fin 7 × Fin 7

def GoodW (S : Fin 7 → Fin 7 → Prop) (w : W5) : Prop :=
  let (c,a,b,d,e) := w
  a ≠ b ∧ d ≠ e ∧ S c a ∧ S c b ∧ S a d ∧ S a e ∧ S b d ∧ S b e ∧ S d c ∧ S e c

instance (S : Fin 7 → Fin 7 → Prop) [DecidableRel S] (w : W5) : Decidable (GoodW S w) := by
  rcases w with ⟨c,a,b,d,e⟩
  unfold GoodW; dsimp; infer_instance

def baseWitness : Array W5 := #[
  (0, 0, 0, 0, 0),
  (4, 1, 5, 0, 2),
  (4, 1, 5, 0, 2),
  (4, 1, 5, 0, 2),
  (2, 3, 4, 0, 5),
  (4, 1, 6, 0, 3),
  (1, 0, 2, 4, 6),
  (4, 1, 5, 0, 2),
  (0, 0, 0, 0, 0),
  (0, 2, 4, 1, 6),
  (2, 3, 4, 1, 5),
  (6, 0, 1, 2, 4),
  (3, 4, 5, 1, 6),
  (4, 1, 5, 0, 2),
  (4, 1, 5, 0, 2),
  (0, 2, 4, 1, 6),
  (0, 0, 0, 0, 0),
  (4, 1, 5, 0, 2),
  (3, 4, 5, 2, 6),
  (0, 2, 4, 5, 6),
  (4, 1, 5, 0, 2),
  (4, 1, 5, 0, 2),
  (2, 3, 4, 1, 5),
  (4, 1, 5, 0, 2),
  (0, 0, 0, 0, 0),
  (0, 2, 4, 3, 6),
  (4, 1, 5, 0, 2),
  (1, 2, 3, 4, 6),
  (2, 3, 4, 0, 5),
  (6, 0, 1, 2, 4),
  (3, 4, 5, 2, 6),
  (0, 2, 4, 3, 6),
  (0, 0, 0, 0, 0),
  (1, 2, 5, 4, 6),
  (4, 1, 5, 0, 2),
  (4, 1, 6, 0, 3),
  (3, 4, 5, 1, 6),
  (0, 2, 4, 5, 6),
  (4, 1, 5, 0, 2),
  (1, 2, 5, 4, 6),
  (0, 0, 0, 0, 0),
  (2, 3, 6, 0, 5),
  (1, 0, 2, 4, 6),
  (4, 1, 5, 0, 2),
  (4, 1, 5, 0, 2),
  (1, 2, 3, 4, 6),
  (4, 1, 5, 0, 2),
  (2, 3, 6, 0, 5),
  (0, 0, 0, 0, 0)]

def BaseTwo (x y a b : Fin 7) : Prop := Pair 0 1 a b ∨ Pair x y a b
instance (x y a b : Fin 7) : Decidable (BaseTwo x y a b) := by unfold BaseTwo; infer_instance

set_option maxRecDepth 200000 in
set_option maxHeartbeats 0 in
theorem baseTableGood : ∀ x y : Fin 7, x ≠ y →
    GoodW (Patch P7 (BaseTwo x y)) (baseWitness.getD (7*x.val+y.val) (0,0,0,0,0)) := by decide

theorem badOfGoodW {S : Fin 7 → Fin 7 → Prop} {w : W5} (h : GoodW S w) : Bad S := by
  rcases w with ⟨c,a,b,d,e⟩
  exact ⟨c,a,b,d,e,h⟩

theorem baseTwoBad (x y : Fin 7) (hne : x ≠ y) : Bad (Patch P7 (BaseTwo x y)) :=
  badOfGoodW (baseTableGood x y hne)

def affine (a d i : Fin 7) : Fin 7 := ⟨(a.val+d.val*i.val)%7, by omega⟩

set_option maxRecDepth 200000 in
set_option maxHeartbeats 0 in
theorem affineIso : ∀ a d : Fin 7, P7 0 d →
    (∀ i j, P7 i j ↔ P7 (affine a d i) (affine a d j)) ∧
    (∀ i j, affine a d i = affine a d j → i = j) ∧
    (∀ i, ∃ j, affine a d j = i) := by decide

def diff (a b : Fin 7) : Fin 7 := ⟨(b.val+7-a.val)%7,by omega⟩

set_option maxRecDepth 200000 in
set_option maxHeartbeats 0 in
theorem affineNormalize : ∀ u v : Fin 7, P7 u v →
    P7 0 (diff u v) ∧ affine u (diff u v) 0 = u ∧ affine u (diff u v) 1 = v := by decide

theorem pairMap {f : Fin 7 → Fin 7} (inj : ∀ i j, f i = f j → i = j) (u v a b : Fin 7) :
    Pair u v a b ↔ Pair (f u) (f v) (f a) (f b) := by
  unfold Pair
  constructor
  · intro h; rcases h with ⟨p,q⟩|⟨p,q⟩ <;> subst a <;> subst b
    · exact Or.inl ⟨rfl,rfl⟩
    · exact Or.inr ⟨rfl,rfl⟩
  · intro h; rcases h with ⟨p,q⟩|⟨p,q⟩
    · exact Or.inl ⟨inj _ _ p,inj _ _ q⟩
    · exact Or.inr ⟨inj _ _ p,inj _ _ q⟩

theorem patchMap {f : Fin 7 → Fin 7} (hr : ∀ i j, P7 i j ↔ P7 (f i) (f j))
    (hinj : ∀ i j, f i = f j → i = j) (u v x y a b : Fin 7) :
    Patch P7 (fun i j => Pair u v i j ∨ Pair x y i j) a b ↔
    Patch P7 (fun i j => Pair (f u) (f v) i j ∨ Pair (f x) (f y) i j) (f a) (f b) := by
  simp only [Patch, ← pairMap hinj, ← hr]

theorem badMap {S T : V → V → Prop} {f : V → V} (hinj : ∀ i j, f i = f j → i = j)
    (hmap : ∀ i j, S i j → T (f i) (f j)) (hb : Bad S) : Bad T := by
  obtain ⟨c,a,b,d,e,hab,hde,hca,hcb,had,hae,hbd,hbe,hdc,hec⟩ := hb
  exact ⟨f c,f a,f b,f d,f e,fun p => hab (hinj _ _ p),fun p => hde (hinj _ _ p),
    hmap _ _ hca,hmap _ _ hcb,hmap _ _ had,hmap _ _ hae,hmap _ _ hbd,hmap _ _ hbe,hmap _ _ hdc,hmap _ _ hec⟩

theorem p7TwoPatch (u v x y : Fin 7) (huv : u ≠ v) (hxy : x ≠ y) :
    Bad (Patch P7 (fun a b => Pair u v a b ∨ Pair x y a b)) := by
  have aux {u v : Fin 7} (h : P7 u v) : Bad (Patch P7 (fun a b => Pair u v a b ∨ Pair x y a b)) := by
    obtain ⟨hd,h0,h1⟩ := affineNormalize u v h
    let f := affine u (diff u v)
    obtain ⟨hr,hinj,hsurj⟩ := affineIso u (diff u v) hd
    obtain ⟨i,hi⟩ := hsurj x
    obtain ⟨j,hj⟩ := hsurj y
    have nij : i ≠ j := by intro e; subst j; exact hxy (hi.symm.trans hj)
    have hb := baseTwoBad i j nij
    have hp : Bad (Patch P7 (fun a b => Pair (f 0) (f 1) a b ∨ Pair (f i) (f j) a b)) :=
      badMap hinj (fun a b ht => (patchMap hr hinj 0 1 i j a b).mp ht) hb
    change f 0 = u at h0
    change f 1 = v at h1
    change f i = x at hi
    change f j = y at hj
    simpa only [h0,h1,hi,hj] using hp
  rcases p7Tour.2.2 u v huv with h|h
  · exact aux h
  · have hb := aux h
    simpa only [Pair, or_comm, and_comm] using hb

theorem p7OnePatch (u v : Fin 7) (hne : u ≠ v) : Bad (Patch P7 (Pair u v)) := by
  have h := p7TwoPatch u v u v hne hne
  simpa only [or_self] using h

#print axioms p7OnePatch
#print axioms p7TwoPatch

end DoubleCycle33
