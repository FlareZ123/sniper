import Std

namespace RootPathCounts90

-- A finite list of marked vertices; the two Boolean predicates record
-- crossing a fixed tree-edge cut in opposite directions.
def outP {V R : Type} (s : V → Bool) (root : R → V) (f : V → R) (x : V) : Bool :=
  s x && !(s (root (f x)))
def inP {V R : Type} (s : V → Bool) (root : R → V) (f : V → R) (x : V) : Bool :=
  !(s x) && s (root (f x))

theorem cut_balance {V R : Type} (s : V → Bool) (root : R → V)
    (f : V → R) (xs : List V) :
    xs.countP s + xs.countP (inP s root f) =
      xs.countP (fun x => s (root (f x))) + xs.countP (outP s root f) := by
  induction xs with
  | nil => simp
  | cons x xs ih =>
    simp only [List.countP_cons]
    cases hs : s x <;> cases ht : s (root (f x)) <;>
      simp [outP, inP, hs, ht] <;> omega

-- Equality of the counts at all roots entails equality of target-side counts
-- for any cut, via permutation of the finite list of labels.
theorem target_counts {V R : Type} [BEq R] [LawfulBEq R]
    (s : V → Bool) (root : R → V) (f g : V → R) (xs : List V)
    (hc : ∀ r, (xs.map f).count r = (xs.map g).count r) :
    xs.countP (fun x => s (root (f x))) =
      xs.countP (fun x => s (root (g x))) := by
  have hp : (xs.map f).Perm (xs.map g) := List.perm_iff_count.mpr hc
  simpa only [List.countP_map, Function.comp_def] using hp.countP_eq (fun r => s (root r))

theorem positive_witness {V : Type} (p : V → Bool) (xs : List V)
    (h : 0 < xs.countP p) : ∃ x ∈ xs, p x = true := by
  classical
  by_cases hn : ∃ x ∈ xs, p x = true
  · exact hn
  · have hz : xs.countP p = 0 := List.countP_eq_zero.mpr (by
      intro x hx hpx
      exact hn ⟨x, hx, hpx⟩)
    omega

theorem witness_positive {V : Type} (p : V → Bool) (xs : List V)
    {x : V} (hx : x ∈ xs) (hp : p x = true) : 0 < xs.countP p := by
  by_cases hn : 0 < xs.countP p
  · exact hn
  · have hz : xs.countP p = 0 := by omega
    exact False.elim ((List.countP_eq_zero.mp hz x hx) hp)

-- Connected root regions cannot route marks in both directions across a
-- tree edge. The premise states the actual edge endpoint belongs to the
-- root region whenever that mark's root path crosses the edge.
theorem no_opposing {V R : Type} (s : V → Bool) (root : R → V)
    (f : V → R) (xs : List V) (u : V)
    (hc : ∀ x ∈ xs, s x ≠ s (root (f x)) → f u = f x) :
    xs.countP (outP s root f) = 0 ∨ xs.countP (inP s root f) = 0 := by
  by_cases ho0 : xs.countP (outP s root f) = 0
  · exact Or.inl ho0
  by_cases hi0 : xs.countP (inP s root f) = 0
  · exact Or.inr hi0
  exfalso
  have ho : 0 < xs.countP (outP s root f) := by omega
  have hi : 0 < xs.countP (inP s root f) := by omega
  obtain ⟨x, hx, hxo⟩ := positive_witness _ _ ho
  obtain ⟨y, hy, hyi⟩ := positive_witness _ _ hi
  have hxs : s x = true ∧ s (root (f x)) = false := by
    simpa [outP, Bool.and_eq_true] using hxo
  have hys : s y = false ∧ s (root (f y)) = true := by
    simpa [inP, Bool.and_eq_true] using hyi
  have hxf : f u = f x := hc x hx (by simp [hxs.1,hxs.2])
  have hyf : f u = f y := hc y hy (by simp [hys.1,hys.2])
  have he : f x = f y := hxf.symm.trans hyf
  rw [he, hys.2] at hxs
  exact Bool.noConfusion hxs.2

-- Signed balance plus one-directional transport determines both counts.
theorem flux_unique (a b c d : Nat) (hab : a = 0 ∨ b = 0)
    (hcd : c = 0 ∨ d = 0) (h : a + d = c + b) : a = c ∧ b = d := by
  rcases hab with ha | hb <;> rcases hcd with hc | hd <;> omega

theorem same_flux {V R : Type} [BEq R] [LawfulBEq R]
    (s : V → Bool) (root : R → V) (f g : V → R) (xs : List V) (u : V)
    (hf : ∀ x ∈ xs, s x ≠ s (root (f x)) → f u = f x)
    (hg : ∀ x ∈ xs, s x ≠ s (root (g x)) → g u = g x)
    (hc : ∀ r, (xs.map f).count r = (xs.map g).count r) :
    xs.countP (outP s root f) = xs.countP (outP s root g) ∧
    xs.countP (inP s root f) = xs.countP (inP s root g) := by
  have h1 := cut_balance s root f xs
  have h2 := cut_balance s root g xs
  have ht := target_counts s root f g xs hc
  exact flux_unique _ _ _ _ (no_opposing s root f xs u hf)
    (no_opposing s root g xs u hg) (by omega)

-- A walk along allowed undirected edges. This definition has actual edge
-- endpoints and no reachability or path equality is assumed by fiat.
inductive Walk {V E : Type} (ends : E → V × V) (allowed : E → Prop) : V → V → Prop where
  | refl (v : V) : Walk ends allowed v v
  | forward (e : E) {v : V} : allowed e →
      Walk ends allowed (ends e).2 v → Walk ends allowed (ends e).1 v
  | backward (e : E) {v : V} : allowed e →
      Walk ends allowed (ends e).1 v → Walk ends allowed (ends e).2 v

theorem walk_constant {V E R : Type} {ends : E → V × V} {allowed : E → Prop}
    (f : V → R) (h : ∀ e, allowed e → f (ends e).1 = f (ends e).2)
    {v w : V} (p : Walk ends allowed v w) : f v = f w := by
  induction p with
  | refl => rfl
  | forward e he p ih => exact (h e he).trans ih
  | backward e he p ih => exact (h e he).symm.trans ih

-- If an edge separates a mark from its assigned root under f, equality of
-- fluxes means some mark under g also crosses it.
theorem same_used_edge {V R : Type} [BEq R] [LawfulBEq R]
    (s : V → Bool) (root : R → V) (f g : V → R) (xs : List V) (u : V)
    (hf : ∀ x ∈ xs, s x ≠ s (root (f x)) → f u = f x)
    (hg : ∀ x ∈ xs, s x ≠ s (root (g x)) → g u = g x)
    (hc : ∀ r, (xs.map f).count r = (xs.map g).count r)
    {x : V} (hx : x ∈ xs) (hsep : s x ≠ s (root (f x))) :
    ∃ y ∈ xs, s y ≠ s (root (g y)) := by
  have hflux := same_flux s root f g xs u hf hg hc
  cases hs : s x <;> cases ht : s (root (f x))
  · exact False.elim (hsep (hs.trans ht.symm))
  · have hp : inP s root f x = true := by simp [inP, hs, ht]
    have hp' := witness_positive _ _ hx hp
    rw [hflux.2] at hp'
    obtain ⟨y,hy,hyi⟩ := positive_witness _ _ hp'
    have hy' : s y = false ∧ s (root (g y)) = true := by
      simpa [inP, Bool.and_eq_true] using hyi
    exact ⟨y,hy,by simp [hy'.1,hy'.2]⟩
  · have hp : outP s root f x = true := by simp [outP, hs, ht]
    have hp' := witness_positive _ _ hx hp
    rw [hflux.1] at hp'
    obtain ⟨y,hy,hyo⟩ := positive_witness _ _ hp'
    have hy' : s y = true ∧ s (root (g y)) = false := by
      simpa [outP, Bool.and_eq_true] using hyo
    exact ⟨y,hy,by simp [hy'.1,hy'.2]⟩
  · exact False.elim (hsep (hs.trans ht.symm))

-- Tree specialization: s e is a side of the cut after removing tree edge e.
-- hf/hg follow from connected root regions: both endpoints of any separating
-- edge are on the mark's unique root path. hpaths is the unique simple root
-- path, all of whose edges separate the mark from its root. The theorem
-- proves the count-vector injection, not the existence of graph-theoretic
-- tree cuts or their unique paths (those bridges are proved in the note).
theorem root_assignments_unique {V E R : Type} [BEq R] [LawfulBEq R]
    (ends : E → V × V) (side : E → V → Bool) (root : R → V)
    (f g : V → R) (xs : List V)
    (hgroot : ∀ r, g (root r) = r)
    (hf : ∀ e x, x ∈ xs → side e x ≠ side e (root (f x)) →
      f (ends e).1 = f x ∧ f (ends e).2 = f x)
    (hg : ∀ e x, x ∈ xs → side e x ≠ side e (root (g x)) →
      g (ends e).1 = g x ∧ g (ends e).2 = g x)
    (hpaths : ∀ x, x ∈ xs →
      Walk ends (fun e => side e x ≠ side e (root (f x))) x (root (f x)))
    (hc : ∀ r, (xs.map f).count r = (xs.map g).count r) :
    ∀ x, x ∈ xs → f x = g x := by
  intro x hx
  have hconst : ∀ e, side e x ≠ side e (root (f x)) →
      g (ends e).1 = g (ends e).2 := by
    intro e he
    obtain ⟨y, hy, hsep⟩ := same_used_edge (side e) root f g xs (ends e).1
      (fun z hz hs => (hf e z hz hs).1) (fun z hz hs => (hg e z hz hs).1) hc hx he
    have h := hg e y hy hsep
    exact h.1.trans h.2.symm
  have h := walk_constant g hconst (hpaths x hx)
  rw [hgroot] at h
  exact h.symm

-- A smaller 11-edge counterexample to JS 8.9: 3, 4, 4 parallel
-- copies, each bundle of capacity one. Since ln 2 > 56/81, these
-- rational lower bounds suffice for the three-cut plus full-path mass.
def a3 : Nat := 299^3 - 243^3
def b3 : Nat := 243^3
def a4 : Nat := 95^4 - 81^4
def b4 : Nat := 81^4

theorem smaller_counterexample :
    a3*a4^2 + 2*a3*a4*b4 + a4^2*b3 > 3*b3*b4^2 := by decide

#print axioms smaller_counterexample
#print axioms cut_balance
#print axioms target_counts
#print axioms no_opposing
#print axioms flux_unique
#print axioms same_flux
#print axioms walk_constant
#print axioms same_used_edge
#print axioms root_assignments_unique

end RootPathCounts90
