import Std

namespace WedgeCollision81

/-- A two-element bag equality has exactly the two indicated matchings. -/
theorem pair_perm_cases {A : Type} {a b c x : A}
    (h : List.Perm [c,x] [a,b]) :
    (c = a ∧ x = b) ∨ (c = b ∧ x = a) := by
  have hc : c ∈ [a,b] := h.mem_iff.mp (by simp)
  simp only [List.mem_cons, List.mem_nil_iff, or_false] at hc
  rcases hc with hca | hcb
  · subst c
    left
    refine ⟨rfl, ?_⟩
    have hp := List.Perm.cons_inv h
    simpa using hp
  · subst c
    right
    refine ⟨rfl, ?_⟩
    have h' : List.Perm [b,x] [b,a] := h.trans (List.Perm.swap b a [])
    have hp := List.Perm.cons_inv h'
    simpa using hp

/-- When the root is in arm a, the unmarked other arm b strictly shrinks.
    Equality with the satellite signal forces the satellite to equal b,
    and the shortened b to equal a, so b must be strictly larger. -/
theorem ambiguous_from_a {A : Type} (size : A → Nat) {a b c x : A}
    (hs : size x < size b) (h : List.Perm [c,x] [a,b]) :
    c = b ∧ x = a ∧ size a < size b := by
  rcases pair_perm_cases h with ⟨hc,hx⟩ | ⟨hc,hx⟩
  · subst x
    omega
  · subst x
    exact ⟨hc,rfl,hs⟩

/-- Symmetric result for a root in arm b. -/
theorem ambiguous_from_b {A : Type} (size : A → Nat) {a b c x : A}
    (hs : size x < size a) (h : List.Perm [c,x] [a,b]) :
    c = a ∧ x = b ∧ size b < size a := by
  rcases pair_perm_cases h with ⟨hc,hx⟩ | ⟨hc,hx⟩
  · subst x
    exact ⟨hc,rfl,hs⟩
  · subst x
    omega

/-- The collision criterion is strictly weaker than c != a,b: equality
    with a smaller or equal-sized arm can never cause a false signal. -/
theorem no_collision_unless_larger {A : Type} (size : A → Nat)
    {a b c x : A}
    (hshrink : size x < size a ∨ size x < size b)
    (hguard : (c ≠ a ∨ size a ≤ size b) ∧ (c ≠ b ∨ size b ≤ size a)) :
    ¬ List.Perm [c,x] [a,b] := by
  intro h
  rcases hshrink with ha | hb
  · obtain ⟨hc,_,hlt⟩ := ambiguous_from_b size ha h
    rcases hguard.1 with hne | hle
    · exact hne hc
    · omega
  · obtain ⟨hc,_,hlt⟩ := ambiguous_from_a size hb h
    rcases hguard.2 with hne | hle
    · exact hne hc
    · omega

/-- A degree-drop card has only one unmarked branch and cannot look like
    a satellite card, even when branch types coincide. -/
theorem drop_not_satellite {A : Type} {a b c : A} :
    ¬ List.Perm [c] [a,b] := by
  intro h
  have hn := h.length_eq
  simp at hn

/-- A direct form of the singleton-or-pair lemma used by the earlier
    branch-separation argument (including p-degree-drop cards). -/
theorem inner_signal_cases {A : Type} {c : A} {xs : List A}
    (h : xs.Perm [c] ∨ ∃ x, xs.Perm [c,x]) : c ∈ xs := by
  rcases h with hp | ⟨x,hp⟩
  · exact hp.mem_iff.mpr (by simp)
  · exact hp.mem_iff.mpr (by simp)

/-- The rootward remainder along one arm strictly decreases in order as
    the antipodal cut advances; hence it can equal the other arm at most
    at one projection index. -/
theorem one_projection {A : Type} (size : A → Nat)
    (rem : Nat → A) (hmono : ∀ i j, i < j → size (rem j) < size (rem i))
    {i j : Nat} {b : A} (hi : rem i = b) (hj : rem j = b) : i = j := by
  by_cases hne : i = j
  · exact hne
  · have h : i < j ∨ j < i := by omega
    rcases h with h | h
    · have hh := hmono i j h
      rw [hi,hj] at hh
      omega
    · have hh := hmono j i h
      rw [hi,hj] at hh
      omega

/-- Removing the two external arms from a satellite card is valid even
    when one or both external types equal the marked branch type. -/
theorem erase_satellite_arms {A : Type} [BEq A] [LawfulBEq A]
    {a b : A} {unmarked : List A} (h : unmarked.Perm [a,b]) :
    ((unmarked.erase a).erase b).Perm [] := by
  have hp := (h.erase a).erase b
  simpa using hp

/-- Component-deck addition and cancellation, expressed as exact finite
    multiplicity functions.  No distinction between equal card types or
    labeling of their roots is needed. -/
theorem residual_unique {A : Type} {global inner sat : A → Nat}
    (h : ∀ t, global t = inner t + sat t) :
    (∀ t, inner t ≤ global t) ∧ (∀ t, global t - inner t = sat t) := by
  constructor
  · intro t
    have ht := h t
    omega
  · intro t
    have ht := h t
    omega

theorem residual_converse {A : Type} {global inner : A → Nat}
    (h : ∀ t, inner t ≤ global t) :
    ∀ t, global t = inner t + (global t - inner t) := by
  intro t
  have ht := h t
  omega

/-- Pairs of identical types must be counted with multiplicity; the
    residual of a disjoint sum is independent of the order of subtraction. -/
theorem successive_residual {A : Type} {global inner satellite residual : A → Nat}
    (h : ∀ t, global t = inner t + satellite t + residual t) :
    ∀ t, global t - inner t - satellite t = residual t := by
  intro t
  have ht := h t
  omega

#print axioms pair_perm_cases
#print axioms ambiguous_from_a
#print axioms ambiguous_from_b
#print axioms no_collision_unless_larger
#print axioms drop_not_satellite
#print axioms inner_signal_cases
#print axioms one_projection
#print axioms erase_satellite_arms
#print axioms residual_unique
#print axioms residual_converse
#print axioms successive_residual

end WedgeCollision81
