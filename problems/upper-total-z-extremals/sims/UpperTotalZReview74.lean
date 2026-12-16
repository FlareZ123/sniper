import Std

/-! Independent formal core for the upper-total/Z-Grundy equality review.
Coverage and allowed footprints are kept distinct.  No finite-field,
graph-library, or imported axiom assumptions are used. -/

namespace UpperZReview74

variable {R W : Type} (cov allow : R → W → Prop)

def Legal : List (R × W) → Prop
  | [] => True
  | (r,w)::xs => allow r w ∧
      (∀ p ∈ xs, ¬ cov r p.2) ∧ Legal xs

def Witnesses (xs : List (R × W)) (w : W) : Prop :=
  ∃ p ∈ xs, p.2 = w

def Stopping (s : W → Prop) : Prop :=
  (∃ w, s w) ∧ ∀ r w, s w → allow r w →
    ∃ v, s v ∧ v ≠ w ∧ cov r v

def HasStop (ws : List W) : Prop :=
  ∃ s : W → Prop, Stopping cov allow s ∧ ∀ w, s w → w ∈ ws

theorem legal_cons (r : R) (w : W) (xs : List (R × W)) :
    Legal cov allow ((r,w)::xs) ↔
      allow r w ∧ (∀ p ∈ xs, ¬ cov r p.2) ∧ Legal cov allow xs := Iff.rfl

theorem legal_witness_nodup (ha : ∀ r w, allow r w → cov r w)
    (xs : List (R × W)) (h : Legal cov allow xs) :
    (xs.map Prod.snd).Nodup := by
  induction xs with
  | nil => simp
  | cons p xs ih =>
    obtain ⟨r,w⟩ := p
    have hh := (legal_cons cov allow r w xs).mp h
    simp only [List.map_cons, List.nodup_cons]
    refine ⟨?_, ih hh.2.2⟩
    intro hm
    obtain ⟨q,hq,heq⟩ := List.mem_map.mp hm
    exact hh.2.1 q hq (heq ▸ ha r w hh.1)

theorem legal_mem_allowed (xs : List (R × W)) (h : Legal cov allow xs)
    (q : R × W) (hm : q ∈ xs) : allow q.1 q.2 := by
  induction xs with
  | nil => simp at hm
  | cons a xs ih =>
    obtain ⟨r,w⟩ := a
    have hh := (legal_cons cov allow r w xs).mp h
    rcases List.mem_cons.mp hm with hm | hm
    · subst q; exact hh.1
    · exact ih hh.2.2 hm

theorem legal_rows_nodup (ha : ∀ r w, allow r w → cov r w)
    (xs : List (R × W)) (h : Legal cov allow xs) :
    (xs.map Prod.fst).Nodup := by
  induction xs with
  | nil => simp
  | cons p xs ih =>
    obtain ⟨r,w⟩ := p
    have hh := (legal_cons cov allow r w xs).mp h
    simp only [List.map_cons, List.nodup_cons]
    refine ⟨?_, ih hh.2.2⟩
    intro hm
    obtain ⟨q,hq,heq⟩ := List.mem_map.mp hm
    have hc := ha q.1 q.2 (legal_mem_allowed cov allow xs hh.2.2 q hq)
    rw [heq] at hc
    exact hh.2.1 q hq hc

-- A stop survives every legal deletion.  This proof is phrased on
-- arbitrary predicates rather than assuming a particular enumeration.
theorem legal_no_stop (xs : List (R × W)) (h : Legal cov allow xs)
    (s : W → Prop) (hs : Stopping cov allow s)
    (hsub : ∀ w, s w → Witnesses xs w) : False := by
  induction xs with
  | nil =>
    obtain ⟨w,hw⟩ := hs.1
    obtain ⟨p,hp,_⟩ := hsub w hw
    simp at hp
  | cons p xs ih =>
    obtain ⟨r,w⟩ := p
    have hh := (legal_cons cov allow r w xs).mp h
    have hn : ¬ s w := by
      intro hw
      obtain ⟨v,hv,hne,hcov⟩ := hs.2 r w hw hh.1
      obtain ⟨q,hq,heq⟩ := hsub v hv
      rcases List.mem_cons.mp hq with hq | hq
      · subst q; exact hne heq.symm
      · exact hh.2.1 q hq (heq.symm ▸ hcov)
    apply ih hh.2.2
    intro v hv
    obtain ⟨q,hq,heq⟩ := hsub v hv
    rcases List.mem_cons.mp hq with hq | hq
    · subst q
      change w = v at heq
      subst v
      exact False.elim (hn hv)
    · exact ⟨q,hq,heq⟩

theorem no_stop_has_first [DecidableEq W] (ws : List W)
    (hn : ws ≠ []) (hs : ¬ HasStop cov allow ws) :
    ∃ r w, w ∈ ws ∧ allow r w ∧
      ∀ v ∈ ws, v ≠ w → ¬ cov r v := by
  classical
  apply Classical.byContradiction
  intro h
  apply hs
  refine ⟨fun w => w ∈ ws, ?_, fun _ hw => hw⟩
  refine ⟨?_, ?_⟩
  · cases ws with
    | nil => exact False.elim (hn rfl)
    | cons w ws => exact ⟨w, by simp⟩
  · intro r w hw ha
    apply Classical.byContradiction
    intro hh
    apply h
    exact ⟨r,w,hw,ha,fun v hv hne hc => hh ⟨v,hv,hne,hc⟩⟩

theorem no_stop_legal [DecidableEq W]
    (ws : List W) (hn : ws.Nodup) (hs : ¬ HasStop cov allow ws) :
    ∃ xs : List (R × W), Legal cov allow xs ∧
      (∀ w, Witnesses xs w ↔ w ∈ ws) ∧ xs.length = ws.length := by
  induction hlen : ws.length using Nat.strongRecOn generalizing ws with
  | ind n ih =>
    by_cases hw : ws = []
    · subst ws
      exact ⟨[], trivial, by intro w; simp [Witnesses], hlen⟩
    · obtain ⟨r,w,hm,ha,hunique⟩ := no_stop_has_first cov allow ws hw hs
      let rest := ws.erase w
      have hrestlen : rest.length < n := by
        dsimp [rest]
        have hle := List.length_erase_of_mem hm
        have hp : 0 < ws.length := List.length_pos_iff.mpr hw
        omega
      have hnodup : rest.Nodup := hn.erase w
      have hreststop : ¬ HasStop cov allow rest := by
        rintro ⟨s,hst,hsub⟩
        exact hs ⟨s,hst,fun v hv => List.mem_of_mem_erase (hsub v hv)⟩
      obtain ⟨xs,hlegal,hmem,hlen'⟩ := ih rest.length hrestlen rest hnodup hreststop rfl
      refine ⟨(r,w)::xs, ?_, ?_, ?_⟩
      · apply (legal_cons cov allow r w xs).mpr
        refine ⟨ha, ?_, hlegal⟩
        intro q hq
        have hqrest : q.2 ∈ rest := (hmem q.2).mp ⟨q,hq,rfl⟩
        have hqmem := List.mem_of_mem_erase hqrest
        have hne : q.2 ≠ w := (hn.mem_erase_iff.mp hqrest).1
        exact hunique q.2 hqmem hne
      · intro v
        constructor
        · rintro ⟨q,hq,heq⟩
          rcases List.mem_cons.mp hq with hq | hq
          · subst q; exact heq ▸ hm
          · exact List.mem_of_mem_erase ((hmem v).mp ⟨q,hq,heq⟩)
        · intro hv
          by_cases h : v = w
          · subst v; exact ⟨(r,w),by simp,rfl⟩
          · have hv' : v ∈ rest := hn.mem_erase_iff.mpr ⟨h,hv⟩
            obtain ⟨q,hq,heq⟩ := (hmem v).mpr hv'
            exact ⟨q,List.mem_cons_of_mem _ hq,heq⟩
      · simp only [List.length_cons, hlen']
        dsimp [rest]
        have := List.length_erase_of_mem hm
        omega

theorem peeling_iff_no_stop [DecidableEq W]
    (ws : List W) (hn : ws.Nodup) :
    (∃ xs : List (R × W), Legal cov allow xs ∧
      (∀ w, Witnesses xs w ↔ w ∈ ws) ∧ xs.length = ws.length)
      ↔ ¬ HasStop cov allow ws := by
  constructor
  · rintro ⟨xs,hlegal,hmem,_⟩ ⟨s,hs,hsub⟩
    exact legal_no_stop cov allow xs hlegal s hs (fun w hw => (hmem w).mpr (hsub w hw))
  · exact no_stop_legal cov allow ws hn

-- Quotient invariance: every legal row/witness pair projects, every
-- allowed quotient pair lifts, and closed coverage factors exactly.
variable {V Q : Type} (oc oa : V → V → Prop) (qc qa : Q → Q → Prop) (f : V → Q)

theorem compress_legal
    (hc : ∀ u v, oc u v ↔ qc (f u) (f v))
    (ha : ∀ u v, oa u v → qa (f u) (f v))
    (xs : List (V × V)) (h : Legal oc oa xs) :
    Legal qc qa (xs.map (fun p => (f p.1, f p.2))) := by
  induction xs with
  | nil => trivial
  | cons p xs ih =>
    obtain ⟨u,v⟩ := p
    have hh := (legal_cons oc oa u v xs).mp h
    simp only [List.map_cons]
    refine (legal_cons qc qa (f u) (f v) _).mpr ⟨ha u v hh.1, ?_, ih hh.2.2⟩
    intro q hq hcov
    obtain ⟨p,hp,heq⟩ := List.mem_map.mp hq
    subst q
    exact hh.2.1 p hp ((hc u p.2).mpr hcov)

theorem lift_legal
    (hc : ∀ u v, oc u v ↔ qc (f u) (f v))
    (hl : ∀ r w, qa r w → ∃ u v, f u = r ∧ f v = w ∧ oa u v)
    (ys : List (Q × Q)) (h : Legal qc qa ys) :
    ∃ xs : List (V × V), Legal oc oa xs ∧
      xs.map (fun p => (f p.1, f p.2)) = ys := by
  induction ys with
  | nil => exact ⟨[],trivial,rfl⟩
  | cons p ys ih =>
    obtain ⟨r,w⟩ := p
    have hh := (legal_cons qc qa r w ys).mp h
    obtain ⟨u,v,hu,hv,ha⟩ := hl r w hh.1
    obtain ⟨xs,hxs,hm⟩ := ih hh.2.2
    refine ⟨(u,v)::xs, ?_, ?_⟩
    · refine (legal_cons oc oa u v xs).mpr ⟨ha, ?_, hxs⟩
      intro p hp hop
      have hmem : (f p.1,f p.2) ∈ ys := by
        rw [←hm]
        exact List.mem_map.mpr ⟨p,hp,rfl⟩
      have hcov := (hc u p.2).mp hop
      rw [hu] at hcov
      exact hh.2.1 _ hmem hcov
    · simp [hu,hv,hm]

theorem quotient_exact_lengths
    (hc : ∀ u v, oc u v ↔ qc (f u) (f v))
    (ha : ∀ u v, oa u v → qa (f u) (f v))
    (hl : ∀ r w, qa r w → ∃ u v, f u = r ∧ f v = w ∧ oa u v)
    (k : Nat) :
    (∃ xs : List (V × V), Legal oc oa xs ∧ xs.length = k) ↔
    (∃ ys : List (Q × Q), Legal qc qa ys ∧ ys.length = k) := by
  constructor
  · rintro ⟨xs,hxs,hlen⟩
    exact ⟨_,compress_legal oc oa qc qa f hc ha xs hxs,by simpa using hlen⟩
  · rintro ⟨ys,hys,hlen⟩
    obtain ⟨xs,hxs,hm⟩ := lift_legal oc oa qc qa f hc hl ys hys
    exact ⟨xs,hxs,by have := congrArg List.length hm; simpa [hlen] using this⟩

-- The mixed diagonal quotient from the theorem.
variable {T H : Type} (lab : H → T → Prop) (adj : H → H → Prop)

def MixCov : Sum T H → Sum T H → Prop
  | .inl i, .inl j => i = j
  | .inl i, .inr h => lab h i
  | .inr h, .inl i => lab h i
  | .inr h, .inr k => h = k ∨ adj h k

def MixAllow : Sum T H → Sum T H → Prop
  | .inl i, .inl j => i = j
  | .inl i, .inr h => lab h i
  | .inr h, .inl i => lab h i
  | .inr h, .inr k => adj h k

def MixSet (I : T → Prop) (C : H → Prop) : Sum T H → Prop
  | .inl i => I i
  | .inr h => C h

-- Conditions "not exactly one" are expressed by the second witness
-- property.  This avoids cardinality encodings or any bound on T,H.
def LocalStop (I : T → Prop) (C : H → Prop) : Prop :=
  ((∃ i, I i) ∨ ∃ h, C h) ∧
  (∀ i, I i → ∃ h, C h ∧ lab h i) ∧
  (∀ i, ¬ I i → ∀ h, C h → lab h i →
      ∃ k, C k ∧ k ≠ h ∧ lab k i) ∧
  (∀ h, ¬ C h → ∀ w, MixSet I C w → MixCov lab adj (.inr h) w →
      ∃ v, MixSet I C v ∧ v ≠ w ∧ MixCov lab adj (.inr h) v)

theorem mixed_stopping_iff
    (hirr : ∀ h, ¬ adj h h) (I : T → Prop) (C : H → Prop) :
    Stopping (MixCov lab adj) (MixAllow lab adj) (MixSet I C)
      ↔ LocalStop lab adj I C := by
  classical
  constructor
  · rintro ⟨hne,hstop⟩
    refine ⟨?_,?_,?_,?_⟩
    · obtain ⟨w,hw⟩ := hne
      cases w with
      | inl i => exact Or.inl ⟨i,hw⟩
      | inr h => exact Or.inr ⟨h,hw⟩
    · intro i hi
      obtain ⟨v,hv,hne,hcov⟩ := hstop (.inl i) (.inl i) hi rfl
      cases v with
      | inl j => exact False.elim (hne (congrArg Sum.inl hcov.symm))
      | inr h => exact ⟨h,hv,hcov⟩
    · intro i hni h hh hl
      obtain ⟨v,hv,hne,hcov⟩ := hstop (.inl i) (.inr h) hh hl
      cases v with
      | inl j =>
        change i = j at hcov
        subst j
        exact False.elim (hni hv)
      | inr k => exact ⟨k,hv,fun he => hne (congrArg Sum.inr he),hcov⟩
    · intro h hnc w hw hc
      have ha : MixAllow lab adj (.inr h) w := by
        cases w with
        | inl i => exact hc
        | inr k =>
          change h = k ∨ adj h k at hc
          rcases hc with he | ha
          · subst k; exact False.elim (hnc hw)
          · exact ha
      exact hstop (.inr h) w hw ha
  · rintro ⟨hne,h1,h2,h3⟩
    refine ⟨?_,?_⟩
    · rcases hne with ⟨i,hi⟩ | ⟨h,hh⟩
      · exact ⟨.inl i,hi⟩
      · exact ⟨.inr h,hh⟩
    · intro r w hw ha
      cases r with
      | inl i =>
        cases w with
        | inl j =>
          change i = j at ha
          subst j
          obtain ⟨h,hh,hl⟩ := h1 i hw
          exact ⟨.inr h,hh,by simp,hl⟩
        | inr h =>
          by_cases hi : I i
          · exact ⟨.inl i,hi,by simp,rfl⟩
          · obtain ⟨k,hk,hne,hl⟩ := h2 i hi h hw ha
            exact ⟨.inr k,hk,by simpa using hne,hl⟩
      | inr h =>
        by_cases hc : C h
        · have hne : Sum.inr h ≠ w := by
            intro he
            subst w
            exact hirr h ha
          exact ⟨.inr h,hc,hne,Or.inl rfl⟩
        · apply h3 h hc w hw
          cases w with
          | inl i => exact ha
          | inr k => exact Or.inr ha

-- Literal eight-vertex counterexample. Vertices 0..3 are the two
-- anticomplete K2s, 4,5 are a K2 in H, and 6,7 are its isolates.
def adj8 (u v : Fin 8) : Bool :=
  ((u.val < 4) != (v.val < 4)) ||
  (u.val < 4 && v.val < 4 && u.val / 2 == v.val / 2 && u != v) ||
  (u.val == 4 && v.val == 5) || (u.val == 5 && v.val == 4)

def tdExcept8 (m : Nat) (excluded : Option (Fin 8)) : Bool :=
  (List.finRange 8).all fun v => (List.finRange 8).any fun u =>
    m.testBit u.val && some u != excluded && adj8 u v

def minTD8 (m : Nat) : Bool :=
  tdExcept8 m none && (List.finRange 8).all fun u =>
    !m.testBit u.val || !tdExcept8 m (some u)

def size8 (m : Nat) : Nat :=
  ((List.finRange 8).filter fun u => m.testBit u.val).length

def step8 (prior : List (Fin 8)) (r : Fin 8) : Bool :=
  (List.finRange 8).any fun w => adj8 r w &&
    prior.all fun s => !(s == w || adj8 s w)

def rows8 (prior : List (Fin 8)) : List (Fin 8) → Bool
  | [] => true
  | r::rs => step8 prior r && rows8 (r::prior) rs

set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
theorem counterexample_upper_td : ∀ m : Fin 256,
    minTD8 m.val = true → size8 m.val ≤ 4 := by decide

theorem counterexample_td_witness : minTD8 15 = true ∧ size8 15 = 4 := by decide

set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
theorem counterexample_no_four : ∀ a b c d : Fin 8,
    rows8 [] [a,b,c,d] = false := by decide

theorem counterexample_three : rows8 [] [6,4,0] = true := by decide

#print axioms legal_witness_nodup
#print axioms legal_rows_nodup
#print axioms peeling_iff_no_stop
#print axioms quotient_exact_lengths
#print axioms mixed_stopping_iff
#print axioms counterexample_upper_td
#print axioms counterexample_td_witness
#print axioms counterexample_no_four
#print axioms counterexample_three

end UpperZReview74
