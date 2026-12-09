import Std

namespace TaggedRectangular39
local instance : Std.Commutative Bool.xor := ⟨Bool.xor_comm⟩

def parity3 (f : Bool → Bool → Bool → Bool) : Bool :=
  f false false false ^^ f false false true ^^
  f false true false ^^ f false true true ^^
  f true false false ^^ f true false true ^^
  f true true false ^^ f true true true

def lin (a b c x y z : Bool) : Bool :=
  (a && x) ^^ (b && y) ^^ (c && z)

def pf (a b c d e f : Bool) : Bool := (a && f) ^^ (b && e) ^^ (c && d)

-- Determinant of the symmetric alternating matrix
-- [0,a,b,c; a,0,d,e; b,d,0,f; c,e,f,0]. In characteristic two
-- only derangements can contribute. The three double transpositions
-- and six four-cycles are all included.
def altDet (a b c d e f : Bool) : Bool :=
  (a && a && f && f) ^^ (b && b && e && e) ^^ (c && c && d && d) ^^
  (a && d && f && c) ^^ (a && e && f && b) ^^
  (b && d && e && c) ^^ (b && f && e && a) ^^
  (c && e && d && b) ^^ (c && f && d && a)

theorem alt_det_pf (a b c d e f : Bool) : altDet a b c d e f = pf a b c d e f := by
  cases a <;> cases b <;> cases c <;> cases d <;> cases e <;> cases f <;> rfl

theorem parity_xor (f g : Bool → Bool → Bool → Bool) :
    parity3 (fun x y z => f x y z ^^ g x y z) = (parity3 f ^^ parity3 g) := by
  simp only [parity3]
  ac_rfl

theorem product_linear_parity (a1 a2 a3 b1 b2 b3 : Bool) :
    parity3 (fun x y z => lin a1 a2 a3 x y z && lin b1 b2 b3 x y z) = false := by
  cases a1 <;> cases a2 <;> cases a3 <;> cases b1 <;> cases b2 <;> cases b3 <;> rfl

theorem pf_linear_parity
    (a1 a2 a3 b1 b2 b3 c1 c2 c3 d1 d2 d3 e1 e2 e3 f1 f2 f3 : Bool) :
    parity3 (fun x y z => pf (lin a1 a2 a3 x y z) (lin b1 b2 b3 x y z)
      (lin c1 c2 c3 x y z) (lin d1 d2 d3 x y z)
      (lin e1 e2 e3 x y z) (lin f1 f2 f3 x y z)) = false := by
  unfold pf
  rw [parity_xor, parity_xor, product_linear_parity, product_linear_parity, product_linear_parity]
  rfl

theorem scalar_three_linear_parity (a1 a2 a3 b1 b2 b3 : Bool) :
    parity3 (fun x y z => let a := lin a1 a2 a3 x y z;
      a && a && a && lin b1 b2 b3 x y z) = false := by
  cases a1 <;> cases a2 <;> cases a3 <;> cases b1 <;> cases b2 <;> cases b3 <;> rfl

-- The three unresolved residues and the two generator lengths.
theorem rectangular_budget (s v D : Nat) (hs : s ≤ 10) (hv : v ≤ 1)
    (hl : 16 * (v + 1) ≤ D + s)
    (h0 : v = 0 → D ≤ 5) (h1 : v = 1 → D ≤ 21) : False := by
  omega

theorem two_generator_small_layer (e : Nat) (he : e ≤ 6) :
    e / 4 * 15 + (2 ^ (e % 4) - 1) ≤ 18 := by
  have h : e = 0 ∨ e = 1 ∨ e = 2 ∨ e = 3 ∨ e = 4 ∨ e = 5 ∨ e = 6 := by omega
  rcases h with h | h | h | h | h | h | h <;> subst e <;> decide

theorem rank_completion_v2 : (2^4 - 2^2 : Nat) = 4*3 := by decide

#print axioms alt_det_pf
#print axioms parity_xor
#print axioms product_linear_parity
#print axioms pf_linear_parity
#print axioms scalar_three_linear_parity
#print axioms rectangular_budget
#print axioms two_generator_small_layer
#print axioms rank_completion_v2
end TaggedRectangular39
