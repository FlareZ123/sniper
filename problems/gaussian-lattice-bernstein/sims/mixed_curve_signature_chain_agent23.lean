import Lean

universe u v

/-- Eleven nested nonempty signatures with strict final inclusion would
    put ten distinct nodes in the intersection of two distinct curves.

    This isolates the finite combinatorial core of the K^10 = 0 argument.
    Geometric Bezout is represented by hcap; it is not formalized here. -/
theorem no_ten_chain
    {Curve : Type u} {Point : Type v}
    (sig : Fin 11 → Curve → Prop)
    (pt : Fin 11 → Point)
    (hpt : Function.Injective pt)
    (hbottom : ∃ c, sig 10 c)
    (hstep : ∀ c, sig 10 c → sig 9 c)
    (hstrict : ∃ d, sig 9 d ∧ ¬ sig 10 d)
    (hnested : ∀ i : Fin 10, ∀ c, sig 9 c → sig (Fin.castSucc i) c)
    (hcap : ∀ c d, c ≠ d →
      (∀ i : Fin 10, sig (Fin.castSucc i) c ∧ sig (Fin.castSucc i) d) →
      ¬ Function.Injective (fun i : Fin 10 => pt (Fin.castSucc i))) : False := by
  obtain ⟨c, hc⟩ := hbottom
  obtain ⟨d, hd, hnd⟩ := hstrict
  have hc9 : sig 9 c := hstep c hc
  have hcd : c ≠ d := by
    intro h
    subst d
    exact hnd hc
  have hmem : ∀ i : Fin 10, sig (Fin.castSucc i) c ∧ sig (Fin.castSucc i) d := by
    intro i
    exact ⟨hnested i c hc9, hnested i d hd⟩
  have hcomp : Function.Injective (fun i : Fin 10 => pt (Fin.castSucc i)) := by
    intro i j heq
    have hcast : (Fin.castSucc i : Fin 11) = Fin.castSucc j := hpt heq
    exact Fin.castSucc_inj.mp hcast
  exact (hcap c d hcd hmem) hcomp
