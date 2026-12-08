import Std
namespace MultipleOutsiders60

/-- Image core positions of a noncheap cycle must be immediately before
an exceptional position, in cyclic indexing. The abstract cut conditions
are proved by literal forward/backward two-row cuts. -/
theorem image_boundary {α : Type} (C S : α → Prop) (next : α → α)
    (f : α → α)
    (maps : ∀ i, C i → S (f i))
    (onImage : ∀ i, C i → S i → f i=next i)
    (noAdj : ∀ i, C i → C (next i) → S i → ¬ S (next i)) :
    ∀ i, C i → S i → ¬ C (next i) := by
  intro i hc hs hn
  have h := maps i hc
  rw [onImage i hc hs] at h
  exact noAdj i hc hn hs h

/-- A core outsider in the active word must be an outgoing or incoming
label of an exceptional move. The flexible crossing exclusions reduce
this further to an uncrossed outsider move. -/
theorem pure_boundary {α : Type} (C S P X : α → Prop) (next : α → α)
    (f : α → α)
    (maps : ∀ i, C i → S (f i))
    (boundary : ∀ i, C i → S i → ¬ C (next i))
    (types : ∀ i, ¬ C i → P i ∨ X i)
    (noCrossOut : ∀ i, S i → ¬ X i)
    (noCrossIn : ∀ i, S i → ¬ X (next i)) :
    ∀ i, C i → P (f i) ∨ P (next (f i)) := by
  intro i hc
  have hs := maps i hc
  by_cases h : C (f i)
  · rcases types (next (f i)) (boundary (f i) h hs) with hp | hx
    · exact Or.inr hp
    · exact False.elim (noCrossIn (f i) hs hx)
  · rcases types (f i) h with hp | hx
    · exact Or.inl hp
    · exact False.elim (noCrossOut (f i) hs hx)

/-- At a dynamic row, a mixed original block contains at most one core
visit and one outsider visit. A singleton outsider block that repeats
that row has both crossed children cheap, so charged visits are bounded
by the original block's outsider budget. -/
theorem per_block_charge {t n b : Nat} (ht : 1≤t) (hn : n≤2)
    (hb : b≤n) (single : t=1 → n=2 → b=0) : b≤t := by
  by_cases h : t=1
  · by_cases h2 : n=2
    · have h0 := single h h2; omega
    · omega
  · omega

inductive Budget : List Nat → List Nat → Prop where
  | nil : Budget [] []
  | cons {t b ts bs} : b≤t → Budget ts bs → Budget (t::ts) (b::bs)

theorem sum_budget (ts bs : List Nat) (h : Budget ts bs) :
    bs.sum≤ts.sum := by
  induction h with
  | nil => simp
  | cons hxy hrest ih => simp only [List.sum_cons]; omega

/-- A selected dynamic row supplies the universal sharp credit whenever
its charged visits fit the total agreement budget. -/
theorem dynamic_credit {r T c g b U F : Nat}
    (visits : r-c≤g+b) (charge : b≤U)
    (agreements : F+c≤T) (balance : U≤F) : r≤T+g := by omega

theorem refined_dynamic_credit {r T c g I own b : Nat}
    (visits : r-c≤g+b) (charge : b≤I-1+own)
    (budget : c+(I-1+own)≤T) : r≤T+g := by omega

theorem fixed_incidence_credit {r T c g F I b : Nat}
    (hF : 1≤F) (visits : r-1-c≤g+b)
    (charge : b≤F-1+I) (budget : F+c+I≤T) : r≤T+g := by omega

/-- Distinct leaf rotations cannot charge the same original pure
outsider arc. This finite-list bound does not require distinct labels. -/
theorem injective_arc_budget {A : Type} (charges incident : List A)
    (nd : charges.Nodup) (cover : ∀ a, a∈charges → a∈incident) :
    charges.length≤incident.length := nd.length_le_of_subset cover

#print axioms image_boundary
#print axioms pure_boundary
#print axioms per_block_charge
#print axioms sum_budget
#print axioms dynamic_credit
#print axioms refined_dynamic_credit
#print axioms fixed_incidence_credit
#print axioms injective_arc_budget
end MultipleOutsiders60
