import PortClique39
namespace PortRigidity39
set_option maxHeartbeats 1000000

/-- Precise interface at the isolated degree-two center of the efficient block
system. A and B are the two nonempty port classes, with the smaller class A
all cubic; Bc lists the cubic members of B. C lists the cubic neighbors of each
cubic block. These hypotheses follow from the literal star exchanges and girth
as explained in the companion manuscript. -/
structure IsolatedLow (G : PortGraph) (A B Bc : List Nat)
    (C : Nat → List Nat) (w : Nat → Nat → Nat) : Prop where
  ABn : (A++B).Nodup
  Bcn : Bc.Nodup
  Bcsub : Bc ⊆ B
  Apos : 0<A.length
  ordered : A.length≤B.length
  smallA : A.length≤4
  smallBc : Bc.length≤4
  cn : ∀ u∈A++Bc, (C u).Nodup
  csub : ∀ u∈A++Bc, C u ⊆ (A++Bc).erase u
  localA : ∀ e∈A, LocalPorts G e (C e) B Bc (w e)
  localB : ∀ f∈Bc, LocalPorts G f (C f) A A (w f)
  nonisolatedA : ∀ e∈A, (nonisolated G e (C e)).length≤4
  noncubicBound : Bc.length<B.length → A.length≤Bc.length

/-- The isolated-low branch is impossible without SAT or an order bound.
The earlier geometric reductions are explicit hypotheses, not opaque axioms. -/
theorem isolated_low_impossible (G : PortGraph) (A B Bc : List Nat)
    (C : Nat → List Nat) (w : Nat → Nat → Nat)
    (L : IsolatedLow G A B Bc C w) : False := by
  let W := A++Bc
  have hAn := (List.nodup_append.mp L.ABn).1
  have hBn := (List.nodup_append.mp L.ABn).2.1
  have hdisj : ∀ a∈A, ∀ b∈Bc, a≠b := by
    intro a ha b hb
    exact (List.nodup_append.mp L.ABn).2.2 a ha b (L.Bcsub hb)
  have hWn : W.Nodup := List.nodup_append.mpr ⟨hAn,L.Bcn,hdisj⟩
  have hWa (e : Nat) (he : e∈A) : e∈W := List.mem_append.mpr (Or.inl he)
  have hWb (f : Nat) (hf : f∈Bc) : f∈W := List.mem_append.mpr (Or.inr hf)
  have hCbound (u : Nat) (hu : u∈W) : (C u).length ≤ A.length+Bc.length-1 := by
    have hb := (L.cn u hu).length_le_of_subset (L.csub u hu)
    rw [List.length_erase_of_mem hu] at hb
    simpa [W] using hb
  have hcubic : ∀ u∈W, Cubic G u := by
    intro u hu
    rcases List.mem_append.mp hu with h | h
    · exact (L.localA u h).cubic_e
    · exact (L.localB u h).cubic_e
  have hAle : ∀ e∈A, Bc.length+2*B.length ≤ 2*(C e).length := by
    intro e he
    exact local_savings (L.localA e he)
  have hBe : ∀ f∈Bc, A.length+2*A.length ≤ 2*(C f).length := by
    intro f hf
    exact local_savings (L.localB f hf)
  have hfull (u : Nat) (hu : u∈W) (hlen : (C u).length=A.length+Bc.length-1) :
      ∀ v∈W, u≠v → G.E u v = true := by
    have heq : (C u).length=(W.erase u).length := by
      rw [List.length_erase_of_mem hu]
      simpa [W] using hlen
    have hs : W.erase u ⊆ C u := full_subset _ _ (L.cn u hu) (L.csub u hu) heq
    intro v hv hne
    have hv' := hs ((List.mem_erase_of_ne hne.symm).mpr hv)
    rcases List.mem_append.mp hu with ha | hb
    · exact (L.localA u ha).Ce v hv'
    · exact (L.localB u hb).Ce v hv'
  have he := headD_mem_of_nonempty (List.ne_nil_of_length_pos L.Apos) 0
  let e := A.headD 0
  have he' : e∈A := he
  have h1 := hAle e he'
  have h2 := hCbound e (hWa e he')
  have hsum : Bc.length+2*B.length ≤ 2*(A.length-1+Bc.length) := by
    have := L.Apos
    omega
  have hcases := possible_parameters A.length B.length Bc.length L.Apos L.ordered L.smallA
    (L.Bcn.length_le_of_subset L.Bcsub) L.smallBc hsum L.noncubicBound
  rcases hcases with h22 | h33 | h34 | h44 | h45
  · obtain ⟨ha,hb,hc⟩ := h22
    have hbsub := full_subset Bc B L.Bcn L.Bcsub (by omega)
    exact no_two_by_two (L.localA e he') hbsub hb (by omega)
  · obtain ⟨ha,hb,hc⟩ := h33
    have hlen : 6≤W.length := by simp [W,ha,hc]
    apply no_cubic_clique_six G W hWn hlen hcubic
    intro u hu
    apply hfull u hu
    have hcb := hCbound u hu
    rcases List.mem_append.mp hu with hu' | hu'
    · have h := hAle u hu'
      omega
    · have h := hBe u hu'
      omega
  · obtain ⟨ha,hb,hc⟩ := h34
    have hpartner := four_partner_bound G A B Bc C w hAn hdisj L.Apos hc L.localA L.nonisolatedA
    have hBcClique := hpartner.2 ha
    have hAfull (u : Nat) (hu : u∈A) : ∀ v∈W, u≠v → G.E u v = true := by
      apply hfull u (hWa u hu)
      have h := hAle u hu
      have hh := hCbound u (hWa u hu)
      omega
    have hlen : 6≤W.length := by simp [W,ha,hc]
    apply no_cubic_clique_six G W hWn hlen hcubic
    intro u hu v hv hne
    rcases List.mem_append.mp hu with hu' | hu'
    · exact hAfull u hu' v hv hne
    · rcases List.mem_append.mp hv with hv' | hv'
      · exact (G.sym u v).trans (hAfull v hv' u hu hne.symm)
      · exact hBcClique u hu' v hv' hne
  · obtain ⟨ha,hb,hc⟩ := h44
    have h := (four_partner_bound G A B Bc C w hAn hdisj L.Apos hc L.localA L.nonisolatedA).1
    omega
  · obtain ⟨ha,hb,hc⟩ := h45
    have h := (four_partner_bound G A B Bc C w hAn hdisj L.Apos hc L.localA L.nonisolatedA).1
    omega

#print axioms isolated_low_impossible
end PortRigidity39
