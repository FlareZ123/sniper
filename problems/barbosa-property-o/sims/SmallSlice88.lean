import Std

namespace SmallSlice88

-- Arithmetic consequences of the minimum-mass rank-four code classification.
def validTop (t : Nat) : Prop := t = 1 ∨ t = 3 ∨ t = 5 ∨ t = 9

theorem no_seven (d t : Nat) (hs : d + t = 14) (ht : validTop t) : d ≠ 7 := by
  unfold validTop at ht
  omega

theorem nine_degree_pattern (d : Fin 9 → Nat)
    (hmin : ∀ i, 6 ≤ d i) (hno7 : ∀ i, d i ≠ 7)
    (hs : d 0 + d 1 + d 2 + d 3 + d 4 + d 5 + d 6 + d 7 + d 8 = 56) :
    ∃ i, d i = 8 ∧ ∀ j, j ≠ i → d j = 6 := by
  have h0 := hmin 0; have h1 := hmin 1; have h2 := hmin 2
  have h3 := hmin 3; have h4 := hmin 4; have h5 := hmin 5
  have h6 := hmin 6; have h7 := hmin 7; have h8 := hmin 8
  have hn0 := hno7 0; have hn1 := hno7 1; have hn2 := hno7 2
  have hn3 := hno7 3; have hn4 := hno7 4; have hn5 := hno7 5
  have hn6 := hno7 6; have hn7 := hno7 7; have hn8 := hno7 8
  have hx : d 0 = 8 ∨ d 1 = 8 ∨ d 2 = 8 ∨ d 3 = 8 ∨ d 4 = 8 ∨
      d 5 = 8 ∨ d 6 = 8 ∨ d 7 = 8 ∨ d 8 = 8 := by omega
  rcases hx with h|h|h|h|h|h|h|h|h
  all_goals
    first
    | refine ⟨0,h,?_⟩
    | refine ⟨1,h,?_⟩
    | refine ⟨2,h,?_⟩
    | refine ⟨3,h,?_⟩
    | refine ⟨4,h,?_⟩
    | refine ⟨5,h,?_⟩
    | refine ⟨6,h,?_⟩
    | refine ⟨7,h,?_⟩
    | refine ⟨8,h,?_⟩
  all_goals
    intro j hj
    have hv : j = 0 ∨ j = 1 ∨ j = 2 ∨ j = 3 ∨ j = 4 ∨ j = 5 ∨ j = 6 ∨ j = 7 ∨ j = 8 := by omega
    rcases hv with rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl <;> first | contradiction | omega

theorem pair_options (c p t : Nat) (hodd : c % 2 = 1)
    (hinc : c + p ≤ 6) (htot : t + c + 2*p = 14)
    (hmin : 6 ≤ c+2*p) (ht : validTop t) :
    (c=1 ∧ p=4 ∧ t=5) ∨ (c=1 ∧ p=5 ∧ t=3) ∨ (c=3 ∧ p=3 ∧ t=5) := by
  unfold validTop at ht
  omega

theorem low_pair_twins (c p t a : Nat) (hodd : c % 2 = 1)
    (hinc : c+p ≤ 6) (htot : t+c+2*p=14) (hmin : 6≤c+2*p)
    (ht : validTop t) (ha : a=2+c) (hfive : t=5 → a=1 ∨ a=5) :
    c+p=6 ∧ (c=1 ∨ c=3) := by
  have h := pair_options c p t hodd hinc htot hmin ht
  rcases h with h|h|h
  · obtain ⟨hc,hp,ht⟩ := h; have hf := hfive ht; omega
  · omega
  · omega

theorem high_pair_one (c p t a : Nat) (hodd : c % 2 = 1)
    (hinc : c+p ≤ 6) (htot : t+c+2*p=14) (hmin : 6≤c+2*p)
    (ht : validTop t) (ha : a=c) (hfive : t=5 → a=1 ∨ a=5) : c=1 := by
  have h := pair_options c p t hodd hinc htot hmin ht
  rcases h with h|h|h
  · omega
  · omega
  · obtain ⟨hc,hp,ht⟩ := h; have hf := hfive ht; omega

theorem triple_disjoint_three (q a0 a1 a2 a3 d : Nat)
    (hq : 14 ≤ q) (hcorr : q+14 ≤ 16+2*a2)
    (hodd : a3%2=1) (heven : (a2+3*a3)%2=0)
    (hcount : a0+a1+a2+a3=14) (hdeg : d=a1+2*a2+3*a3)
    (hmax : d≤20) : 3≤a0 := by omega

theorem final_incidence (q total : Nat) (hq : 14≤q) (hl : 3*q≤total) (hu : total≤28) : False := by omega

#print axioms no_seven
#print axioms nine_degree_pattern
#print axioms pair_options
#print axioms low_pair_twins
#print axioms high_pair_one
#print axioms triple_disjoint_three
#print axioms final_incidence

end SmallSlice88
