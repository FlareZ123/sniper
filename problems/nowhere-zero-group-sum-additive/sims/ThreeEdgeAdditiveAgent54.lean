import Std

namespace ThreeEdgeAdditiveAgent54

-- Graph edges are occurrences in a list; parallel edges are counted with multiplicity.
-- No decidable equality on vertices is needed for the cut argument.
variable {V : Type}

abbrev Edge (V : Type) := V × V

def same (s : V → Bool) (e : Edge V) : Bool := s e.1 == s e.2

def crossing (s : V → Bool) (e : Edge V) : Bool := !(same s e)

def negCount (G : List (Edge V)) (s : V → Bool) : Nat :=
  (G.filter (same s)).length

def cutCount (G : List (Edge V)) (s : V → Bool) : Nat :=
  (G.filter (crossing s)).length

def threeEdgeConnected (G : List (Edge V)) : Prop :=
  ∀ s : V → Bool, (∃ x y, s x ≠ s y) → 3 ≤ cutCount G s

def toggle (s t : V → Bool) (v : V) : Bool := xor (s v) (t v)

def changed (s t : V → Bool) (e : Edge V) : Bool :=
  xor (same s e) (same t e)

theorem changed_eq_crossing_toggle (s t : V → Bool) (e : Edge V) :
    changed s t e = crossing (toggle s t) e := by
  rcases e with ⟨u,v⟩
  simp only [changed, crossing, toggle, same]
  cases s u <;> cases s v <;> cases t u <;> cases t v <;> decide

theorem cut_toggle_le (G : List (Edge V)) (s t : V → Bool) :
    cutCount G (toggle s t) ≤ negCount G s + negCount G t := by
  induction G with
  | nil => simp [cutCount, negCount]
  | cons e G ih =>
    have he := changed_eq_crossing_toggle s t e
    unfold changed at he
    simp only [cutCount, negCount, List.filter_cons] at *
    rw [← he]
    cases hs : same s e <;> cases ht : same t e <;>
      simp_all <;> omega

theorem preserves_threeEdgeConnected (G : List (Edge V)) (e : Edge V)
    (hc : threeEdgeConnected G) : threeEdgeConnected (e :: G) := by
  intro s h
  have h3 := hc s h
  unfold cutCount at *
  simp only [List.filter_cons]
  split <;> simp_all <;> omega

theorem all_signings_after_duplication (G : List (Edge V)) (e : Edge V)
    (hc : threeEdgeConnected G) (s : V → Bool)
    (hs : negCount G s = 1) (he : same s e = true)
    (t : V → Bool) : 2 ≤ negCount (e :: G) t := by
  by_cases hn : 2 ≤ negCount (e :: G) t
  · exact hn
  exfalso
  have ht : negCount G t ≤ 1 := by
    unfold negCount at *
    simp only [List.filter_cons] at hn
    split at hn <;> (try simp only [List.length_cons] at hn) <;> omega
  have hcut : cutCount G (toggle s t) ≤ 2 := by
    have h := cut_toggle_le G s t
    omega
  have hconst : ∀ u v, toggle s t u = toggle s t v := by
    intro u v
    by_cases hne : toggle s t u = toggle s t v
    · exact hne
    have h := hc (toggle s t) ⟨u,v,hne⟩
    omega
  have he' : same t e = true := by
    have h := hconst e.1 e.2
    simp only [toggle, same] at *
    cases h1 : s e.1 <;> cases h2 : s e.2 <;> cases h3 : t e.1 <;> cases h4 : t e.2 <;> simp_all
  -- A constant toggle preserves every edge's status, not merely that of e.
  have heq : ∀ f : Edge V, same s f = same t f := by
    intro f
    have h := hconst f.1 f.2
    simp only [toggle, same] at *
    cases h1 : s f.1 <;> cases h2 : s f.2 <;> cases h3 : t f.1 <;> cases h4 : t f.2 <;> simp_all
  have hf : same s = same t := funext heq
  have hnt : negCount G t = 1 := by
    unfold negCount at *
    rw [← hf]
    exact hs
  unfold negCount at hn hnt
  simp [he', hnt] at hn

-- Exact residue-class rounding; q is an actual admissible group order.
theorem odd35_order (c : Nat) (hc : 2 ≤ c) :
    ∃ q : Nat, q % 70 = 35 ∧ 105 ≤ q ∧ c+38 ≤ q ∧ q ≤ c+107 := by
  let b := max 105 (c+38)
  let q := b + ((35 + 70 - b % 70) % 70)
  refine ⟨q, ?_, ?_, ?_, ?_⟩ <;> dsimp [q,b] <;> omega

theorem even8_order (c : Nat) (hc : 6 ≤ c) :
    ∃ q : Nat, q % 16 = 8 ∧ 40 ≤ q ∧ c+19 ≤ q ∧ q ≤ c+34 := by
  let b := max 40 (c+19)
  let q := b + ((8 + 16 - b % 16) % 16)
  refine ⟨q, ?_, ?_, ?_, ?_⟩ <;> dsimp [q,b] <;> omega

-- Refined choice using the three-colourable interblock graph and subgroup C6.
theorem even6_order (c : Nat) (hc : 9 ≤ c) :
    ∃ q : Nat, q % 12 = 6 ∧ 30 ≤ q ∧ c+10 ≤ q ∧ q ≤ c+21 := by
  let b := max 30 (c+10)
  let q := b + ((6 + 12 - b % 12) % 12)
  refine ⟨q, ?_, ?_, ?_, ?_⟩ <;> dsimp [q,b] <;> omega

#print axioms changed_eq_crossing_toggle
#print axioms cut_toggle_le
#print axioms preserves_threeEdgeConnected
#print axioms all_signings_after_duplication
#print axioms odd35_order
#print axioms even8_order
#print axioms even6_order
end ThreeEdgeAdditiveAgent54
