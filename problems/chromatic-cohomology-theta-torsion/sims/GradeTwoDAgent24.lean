import Std

namespace GradeTwoDAgent24
open Lean.Grind
open Lean.Grind.AddCommMonoid Lean.Grind.AddCommGroup

-- Non-dominant column: the two endpoints qualify, every endpoint-small
-- pair and every outside pair fails. The outside-pair condition is
-- separately provided by the >=3 positive outside labels.
theorem nondominant_column (d s m : Nat) (hs : s ≤ d) (hm : 2*m+2 ≤ s) :
    let p := d-1-m
    let q := d+1+m-s
    1 ≤ p ∧ p < d ∧ 1 ≤ q ∧ q < d ∧
    p+q+s=2*d ∧ d≤p+q ∧ p+m<d ∧ q+m<d := by
  dsimp; omega

-- Dominant triangle: the given three labels sum to 2d-q, all qualify,
-- but none can join a small label (<q).
theorem dominant_triangle (d q a b c t : Nat)
    (hq : 2*q≤d) (ha : q≤a ∧ a≤d-q) (hb : q≤b ∧ b≤d-q)
    (hc : q≤c ∧ c≤d-q) (hs : a+b+c+q=2*d) (ht : t<q) :
    d≤a+b ∧ d≤a+c ∧ d≤b+c ∧ a+t<d ∧ b+t<d ∧ c+t<d := by omega

-- Near-balanced column with labels (d-q+1,d-q,q-1), plus small
-- tuple total q and maximum <=q-2. Only the two center-large pairs qualify.
theorem near_star (d q t : Nat) (hq : 2≤q) (hd : 2*q-1≤d)
    (ht : t+2≤q) :
    let c:=d-q+1
    let a:=d-q
    let b:=q-1
    1≤c ∧ c<d ∧ 1≤a ∧ a<d ∧ 1≤b ∧ b<d ∧
    c+a+b+q=2*d ∧ d≤c+a ∧ d≤c+b ∧ a+b<d ∧
    c+t<d ∧ a+t<d ∧ b+t<d := by dsimp; omega

-- Three large vertices induce at most a wedge. For any one missing
-- sequence, triangle compositions force both remaining sequences constant.
theorem wedge_constant {M : Type} [IntModule M] (n : Nat)
    (X Y : Nat → M) (h : ∀ a b, a+b≤n → X a + Y b = 0) :
    (∀ a≤n, X a = X 0) ∧ (∀ b≤n, Y b = Y 0) := by
  constructor
  · intro a ha
    have h1 := h a 0 (by omega)
    have h2 := h 0 0 (by omega)
    grind
  · intro b hb
    have h1 := h 0 b (by omega)
    have h2 := h 0 0 (by omega)
    grind

-- At least one of the opposite edges is absent. The two possible
-- center choices force the near row to vanish, then both boundary rows.
theorem near_and_boundary_zero {M : Type} [IntModule M]
    (near u v : M) (h1 : near+u=0) (h2 : near+v=0)
    (missing : u=0 ∨ v=0) : near=0 ∧ u=0 ∧ v=0 := by
  rcases missing with h|h <;> grind

-- Exactly-one-small-label boundary: star center d-1, two leaves 1,
-- other labels d-b-1 and b. Every leaf pair fails, every center pair qualifies.
theorem one_star (d b : Nat) (hb : 2≤b) (hd : 2*b+1≤d) :
    let a := d-b-1
    2≤a ∧ a+b+1≤d ∧ (d-1)+a+b+2=2*d ∧
    d≤(d-1)+a ∧ d≤(d-1)+b ∧ d≤(d-1)+1 ∧ a+b<d ∧ a+1<d ∧ b+1<d := by
  dsimp; omega

-- Boundary value is determined by the B wedge triangle when the other
-- edge to the unit-labelled vertex is absent.
theorem boundary_from_wedge {M : Type} [IntModule M]
    (F B1 B2 B3 other : M) (hstar : B1+B2+F+other=0)
    (htri : B1+B2+B3=0) (habs : other=0) : F=B3 := by grind

-- Two explicit no-equality column choices connect every interior square row
-- with others of the same first or second outside deficit.
theorem square_moves (d a b : Nat) (ha : 1≤a) (hb : 1≤b) (h : a+b<d) :
    let p:=d+1-b
    let q:=d-a-1
    let p' :=d-b-1
    let q':=d+1-a
    1≤p ∧ p≤d ∧ 1≤q ∧ q≤d ∧ p+q+a+b=2*d ∧
    d<p+b ∧ q+a<d ∧ 1≤p' ∧ p'≤d ∧ 1≤q' ∧ q'≤d ∧
    p'+q'+a+b=2*d ∧ p'+b<d ∧ d<q'+a := by dsimp; omega

-- The boundary matching matrix (all pairs except the diagonal) is
-- connected for at least 3 choices. This is the direct integral proof.
theorem matching_constant {M : Type} [IntModule M]
    (d : Nat) (hd : 4≤d) (X Y : Nat → M) (I : M)
    (h : ∀ a b, 1≤a → a<d → 1≤b → b<d → a≠b → X a+Y b=I) :
    (∀ a, 1≤a → a<d → X a=X 1) ∧ (∀ b, 1≤b → b<d → Y b=Y 1) := by
  constructor
  · intro a ha hda
    by_cases h2 : a=2
    · have h1 := h a 3 ha hda (by omega) (by omega) (by omega)
      have h0 := h 1 3 (by omega) (by omega) (by omega) (by omega) (by omega)
      grind
    · have h1 := h a 2 ha hda (by omega) (by omega) h2
      have h0 := h 1 2 (by omega) (by omega) (by omega) (by omega) (by omega)
      grind
  · intro b hb hdb
    by_cases h2 : b=2
    · have h1 := h 3 b (by omega) (by omega) hb hdb (by omega)
      have h0 := h 3 1 (by omega) (by omega) (by omega) (by omega) (by omega)
      grind
    · have h1 := h 2 b (by omega) (by omega) hb hdb (by omega)
      have h0 := h 2 1 (by omega) (by omega) (by omega) (by omega) (by omega)
      grind

#print axioms nondominant_column
#print axioms dominant_triangle
#print axioms near_star
#print axioms wedge_constant
#print axioms near_and_boundary_zero
#print axioms one_star
#print axioms boundary_from_wedge
#print axioms square_moves
#print axioms matching_constant
end GradeTwoDAgent24
