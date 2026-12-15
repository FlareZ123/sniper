import Lean

universe u v

/-- A strict chain of n+1 nonempty signatures, with pairwise curve
    intersections containing fewer than n distinct points, is impossible.

    This is the finite combinatorial core of the general K^d=0
    incidence-inversion argument. The geometric intersection cap is hcap. -/
theorem no_long_chain
    (n : Nat)
    {Curve : Type u} {Point : Type v}
    (sig : Nat → Curve → Prop)
    (pt : Nat → Point)
    (hpt : Function.Injective pt)
    (hbottom : ∃ c, sig n c)
    (hstep : ∀ c, sig n c → sig (n - 1) c)
    (hstrict : ∃ d, sig (n - 1) d ∧ ¬ sig n d)
    (hnested : ∀ i : Fin n, ∀ c, sig (n - 1) c → sig i.val c)
    (hcap : ∀ c d, c ≠ d →
      (∀ i : Fin n, sig i.val c ∧ sig i.val d) →
      ¬ Function.Injective (fun i : Fin n => pt i.val)) : False := by
  obtain ⟨c, hc⟩ := hbottom
  obtain ⟨d, hd, hnd⟩ := hstrict
  have hcPrev : sig (n - 1) c := hstep c hc
  have hcd : c ≠ d := by
    intro h
    subst d
    exact hnd hc
  have hmem : ∀ i : Fin n, sig i.val c ∧ sig i.val d := by
    intro i
    exact ⟨hnested i c hcPrev, hnested i d hd⟩
  have hcomp : Function.Injective (fun i : Fin n => pt i.val) := by
    intro i j heq
    apply Fin.ext
    exact congrArg id (hpt heq)
  exact (hcap c d hcd hmem) hcomp

#print axioms no_long_chain
