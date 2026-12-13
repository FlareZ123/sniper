import Std

namespace ThreeArcOverlap69

/-- A fixed right colour c with r distinct middle colours guessed by the
    right endpoints leaves 5-r middle colours, each demanding at least 3 slots. -/
theorem endpoint_range (r : Nat) (h : (5-r)*3 ≤ 12) : 1 ≤ r := by omega

/-- Exactly four demanded middle colours and twelve available slots force
    equality in every colour's demand. -/
theorem four_demands {d0 d1 d2 d3 : Nat}
    (h0 : 3 ≤ d0) (h1 : 3 ≤ d1) (h2 : 3 ≤ d2) (h3 : 3 ≤ d3)
    (h : d0+d1+d2+d3 ≤ 12) : d0=3 ∧ d1=3 ∧ d2=3 ∧ d3=3 := by omega

/-- Two overlapping middle constants reduce a pair game to a two-site
    rectangle with at least four possible right colours; it is tight. -/
theorem rectangle_eight {c left right : Nat}
    (hc : 4 ≤ c) (hl : left ≤ 2*c) (hr : right ≤ 12)
    (h : 5*c ≤ left+right) : c=4 ∧ left=8 ∧ right=12 := by omega

/-- The intervening-arc obstruction: six colours must all occur, at least
    five occur twice, and at most twelve hits are available. No colour can
    then occur four times. -/
theorem no_chain_repetition (r0 r1 r2 r3 r4 r5 : Nat)
    (h0 : 1 ≤ r0) (h1 : 1 ≤ r1) (h2 : 1 ≤ r2)
    (h3 : 1 ≤ r3) (h4 : 1 ≤ r4) (h5 : 1 ≤ r5)
    (hh : (2 ≤ r1 ∧ 2 ≤ r2 ∧ 2 ≤ r3 ∧ 2 ≤ r4 ∧ 2 ≤ r5) ∨
          (2 ≤ r0 ∧ 2 ≤ r2 ∧ 2 ≤ r3 ∧ 2 ≤ r4 ∧ 2 ≤ r5) ∨
          (2 ≤ r0 ∧ 2 ≤ r1 ∧ 2 ≤ r3 ∧ 2 ≤ r4 ∧ 2 ≤ r5) ∨
          (2 ≤ r0 ∧ 2 ≤ r1 ∧ 2 ≤ r2 ∧ 2 ≤ r4 ∧ 2 ≤ r5) ∨
          (2 ≤ r0 ∧ 2 ≤ r1 ∧ 2 ≤ r2 ∧ 2 ≤ r3 ∧ 2 ≤ r5) ∨
          (2 ≤ r0 ∧ 2 ≤ r1 ∧ 2 ≤ r2 ∧ 2 ≤ r3 ∧ 2 ≤ r4))
    (hs : r0+r1+r2+r3+r4+r5 ≤ 12) :
    r0<4 ∧ r1<4 ∧ r2<4 ∧ r3<4 ∧ r4<4 ∧ r5<4 := by omega

/-- The alternative in which an almost-constant endpoint guesses outside
    the effective palette has at most seven effective occurrences. -/
theorem no_chain_outside (r0 r1 r2 r3 r4 r5 : Nat)
    (h0 : 1 ≤ r0) (h1 : 1 ≤ r1) (h2 : 1 ≤ r2)
    (h3 : 1 ≤ r3) (h4 : 1 ≤ r4) (h5 : 1 ≤ r5)
    (hh : (2 ≤ r1 ∧ 2 ≤ r2 ∧ 2 ≤ r3 ∧ 2 ≤ r4 ∧ 2 ≤ r5) ∨
          (2 ≤ r0 ∧ 2 ≤ r2 ∧ 2 ≤ r3 ∧ 2 ≤ r4 ∧ 2 ≤ r5) ∨
          (2 ≤ r0 ∧ 2 ≤ r1 ∧ 2 ≤ r3 ∧ 2 ≤ r4 ∧ 2 ≤ r5) ∨
          (2 ≤ r0 ∧ 2 ≤ r1 ∧ 2 ≤ r2 ∧ 2 ≤ r4 ∧ 2 ≤ r5) ∨
          (2 ≤ r0 ∧ 2 ≤ r1 ∧ 2 ≤ r2 ∧ 2 ≤ r3 ∧ 2 ≤ r5) ∨
          (2 ≤ r0 ∧ 2 ≤ r1 ∧ 2 ≤ r2 ∧ 2 ≤ r3 ∧ 2 ≤ r4)) :
    7 < r0+r1+r2+r3+r4+r5 := by omega

/-- General Q=4s+4 overlap arithmetic: the six-colour calculation scales
    to a 4s+2 colour pair palette and s guesses per hub world. -/
theorem general_rectangle (s c : Nat) (hc : 4*s ≤ c)
    (h : (4*s+1)*c ≤ 2*s*c + 2*s*(4*s+2)) : c=4*s := by
  have he : (4*s+1)*c = (2*s+1)*c + 2*s*c := by
    rw [show 4*s+1=(2*s+1)+2*s by omega, Nat.add_mul]
  have hr : 2*s*(4*s+2) = (2*s+1)*(4*s) := by
    rw [Nat.mul_add, Nat.add_mul, Nat.one_mul]
    have h : 2*s*2=4*s := by omega
    rw [h]
  rw [he, hr] at h
  have h1 : (2*s+1)*c ≤ (2*s+1)*(4*s) := by omega
  exact Nat.le_antisymm (Nat.le_of_mul_le_mul_left h1 (by omega)) hc

end ThreeArcOverlap69
#print axioms ThreeArcOverlap69.endpoint_range
#print axioms ThreeArcOverlap69.four_demands
#print axioms ThreeArcOverlap69.rectangle_eight
#print axioms ThreeArcOverlap69.no_chain_repetition
#print axioms ThreeArcOverlap69.no_chain_outside
#print axioms ThreeArcOverlap69.general_rectangle
