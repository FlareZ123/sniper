import MixedInterface9

/-!
# Sparse boundary vertices force a usable path edge

Unbounded ordinary-graph support for the mixed cubic/quartic obstruction.
The path structures and actual finite-graph degree function are imported from
`MixedInterface9`. This file first proves a genuinely graph-theoretic local
path lemma, then constructs insertion and endpoint-extension operations.
-/

namespace SparseBoundary9
open MixedInterface9

/-- An internal vertex with at most one available neighbor outside R has
an R-neighbor on its ordered simple path. -/
theorem internal_vertex_forces_subset_edge {V : Type}
    {n k : Nat} {E : V → V → Prop} {T R : V → Prop}
    (Q : PathOn n E T) (symm : ∀ x y, E x y → E y x)
    (hk : 0 < k) (hkn : k+1 < n) (hr : R (Q.vertex k))
    (capacity : ∀ x y, T x → T y → ¬ R x → ¬ R y →
      E (Q.vertex k) x → E (Q.vertex k) y → x = y) :
    ∃ i, i+1 < n ∧ R (Q.vertex i) ∧ R (Q.vertex (i+1)) := by
  have hprev : k-1+1 = k := by omega
  by_cases hp : R (Q.vertex (k-1))
  · exact ⟨k-1, by omega, hp, by simpa [hprev] using hr⟩
  · by_cases hn : R (Q.vertex (k+1))
    · exact ⟨k, hkn, hr, hn⟩
    · have htp : T (Q.vertex (k-1)) := (Q.support _).mpr ⟨k-1,by omega,rfl⟩
      have htn : T (Q.vertex (k+1)) := (Q.support _).mpr ⟨k+1,hkn,rfl⟩
      have hep : E (Q.vertex k) (Q.vertex (k-1)) := by
        have hs := symm _ _ (Q.step (k-1) (by omega))
        simpa [hprev] using hs
      have heq := capacity _ _ htp htn hp hn hep (Q.step k hkn)
      have hi := Q.injective (k-1) (k+1) (by omega) hkn heq
      omega

/-- The old index after a vertex is inserted immediately after position k. -/
def shifted (k i : Nat) : Nat := if i ≤ k then i else i+1

/-- Insert one missing vertex into a specified edge of a simple spanning path.
All original vertices retain their order, and the original first vertex stays
first. The support statement is exact, with no omitted or duplicated vertex. -/
theorem subdivide_path {V : Type} {n k : Nat}
    {E : V → V → Prop} {T : V → Prop} (Q : PathOn n E T)
    (z : V) (hz : ¬ T z) (hk : k+1 < n)
    (hin : E (Q.vertex k) z) (hout : E z (Q.vertex (k+1))) :
    ∃ Q' : PathOn (n+1) E (fun v => T v ∨ v = z),
      Q'.vertex 0 = Q.vertex 0 ∧
      ∀ i, i < n → Q'.vertex (shifted k i) = Q.vertex i := by
  let f := fun i => if i ≤ k then Q.vertex i
    else if i = k+1 then z else Q.vertex (i-1)
  have fearly : ∀ i, i ≤ k → f i = Q.vertex i := by
    intro i hi; simp [f, hi]
  have fz : f (k+1) = z := by simp [f, show ¬k+1 ≤ k by omega]
  have flate : ∀ i, k+1 < i → f i = Q.vertex (i-1) := by
    intro i hi
    simp [f,show ¬i ≤ k by omega, show i ≠ k+1 by omega]
  have old : ∀ i, i < n → f (shifted k i) = Q.vertex i := by
    intro i hi
    by_cases h : i ≤ k
    · simpa [shifted,h] using fearly i h
    · simp [shifted,h,flate (i+1) (by omega)]
  have casesIndex : ∀ j, j < n+1 →
      (j = k+1 ∧ f j = z) ∨
      ∃ i, i < n ∧ shifted k i = j ∧ f j = Q.vertex i := by
    intro j hj
    by_cases h : j ≤ k
    · right
      exact ⟨j,by omega,by simp [shifted,h],fearly j h⟩
    · by_cases hzj : j = k+1
      · left; exact ⟨hzj,by simpa [hzj] using fz⟩
      · right
        refine ⟨j-1,by omega,?_,flate j (by omega)⟩
        simp [shifted,show ¬j-1 ≤ k by omega, show j-1+1=j by omega]
  have noOld : ∀ i, i < n → Q.vertex i ≠ z := by
    intro i hi heq
    apply hz
    exact (Q.support z).mpr ⟨i,hi,heq⟩
  have inj : ∀ i j, i < n+1 → j < n+1 → f i = f j → i = j := by
    intro i j hi hj heq
    rcases casesIndex i hi with ⟨hiz,hif⟩ | ⟨r,hr,hri,hir⟩
    · rcases casesIndex j hj with ⟨hjz,hjf⟩ | ⟨s,hs,hsj,hjs⟩
      · omega
      · exact False.elim (noOld s hs (hjs.symm.trans (heq.symm.trans hif)))
    · rcases casesIndex j hj with ⟨hjz,hjf⟩ | ⟨s,hs,hsj,hjs⟩
      · exact False.elim (noOld r hr (hir.symm.trans (heq.trans hjf)))
      · have hrs := Q.injective r s hr hs (hir.symm.trans (heq.trans hjs))
        exact hri.symm.trans ((congrArg (shifted k) hrs).trans hsj)
  have support : ∀ v, (T v ∨ v = z) ↔ ∃ i, i < n+1 ∧ f i = v := by
    intro v
    constructor
    · intro hv
      rcases hv with ht | hvz
      · obtain ⟨i,hi,hiv⟩ := (Q.support v).mp ht
        refine ⟨shifted k i,?_,(old i hi).trans hiv⟩
        unfold shifted; split <;> omega
      · exact ⟨k+1,by omega,fz.trans hvz.symm⟩
    · rintro ⟨j,hj,hjv⟩
      rcases casesIndex j hj with ⟨_,hjz⟩ | ⟨i,hi,_,hji⟩
      · exact Or.inr (hjv.symm.trans hjz)
      · exact Or.inl ((Q.support v).mpr ⟨i,hi,hji.symm.trans hjv⟩)
  have step : ∀ i, i+1 < n+1 → E (f i) (f (i+1)) := by
    intro i hi
    by_cases hik : i < k
    · rw [fearly i (by omega), fearly (i+1) (by omega)]
      exact Q.step i (by omega)
    · by_cases hie : i = k
      · subst i
        rw [fearly k (by omega), fz]
        exact hin
      · by_cases hiz : i = k+1
        · subst i
          rw [fz,flate (k+1+1) (by omega)]
          simpa using hout
        · rw [flate i (by omega),flate (i+1) (by omega)]
          simpa [show i-1+1=i by omega] using Q.step (i-1) (by omega)
  let Q' : PathOn (n+1) E (fun v => T v ∨ v = z) := ⟨f,inj,support,step⟩
  exact ⟨Q',fearly 0 (by omega),old⟩

/-- Append a missing vertex at the end of a nonempty simple spanning path. -/
theorem append_path {V : Type} {n : Nat}
    {E : V → V → Prop} {T : V → Prop} (Q : PathOn n E T)
    (hn : 0 < n) (z : V) (hz : ¬ T z)
    (hend : E (Q.vertex (n-1)) z) :
    ∃ Q' : PathOn (n+1) E (fun v => T v ∨ v = z),
      Q'.vertex 0 = Q.vertex 0 := by
  let f := fun i => if i < n then Q.vertex i else z
  have noOld : ∀ i, i < n → Q.vertex i ≠ z := by
    intro i hi heq
    exact hz ((Q.support z).mpr ⟨i,hi,heq⟩)
  have inj : ∀ i j, i < n+1 → j < n+1 → f i = f j → i = j := by
    intro i j hi hj heq
    by_cases hin : i < n <;> by_cases hjn : j < n
    · exact Q.injective i j hin hjn (by simpa [f,hin,hjn] using heq)
    · exact False.elim (noOld i hin (by simpa [f,hin,hjn] using heq))
    · exact False.elim (noOld j hjn (by simpa [f,hin,hjn] using heq.symm))
    · omega
  have support : ∀ v, (T v ∨ v = z) ↔ ∃ i, i < n+1 ∧ f i = v := by
    intro v
    constructor
    · intro hv
      rcases hv with ht | hvz
      · obtain ⟨i,hi,hiv⟩ := (Q.support v).mp ht
        exact ⟨i,by omega,by simpa [f,hi] using hiv⟩
      · exact ⟨n,by omega,by simpa [f] using hvz.symm⟩
    · rintro ⟨i,hi,hiv⟩
      by_cases hin : i < n
      · exact Or.inl ((Q.support v).mpr ⟨i,hin,by simpa [f,hin] using hiv⟩)
      · exact Or.inr (by simpa [f,hin] using hiv.symm)
  have step : ∀ i, i+1 < n+1 → E (f i) (f (i+1)) := by
    intro i hi
    by_cases hin : i+1 < n
    · simpa [f,hin,show i<n by omega] using Q.step i hin
    · have hlast : i=n-1 := by omega
      change E (if i<n then Q.vertex i else z) (if i+1<n then Q.vertex (i+1) else z)
      rw [ite_eq_left (show i<n by omega),ite_eq_right hin]
      simpa [hlast] using hend
  let Q' : PathOn (n+1) E (fun v => T v ∨ v=z) := ⟨f,inj,support,step⟩
  exact ⟨Q',by simp [Q',f,hn]⟩

/-- The literal counted degree bound leaves room for at most one neighbor
outside three specified, distinct neighbors. -/
theorem neighbor_budget_four {N : Nat} (E : Fin N → Fin N → Bool)
    {t q r s x y : Fin N}
    (hdeg : Degree E t ≤ 4)
    (hqr : q ≠ r) (hqs : q ≠ s) (hrs : r ≠ s)
    (htq : E t q = true) (htr : E t r = true) (hts : E t s = true)
    (htx : E t x = true) (hty : E t y = true)
    (hxq : x ≠ q) (hxr : x ≠ r) (hxs : x ≠ s)
    (hyq : y ≠ q) (hyr : y ≠ r) (hys : y ≠ s) : x = y := by
  by_cases hxy : x = y
  · exact hxy
  exfalso
  have hqx := Ne.symm hxq
  have hqy := Ne.symm hyq
  have hrx := Ne.symm hxr
  have hry := Ne.symm hyr
  have hsx := Ne.symm hxs
  have hsy := Ne.symm hys
  have hnd : [q,r,s,x,y].Nodup := by simp_all
  have hsub : [q,r,s,x,y] ⊆ (List.finRange N).filter (E t) := by
    intro v hv
    simp at hv
    rcases hv with rfl | rfl | rfl | rfl | rfl <;>
      apply List.mem_filter.mpr <;> constructor
    all_goals first | exact List.mem_finRange _ | assumption
  have hlen := hnd.length_le_of_subset hsub
  have hfive : 5 ≤ Degree E t := by
    simpa [Degree,List.countP_eq_length_filter] using hlen
  omega

/-- One internal edge insertion and one tail extension recover a Hamilton path.
This is the graph operation behind the sharper neighborhood obstruction. -/
theorem extend_through_sparse_boundary {V : Type} {n : Nat}
    {E : V → V → Prop} {p q t : V} {R : V → Prop}
    (hpq : p ≠ q) (Q : PathOn n E (fun v => v ≠ p ∧ v ≠ q))
    (symm : ∀ x y, E x y → E y x)
    (ht : R t) (htp : t ≠ p) (htq : t ≠ q)
    (hfirst : ¬R (Q.vertex 0)) (hlast : ¬R (Q.vertex (n-1)))
    (toQ : ∀ v, R v → E q v)
    (capacity : ∀ x y, (x ≠ p ∧ x ≠ q) → (y ≠ p ∧ y ≠ q) →
      ¬R x → ¬R y → E t x → E t y → x = y)
    (tail : E (Q.vertex (n-1)) p) :
    ∃ H : Hamilton (n+2) E, H.vertex 0 = Q.vertex 0 := by
  obtain ⟨k,hk,hkt⟩ := (Q.support t).mp ⟨htp,htq⟩
  have hkr : R (Q.vertex k) := by simpa [hkt] using ht
  have hk0 : k ≠ 0 := by
    intro heq
    apply hfirst
    simpa only [heq] using hkr
  have hklast : k ≠ n-1 := by
    intro heq
    apply hlast
    simpa only [heq] using hkr
  obtain ⟨i,hi,hir,hi1r⟩ := internal_vertex_forces_subset_edge
    Q symm (by omega) (by omega) hkr (by simpa [hkt] using capacity)
  have hqabs : ¬(q ≠ p ∧ q ≠ q) := by simp
  obtain ⟨Q',hroot,hOld⟩ := subdivide_path Q q hqabs hi
    (symm _ _ (toQ _ hir)) (toQ _ hi1r)
  have hpabs : ¬((p ≠ p ∧ p ≠ q) ∨ p=q) := by simp [hpq]
  have htail' : E (Q'.vertex n) p := by
    have hl := hOld (n-1) (by omega)
    have shiftLast : shifted i (n-1) = n := by
      simp [shifted,show ¬n-1 ≤ i by omega,show n-1+1=n by omega]
    rw [shiftLast] at hl
    simpa [hl] using tail
  obtain ⟨Q'',hroot'⟩ := append_path Q' (by omega) p hpabs
    (by simpa using htail')
  have allSupport : ∀ v, ((v ≠ p ∧ v ≠ q) ∨ v=q) ∨ v=p := by
    intro v
    by_cases hvp : v=p
    · exact Or.inr hvp
    · by_cases hvq : v=q
      · exact Or.inl (Or.inr hvq)
      · exact Or.inl (Or.inl ⟨hvp,hvq⟩)
  let H : Hamilton (n+2) E :=
    ⟨Q''.vertex,Q''.injective,fun v => (Q''.support v).mp (allSupport v),Q''.step⟩
  exact ⟨H,hroot'.trans hroot⟩

/-- A vertex of the neighbor-induced graph with two neighbors inside that graph.
This is exactly a witness that its maximum degree exceeds one. -/
def DoubleInside {N : Nat} (E : Fin N → Fin N → Bool) (q : Fin N) : Prop :=
  ∃ t r s, r ≠ s ∧ E q t = true ∧ E q r = true ∧ E q s = true ∧
    E t r = true ∧ E t s = true

/-- Literal-degree, unbounded one-sided path extension.  Every graph assumption
refers to actual Boolean adjacency and the counted degree of its center. -/
theorem counted_boundary_extension {n : Nat}
    (E : Fin (n+2) → Fin (n+2) → Bool) {p q t r s : Fin (n+2)}
    (hsymm : ∀ x y, E x y = E y x) (hloop : ∀ x, E x x = false)
    (hpq : p ≠ q) (hmissing : E p q = false)
    (Q : PathOn n (fun x y => E x y = true) (fun v => v ≠ p ∧ v ≠ q))
    (hroot : E q (Q.vertex 0) = false)
    (hlast : E q (Q.vertex (n-1)) = false)
    (tail : E (Q.vertex (n-1)) p = true)
    (hrs : r ≠ s)
    (hqt : E q t = true) (hqr : E q r = true) (hqs : E q s = true)
    (htr : E t r = true) (hts : E t s = true)
    (hdeg : Degree E t ≤ 4) :
    ∃ H : Hamilton (n+2) (fun x y => E x y = true), H.vertex 0 = Q.vertex 0 := by
  have htq : E t q = true := by rw [hsymm t q]; exact hqt
  have hqrne : q ≠ r := by intro heq; subst r; simp [hloop] at hqr
  have hqsne : q ≠ s := by intro heq; subst s; simp [hloop] at hqs
  have htpne : t ≠ p := by
    intro heq; subst t
    rw [hsymm q p,hmissing] at hqt
    contradiction
  have htqne : t ≠ q := by intro heq; subst t; simp [hloop] at hqt
  apply extend_through_sparse_boundary (R := fun v => E q v = true) hpq Q
    (fun x y h => by rw [hsymm y x]; exact h) hqt htpne htqne
    (by simp [hroot]) (by simp [hlast]) (fun _ h => h) ?_ tail
  intro x y hx hy hnx hny htx hty
  have hxr : x ≠ r := by intro heq; exact hnx (by simpa [heq] using hqr)
  have hxs : x ≠ s := by intro heq; exact hnx (by simpa [heq] using hqs)
  have hyr : y ≠ r := by intro heq; exact hny (by simpa [heq] using hqr)
  have hys : y ≠ s := by intro heq; exact hny (by simpa [heq] using hqs)
  exact neighbor_budget_four E hdeg hqrne hqsne hrs htq htr hts htx hty
    hx.2 hxr hxs hy.2 hyr hys

/-- If two nonadjacent ports have disjoint neighborhoods and an upper-interface
path, absence of an old path with the same root forces one neighborhood-induced
graph to have maximum degree at most one. This is independent of graph order. -/
theorem disjoint_neighborhood_obstruction {n : Nat}
    (E : Fin (n+2) → Fin (n+2) → Bool) {p q : Fin (n+2)}
    (hsymm : ∀ x y, E x y = E y x) (hloop : ∀ x, E x x = false)
    (hdeg : ∀ v, Degree E v ≤ 4)
    (hpq : p ≠ q) (hmissing : E p q = false)
    (hdisjoint : ∀ v, ¬(E p v = true ∧ E q v = true))
    (Q : PathOn n (fun x y => E x y = true) (fun v => v ≠ p ∧ v ≠ q))
    (hrootp : E p (Q.vertex 0) = false) (hrootq : E q (Q.vertex 0) = false)
    (htail : E (Q.vertex (n-1)) p = true ∨ E (Q.vertex (n-1)) q = true)
    (hno : ¬∃ H : Hamilton (n+2) (fun x y => E x y = true),
      H.vertex 0 = Q.vertex 0) :
    ¬(DoubleInside E p ∧ DoubleInside E q) := by
  rintro ⟨⟨tp,rp,sp,hrsp,hpt,hpr,hps,htrp,htsp⟩,
    ⟨tq,rq,sq,hrsq,hqt,hqr,hqs,htrq,htsq⟩⟩
  rcases htail with htailp | htailq
  · have hnotq : E q (Q.vertex (n-1)) = false := by
      have hp : E p (Q.vertex (n-1)) = true := by rw [hsymm]; exact htailp
      cases hv : E q (Q.vertex (n-1))
      · rfl
      · exact False.elim (hdisjoint _ ⟨hp,hv⟩)
    exact hno (counted_boundary_extension E hsymm hloop hpq hmissing Q
      hrootq hnotq htailp hrsq hqt hqr hqs htrq htsq (hdeg tq))
  · have hnotp : E p (Q.vertex (n-1)) = false := by
      have hq : E q (Q.vertex (n-1)) = true := by rw [hsymm]; exact htailq
      cases hv : E p (Q.vertex (n-1))
      · rfl
      · exact False.elim (hdisjoint _ ⟨hv,hq⟩)
    let QrevSupport : PathOn n (fun x y => E x y = true) (fun v => v ≠ q ∧ v ≠ p) :=
      ⟨Q.vertex,Q.injective,fun v => by simpa [and_comm] using Q.support v,Q.step⟩
    have hmissing' : E q p = false := by rw [hsymm]; exact hmissing
    exact hno (counted_boundary_extension E hsymm hloop (Ne.symm hpq) hmissing'
      QrevSupport hrootp hnotp htailq hrsp hpt hpr hps htrp htsp (hdeg tp))

#print axioms internal_vertex_forces_subset_edge
#print axioms subdivide_path
#print axioms append_path
#print axioms neighbor_budget_four
#print axioms extend_through_sparse_boundary
#print axioms counted_boundary_extension
#print axioms disjoint_neighborhood_obstruction
end SparseBoundary9
