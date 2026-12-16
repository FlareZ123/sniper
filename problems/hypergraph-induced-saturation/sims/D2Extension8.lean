import Std


namespace D2Extension8

universe u
variable {V : Type u}
abbrev Rel (V : Type u) := V → V → Prop
abbrev Hyp (V : Type u) := V → V → V → Prop

def Sym (g : Rel V) : Prop := ∀ a b, g a b ↔ g b a
def NoLoop (g : Rel V) : Prop := ∀ a, ¬ g a a

def co (g : Rel V) : Rel V := fun a b => a ≠ b ∧ ¬ g a b

theorem coSym {g : Rel V} (hs : Sym g) : Sym (co g) := by
  intro a b; unfold co; rw [hs a b]; exact and_congr (ne_comm) Iff.rfl

theorem coNoLoop (g : Rel V) : NoLoop (co g) := by
  intro a h; exact h.1 rfl

theorem coCo {g : Rel V} (hl : NoLoop g) : co (co g) = g := by
  classical
  funext a b; apply propext
  by_cases h : a = b
  · subst b; simp [co, hl a]
  · simp [co, h]

def Dist3 (a b c : V) : Prop := a ≠ b ∧ a ≠ c ∧ b ≠ c
def Dist4 (a b c d : V) : Prop :=
  a ≠ b ∧ a ≠ c ∧ a ≠ d ∧ b ≠ c ∧ b ≠ d ∧ c ≠ d

def P4Free (g : Rel V) (s : List V) : Prop :=
  ∀ a b c d, a ∈ s → b ∈ s → c ∈ s → d ∈ s → Dist4 a b c d →
  g a b → g b c → g c d → ¬g a c → ¬g a d → ¬g b d → False

theorem p4Mono {g : Rel V} {s t : List V} (h : P4Free g s)
    (ht : ∀ a ∈ t, a ∈ s) : P4Free g t := by
  intro a b c d ha hb hc hd hdist hab hbc hcd hac had hbd
  exact h a b c d (ht a ha) (ht b hb) (ht c hc) (ht d hd) hdist hab hbc hcd hac had hbd

theorem coP4 {g : Rel V} {s : List V} (hs : Sym g) (h : P4Free g s) : P4Free (co g) s := by
  intro a b c d ha hb hc hd hdist hab hbc hcd hac had hbd
  rcases hdist with ⟨nab,nac,nad,nbc,nbd,ncd⟩
  have eac : g a c := by exact Classical.byContradiction (fun hn => hac ⟨nac,hn⟩)
  have ead : g a d := by exact Classical.byContradiction (fun hn => had ⟨nad,hn⟩)
  have ebd : g b d := by exact Classical.byContradiction (fun hn => hbd ⟨nbd,hn⟩)
  exact h b d a c hb hd ha hc ⟨nbd,Ne.symm nab,nbc,Ne.symm nad,Ne.symm ncd,nac⟩
    ebd ((hs a d).mp ead) eac (fun e => hab.2 ((hs b a).mp e)) hbc.2
    (fun e => hcd.2 ((hs d c).mp e))

inductive Reach (g : Rel V) (s : List V) : V → V → Prop where
  | refl {a} : a ∈ s → Reach g s a a
  | step {a b c} : Reach g s a b → c ∈ s → g b c → Reach g s a c

theorem reachMem {g : Rel V} {s : List V} {a b : V} (h : Reach g s a b) : a ∈ s ∧ b ∈ s := by
  induction h with
  | refl h => exact ⟨h,h⟩
  | step _ hc _ ih => exact ⟨ih.1,hc⟩

theorem reachEdge {g : Rel V} {s : List V} {a b : V} (ha : a ∈ s) (hb : b ∈ s)
    (h : g a b) : Reach g s a b := Reach.step (Reach.refl ha) hb h

theorem reachTrans {g : Rel V} {s : List V} {a b c : V}
    (h : Reach g s a b) (h' : Reach g s b c) : Reach g s a c := by
  induction h' with
  | refl _ => exact h
  | step _ hc e ih => exact Reach.step ih hc e

theorem reachSym {g : Rel V} {s : List V} (hs : Sym g) {a b : V} (h : Reach g s a b) : Reach g s b a := by
  induction h with
  | refl hm => exact Reach.refl hm
  | step h hc e ih => exact reachTrans (reachEdge hc (reachMem h).2 ((hs _ _).mp e)) ih

theorem reachMono {g : Rel V} {s t : List V} {a b : V}
    (h : Reach g s a b) (hm : ∀ x ∈ s, x ∈ t) : Reach g t a b := by
  induction h with
  | refl h => exact Reach.refl (hm _ h)
  | step _ hc e ih => exact Reach.step ih (hm _ hc) e

theorem reachClosed {g : Rel V} {s : List V} {a b : V} (h : Reach g s a b)
    (P : V → Prop) (ha : P a)
    (closed : ∀ x y, P x → x ∈ s → y ∈ s → g x y → P y) : P b := by
  induction h with
  | refl _ => exact ha
  | step h hc e ih => exact closed _ _ ih (reachMem h).2 hc e

def Connected (g : Rel V) (s : List V) : Prop := ∀ a ∈ s, ∀ b ∈ s, Reach g s a b

theorem disconnectedCut {g : Rel V} {s : List V} {a b : V}
    (ha : a ∈ s) (hb : b ∈ s) (P : V → Prop) (hpa : P a) (hpb : ¬P b)
    (hcut : ∀ x y, x ∈ s → y ∈ s → P x → ¬P y → ¬g x y) : ¬Connected g s := by
  classical
  intro h; apply hpb
  apply reachClosed (h a ha b hb) P hpa
  intro x y hx mx my e
  apply Classical.byContradiction; intro hn; exact hcut x y mx my hx hn e

theorem reachTransition {g : Rel V} {s : List V} {a b : V}
    (h : Reach g s a b) (P : V → Prop) (ha : ¬P a) (hb : P b) :
    ∃ x y, Reach g s a x ∧ Reach g s a y ∧ ¬P x ∧ P y ∧ g x y := by
  classical
  induction h with
  | refl _ => exact False.elim (ha hb)
  | @step b c h hc e ih =>
    by_cases hpb : P b
    · exact ih hpb
    · exact ⟨b,c,h,Reach.step h hc e,hpb,hb,e⟩

-- If the augmented graph is connected, every old component touches the new vertex.
theorem componentTouches {g : Rel V} (hs : Sym g) {v : V} {t : List V}
    (hv : v ∉ t) (hconn : Connected g (v :: t)) {x : V} (hx : x ∈ t) :
    ∃ y, Reach g t x y ∧ g v y := by
  classical
  apply Classical.byContradiction; intro hnone
  have hr := hconn x (by simp [hx]) v (by simp)
  have hvreach : Reach g t x v := by
    apply reachClosed hr (fun y => Reach g t x y) (Reach.refl hx)
    intro a b ha _ hb e
    rcases List.mem_cons.mp hb with rfl | hb'
    · exact False.elim (hnone ⟨a,ha,(hs a _).mp e⟩)
    · exact Reach.step ha hb' e
  exact hv (reachMem hvreach).2

-- A disconnected deletion and a connected augmentation force a P4 unless the
-- augmented vertex is universal. This avoids any spanning-tree prerequisite.
theorem disconnectedDeletion {g : Rel V} (hs : Sym g) (hl : NoLoop g)
    {v : V} {t : List V} (hv : v ∉ t) (hp : P4Free g (v :: t))
    (hconn : Connected g (v :: t)) (hdisc : ¬Connected g t) :
    ¬Connected (co g) (v :: t) := by
  classical
  intro hc
  have hnotall : ∃ b ∈ t, ¬g v b := by
    apply Classical.byContradiction; intro hn
    have hall : ∀ b ∈ t, g v b := by
      intro b hb; apply Classical.byContradiction; intro he; exact hn ⟨b,hb,he⟩
    have htne : ∃ b, b ∈ t := by
      apply Classical.byContradiction; intro h; apply hdisc; intro a ha b hb; exact False.elim (h ⟨a,ha⟩)
    rcases htne with ⟨b,hb⟩
    have hcut : ¬Connected (co g) (v :: t) := by
      apply disconnectedCut (a := v) (b := b) (P := fun x => x = v)
      · simp
      · simp [hb]
      · rfl
      · intro he; subst b; exact hv hb
      · intro x y _ my hx hy hco
        subst x
        rcases List.mem_cons.mp my with he | my'
        · exact hy he
        · exact hco.2 (hall y my')
    exact hcut hc
  rcases hnotall with ⟨b,hb,hvb⟩
  have hother : ∃ d ∈ t, ¬Reach g t b d := by
    apply Classical.byContradiction; intro hn
    apply hdisc; intro a ha c hcm
    have hall : ∀ y ∈ t, Reach g t b y := by
      intro y hy; apply Classical.byContradiction; intro hr; exact hn ⟨y,hy,hr⟩
    exact reachTrans (reachSym hs (hall a ha)) (hall c hcm)
  rcases hother with ⟨d,hd,hbd⟩
  rcases componentTouches hs hv hconn hb with ⟨a0,hba0,hva0⟩
  rcases reachTransition hba0 (g v) hvb hva0 with ⟨x,y,hbx,hby,hvx,hvy,hxy⟩
  rcases componentTouches hs hv hconn hd with ⟨c,hdc,hvc⟩
  have mx := (reachMem hbx).2
  have my := (reachMem hby).2
  have mc := (reachMem hdc).2
  have hbc : ¬Reach g t b c := fun h => hbd (reachTrans h (reachSym hs hdc))
  have hxc : ¬g x c := fun h => hbc (Reach.step hbx mc h)
  have hyc : ¬g y c := fun h => hbc (Reach.step hby mc h)
  have nxy : x ≠ y := by intro h; subst y; exact hl x hxy
  have nxv : x ≠ v := fun h => hv (h ▸ mx)
  have nyv : y ≠ v := fun h => hv (h ▸ my)
  have nvc : v ≠ c := fun h => hv (h.symm ▸ mc)
  have nxc : x ≠ c := fun h => hbc (h ▸ hbx)
  have nyc : y ≠ c := fun h => hbc (h ▸ hby)
  exact hp x y v c (by simp [mx]) (by simp [my]) (by simp) (by simp [mc])
    ⟨nxy,nxv,nxc,nyv,nyc,nvc⟩ hxy ((hs v y).mp hvy) hvc
    (fun h => hvx ((hs x v).mp h)) hxc hyc

-- An elementary finite cograph decomposition, derived rather than assumed.
theorem cographDecomp (g : Rel V) (hs : Sym g) (hl : NoLoop g) (s : List V)
    (hn : s.Nodup) (hp : P4Free g s) (hsize : 2 ≤ s.length) :
    ¬Connected g s ∨ ¬Connected (co g) s := by
  classical
  induction s generalizing g with
  | nil => simp at hsize
  | cons v t ih =>
    have hv : v ∉ t := (List.nodup_cons.mp hn).1
    have ht : t.Nodup := (List.nodup_cons.mp hn).2
    by_cases hgt : Connected g (v :: t)
    · right
      cases t with
      | nil => simp at hsize
      | cons a t' =>
        cases t' with
        | nil =>
          have hga : g v a := by
            rcases componentTouches hs hv hgt (x := a) (by simp) with ⟨y,hy,hvy⟩
            have : y = a := by simpa using (reachMem hy).2
            simpa [this] using hvy
          apply disconnectedCut (a := v) (b := a) (P := fun x => x = v)
          · simp
          · simp
          · rfl
          · intro he; subst a; exact hv (by simp)
          · intro x y _ hy hx hny e
            subst x; simp at hy; rcases hy with he | he
            · exact hny he
            · subst y; exact e.2 hga
        | cons b r =>
          have hpt : P4Free g (a :: b :: r) := p4Mono hp (fun x hx => by simp [hx])
          have hdec := ih g hs hl ht hpt (by simp)
          rcases hdec with hd | hd
          · exact disconnectedDeletion hs hl hv hp hgt hd
          · intro hco
            have hcontra := disconnectedDeletion (coSym hs) (coNoLoop g) hv (coP4 hs hp) hco hd
            rw [coCo hl] at hcontra
            exact hcontra hgt
    · exact Or.inl hgt

-- Every connected pair of vertices of a P4-free graph has distance at most two.
theorem shortReach {g : Rel V} (_hs : Sym g) (hl : NoLoop g) {s : List V} (hp : P4Free g s)
    {a b : V} (h : Reach g s a b) : a = b ∨ g a b ∨ ∃ c ∈ s, g a c ∧ g c b := by
  classical
  induction h with
  | refl _ => exact Or.inl rfl
  | @step b d h md e ih =>
    by_cases nad : a = d
    · exact Or.inl nad
    by_cases ead : g a d
    · exact Or.inr (Or.inl ead)
    rcases ih with he | he | ⟨c,mc,eac,ecb⟩
    · subst b; exact False.elim (ead e)
    · exact Or.inr (Or.inr ⟨b,(reachMem h).2,he,e⟩)
    · by_cases ecd : g c d
      · exact Or.inr (Or.inr ⟨c,mc,eac,ecd⟩)
      · by_cases eab : g a b
        · exact Or.inr (Or.inr ⟨b,(reachMem h).2,eab,e⟩)
        · have nac : a ≠ c := by intro he; subst c; exact hl a eac
          have nab : a ≠ b := by intro he; subst b; exact ead e
          have ncb : c ≠ b := by intro he; subst b; exact hl c ecb
          have ncd : c ≠ d := by intro he; subst d; exact ead eac
          have nbd : b ≠ d := by intro he; subst d; exact hl b e
          exact False.elim (hp a c b d (reachMem h).1 mc (reachMem h).2 md
            ⟨nac,nab,nad,ncb,ncd,nbd⟩ eac ecb e eab ead ecd)


-- Literal 3-uniform, simple hypergraph semantics, on pairwise distinct vertices.
def Sym3 (H : Hyp V) : Prop :=
  (∀ a b c, H a b c ↔ H b a c) ∧ (∀ a b c, H a b c ↔ H a c b)

noncomputable def bit (p : Prop) : Nat := @ite Nat p (Classical.propDecidable p) 1 0

theorem bit_true {p : Prop} (hp : p) : bit p = 1 := by
  unfold bit; rw [ite_eq_left hp]
theorem bit_false {p : Prop} (hp : ¬p) : bit p = 0 := by
  unfold bit; rw [ite_eq_right hp]
theorem bit_le (p : Prop) : bit p ≤ 1 := by
  classical
  by_cases hp : p
  · simp [bit_true hp]
  · simp [bit_false hp]
theorem bit_complement (p : Prop) : bit (¬p) + bit p = 1 := by
  classical
  by_cases hp : p
  · rw [bit_false (not_not_intro hp), bit_true hp]
  · rw [bit_true hp, bit_false hp]

-- Every old four-set has other than two triples of color 1.
def D2Free (H : Hyp V) (s : List V) : Prop :=
  ∀ a b c d, a ∈ s → b ∈ s → c ∈ s → d ∈ s → Dist4 a b c d →
  bit (H a b c) + bit (H a b d) + bit (H a c d) + bit (H b c d) ≠ 2

def GoodLink (H : Hyp V) (s : List V) (L : Rel V) : Prop :=
  ∀ a b c, a ∈ s → b ∈ s → c ∈ s → Dist3 a b c →
  bit (H a b c) + bit (L a b) + bit (L a c) + bit (L b c) ≠ 2

def Witness (H : Hyp V) (L : Rel V) (x y z : V) : Prop :=
  bit (L x y) + bit (L x z) + bit (L y z) = 1 + bit (H x y z)

def notH (H : Hyp V) : Hyp V := fun a b c => ¬H a b c

theorem notHSym {H : Hyp V} (hs : Sym3 H) : Sym3 (notH H) := by
  constructor
  · intro a b c; exact not_congr (hs.1 a b c)
  · intro a b c; exact not_congr (hs.2 a b c)

theorem d2Mono {H : Hyp V} {s t : List V} (h : D2Free H s)
    (ht : ∀ a ∈ t, a ∈ s) : D2Free H t := by
  intro a b c d ha hb hc hd hdist
  exact h a b c d (ht a ha) (ht b hb) (ht c hc) (ht d hd) hdist

theorem d2Complement {H : Hyp V} {s : List V} (h : D2Free H s) : D2Free (notH H) s := by
  intro a b c d ha hb hc hd hd4 hsum
  have h0 := h a b c d ha hb hc hd hd4
  have p := bit_complement (H a b c)
  have q := bit_complement (H a b d)
  have r := bit_complement (H a c d)
  have t := bit_complement (H b c d)
  unfold notH at hsum
  omega

def link (H : Hyp V) (z : V) : Rel V := fun a b => a ≠ b ∧ H z a b

theorem linkSym {H : Hyp V} (hs : Sym3 H) (z : V) : Sym (link H z) := by
  intro a b; unfold link; exact and_congr ne_comm (hs.2 z a b)
theorem linkNoLoop (H : Hyp V) (z : V) : NoLoop (link H z) := fun _ h => h.1 rfl

theorem linkNotH (H : Hyp V) (z : V) : link (notH H) z = co (link H z) := by
  classical
  funext a b; apply propext
  by_cases he : a = b
  · simp [link,co,he]
  · simp [link,co,he,notH]

theorem linkP4Free {H : Hyp V} {s t : List V} {z : V} (hz : z ∈ s)
    (ht : ∀ a ∈ t, a ∈ s ∧ a ≠ z) (hf : D2Free H s) : P4Free (link H z) t := by
  classical
  intro a b c d ma mb mc md hd hab hbc hcd hac had hbd
  rcases hd with ⟨nab,nac,nad,nbc,nbd,ncd⟩
  have nHac : ¬H z a c := fun e => hac ⟨nac,e⟩
  have nHad : ¬H z a d := fun e => had ⟨nad,e⟩
  have nHbd : ¬H z b d := fun e => hbd ⟨nbd,e⟩
  have h1 := hf z a b c hz (ht a ma).1 (ht b mb).1 (ht c mc).1
    ⟨Ne.symm (ht a ma).2,Ne.symm (ht b mb).2,Ne.symm (ht c mc).2,nab,nac,nbc⟩
  have h2 := hf z a b d hz (ht a ma).1 (ht b mb).1 (ht d md).1
    ⟨Ne.symm (ht a ma).2,Ne.symm (ht b mb).2,Ne.symm (ht d md).2,nab,nad,nbd⟩
  have h3 := hf z a c d hz (ht a ma).1 (ht c mc).1 (ht d md).1
    ⟨Ne.symm (ht a ma).2,Ne.symm (ht c mc).2,Ne.symm (ht d md).2,nac,nad,ncd⟩
  have h4 := hf z b c d hz (ht b mb).1 (ht c mc).1 (ht d md).1
    ⟨Ne.symm (ht b mb).2,Ne.symm (ht c mc).2,Ne.symm (ht d md).2,nbc,nbd,ncd⟩
  rw [bit_true hab.2,bit_false nHac,bit_true hbc.2] at h1
  rw [bit_true hab.2,bit_false nHad,bit_false nHbd] at h2
  rw [bit_false nHac,bit_false nHad,bit_true hcd.2] at h3
  rw [bit_true hbc.2,bit_false nHbd,bit_true hcd.2] at h4
  have h0 := hf a b c d (ht a ma).1 (ht b mb).1 (ht c mc).1 (ht d md).1
    ⟨nab,nac,nad,nbc,nbd,ncd⟩
  have b1 := bit_le (H a b c)
  have b2 := bit_le (H a b d)
  have b3 := bit_le (H a c d)
  have b4 := bit_le (H b c d)
  omega

-- A component together with the link vertex forms a 2-in-1-out edge-closed block.
def Block (H : Hyp V) (t : List V) (z x a : V) : Prop :=
  a = z ∨ Reach (link H z) t x a

theorem noCross {H : Hyp V} {t : List V} {z x a b : V}
    (ha : Reach (link H z) t x a) (mb : b ∈ t)
    (hb : ¬Reach (link H z) t x b) : ¬link H z a b :=
  fun e => hb (Reach.step ha mb e)

theorem closedAdjacent {H : Hyp V} {s t : List V} {z x a b c : V}
    (_hs : Sym3 H) (hf : D2Free H s) (hz : z ∈ s)
    (ht : ∀ a, a ∈ t ↔ a ∈ s ∧ a ≠ z)
    (ha : Reach (link H z) t x a) (hb : Reach (link H z) t x b)
    (mc : c ∈ s) (hc : ¬Block H t z x c) (hab : link H z a b) : ¬H a b c := by
  have ma := (ht a).mp (reachMem ha).2
  have mb := (ht b).mp (reachMem hb).2
  have nc : c ≠ z := fun e => hc (Or.inl e)
  have mr := (ht c).mpr ⟨mc,nc⟩
  have nac : a ≠ c := fun e => hc (Or.inr (e ▸ ha))
  have nbc : b ≠ c := fun e => hc (Or.inr (e ▸ hb))
  have eac : ¬H z a c := fun e => noCross ha mr (fun h => hc (Or.inr h)) ⟨nac,e⟩
  have ebc : ¬H z b c := fun e => noCross hb mr (fun h => hc (Or.inr h)) ⟨nbc,e⟩
  have h := hf z a b c hz ma.1 mb.1 mc ⟨Ne.symm ma.2,Ne.symm mb.2,Ne.symm nc,hab.1,nac,nbc⟩
  intro e
  rw [bit_true hab.2,bit_false eac,bit_false ebc,bit_true e] at h
  exact h rfl

theorem edgeClosed {H : Hyp V} {s t : List V} {z x a b c : V}
    (hs : Sym3 H) (hf : D2Free H s) (hz : z ∈ s)
    (ht : ∀ a, a ∈ t ↔ a ∈ s ∧ a ≠ z)
    (ma : a ∈ s) (mb : b ∈ s) (mc : c ∈ s) (hd : Dist3 a b c)
    (ha : Block H t z x a) (hb : Block H t z x b) (hc : ¬Block H t z x c) : ¬H a b c := by
  classical
  rcases hd with ⟨nab,nac,nbc⟩
  have nc : c ≠ z := fun e => hc (Or.inl e)
  have mr := (ht c).mpr ⟨mc,nc⟩
  rcases ha with rfl | ha
  · rcases hb with rfl | hb
    · exact False.elim (nab rfl)
    · intro e; exact noCross hb mr (fun h => hc (Or.inr h)) ⟨nbc,e⟩
  rcases hb with rfl | hb
  · intro e; exact noCross ha mr (fun h => hc (Or.inr h)) ⟨nac,(hs.1 a b c).mp e⟩
  by_cases hab : link H z a b
  · exact closedAdjacent hs hf hz ht ha hb mc hc hab
  have hreach := reachTrans (reachSym (linkSym hs z) ha) hb
  have hp := linkP4Free hz (fun v hv => (ht v).mp hv) hf
  rcases shortReach (linkSym hs z) (linkNoLoop H z) hp hreach with e | e | ⟨d,md,ead,edb⟩
  · exact False.elim (nab e)
  · exact False.elim (hab e)
  have hdreach := Reach.step ha md ead
  have eda : link H z d a := (linkSym hs z d a).mpr ead
  have ebd : link H z b d := (linkSym hs z b d).mpr edb
  have edc : d ≠ c := fun e => hc (Or.inr (e ▸ hdreach))
  have zne_a := ((ht a).mp (reachMem ha).2).2
  have zne_b := ((ht b).mp (reachMem hb).2).2
  have zne_d := ((ht d).mp md).2
  have nHab : ¬H z a b := fun e => hab ⟨nab,e⟩
  have h1 := hf z a b d hz ma mb ((ht d).mp md).1
    ⟨Ne.symm zne_a,Ne.symm zne_b,Ne.symm zne_d,nab,ead.1,ebd.1⟩
  rw [bit_false nHab,bit_true ead.2,bit_true ebd.2] at h1
  have hc1 := closedAdjacent hs hf hz ht ha hdreach mc hc ead
  have hc2 := closedAdjacent hs hf hz ht hb hdreach mc hc ebd
  have h2 := hf a b d c ma mb ((ht d).mp md).1 mc ⟨nab,ead.1,nac,ebd.1,nbc,edc⟩
  intro e
  rw [bit_true e,bit_false hc1,bit_false hc2] at h2
  have hle := bit_le (H a b d)
  omega


def restrictLink (P : V → Prop) (L : Rel V) : Rel V := fun a b => P a ∧ P b ∧ L a b

theorem restrictSym {P : V → Prop} {L : Rel V} (hs : Sym L) : Sym (restrictLink P L) := by
  intro a b; unfold restrictLink; rw [hs a b]; constructor <;> intro h <;> exact ⟨h.2.1,h.1,h.2.2⟩
theorem restrictNoLoop {P : V → Prop} {L : Rel V} (hl : NoLoop L) : NoLoop (restrictLink P L) :=
  fun a h => hl a h.2.2

theorem restrictGood {H : Hyp V} {s : List V} {P : V → Prop} {L : Rel V}
    (hs : Sym3 H)
    (hclosed : ∀ a b c, a ∈ s → b ∈ s → c ∈ s → Dist3 a b c → P a → P b → ¬P c → ¬H a b c)
    (hgood : ∀ a b c, a ∈ s → b ∈ s → c ∈ s → Dist3 a b c → P a → P b → P c →
      bit (H a b c) + bit (L a b) + bit (L a c) + bit (L b c) ≠ 2) :
    GoodLink H s (restrictLink P L) := by
  classical
  intro a b c ma mb mc hd
  rcases hd with ⟨nab,nac,nbc⟩
  have hle := bit_le (H a b c)
  by_cases pa : P a <;> by_cases pb : P b <;> by_cases pc : P c
  · intro hn
    have h := hgood a b c ma mb mc ⟨nab,nac,nbc⟩ pa pb pc
    simp [restrictLink,pa,pb,pc] at hn
    exact h hn
  · have h := bit_false (hclosed a b c ma mb mc ⟨nab,nac,nbc⟩ pa pb pc)
    have h0 := bit_le (restrictLink P L a b)
    have h1 : ¬restrictLink P L a c := fun h => pc h.2.1
    have h2 : ¬restrictLink P L b c := fun h => pc h.2.1
    rw [h,bit_false h1,bit_false h2]; omega
  · have h := bit_false (fun e => hclosed a c b ma mc mb ⟨nac,nab,Ne.symm nbc⟩ pa pc pb ((hs.2 a b c).mp e))
    have h0 := bit_le (restrictLink P L a c)
    have h1 : ¬restrictLink P L a b := fun h => pb h.2.1
    have h2 : ¬restrictLink P L b c := fun h => pb h.1
    rw [h,bit_false h1,bit_false h2]; omega
  · have h1 : ¬restrictLink P L a b := fun h => pb h.2.1
    have h2 : ¬restrictLink P L a c := fun h => pc h.2.1
    have h3 : ¬restrictLink P L b c := fun h => pb h.1
    rw [bit_false h1,bit_false h2,bit_false h3]; omega
  · have h := bit_false (fun e => hclosed b c a mb mc ma ⟨nbc,Ne.symm nab,Ne.symm nac⟩ pb pc pa
        ((hs.2 b a c).mp ((hs.1 a b c).mp e)))
    have h0 := bit_le (restrictLink P L b c)
    have h1 : ¬restrictLink P L a b := fun h => pa h.1
    have h2 : ¬restrictLink P L a c := fun h => pa h.1
    rw [h,bit_false h1,bit_false h2]; omega
  · have h1 : ¬restrictLink P L a b := fun h => pa h.1
    have h2 : ¬restrictLink P L a c := fun h => pa h.1
    have h3 : ¬restrictLink P L b c := fun h => pc h.2.1
    rw [bit_false h1,bit_false h2,bit_false h3]; omega
  · have h1 : ¬restrictLink P L a b := fun h => pa h.1
    have h2 : ¬restrictLink P L a c := fun h => pa h.1
    have h3 : ¬restrictLink P L b c := fun h => pb h.1
    rw [bit_false h1,bit_false h2,bit_false h3]; omega
  · have h1 : ¬restrictLink P L a b := fun h => pa h.1
    have h2 : ¬restrictLink P L a c := fun h => pa h.1
    have h3 : ¬restrictLink P L b c := fun h => pb h.1
    rw [bit_false h1,bit_false h2,bit_false h3]; omega

theorem bit_co {L : Rel V} {a b : V} (h : a ≠ b) : bit (co L a b) + bit (L a b) = 1 := by
  classical
  have he : co L a b = ¬L a b := propext (by simp [co,h])
  rw [he]; exact bit_complement _

theorem goodComplement {H : Hyp V} {s : List V} {L : Rel V}
    (hg : GoodLink (notH H) s L) : GoodLink H s (co L) := by
  intro a b c ma mb mc hd hsum
  have h := hg a b c ma mb mc hd
  unfold notH at h
  have p := bit_complement (H a b c)
  have q := bit_co (L := L) hd.1
  have r := bit_co (L := L) hd.2.1
  have t := bit_co (L := L) hd.2.2
  omega

theorem witnessComplement {H : Hyp V} {L : Rel V} {x y z : V}
    (hd : Dist3 x y z) (hw : Witness (notH H) L x y z) : Witness H (co L) x y z := by
  unfold Witness notH at hw
  unfold Witness
  have p := bit_complement (H x y z)
  have q := bit_co (L := L) hd.1
  have r := bit_co (L := L) hd.2.1
  have t := bit_co (L := L) hd.2.2
  omega

-- Elementary finite-carrier operations; no finset library required.
theorem filterNodup {s : List V} {p : V → Bool} (h : s.Nodup) : (s.filter p).Nodup :=
  List.Sublist.nodup List.filter_sublist h

theorem filterShorter {s : List V} {p : V → Bool} {a : V} (ha : a ∈ s) (hp : p a = false) :
    (s.filter p).length < s.length := by
  have hsub : (s.filter p).Sublist s := List.filter_sublist
  have hle := hsub.length_le
  by_cases he : (s.filter p).length = s.length
  · have heq := hsub.eq_of_length he
    have hm : a ∈ s.filter p := by rw [heq]; exact ha
    have htrue := (List.mem_filter.mp hm).2
    simp [hp] at htrue
  · omega

theorem lengthTwo {s : List V} {x y : V} (hx : x ∈ s) (hy : y ∈ s) (hn : x ≠ y) : 2 ≤ s.length := by
  cases s with
  | nil => simp at hx
  | cons a t =>
    cases t with
    | nil => simp at hx hy; exact False.elim (hn (hx.trans hy.symm))
    | cons b r => simp

-- The inductive step in the orientation with a disconnected link.
theorem disconnectedFix {H : Hyp V} {s t : List V} {x y z : V}
    (hs : Sym3 H) (hn : s.Nodup) (hf : D2Free H s)
    (mx : x ∈ s) (my : y ∈ s) (mz : z ∈ s) (hd : Dist3 x y z)
    (ht : ∀ a, a ∈ t ↔ a ∈ s ∧ a ≠ z)
    (hdisc : ¬Connected (link H z) t)
    (ih : ∀ r : List V, r.length < s.length → r.Nodup → D2Free H r → x ∈ r → y ∈ r → z ∈ r →
      ∃ L : Rel V, Sym L ∧ NoLoop L ∧ GoodLink H r L ∧ Witness H L x y z) :
    ∃ L : Rel V, Sym L ∧ NoLoop L ∧ GoodLink H s L ∧ Witness H L x y z := by
  classical
  let P := Block H t z x
  have hx : x ∈ t := (ht x).mpr ⟨mx,hd.2.1⟩
  have px : P x := Or.inr (Reach.refl hx)
  have pz : P z := Or.inl rfl
  have hc : ∀ a b c, a ∈ s → b ∈ s → c ∈ s → Dist3 a b c → P a → P b → ¬P c → ¬H a b c := by
    intro a b c ma mb mc hd pa pb pc
    exact edgeClosed hs hf mz ht ma mb mc hd pa pb pc
  by_cases py : P y
  · have hout : ∃ a ∈ t, ¬Reach (link H z) t x a := by
      apply Classical.byContradiction; intro hnone
      apply hdisc; intro a ma b mb
      have hr : ∀ c ∈ t, Reach (link H z) t x c := by
        intro c mc; apply Classical.byContradiction; intro hneg; exact hnone ⟨c,mc,hneg⟩
      exact reachTrans (reachSym (linkSym hs z) (hr a ma)) (hr b mb)
    rcases hout with ⟨a,ma,hneg⟩
    have hna : ¬P a := fun h => h.elim ((ht a).mp ma).2 hneg
    let r := s.filter (fun v => decide (P v))
    have hm : ∀ v, v ∈ r ↔ v ∈ s ∧ P v := by intro v; simp [r]
    have hlt : r.length < s.length := filterShorter ((ht a).mp ma).1 (by simp [hna])
    rcases ih r hlt (filterNodup hn) (d2Mono hf (fun v hv => ((hm v).mp hv).1))
      ((hm x).mpr ⟨mx,px⟩) ((hm y).mpr ⟨my,py⟩) ((hm z).mpr ⟨mz,pz⟩) with ⟨L,sl,nl,gl,wl⟩
    refine ⟨restrictLink P L,restrictSym sl,restrictNoLoop nl,restrictGood hs hc ?_,?_⟩
    · intro a b c ma mb mc hd pa pb pc
      exact gl a b c ((hm a).mpr ⟨ma,pa⟩) ((hm b).mpr ⟨mb,pb⟩) ((hm c).mpr ⟨mc,pc⟩) hd
    · unfold Witness at *; simpa [restrictLink,px,py,pz] using wl
  · let L : Rel V := fun a b => a ≠ b
    have sl : Sym L := fun a b => ne_comm
    have nl : NoLoop L := fun _ h => h rfl
    refine ⟨restrictLink P L,restrictSym sl,restrictNoLoop nl,restrictGood hs hc ?_,?_⟩
    · intro a b c _ _ _ hd _ _ _
      have p := bit_true (show L a b from hd.1)
      have q := bit_true (show L a c from hd.2.1)
      have r := bit_true (show L b c from hd.2.2)
      rw [p,q,r]; omega
    · have h0 : ¬H x y z := fun e => hc x z y mx mz my ⟨hd.2.1,hd.1,Ne.symm hd.2.2⟩ px pz py ((hs.2 x y z).mp e)
      have p : ¬restrictLink P L x y := fun h => py h.2.1
      have q : restrictLink P L x z := ⟨px,pz,hd.2.1⟩
      have r : ¬restrictLink P L y z := fun h => py h.1
      unfold Witness
      rw [bit_false p,bit_true q,bit_false r,bit_false h0]

-- Main theorem: every root triple in every finite D2-free hypergraph has a legal
-- one-point fixing extension, not merely a bounded-order computer census.
theorem finiteFix (H : Hyp V) (s : List V) (hs : Sym3 H) (hn : s.Nodup) (hf : D2Free H s)
    (x y z : V) (mx : x ∈ s) (my : y ∈ s) (mz : z ∈ s) (hd : Dist3 x y z) :
    ∃ L : Rel V, Sym L ∧ NoLoop L ∧ GoodLink H s L ∧ Witness H L x y z := by
  classical
  have aux : ∀ n : Nat, ∀ (H : Hyp V) (s : List V), Sym3 H → s.Nodup → D2Free H s →
      x ∈ s → y ∈ s → z ∈ s → s.length = n →
      ∃ L : Rel V, Sym L ∧ NoLoop L ∧ GoodLink H s L ∧ Witness H L x y z := by
    intro n
    induction n using Nat.strongRecOn with
    | ind n ih =>
      intro H s hs hn hf mx my mz he
      let t := s.filter (fun a => decide (a ≠ z))
      have ht : ∀ a, a ∈ t ↔ a ∈ s ∧ a ≠ z := by intro a; simp [t]
      have hp := linkP4Free mz (fun a ha => (ht a).mp ha) hf
      have hsize := lengthTwo ((ht x).mpr ⟨mx,hd.2.1⟩) ((ht y).mpr ⟨my,hd.2.2⟩) hd.1
      rcases cographDecomp (link H z) (linkSym hs z) (linkNoLoop H z) t (filterNodup hn) hp hsize with hdisc | hdisc
      · apply disconnectedFix hs hn hf mx my mz hd ht hdisc
        intro r hlt hnr hfr mxr myr mzr
        exact ih r.length (by omega) H r hs hnr hfr mxr myr mzr rfl
      · rw [←linkNotH] at hdisc
        rcases disconnectedFix (notHSym hs) hn (d2Complement hf) mx my mz hd ht hdisc
          (fun r hlt hnr hfr mxr myr mzr => ih r.length (by omega) (notH H) r (notHSym hs) hnr hfr mxr myr mzr rfl) with ⟨L,sl,nl,gl,wl⟩
        exact ⟨co L,coSym sl,coNoLoop L,goodComplement gl,witnessComplement hd wl⟩
  exact aux s.length H s hs hn hf mx my mz rfl

-- The witness condition is exactly creation of a two-edge four-set on toggling
-- the old root triple, not a surrogate degree or counting claim.
theorem witnessAfterFlip {H : Hyp V} {L : Rel V} {x y z : V} (hw : Witness H L x y z) :
    bit (¬H x y z) + bit (L x y) + bit (L x z) + bit (L y z) = 2 := by
  unfold Witness at hw
  have h := bit_complement (H x y z)
  omega

#print axioms cographDecomp
#print axioms shortReach
#print axioms linkP4Free
#print axioms edgeClosed
#print axioms restrictGood
#print axioms disconnectedFix
#print axioms finiteFix
#print axioms witnessAfterFlip
end D2Extension8
