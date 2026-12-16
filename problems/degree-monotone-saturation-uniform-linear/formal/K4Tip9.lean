import SparseBoundary9

/-!
# K4 port-tip obstruction

A path on H minus p,w can be completed while retaining its root whenever
N_H(p) is a three-clique and one support r has exactly one exterior neighbor w.
The root need only differ from r; the other two supports may themselves be ports.
-/

namespace K4Tip9
open MixedInterface9 SparseBoundary9

/-- Insert p along one path edge, then append w at the existing tail. -/
theorem insert_then_append {V : Type} {n i : Nat} {E : V → V → Prop}
    {p w : V} (hpw : p ≠ w)
    (Q : PathOn n E (fun v => v ≠ p ∧ v ≠ w)) (hi : i+1<n)
    (hin : E (Q.vertex i) p) (hout : E p (Q.vertex (i+1)))
    (htail : E (Q.vertex (n-1)) w) :
    ∃ H : Hamilton (n+2) E, H.vertex 0 = Q.vertex 0 := by
  obtain ⟨Q',hroot,hOld⟩ := subdivide_path Q p (by simp) hi hin hout
  have hwabs : ¬((w ≠ p ∧ w ≠ w) ∨ w=p) := by simp [Ne.symm hpw]
  have htail' : E (Q'.vertex n) w := by
    have hl := hOld (n-1) (by omega)
    have shiftLast : shifted i (n-1) = n := by
      simp [shifted,show ¬n-1 ≤ i by omega,show n-1+1=n by omega]
    rw [shiftLast] at hl
    simpa [hl] using htail
  obtain ⟨Q'',hroot'⟩ := append_path Q' (by omega) w hwabs
    (by simpa using htail')
  have allSupport : ∀ v, ((v ≠ p ∧ v ≠ w) ∨ v=p) ∨ v=w := by
    intro v
    by_cases hvp : v=p
    · exact Or.inl (Or.inr hvp)
    · by_cases hvw : v=w
      · exact Or.inr hvw
      · exact Or.inl (Or.inl ⟨hvp,hvw⟩)
  let H : Hamilton (n+2) E :=
    ⟨Q''.vertex,Q''.injective,fun v => (Q''.support v).mp (allSupport v),Q''.step⟩
  exact ⟨H,hroot'.trans hroot⟩

/-- Swap the last two vertices of a path when the missing shortcut and reversed
last edge exist. Root, simplicity, and exact support are preserved. -/
theorem swap_last_two {V : Type} {n : Nat} {E : V → V → Prop} {T : V → Prop}
    (Q : PathOn n E T) (hn : 3≤n)
    (hshortcut : E (Q.vertex (n-3)) (Q.vertex (n-1)))
    (hreverse : E (Q.vertex (n-1)) (Q.vertex (n-2))) :
    ∃ Q' : PathOn n E T,
      Q'.vertex 0 = Q.vertex 0 ∧ Q'.vertex (n-1) = Q.vertex (n-2) := by
  let sigma := fun i => if i=n-2 then n-1 else if i=n-1 then n-2 else i
  have hdiff : n-2 ≠ n-1 := by omega
  have hs0 : sigma 0=0 := by simp [sigma,show 0≠n-2 by omega,show 0≠n-1 by omega]
  have hsp : sigma (n-2)=n-1 := by simp [sigma]
  have hsl : sigma (n-1)=n-2 := by simp [sigma,Ne.symm hdiff]
  have hso : ∀ i, i≠n-2 → i≠n-1 → sigma i=i := by
    intro i hi hj; simp [sigma,hi,hj]
  have hsbound : ∀ i, i<n → sigma i<n := by
    intro i hi; unfold sigma; split <;> (try split) <;> omega
  have invol : ∀ i, sigma (sigma i)=i := by
    intro i
    by_cases hip : i=n-2
    · subst i; rw [hsp,hsl]
    · by_cases hil : i=n-1
      · subst i; rw [hsl,hsp]
      · rw [hso i hip hil,hso i hip hil]
  let f := fun i => Q.vertex (sigma i)
  have inj : ∀ i j, i<n → j<n → f i=f j → i=j := by
    intro i j hi hj heq
    have hs := Q.injective (sigma i) (sigma j) (hsbound i hi) (hsbound j hj) heq
    have he := congrArg sigma hs
    simpa only [invol] using he
  have support : ∀ v, T v ↔ ∃ i, i<n ∧ f i=v := by
    intro v
    constructor
    · intro hv
      obtain ⟨i,hi,hiv⟩ := (Q.support v).mp hv
      exact ⟨sigma i,hsbound i hi,by simpa [f,invol] using hiv⟩
    · rintro ⟨i,hi,hiv⟩
      exact (Q.support v).mpr ⟨sigma i,hsbound i hi,hiv⟩
  have step : ∀ i, i+1<n → E (f i) (f (i+1)) := by
    intro i hi
    by_cases hip : i=n-3
    · subst i
      have hs : sigma (n-3)=n-3 := hso _ (by omega) (by omega)
      simpa [f,hs,show n-3+1=n-2 by omega,hsp] using hshortcut
    · by_cases hil : i=n-2
      · subst i
        simpa [f,show n-2+1=n-1 by omega,hsp,hsl] using hreverse
      · have hs : sigma i=i := hso _ hil (by omega)
        have hs' : sigma (i+1)=i+1 := hso _ (by omega) (by omega)
        simpa [f,hs,hs'] using Q.step i hi
  let Q' : PathOn n E T := ⟨f,inj,support,step⟩
  exact ⟨Q',by change Q.vertex (sigma 0)=Q.vertex 0; rw [hs0],
    by change Q.vertex (sigma (n-1))=Q.vertex (n-2); rw [hsl]⟩

/-- If r has no surviving path neighbor except s,t, a root different from r
ensures an edge through r that can absorb p. A tail next to w then finishes. -/
theorem tip_extension_at_exterior_tail {V : Type} {n : Nat}
    {E : V → V → Prop} {p r s t w : V}
    (symm : ∀ x y, E x y → E y x)
    (hpw : p ≠ w) (hrp : r ≠ p) (hrw : r ≠ w)
    (hpr : E p r) (hps : E p s) (hpt : E p t)
    (hrneighbors : ∀ v, E r v → v=p ∨ v=s ∨ v=t ∨ v=w)
    (Q : PathOn n E (fun v => v ≠ p ∧ v ≠ w))
    (hroot : Q.vertex 0 ≠ r) (htail : E (Q.vertex (n-1)) w) :
    ∃ H : Hamilton (n+2) E, H.vertex 0 = Q.vertex 0 := by
  obtain ⟨k,hk,hkr⟩ := (Q.support r).mp ⟨hrp,hrw⟩
  have hk0 : k≠0 := by intro heq; exact hroot (by simpa [heq] using hkr)
  have hprev : k-1+1=k := by omega
  have heprev : E r (Q.vertex (k-1)) := by
    have he := symm _ _ (Q.step (k-1) (by omega))
    simpa [hprev,hkr] using he
  have hprevsup := (Q.support (Q.vertex (k-1))).mpr ⟨k-1,by omega,rfl⟩
  have hprevp : E p (Q.vertex (k-1)) := by
    rcases hrneighbors _ heprev with he | he | he | he
    · exact False.elim (hprevsup.1 he)
    · simpa [he] using hps
    · simpa [he] using hpt
    · exact False.elim (hprevsup.2 he)
  exact insert_then_append hpw Q (i := k-1) (by omega)
    (symm _ _ hprevp) (by simpa [hprev,hkr] using hpr) htail

/-- Exact ordinary-graph K4-tip path theorem. Only the support r is excluded as
a root; s and t are allowed to be roots or ports. -/
theorem k4_tip_path_extension {V : Type} {n : Nat}
    {E : V → V → Prop} {p r s t w : V}
    (symm : ∀ x y, E x y → E y x)
    (hpw : p ≠ w) (hrp : r ≠ p) (hrw : r ≠ w)
    (hpr : E p r) (hps : E p s) (hpt : E p t)
    (hrwEdge : E r w) (hst : E s t)
    (hpneighbors : ∀ v, E p v → v=r ∨ v=s ∨ v=t)
    (hrneighbors : ∀ v, E r v → v=p ∨ v=s ∨ v=t ∨ v=w)
    (Q : PathOn n E (fun v => v ≠ p ∧ v ≠ w))
    (hroot : Q.vertex 0 ≠ r)
    (htail : E (Q.vertex (n-1)) p ∨ E (Q.vertex (n-1)) w) :
    ∃ H : Hamilton (n+2) E, H.vertex 0 = Q.vertex 0 := by
  by_cases htw : E (Q.vertex (n-1)) w
  · exact tip_extension_at_exterior_tail symm hpw hrp hrw hpr hps hpt
      hrneighbors Q hroot htw
  · have htp : E (Q.vertex (n-1)) p := htail.resolve_right htw
    have hlastne : Q.vertex (n-1) ≠ r := by
      intro heq; apply htw; simpa [heq] using hrwEdge
    obtain ⟨k,hk,hkr⟩ := (Q.support r).mp ⟨hrp,hrw⟩
    have hk0 : k≠0 := by intro heq; exact hroot (by simpa [heq] using hkr)
    have hklast : k≠n-1 := by intro heq; exact hlastne (by simpa [heq] using hkr)
    have hkpos : 0<k := by omega
    have hkn : k+1<n := by omega
    have hprevEq : k-1+1=k := by omega
    have twoNeighbors : ∀ v, (v≠p ∧ v≠w) → E r v → v=s ∨ v=t := by
      intro v hv he
      rcases hrneighbors v he with hh | hh | hh | hh
      · exact False.elim (hv.1 hh)
      · exact Or.inl hh
      · exact Or.inr hh
      · exact False.elim (hv.2 hh)
    have hprev : Q.vertex (k-1)=s ∨ Q.vertex (k-1)=t := by
      apply twoNeighbors _ ((Q.support _).mpr ⟨k-1,by omega,rfl⟩)
      have he := symm _ _ (Q.step (k-1) (by omega))
      simpa [hprevEq,hkr] using he
    have hnext : Q.vertex (k+1)=s ∨ Q.vertex (k+1)=t := by
      apply twoNeighbors _ ((Q.support _).mpr ⟨k+1,hkn,rfl⟩)
      simpa [hkr] using Q.step k hkn
    have hlast : Q.vertex (n-1)=s ∨ Q.vertex (n-1)=t := by
      rcases hpneighbors _ (symm _ _ htp) with hh | hh | hh
      · exact False.elim (hlastne hh)
      · exact Or.inl hh
      · exact Or.inr hh
    have prevNeNext : Q.vertex (k-1) ≠ Q.vertex (k+1) := by
      intro heq
      have hi := Q.injective (k-1) (k+1) (by omega) hkn heq
      omega
    have prevNeLast : Q.vertex (k-1) ≠ Q.vertex (n-1) := by
      intro heq
      have hi := Q.injective (k-1) (n-1) (by omega) (by omega) heq
      omega
    have nextLast : Q.vertex (k+1)=Q.vertex (n-1) := by
      rcases hprev with hp | hp <;> rcases hnext with hn | hn <;>
        rcases hlast with hl | hl <;> simp_all
    have hik := Q.injective (k+1) (n-1) hkn (by omega) nextLast
    have hkpen : k=n-2 := by omega
    have hn3 : 3≤n := by omega
    have hpen : Q.vertex (n-2)=r := by simpa [hkpen] using hkr
    have hshortcut : E (Q.vertex (n-3)) (Q.vertex (n-1)) := by
      have hprev' : Q.vertex (n-3)=s ∨ Q.vertex (n-3)=t := by
        simpa [hkpen,show n-2-1=n-3 by omega] using hprev
      have hdiff : Q.vertex (n-3) ≠ Q.vertex (n-1) := by
        intro heq
        have hi := Q.injective (n-3) (n-1) (by omega) (by omega) heq
        omega
      rcases hprev' with hp | hp <;> rcases hlast with hl | hl
      · exact False.elim (hdiff (hp.trans hl.symm))
      · simpa [hp,hl] using hst
      · simpa [hp,hl] using symm _ _ hst
      · exact False.elim (hdiff (hp.trans hl.symm))
    have hreverse : E (Q.vertex (n-1)) (Q.vertex (n-2)) := by
      have he := symm _ _ (Q.step (n-2) (by omega))
      simpa [show n-2+1=n-1 by omega] using he
    obtain ⟨Q',hroot',hlast'⟩ := swap_last_two Q hn3 hshortcut hreverse
    have hrootr : Q'.vertex 0 ≠ r := by simpa [hroot'] using hroot
    have htailw : E (Q'.vertex (n-1)) w := by
      simpa [hlast',hpen] using hrwEdge
    obtain ⟨H,hH⟩ := tip_extension_at_exterior_tail symm hpw hrp hrw hpr hps hpt
      hrneighbors Q' hrootr htailw
    exact ⟨H,hH.trans hroot'⟩

/-- A distinct list of known neighbors reaching the degree bound exhausts the
actual finite-graph neighborhood. -/
theorem neighbors_exhausted {N : Nat} (E : Fin N → Fin N → Bool)
    (v : Fin N) (known : List (Fin N)) (hnd : known.Nodup)
    (hknown : ∀ x, x ∈ known → E v x = true)
    (hdeg : Degree E v ≤ known.length) :
    ∀ x, E v x = true → x ∈ known := by
  intro x hx
  by_cases hmem : x ∈ known
  · exact hmem
  exfalso
  have hnd' : (x::known).Nodup := List.nodup_cons.mpr ⟨hmem,hnd⟩
  have hsub : x::known ⊆ (List.finRange N).filter (E v) := by
    intro y hy
    rcases List.mem_cons.mp hy with rfl | hy
    · exact List.mem_filter.mpr ⟨List.mem_finRange _,hx⟩
    · exact List.mem_filter.mpr ⟨List.mem_finRange y,hknown y hy⟩
  have hlen := hnd'.length_le_of_subset hsub
  have hbig : known.length+1 ≤ Degree E v := by
    simpa [Degree,List.countP_eq_length_filter] using hlen
  omega

/-- Actual degree four supplies a neighbor outside any three named vertices. -/
theorem fourth_neighbor {N : Nat} (E : Fin N → Fin N → Bool)
    (r p s t : Fin N) (hdegree : Degree E r = 4) :
    ∃ w, E r w = true ∧ w≠p ∧ w≠s ∧ w≠t := by
  classical
  by_cases hx : ∃ w, E r w = true ∧ w≠p ∧ w≠s ∧ w≠t
  · exact hx
  exfalso
  let ns := (List.finRange N).filter (E r)
  have hnd : ns.Nodup := List.Nodup.sublist List.filter_sublist (List.nodup_finRange N)
  have hsub : ns ⊆ [p,s,t] := by
    intro x hmem
    have he : E r x = true := (List.mem_filter.mp hmem).2
    by_cases hxp : x=p
    · simp [hxp]
    · by_cases hxs : x=s
      · simp [hxs]
      · by_cases hxt : x=t
        · simp [hxt]
        · exact False.elim (hx ⟨x,he,hxp,hxs,hxt⟩)
  have hlen := hnd.length_le_of_subset hsub
  have hl4 : ns.length=4 := by
    simpa [ns,Degree,List.countP_eq_length_filter] using hdegree
  simp only [List.length_cons,List.length_nil] at hlen
  omega

/-- Literal-degree K4-tip exclusion from the old rooted-path prohibition and
upper-insertion interface. Only r is forbidden as a port/root. The other two
support vertices may be ports, so no cross-port triangle lemma is assumed. -/
theorem counted_k4_tip_obstruction {n : Nat}
    (E : Fin (n+2) → Fin (n+2) → Bool) (Port : Fin (n+2) → Prop)
    {p r s t : Fin (n+2)}
    (hsymm : ∀ x y, E x y = E y x) (hloop : ∀ x, E x x = false)
    (hpdeg : Degree E p = 3) (hrdeg : Degree E r = 4)
    (hpr : E p r = true) (hps : E p s = true) (hpt : E p t = true)
    (hrs : E r s = true) (hrt : E r t = true) (hst : E s t = true)
    (hrnot : ¬Port r)
    (hno : ¬∃ H : Hamilton (n+2) (fun x y => E x y = true), Port (H.vertex 0))
    (upper : ∀ w, p≠w → E p w = false →
      ∃ Q : PathOn n (fun x y => E x y = true) (fun v => v≠p ∧ v≠w),
        Port (Q.vertex 0) ∧
        (E (Q.vertex (n-1)) p = true ∨ E (Q.vertex (n-1)) w = true)) : False := by
  have edgeNe : ∀ x y, E x y = true → x≠y := by
    intro x y heq hxy
    subst y
    simp [hloop] at heq
  have hprNe := edgeNe p r hpr
  have hpsNe := edgeNe p s hps
  have hptNe := edgeNe p t hpt
  have hrsNe := edgeNe r s hrs
  have hrtNe := edgeNe r t hrt
  have hstNe := edgeNe s t hst
  have hpnd : [r,s,t].Nodup := by simp_all
  have hpknown : ∀ v, v ∈ [r,s,t] → E p v = true := by
    intro v hv; simp at hv
    rcases hv with rfl | rfl | rfl <;> assumption
  have hpneighbors : ∀ v, E p v = true → v=r ∨ v=s ∨ v=t := by
    intro v hv
    have hm := neighbors_exhausted E p [r,s,t] hpnd hpknown (by simp [hpdeg]) v hv
    simpa using hm
  obtain ⟨w,hrw,hwp,hws,hwt⟩ := fourth_neighbor E r p s t hrdeg
  have hrwNe := edgeNe r w hrw
  have hpw := Ne.symm hwp
  have hsw := Ne.symm hws
  have htw := Ne.symm hwt
  have hrnd : [p,s,t,w].Nodup := by simp_all
  have hrp : E r p = true := by rw [hsymm]; exact hpr
  have hrknown : ∀ v, v ∈ [p,s,t,w] → E r v = true := by
    intro v hv; simp at hv
    rcases hv with rfl | rfl | rfl | rfl <;> assumption
  have hrneighbors : ∀ v, E r v = true → v=p ∨ v=s ∨ v=t ∨ v=w := by
    intro v hv
    have hm := neighbors_exhausted E r [p,s,t,w] hrnd hrknown (by simp [hrdeg]) v hv
    simpa using hm
  have hpw0 : E p w = false := by
    cases he : E p w
    · rfl
    · rcases hpneighbors w he with hh | hh | hh
      · exact False.elim (hrwNe hh.symm)
      · exact False.elim (hws hh)
      · exact False.elim (hwt hh)
  obtain ⟨Q,hroot,htail⟩ := upper w hpw hpw0
  have hrootr : Q.vertex 0 ≠ r := by
    intro heq; apply hrnot; simpa [heq] using hroot
  obtain ⟨H,hH⟩ := k4_tip_path_extension
    (fun x y he => by rw [hsymm y x]; exact he)
    hpw (Ne.symm hprNe) hrwNe hpr hps hpt hrw hst hpneighbors hrneighbors
    Q hrootr htail
  exact hno ⟨H,by simpa [hH] using hroot⟩

/-- Restrict a supported path to its ambient vertex subtype, without assuming
anything about the path's arbitrary out-of-range values. -/
theorem restrict_path_on {V : Type} {n : Nat} {E : V → V → Prop}
    {S : V → Prop} {p w : V} (hp : S p) (hw : S w)
    (Q : PathOn n E (fun v => S v ∧ v≠p ∧ v≠w)) (hn : 0<n) :
    ∃ Q' : PathOn n (fun x y : {v // S v} => E x.val y.val)
      (fun v => v ≠ ⟨p,hp⟩ ∧ v ≠ ⟨w,hw⟩),
      ∀ i, i<n → (Q'.vertex i).val = Q.vertex i := by
  let root : {v // S v} := ⟨Q.vertex 0,((Q.support _).mpr ⟨0,hn,rfl⟩).1⟩
  let f : Nat → {v // S v} := fun i => if hi : i<n then
    ⟨Q.vertex i,((Q.support _).mpr ⟨i,hi,rfl⟩).1⟩ else root
  have fval : ∀ i, i<n → (f i).val=Q.vertex i := by
    intro i hi; simp [f,hi]
  have inj : ∀ i j, i<n → j<n → f i=f j → i=j := by
    intro i j hi hj heq
    have hv := congrArg Subtype.val heq
    apply Q.injective i j hi hj
    simpa only [fval i hi,fval j hj] using hv
  have support : ∀ v : {v // S v},
      (v ≠ ⟨p,hp⟩ ∧ v ≠ ⟨w,hw⟩) ↔ ∃ i, i<n ∧ f i=v := by
    intro v
    constructor
    · intro hv
      have hvp : v.val ≠ p := by intro heq; exact hv.1 (Subtype.ext heq)
      have hvw : v.val ≠ w := by intro heq; exact hv.2 (Subtype.ext heq)
      obtain ⟨i,hi,hiv⟩ := (Q.support v.val).mp ⟨v.property,hvp,hvw⟩
      exact ⟨i,hi,Subtype.ext ((fval i hi).trans hiv)⟩
    · rintro ⟨i,hi,hiv⟩
      have hv : Q.vertex i = v.val := (fval i hi).symm.trans (congrArg Subtype.val hiv)
      have hsup := (Q.support v.val).mpr ⟨i,hi,hv⟩
      exact ⟨fun heq => hsup.2.1 (congrArg Subtype.val heq),
        fun heq => hsup.2.2 (congrArg Subtype.val heq)⟩
  have step : ∀ i, i+1<n → E (f i).val (f (i+1)).val := by
    intro i hi
    simpa only [fval i (by omega),fval (i+1) hi] using Q.step i hi
  exact ⟨⟨f,inj,support,step⟩,fval⟩

/-- Base-set adapter for raw source graphs: the path covers S minus p,w and
extends to a path on exactly S. Vertices outside S, such as the two low vertices,
are never silently included. Neighborhood restrictions are required only on S. -/
theorem k4_tip_path_extension_on {V : Type} {n : Nat}
    {E : V → V → Prop} {S : V → Prop} {p r s t w : V}
    (symm : ∀ x y, E x y → E y x)
    (hp : S p) (hr : S r) (hs : S s) (ht : S t) (hw : S w)
    (hpw : p ≠ w) (hrp : r ≠ p) (hrw : r ≠ w)
    (hpr : E p r) (hps : E p s) (hpt : E p t)
    (hrwEdge : E r w) (hst : E s t)
    (hpneighbors : ∀ v, S v → E p v → v=r ∨ v=s ∨ v=t)
    (hrneighbors : ∀ v, S v → E r v → v=p ∨ v=s ∨ v=t ∨ v=w)
    (Q : PathOn n E (fun v => S v ∧ v≠p ∧ v≠w))
    (hroot : Q.vertex 0 ≠ r)
    (htail : E (Q.vertex (n-1)) p ∨ E (Q.vertex (n-1)) w) :
    ∃ Q' : PathOn (n+2) E S, Q'.vertex 0 = Q.vertex 0 := by
  obtain ⟨j,hj,_⟩ := (Q.support r).mp ⟨hr,hrp,hrw⟩
  have hn : 0<n := by omega
  obtain ⟨R,hR⟩ := restrict_path_on hp hw Q hn
  let pp : {v // S v} := ⟨p,hp⟩
  let rr : {v // S v} := ⟨r,hr⟩
  let ss : {v // S v} := ⟨s,hs⟩
  let tt : {v // S v} := ⟨t,ht⟩
  let ww : {v // S v} := ⟨w,hw⟩
  let F := fun x y : {v // S v} => E x.val y.val
  have fSymm : ∀ x y, F x y → F y x := fun x y h => symm x.val y.val h
  have hppww : pp≠ww := fun heq => hpw (congrArg Subtype.val heq)
  have hrrpp : rr≠pp := fun heq => hrp (congrArg Subtype.val heq)
  have hrrww : rr≠ww := fun heq => hrw (congrArg Subtype.val heq)
  have fpneighbors : ∀ v, F pp v → v=rr ∨ v=ss ∨ v=tt := by
    intro v hv
    rcases hpneighbors v.val v.property hv with he | he | he
    · exact Or.inl (Subtype.ext he)
    · exact Or.inr (Or.inl (Subtype.ext he))
    · exact Or.inr (Or.inr (Subtype.ext he))
  have frneighbors : ∀ v, F rr v → v=pp ∨ v=ss ∨ v=tt ∨ v=ww := by
    intro v hv
    rcases hrneighbors v.val v.property hv with he | he | he | he
    · exact Or.inl (Subtype.ext he)
    · exact Or.inr (Or.inl (Subtype.ext he))
    · exact Or.inr (Or.inr (Or.inl (Subtype.ext he)))
    · exact Or.inr (Or.inr (Or.inr (Subtype.ext he)))
  have hrootr : R.vertex 0 ≠ rr := by
    intro heq
    exact hroot ((hR 0 hn).symm.trans (congrArg Subtype.val heq))
  have htailR : F (R.vertex (n-1)) pp ∨ F (R.vertex (n-1)) ww := by
    change E (R.vertex (n-1)).val p ∨ E (R.vertex (n-1)).val w
    simpa only [hR (n-1) (by omega)] using htail
  obtain ⟨H,hH⟩ := k4_tip_path_extension fSymm hppww hrrpp hrrww hpr hps hpt
    hrwEdge hst fpneighbors frneighbors R hrootr htailR
  let f := fun i => (H.vertex i).val
  have inj : ∀ i j, i<n+2 → j<n+2 → f i=f j → i=j := by
    intro i j hi hj heq
    exact H.injective i j hi hj (Subtype.ext heq)
  have support : ∀ v, S v ↔ ∃ i, i<n+2 ∧ f i=v := by
    intro v
    constructor
    · intro hv
      obtain ⟨i,hi,hiv⟩ := H.covers ⟨v,hv⟩
      exact ⟨i,hi,congrArg Subtype.val hiv⟩
    · rintro ⟨i,_hi,hiv⟩
      rw [←hiv]
      exact (H.vertex i).property
  let Q' : PathOn (n+2) E S := ⟨f,inj,support,H.step⟩
  exact ⟨Q',(congrArg Subtype.val hH).trans (hR 0 hn)⟩

#print axioms insert_then_append
#print axioms swap_last_two
#print axioms tip_extension_at_exterior_tail
#print axioms k4_tip_path_extension
#print axioms neighbors_exhausted
#print axioms fourth_neighbor
#print axioms counted_k4_tip_obstruction
#print axioms restrict_path_on
#print axioms k4_tip_path_extension_on
end K4Tip9
