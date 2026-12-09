import Std

/- Finite positional and budget consequences of the analytic width-two
   elimination. No assumptions of the tensor theorem are declared as axioms. -/
namespace WidthTwo82
set_option maxRecDepth 10000
set_option maxHeartbeats 0

def site (a b c d e f : Fin 3) (i : Fin 6) : Fin 3 :=
  match i.val with
  | 0 => a | 1 => b | 2 => c | 3 => d | 4 => e | _ => f

def opp (a b : Fin 3) : Bool := a != 0 && b != 0 && a != b

def compatible (s : Fin 6 → Fin 3) (l : Nat) : Bool :=
  (List.finRange 6).all fun i => (List.finRange 6).all fun j =>
    if i.val < j.val && j.val-i.val < l then !(opp (s i) (s j)) else true

def both (s : Fin 6 → Fin 3) : Bool :=
  (List.finRange 6).any fun i => (List.finRange 6).any fun j => opp (s i) (s j)

def activePair (a b : Fin 3) : Nat := if a != 0 && b != 0 then 1 else 0

def adjacentCount (a b c d e f : Fin 3) : Nat :=
  activePair a b + activePair b c + activePair c d + activePair d e + activePair e f

-- If opposite triangular blocks coexist, their active sites cannot
-- share a short product window. Thus the number of internal neighboring
-- pairs with two active sites is sharply limited.
theorem five_window_no_active_pair :
    ∀ a b c d e f : Fin 3,
      compatible (site a b c d e f) 5 = true →
      both (site a b c d e f) = true → adjacentCount a b c d e f = 0 := by
  decide

theorem four_window_at_most_one_pair :
    ∀ a b c d e f : Fin 3,
      compatible (site a b c d e f) 4 = true →
      both (site a b c d e f) = true → adjacentCount a b c d e f <= 1 := by
  decide

-- No endpoint saturation: all one-slot margins are at most 4
-- under the width-two assumption, while an internal saturated window
-- would have every margin at least n.
theorem no_saturated_width_two (n a b u : Nat)
    (hn : n >= 5) (ha : a <= 2) (hb : b <= 2)
    (hu : u <= a*b) (hs : u >= n) : False := by
  have hm := Nat.mul_le_mul ha hb
  omega

-- If a span has d independent simple tensor words with independent
-- first factors, equality of total rank and d would give a first marginal
-- of dimension exactly d. The nonzero exterior image requires >=n-1.
theorem pure_pair_bonus (n d w marginal : Nat)
    (hd : d < n-1) (hw : w >= d) (hm : marginal >= n-1)
    (heq : w = d → marginal <= d) : w >= d+1 := by omega

theorem width_two_profile (w2 w3 w4 w5 w6 w7 : Nat)
    (h2 : w2 >= 4) (h3 : w3 >= 4) (h4 : w4 >= 4)
    (h5 : w5 >= 4) (h6 : w6 >= 4) (h7 : w7 >= 4)
    (h : w2+w3+w4+w5+w6+w7 <= 26) :
    w2 <= 6 ∧
      (w6 = 4 ∨ (w6 >= 5 ∧ w5 = 4 ∧ w2 <= 5) ∨
        (w6 = 5 ∧ w5 = 5 ∧ w4 = 4 ∧ w2 = 4)) := by omega

theorem final_width_two_contradiction (w2 w3 w4 w5 w6 w7 : Nat)
    (h2 : w2 >= 4) (h3 : w3 >= 4) (h4 : w4 >= 4)
    (h5 : w5 >= 4) (h6 : w6 >= 4) (h7 : w7 >= 4)
    (h : w2+w3+w4+w5+w6+w7 <= 26)
    (six : w6 = 4 → w2 >= 7)
    (five : w5 = 4 → w6 >= 5 → w2 >= 6)
    (four : w6 = 5 → w5 = 5 → w4 = 4 → w2 >= 5) : False := by
  obtain ⟨hb, hc⟩ := width_two_profile w2 w3 w4 w5 w6 w7 h2 h3 h4 h5 h6 h7 h
  rcases hc with he | ⟨ha,hb',hc'⟩ | ⟨ha,hb',hc',hd'⟩
  · have := six he
    omega
  · have := five hb' ha
    omega
  · have := four ha hb' hc'
    omega

#print axioms five_window_no_active_pair
#print axioms four_window_at_most_one_pair
#print axioms no_saturated_width_two
#print axioms pure_pair_bonus
#print axioms width_two_profile
#print axioms final_width_two_contradiction
end WidthTwo82
