import Std

/-! Prefix-color construction for a threshold axis. The available nonaxis-free
colors are sorted by decreasing admissible deficiency. `avail s` is the prefix
length; `H s` counts high-axis demands strictly above s. -/
namespace ChainColor12

def High (k s : Nat) : Prop := k < 2*s

def PrefixData (k : Nat) (b H avail : Nat → Nat) : Prop :=
  (∀ a c, a ≤ c → H c ≤ H a) ∧
  (∀ s, High k s → H s + b s ≤ avail s) ∧
  (∀ s, ¬ High k s → H (k-s) + 1 ≤ avail s) ∧
  (∀ a c, a < c → H c + b c ≤ H a)

def color (k : Nat) (H : Nat → Nat) (s j : Nat) : Nat :=
  if k < 2*s then H s+j else H (k-s)

/-- The allocated color lies in the actual availability prefix. -/
theorem available {k b H avail s j} (h : PrefixData k b H avail)
    (hj : j < b s) : color k H s j < avail s := by
  unfold color
  split
  · rename_i hs
    have hb := h.2.1 s hs
    omega
  · rename_i hs
    have hb := h.2.2.1 s hs
    omega

/-- High vertices have distinct colors within and between levels. -/
theorem high_distinct {k b H avail s t j l} (h : PrefixData k b H avail)
    (hs : High k s) (ht : High k t) (hj : j < b s) (hl : l < b t)
    (hne : s ≠ t ∨ j ≠ l) : color k H s j ≠ color k H t l := by
  unfold color
  unfold High at hs ht
  rw [ite_eq_left hs, ite_eq_left ht]
  rcases Nat.lt_trichotomy s t with hst | heq | hts
  · have Hst := h.2.2.2 s t hst
    omega
  · subst t
    omega
  · have Hts := h.2.2.2 t s hts
    omega

/-- A low vertex is disjoint in color from all its high neighbors. -/
theorem low_high_distinct {k b H avail s t j l} (h : PrefixData k b H avail)
    (hs : ¬ High k s) (ht : High k t) (hl : l < b t)
    (hEdge : k < s+t) : color k H s j ≠ color k H t l := by
  unfold color
  unfold High at hs ht
  rw [ite_eq_right hs, ite_eq_left ht]
  have hsle : s ≤ k := by omega
  have hst : k-s < t := by omega
  have HH := h.2.2.2 (k-s) t hst
  omega

/-- Adjacent distinct compressed axis vertices cannot share a color. -/
theorem proper {k b H avail s t j l} (h : PrefixData k b H avail)
    (hj : j < b s) (hl : l < b t)
    (hEdge : k < s+t) (hne : s ≠ t ∨ j ≠ l) :
    color k H s j ≠ color k H t l := by
  by_cases hs : High k s
  · by_cases ht : High k t
    · exact high_distinct h hs ht hj hl hne
    · have hEdge' : k < t+s := by omega
      exact Ne.symm (low_high_distinct h ht hs hj hEdge')
  · have ht : High k t := by unfold High at *; omega
    exact low_high_distinct h hs ht hl hEdge

/-- Two nested initial palette segments have union length equal to the max. -/
theorem nested_palette_union (a b x : Nat) :
    (x < a ∨ x < b) ↔ x < max a b := by omega

/-- Derive the prefix data from the branch inequalities and suffix-demand
sums. `H s = sum of b(u) over u > s` has exactly these identities. -/
theorem prefix_data_from_branches {k K : Nat} {b H F avail : Nat → Nat}
    (hMono : ∀ a c, a ≤ c → H c ≤ H a)
    (hGap : ∀ a c, a < c → H c+b c ≤ H a)
    (hCount : ∀ s, avail s+F s=K)
    (hHigh : ∀ s, High k s → F s+H s+b s ≤ K)
    (hLow : ∀ s, ¬ High k s → F s+H (k-s)+1 ≤ K) :
    PrefixData k b H avail := by
  refine ⟨hMono, ?_, ?_, hGap⟩
  · intro s hs
    have hh := hHigh s hs
    have hc := hCount s
    omega
  · intro s hs
    have hl := hLow s hs
    have hc := hCount s
    omega

#print axioms available
#print axioms high_distinct
#print axioms low_high_distinct
#print axioms proper
#print axioms nested_palette_union
#print axioms prefix_data_from_branches
end ChainColor12
