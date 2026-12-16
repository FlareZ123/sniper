import Std

/- Exact local equality core for source-free exterior-private domination.
   The analytic bridge: a minimum dominating set with exactly half external
   privates, maximizing internal domination, induces a perfect directed matching.
   Every predecessor swap of a nonprivate vertex stays in that class.
   This file proves the unique-predecessor/source-triangle conclusion from those
   explicit hypotheses, with the original singleton exterior trace predicate. -/
namespace PrivateEquality33

variable {V : Type} (arc : V → V → Prop)

def Dom (s : V → Prop) : Prop := ∀ v, s v ∨ ∃ u, s u ∧ arc u v

def External (s : V → Prop) (x : V) : Prop :=
  ∃ v, ¬ s v ∧ arc x v ∧ ∀ u, s u → arc u v → u = x

def Q (s : V → Prop) (x : V) : Prop := s x ∧ ¬ External arc s x

def P (s : V → Prop) (x : V) : Prop := s x ∧ External arc s x

def swap (s : V → Prop) (q y : V) : V → Prop := fun v => v = y ∨ (s v ∧ v ≠ q)

structure Good (s : V → Prop) : Prop where
  dom : Dom arc s
  edge : ∀ u v, s u → s v → arc u v → Q arc s u ∧ P arc s v
  out : ∀ q, Q arc s q → ∃ c, s c ∧ arc q c ∧ ∀ v, s v → arc q v → v = c
  inp : ∀ c, P arc s c → ∃ q, s q ∧ arc q c ∧ ∀ u, s u → arc u c → u = q

structure StableClass (ok : (V → Prop) → Prop) : Prop where
  good : ∀ s, ok s → Good arc s
  rot : ∀ s q y, ok s → Q arc s q → arc y q → ok (swap s q y)

theorem not_both {s : V → Prop} {x : V} (hq : Q arc s x) (hp : P arc s x) : False := hq.2 hp.2

theorem pred_outside {s : V → Prop} (hs : Good arc s) {q y : V}
    (hq : Q arc s q) (hyq : arc y q) : ¬ s y := by
  intro hy
  exact not_both arc hq (hs.edge y q hy hq.1 hyq).2

theorem retained {s : V → Prop} {q y u : V} (hu : s u) (hne : u ≠ q) : swap s q y u := Or.inr ⟨hu,hne⟩

theorem exterior_retained {s : V → Prop} (hs : Good arc s) {q y : V}
    (hq : Q arc s q) (hy : ¬ s y) : ∃ u, s u ∧ u ≠ q ∧ arc u y := by
  classical
  apply Classical.byContradiction
  intro hn
  have hex : External arc s q := by
    obtain ⟨u,hu,huy⟩ := (hs.dom y).resolve_left hy
    have eu : u = q := by
      apply Classical.byContradiction
      intro huq
      exact hn ⟨u,hu,huq,huy⟩
    refine ⟨y,hy,eu ▸ huy,?_⟩
    intro w hw hwy
    apply Classical.byContradiction
    intro hwq
    exact hn ⟨w,hw,hwq,hwy⟩
  exact hq.2 hex

-- A predecessor swap rotates the matching edge q -> c into c -> y.
theorem rotates_edge {ok : (V → Prop) → Prop} (hK : StableClass arc ok)
    {s : V → Prop} (hs : ok s) {q c y : V} (hq : Q arc s q)
    (hc : s c) (hqc : arc q c) (hyq : arc y q) :
    ok (swap s q y) ∧ Q arc (swap s q y) c ∧ P arc (swap s q y) y ∧ arc c y := by
  classical
  let t := swap s q y
  have gs := hK.good s hs
  have hy : ¬ s y := pred_outside arc gs hq hyq
  have ht : ok t := hK.rot s q y hs hq hyq
  have gt := hK.good t ht
  have hcp : P arc s c := (gs.edge q c hq.1 hc hqc).2
  have hcq : c ≠ q := by intro e; subst c; exact not_both arc hq hcp
  obtain ⟨u,hu,huq,huy⟩ := exterior_retained arc gs hq hy
  have hyt : t y := Or.inl rfl
  have hyp : P arc t y := (gt.edge u y (retained hu huq) hyt huy).2
  obtain ⟨w,hwt,hwy,_⟩ := gt.inp y hyp
  have hwq : Q arc t w := (gt.edge w y hwt hyt hwy).1
  have hwyne : w ≠ y := by intro e; subst w; exact not_both arc hwq hyp
  have hwOld : s w ∧ w ≠ q := by
    rcases hwt with e | h
    · exact False.elim (hwyne e)
    · exact h
  have hwp : P arc s w := by
    apply Classical.byContradiction
    intro hn
    have hwqOld : Q arc s w := ⟨hwOld.1,fun hp => hn ⟨hwOld.1,hp⟩⟩
    obtain ⟨d,hd,hwd,_⟩ := gs.out w hwqOld
    have hdp : P arc s d := (gs.edge w d hwOld.1 hd hwd).2
    have hdq : d ≠ q := by intro e; subst d; exact not_both arc hq hdp
    have hdt : t d := retained hd hdq
    obtain ⟨d',_,_,huniq⟩ := gt.out w hwq
    have e1 := huniq d hdt hwd
    have e2 := huniq y hyt hwy
    exact hy (e2.symm ▸ e1 ▸ hd)
  obtain ⟨r,hr,hrw,_⟩ := gs.inp w hwp
  have hrq : r = q := by
    apply Classical.byContradiction
    intro hne
    have hwp' : P arc t w := (gt.edge r w (retained hr hne) hwt hrw).2
    exact not_both arc hwq hwp'
  have hqw : arc q w := hrq ▸ hrw
  obtain ⟨d,_,_,huniq⟩ := gs.out q hq
  have ec := huniq c hc hqc
  have ew := huniq w hwOld.1 hqw
  have hcw : c = w := ec.trans ew.symm
  exact ⟨ht,hcw.symm ▸ hwq,hyp,hcw.symm ▸ hwy⟩

-- Rotate twice: y must be privately dominated by c on the ORIGINAL set.
-- In particular the possible reverse edge q -> y is impossible.
theorem predecessor_trace {ok : (V → Prop) → Prop} (hK : StableClass arc ok)
    {s : V → Prop} (hs : ok s) {q c y : V} (hq : Q arc s q)
    (hc : s c) (hqc : arc q c) (hyq : arc y q) :
    ¬ s y ∧ arc c y ∧ (∀ u, s u → arc u y → u = c) := by
  classical
  let t := swap s q y
  let v := swap t c q
  have gs := hK.good s hs
  have hy := pred_outside arc gs hq hyq
  obtain ⟨ht,hct,hyt,hcy⟩ := rotates_edge arc hK hs hq hc hqc hyq
  obtain ⟨hv,hyv,hqv,_⟩ := rotates_edge arc hK ht hct hyt.1 hcy hqc
  have gv := hK.good v hv
  have hnqy : ¬ arc q y := by
    intro h
    exact not_both arc hyv (gv.edge q y hqv.1 hyv.1 h).2
  refine ⟨hy,hcy,?_⟩
  intro u hu huy
  have huq : u ≠ q := by intro e; subst u; exact hnqy huy
  have gt := hK.good t ht
  obtain ⟨w,_,_,huniq⟩ := gt.inp y hyt
  have e1 := huniq u (retained hu huq) huy
  have e2 := huniq c hct.1 hcy
  exact e1.trans e2.symm

-- Main new equality lemma: a nonprivate vertex in a stable perfect-matching
-- state has at most one incoming neighbor in the WHOLE digraph.
theorem unique_predecessor {ok : (V → Prop) → Prop} (hK : StableClass arc ok)
    {s : V → Prop} (hs : ok s) {q c y z : V} (hq : Q arc s q)
    (hc : s c) (hqc : arc q c) (hyq : arc y q) (hzq : arc z q) : y = z := by
  classical
  apply Classical.byContradiction
  intro hne
  have gs := hK.good s hs
  obtain ⟨hy,hcy,hytr⟩ := predecessor_trace arc hK hs hq hc hqc hyq
  obtain ⟨hz,hcz,hztr⟩ := predecessor_trace arc hK hs hq hc hqc hzq
  let t := swap s q y
  obtain ⟨ht,hct,hyt,_⟩ := rotates_edge arc hK hs hq hc hqc hyq
  have hzt : ¬ t z := by
    intro h
    rcases h with e | h
    · exact hne e.symm
    · exact hz h.1
  have hyz : arc y z := by
    apply Classical.byContradiction
    intro hn
    apply hct.2
    refine ⟨z,hzt,hcz,?_⟩
    intro u hu huz
    rcases hu with e | h
    · subst u; exact False.elim (hn huz)
    · exact hztr u h.1 huz
  -- the symmetric swap also forces z -> y
  let t' := swap s q z
  obtain ⟨ht',hct',hzt',_⟩ := rotates_edge arc hK hs hq hc hqc hzq
  have hyt' : ¬ t' y := by
    intro h
    rcases h with e | h
    · exact hne e
    · exact hy h.1
  have hzy : arc z y := by
    apply Classical.byContradiction
    intro hn
    apply hct'.2
    refine ⟨y,hyt',hcy,?_⟩
    intro u hu huy
    rcases hu with e | h
    · subst u; exact False.elim (hn huy)
    · exact hytr u h.1 huy
  -- in the twice-rotated state y is nonprivate with partner q.
  obtain ⟨hv,hyv,hqv,hyq'⟩ := rotates_edge arc hK ht hct hyt.1 hcy hqc
  obtain ⟨_,hqz,_⟩ := predecessor_trace arc hK hv hyv hqv.1 hyq' hzy
  have eq := hztr q hq.1 hqz
  have hcp := (gs.edge q c hq.1 hc hqc).2
  exact not_both arc hq (eq.symm ▸ hcp)

-- Source-freeness plus the two rotations produces an actual directed triangle
-- with globally unique incoming neighbors, not merely an induced triangle.
theorem source_triangle {ok : (V → Prop) → Prop} (hK : StableClass arc ok)
    (sf : ∀ v, ∃ u, arc u v) {s : V → Prop} (hs : ok s)
    {q : V} (hq : Q arc s q) :
    ∃ c y, s c ∧ ¬ s y ∧ q ≠ c ∧ q ≠ y ∧ c ≠ y ∧
      arc q c ∧ arc c y ∧ arc y q ∧
      (∀ u, arc u q → u = y) ∧ (∀ u, arc u c → u = q) ∧ (∀ u, arc u y → u = c) := by
  classical
  have gs := hK.good s hs
  obtain ⟨c,hc,hqc,_⟩ := gs.out q hq
  obtain ⟨y,hyq⟩ := sf q
  obtain ⟨hy,hcy,_⟩ := predecessor_trace arc hK hs hq hc hqc hyq
  have hcp := (gs.edge q c hq.1 hc hqc).2
  have hqne : q ≠ c := by intro e; subst c; exact not_both arc hq hcp
  have hqyne : q ≠ y := by intro e; subst y; exact hy hq.1
  have hcyne : c ≠ y := by intro e; subst y; exact hy hc
  obtain ⟨ht,hct,hyt,_⟩ := rotates_edge arc hK hs hq hc hqc hyq
  obtain ⟨hv,hyv,hqv,hyq'⟩ := rotates_edge arc hK ht hct hyt.1 hcy hqc
  refine ⟨c,y,hc,hy,hqne,hqyne,hcyne,hqc,hcy,hyq,?_,?_,?_⟩
  · intro u hu
    exact unique_predecessor arc hK hs hq hc hqc hu hyq
  · intro u hu
    exact unique_predecessor arc hK ht hct hyt.1 hcy hu hqc
  · intro u hu
    exact unique_predecessor arc hK hv hyv hqv.1 hyq' hu hcy

#print axioms rotates_edge
#print axioms predecessor_trace
#print axioms unique_predecessor
#print axioms source_triangle
end PrivateEquality33
