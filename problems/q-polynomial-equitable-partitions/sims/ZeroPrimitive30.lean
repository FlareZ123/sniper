import Std

inductive ScalarPart where
  | A | B | C | D | E | F | G
  deriving DecidableEq, Repr

-- A=12|34|5, B=134|2|5, C=12|345, D=125|34,
-- E=1234|5, F=1345|2, G=134|25. Labels are zero indexed here.
def scalarRow (p : ScalarPart) : Array Nat :=
  match p with
  | .A => #[1,1,2,2,3]
  | .B => #[1,2,1,1,3]
  | .C => #[1,1,2,2,2]
  | .D => #[1,1,2,2,1]
  | .E => #[1,1,1,1,2]
  | .F => #[1,2,1,1,1]
  | .G => #[1,2,1,1,2]

def cross24 (a b : ScalarPart) : Prop :=
  ∃ i : Fin 5,
    (scalarRow a)[i.val]! = (scalarRow a)[3]! ∧
    (scalarRow b)[i.val]! = (scalarRow b)[1]!

theorem scalar_pair_table (a b : ScalarPart) :
    a ≠ .E ∧ b ≠ .E ∧ cross24 a b ∧ cross24 b a →
    (a = .C ∧ b = .G) ∨ (a = .G ∧ b = .C) := by
  unfold cross24
  cases a <;> cases b <;> decide

theorem scalar_three_impossible (a b c : ScalarPart)
    (ha : a ≠ .E) (hb : b ≠ .E) (hc : c ≠ .E)
    (hab : cross24 a b ∧ cross24 b a)
    (hac : cross24 a c ∧ cross24 c a)
    (hbc : cross24 b c ∧ cross24 c b) : False := by
  rcases scalar_pair_table a b ⟨ha,hb,hab.1,hab.2⟩ with h | h <;>
  rcases scalar_pair_table a c ⟨ha,hc,hac.1,hac.2⟩ with h' | h' <;>
  rcases scalar_pair_table b c ⟨hb,hc,hbc.1,hbc.2⟩ with h'' | h'' <;>
  simp_all

inductive MixedPart where
  | fine | oneEven | oneOdd
  deriving DecidableEq, Repr

def mixedRow (p : MixedPart) : Array Nat :=
  match p with
  | .fine => #[0,1,2]
  | .oneEven => #[0,0,1]
  | .oneOdd => #[0,1,0]

def refines (a b : MixedPart) : Prop :=
  ∀ i j : Fin 3, (mixedRow a)[i.val]! = (mixedRow a)[j.val]! →
    (mixedRow b)[i.val]! = (mixedRow b)[j.val]!

theorem mixed_three_comparable (a b c : MixedPart) :
    refines a b ∨ refines b a ∨ refines a c ∨ refines c a ∨ refines b c ∨ refines c b := by
  unfold refines
  cases a <;> cases b <;> cases c <;> decide

-- A grade-4 count is constant horizontally, and the sum of grades 1 and 4
-- is constant vertically; the top and right coatoms contain no grade 1.
theorem pure_rectangle (a1 a4 b1 b4 c1 c4 u1 u4 : Nat)
    (ha : 1 ≤ a1) (hb : b1 = 0) (hc : c1 = 0)
    (hu1 : u1 = 0) (hu4 : u4 = 1)
    (horizLow : a4 = b4) (horizHigh : c4 = u4)
    (vertLeft : a1 + a4 = c1 + c4)
    (vertRight : b1 + b4 = u1 + u4) : False := by
  omega

theorem two_bad_ranks (x y : Nat) (h : x > y) (h' : y > x) : False := by omega

theorem primitive_binary_bounds (p q : Int) (hp : 0 ≤ p ∧ p ≤ 7)
    (hq : 0 ≤ q ∧ q ≤ 8) : -8 ≤ p-q ∧ p-q ≤ 7 := by omega

theorem primitive_gap (x y : Int) (hx : -8 ≤ x ∧ x ≤ 7)
    (hy : -8 ≤ y ∧ y ≤ 7) : -15 ≤ x-y ∧ x-y ≤ 15 := by omega

theorem contrast_parity (n c d : Nat) (hn : n % 2 = 1)
    (hc : 0 < c) (_hcn : c ≤ n) (hd : d ≤ 2) (h : 2*c=n*d) : c=n := by
  have hd' : d=0 ∨ d=1 ∨ d=2 := by omega
  rcases hd' with h0 | h1 | h2
  · subst d; simp at h; omega
  · subst d; simp at h; omega
  · subst d; rw [Nat.mul_comm n 2] at h; omega

#print axioms scalar_pair_table
#print axioms scalar_three_impossible
#print axioms mixed_three_comparable
#print axioms pure_rectangle
#print axioms two_bad_ranks
#print axioms primitive_binary_bounds
#print axioms primitive_gap
#print axioms contrast_parity
