import Std

namespace Agent107Labels

inductive V (k : Nat) where
  | left : Fin k → V k
  | first : Fin k → V k
  | second : Fin k → V k
  | right : Fin k → V k

variable {k : Nat}

def anchor : V k → Nat
  | .left i => i.val
  | .first i => k + 2*(k-1-i.val)
  | .second i => k + 2*(k-1-i.val)+1
  | .right i => 3*k+i.val

def height : V k → Nat
  | .left i => 2*(k-1-i.val)+1
  | .first i => 2*(k-1-i.val)+2
  | .second i => 4*k+2*(i.val+1)-1
  | .right i => 4*k+2*(i.val+1)

def reach : V k → Nat
  | .left i => anchor (.first i)
  | .first i => anchor (.second i)
  | .second i => anchor (.right i)
  | .right i => anchor (.right i)

def Forward (a b : V k) : Prop :=
  anchor a < anchor b ∧ anchor b ≤ reach a ∧ height a < height b

def Expected : V k → V k → Prop
  | .left i, .first j => i.val = j.val
  | .left i, .second j => i.val < j.val
  | .first i, .second j => i.val = j.val
  | .second i, .right j => i.val = j.val
  | _, _ => False

-- All forward edges of the entire 4k-vertex family, for arbitrary k.
theorem exact_family_edges (a b : V k) : Forward a b ↔ Expected a b := by
  cases a <;> cases b <;> simp [Forward, Expected, anchor, height, reach] <;> omega

-- The three edges ab,bc,ad force ac in the same fixed rank order.
-- The five-vertex elimination example produces exactly the missing ac.
theorem rank_forced_middle (a b c d ra rb ha hb hc hd : Nat)
    (_hab : a < b) (_hbc : b < c) (hcd : c < d)
    (ab : b ≤ ra ∧ ha < hb) (bc : c ≤ rb ∧ hb < hc)
    (ad : d ≤ ra ∧ ha < hd) : c ≤ ra ∧ ha < hc := by omega

-- In the private path L--P--Q--R, chosen L=0 and R=1 force
-- both binary vertices to color 2, which their edge forbids.
theorem private_incompatibility (p q : Fin 3)
    (hp : p = 0 ∨ p = 2) (hq : q = 1 ∨ q = 2)
    (left0 : p ≠ 0) (right1 : q ≠ 1) : p = q := by
  rcases hp with h | h <;> rcases hq with h' | h' <;> simp_all

-- A nonselected left port has only 1,2 available; it cannot
-- avoid both suffix colors when they are mixed.
theorem mixed_suffix_impossible (l : Fin 3) (hl : l ≠ 0)
    (h1 : l ≠ 1) (h2 : l ≠ 2) : False := by omega

#print axioms exact_family_edges
#print axioms rank_forced_middle
#print axioms private_incompatibility
#print axioms mixed_suffix_impossible

end Agent107Labels
