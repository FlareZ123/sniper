import SparseBoundary9

/-!
# One-deletion sparse-neighborhood obstruction

A stronger unbounded local theorem: a Hamilton path on H-p whose two endpoints
miss N_H(p) can absorb p whenever that neighbor-induced graph contains a vertex
with two internal neighbors. All degree bounds below use literal neighbor counts.
-/

namespace OneDeletionSparse9
open MixedInterface9 SparseBoundary9

/-- Generic one-deletion path extension.  An internal sparse-boundary vertex
forces an edge that can be subdivided by the omitted vertex. -/
theorem one_deletion_path_extension {V : Type} {n : Nat}
    {E : V → V → Prop} {p t : V} {R : V → Prop}
    (Q : PathOn n E (fun v => v ≠ p))
    (symm : ∀ x y, E x y → E y x)
    (ht : R t) (htp : t ≠ p)
    (hfirst : ¬R (Q.vertex 0)) (hlast : ¬R (Q.vertex (n-1)))
    (toP : ∀ v, R v → E p v)
    (capacity : ∀ x y, x ≠ p → y ≠ p → ¬R x → ¬R y →
      E t x → E t y → x = y) :
    ∃ H : Hamilton (n+1) E, H.vertex 0 = Q.vertex 0 := by
  obtain ⟨k,hk,hkt⟩ := (Q.support t).mp htp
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
  obtain ⟨Q',hroot,_⟩ := subdivide_path Q p (by simp) hi
    (symm _ _ (toP _ hir)) (toP _ hi1r)
  have allSupport : ∀ v, v ≠ p ∨ v = p := by
    intro v
    by_cases h : v=p
    · exact Or.inr h
    · exact Or.inl h
  let H : Hamilton (n+1) E :=
    ⟨Q'.vertex,Q'.injective,fun v => (Q'.support v).mp (allSupport v),Q'.step⟩
  exact ⟨H,hroot⟩

/-- The source-faithful one-deletion theorem. A rooted Hamilton path on H-p with
both endpoints outside N_H(p), together with absence of the corresponding old
rooted Hamilton path, forces H[N_H(p)] to have maximum degree at most one.
No bound on the order or extra assumption about the degree of p is needed. -/
theorem one_deletion_neighborhood_obstruction {n : Nat}
    (E : Fin (n+1) → Fin (n+1) → Bool) {p : Fin (n+1)}
    (hsymm : ∀ x y, E x y = E y x) (hloop : ∀ x, E x x = false)
    (hdeg : ∀ v, Degree E v ≤ 4)
    (Q : PathOn n (fun x y => E x y = true) (fun v => v ≠ p))
    (hfirst : E p (Q.vertex 0) = false)
    (hlast : E p (Q.vertex (n-1)) = false)
    (hno : ¬∃ H : Hamilton (n+1) (fun x y => E x y = true),
      H.vertex 0 = Q.vertex 0) :
    ¬DoubleInside E p := by
  rintro ⟨t,r,s,hrs,hpt,hpr,hps,htr,hts⟩
  have htp : E t p = true := by rw [hsymm t p]; exact hpt
  have hprne : p ≠ r := by intro heq; subst r; simp [hloop] at hpr
  have hpsne : p ≠ s := by intro heq; subst s; simp [hloop] at hps
  have htpne : t ≠ p := by intro heq; subst t; simp [hloop] at hpt
  apply hno
  apply one_deletion_path_extension (R := fun v => E p v = true) Q
    (fun x y h => by rw [hsymm y x]; exact h) hpt htpne
    (by simp [hfirst]) (by simp [hlast]) (fun _ h => h) ?_
  intro x y hxp hyp hnx hny htx hty
  have hxr : x ≠ r := by intro heq; exact hnx (by simpa [heq] using hpr)
  have hxs : x ≠ s := by intro heq; exact hnx (by simpa [heq] using hps)
  have hyr : y ≠ r := by intro heq; exact hny (by simpa [heq] using hpr)
  have hys : y ≠ s := by intro heq; exact hny (by simpa [heq] using hps)
  exact neighbor_budget_four E (hdeg t) hprne hpsne hrs htp htr hts htx hty
    hxp hxr hxs hyp hyr hys

/-- A list of length three supplies three literal entries. -/
private theorem list_length_three {V : Type} (l : List V) (hlen : l.length=3) :
    ∃ r s t, l=[r,s,t] := by
  cases l with
  | nil => simp at hlen
  | cons r rs =>
    cases rs with
    | nil => simp at hlen
    | cons s ss =>
      cases ss with
      | nil => simp at hlen
      | cons t ts =>
        cases ts with
        | nil => exact ⟨r,s,t,rfl⟩
        | cons u us => simp at hlen

/-- Degree three is literal cardinality, not an assumed named-neighbor list. -/
theorem degree_three_neighbors {N : Nat} (E : Fin N → Fin N → Bool)
    {p : Fin N} (hdegree : Degree E p = 3) :
    ∃ r s t, r ≠ s ∧ r ≠ t ∧ s ≠ t ∧
      E p r = true ∧ E p s = true ∧ E p t = true := by
  let ns := (List.finRange N).filter (E p)
  have hlen : ns.length=3 := by
    simpa [ns,Degree,List.countP_eq_length_filter] using hdegree
  have hnd : ns.Nodup := List.Nodup.sublist List.filter_sublist (List.nodup_finRange N)
  obtain ⟨r,s,t,heq⟩ := list_length_three ns hlen
  have hdist : r ≠ s ∧ r ≠ t ∧ s ≠ t := by simpa [heq,and_assoc] using hnd
  have hr : r ∈ ns := by rw [heq]; simp
  have hs : s ∈ ns := by rw [heq]; simp
  have ht : t ∈ ns := by rw [heq]; simp
  exact ⟨r,s,t,hdist.1,hdist.2.1,hdist.2.2,
    (List.mem_filter.mp hr).2,(List.mem_filter.mp hs).2,(List.mem_filter.mp ht).2⟩

/-- A three-vertex neighborhood of maximum induced degree at most one contains
two nonadjacent vertices, with all statements phrased in actual adjacency. -/
theorem nonadjacent_neighbors_of_sparse_degree_three {N : Nat}
    (E : Fin N → Fin N → Bool) {p : Fin N}
    (hdegree : Degree E p = 3) (hsparse : ¬DoubleInside E p) :
    ∃ r s, r ≠ s ∧ E p r = true ∧ E p s = true ∧ E r s = false := by
  obtain ⟨r,s,t,hrs,hrt,hst,hpr,hps,hpt⟩ := degree_three_neighbors E hdegree
  cases hros : E r s
  · exact ⟨r,s,hrs,hpr,hps,hros⟩
  · cases hrot : E r t
    · exact ⟨r,t,hrt,hpr,hpt,hrot⟩
    · exact False.elim (hsparse ⟨r,s,t,hst,hpr,hps,hpt,hros,hrot⟩)

/-- Literal induced claw witness. For a symmetric, loop-free adjacency matrix,
these conditions say exactly that the four vertices induce K_{1,3}. -/
def ClawAt {V : Type} (G : V → V → Bool) (z : V) : Prop :=
  ∃ a b c, z ≠ a ∧ z ≠ b ∧ z ≠ c ∧ a ≠ b ∧ a ≠ c ∧ b ≠ c ∧
    G z a = true ∧ G z b = true ∧ G z c = true ∧
    G a b = false ∧ G a c = false ∧ G b c = false

/-- Transfer the sparse three-neighbor obstruction to the ambient graph. The
extra low neighbor is separate from the embedded H and misses every H-neighbor
of p, precisely as in the one-shared-port model. -/
theorem ambient_claw_of_sparse_degree_three {N : Nat} {W : Type}
    (E : Fin N → Fin N → Bool) (G : W → W → Bool)
    (embed : Fin N → W) (low : W) {p : Fin N}
    (hinj : ∀ x y, embed x = embed y → x=y)
    (hoff : ∀ x, low ≠ embed x)
    (hagree : ∀ x y, G (embed x) (embed y) = E x y)
    (hloop : E p p = false)
    (hdegree : Degree E p = 3) (hsparse : ¬DoubleInside E p)
    (hlow : G (embed p) low = true)
    (hmiss : ∀ x, E p x = true → G low (embed x) = false) :
    ClawAt G (embed p) := by
  obtain ⟨r,s,hrs,hpr,hps,hrsz⟩ := nonadjacent_neighbors_of_sparse_degree_three
    E hdegree hsparse
  have hprne : p ≠ r := by intro heq; subst r; simp [hloop] at hpr
  have hpsne : p ≠ s := by intro heq; subst s; simp [hloop] at hps
  refine ⟨low,embed r,embed s,Ne.symm (hoff p),?_,?_,hoff r,hoff s,?_,
    hlow,?_,?_,hmiss r hpr,hmiss s hps,?_⟩
  · intro heq; exact hprne (hinj p r heq)
  · intro heq; exact hpsne (hinj p s heq)
  · intro heq; exact hrs (hinj r s heq)
  · simpa [hagree] using hpr
  · simpa [hagree] using hps
  · simpa [hagree] using hrsz

/-- Complete local consequence for the ambient mixed-branch graph: the omitted
upper degree-three port is itself the center of an explicit induced claw. -/
theorem one_deletion_forces_ambient_claw {n : Nat} {W : Type}
    (E : Fin (n+1) → Fin (n+1) → Bool) (G : W → W → Bool)
    (embed : Fin (n+1) → W) (low : W) {p : Fin (n+1)}
    (hsymm : ∀ x y, E x y = E y x) (hloop : ∀ x, E x x = false)
    (hdeg : ∀ v, Degree E v ≤ 4) (hdegree : Degree E p = 3)
    (Q : PathOn n (fun x y => E x y = true) (fun v => v ≠ p))
    (hfirst : E p (Q.vertex 0) = false)
    (hlast : E p (Q.vertex (n-1)) = false)
    (hno : ¬∃ H : Hamilton (n+1) (fun x y => E x y = true),
      H.vertex 0 = Q.vertex 0)
    (hinj : ∀ x y, embed x = embed y → x=y)
    (hoff : ∀ x, low ≠ embed x)
    (hagree : ∀ x y, G (embed x) (embed y) = E x y)
    (hlow : G (embed p) low = true)
    (hmiss : ∀ x, E p x = true → G low (embed x) = false) :
    ClawAt G (embed p) := by
  have hsparse := one_deletion_neighborhood_obstruction E hsymm hloop hdeg Q
    hfirst hlast hno
  exact ambient_claw_of_sparse_degree_three E G embed low hinj hoff hagree
    (hloop p) hdegree hsparse hlow hmiss

#print axioms one_deletion_path_extension
#print axioms one_deletion_neighborhood_obstruction
#print axioms degree_three_neighbors
#print axioms nonadjacent_neighbors_of_sparse_degree_three
#print axioms ambient_claw_of_sparse_degree_three
#print axioms one_deletion_forces_ambient_claw
end OneDeletionSparse9
