import Std

namespace SquareDescentAgent21

-- A symmetric group of three eigenvalue-product tests.  The hypotheses
-- are exactly the cancellation and absence of nonidentity involutions
-- used in the fixed-point-free automorphism argument.
structure OddMul (G : Type) where
  one : G
  mul : G → G → G
  assoc : ∀ a b c, mul (mul a b) c = mul a (mul b c)
  comm : ∀ a b, mul a b = mul b a
  one_mul : ∀ a, mul one a = a
  right_cancel : ∀ a b c, mul a c = mul b c → a = b
  no_involution : ∀ a, mul a a = one → a = one

theorem pair_relations_incompatible {G : Type} (g : OddMul G)
    (a b c : G) (ha : a ≠ g.one)
    (hab : g.mul a b = c) (hac : g.mul a c = b) : False := by
  have h : g.mul (g.mul a a) b = b := by
    rw [g.assoc, hab, hac]
  have h' : g.mul a a = g.one := g.right_cancel _ _ b (by simpa only [g.one_mul] using h)
  exact ha (g.no_involution a h')

theorem three_relations_pairwise {G : Type} (g : OddMul G)
    (a b c : G) (ha : a ≠ g.one) (hb : b ≠ g.one) (hc : c ≠ g.one) :
    ¬ (g.mul a b = c ∧ g.mul a c = b) ∧
    ¬ (g.mul a b = c ∧ g.mul b c = a) ∧
    ¬ (g.mul a c = b ∧ g.mul b c = a) := by
  constructor
  · intro h; exact pair_relations_incompatible g a b c ha h.1 h.2
  constructor
  · intro h
    apply pair_relations_incompatible g b a c hb
    · rw [g.comm, h.1]
    · exact h.2
  · intro h
    apply pair_relations_incompatible g c a b hc
    · rw [g.comm, h.1]
    · rw [g.comm, h.2]

def indicator (p : Prop) [Decidable p] : Nat := if p then 1 else 0

theorem pointwise_triple_capacity {G : Type} [DecidableEq G] (g : OddMul G)
    (a b c : G) (ha : a ≠ g.one) (hb : b ≠ g.one) (hc : c ≠ g.one) :
    indicator (g.mul a b = c) + indicator (g.mul a c = b) + indicator (g.mul b c = a) ≤ 1 := by
  have h := three_relations_pairwise g a b c ha hb hc
  by_cases h1 : g.mul a b = c <;> by_cases h2 : g.mul a c = b <;>
    by_cases h3 : g.mul b c = a <;> simp_all [indicator]

-- If the symmetric/alternating table dimension counts are obtained
-- from the ordered count d and its diagonal part e, these integer
-- inequalities give the claimed cubic codimension bounds.
theorem ordered_codim (m d : Nat) (hd : 3*d ≤ m^3) :
    2*m^3 ≤ 3*(m^3-d) := by omega

theorem symmetric_codim (m d e s : Nat)
    (hd : 3*d ≤ m^3) (he : e ≤ m^2)
    (hs : 2*s = d+e) :
    2*m^3 ≤ 3*(m^3+m^2-2*s) := by omega

theorem alternating_codim (m d e a : Nat)
    (hd : 3*d ≤ m^3) (ha : 2*a+e = d) :
    2*m^3 ≤ 3*(m^3-2*a) := by omega

-- Characteristic-two averaging preserves the fixed square map for an
-- odd number of conjugated tables.  This uses only the actual XOR sum.
def paritySum : List Bool → Bool
  | [] => false
  | a::as => xor a (paritySum as)

theorem paritySum_replicate (n : Nat) (x : Bool) :
    paritySum (List.replicate n x) = (x && (n % 2 == 1)) := by
  induction n with
  | zero => cases x <;> rfl
  | succ n ih =>
    rw [List.replicate_succ, paritySum, ih]
    cases x
    · rfl
    · have h : (n+1)%2=0 ∨ (n+1)%2=1 := by omega
      have h' : n%2=0 ∨ n%2=1 := by omega
      rcases h with h | h <;> rcases h' with h' | h' <;>
        simp_all <;> omega

theorem odd_average_preserves_square (n : Nat) (hn : n%2=1) (x : Bool) :
    paritySum (List.replicate n x) = x := by
  rw [paritySum_replicate, hn]
  cases x <;> rfl

-- Exact arithmetic at the exceptional binary m=6 fibre.
theorem exceptional_m6 :
    (4096 : Int)-5376+3360-1330-(72+651)=27 := by decide

theorem uniform_bonferroni_margin : (43:Nat)*4096 > 27*324 := by decide

#print axioms pair_relations_incompatible
#print axioms three_relations_pairwise
#print axioms pointwise_triple_capacity
#print axioms ordered_codim
#print axioms symmetric_codim
#print axioms alternating_codim
#print axioms odd_average_preserves_square
#print axioms exceptional_m6
#print axioms uniform_bonferroni_margin

theorem fourier_factor (x d : Int) : 4*x*x*x-3*x*d*d-d*d*d = (x-d)*(2*x+d)*(2*x+d) := by grind

theorem fourier_disk_bound (x y d : Int) (hd : 0 ≤ d) (hx : x ≤ d) (hxy : x*x+y*y ≤ d*d) :
  4*x*(x*x+y*y) ≤ 3*x*d*d+d*d*d := by
  by_cases h : 0 ≤ x
  · have hh := Int.mul_le_mul_of_nonneg_left hxy h
    have hh2 : x*d*d ≤ d*d*d := by
      have := Int.mul_le_mul_of_nonneg_right hx (Int.mul_nonneg hd hd)
      grind
    grind
  · have hneg : x ≤ 0 := by omega
    have hyy : 0 ≤ y*y := by
      by_cases hy : 0 ≤ y
      · exact Int.mul_nonneg hy hy
      · exact Int.mul_nonneg_of_nonpos_of_nonpos (by omega) (by omega)
    have hm : x*(y*y) ≤ 0 := Int.mul_nonpos_of_nonpos_of_nonneg hneg hyy
    have hs : 0 ≤ (2*x+d)*(2*x+d) := by
      by_cases hs' : 0 ≤ 2*x+d
      · exact Int.mul_nonneg hs' hs'
      · exact Int.mul_nonneg_of_nonpos_of_nonpos (by omega) (by omega)
    have hp : (x-d)*((2*x+d)*(2*x+d)) ≤ 0 := Int.mul_nonpos_of_nonpos_of_nonneg (by omega) hs
    grind

-- The inequality is homogeneous, hence the same statement over
-- rational coordinates follows by clearing a positive denominator;
-- the real-disk and Fourier summation steps are analytic in the paper.

theorem sharp_ordered_codim (m d : Nat) (hd : 4*d ≤ m^3) :
    3*m^3 ≤ 4*(m^3-d) := by omega

theorem sharp_symmetric_codim (m d e s : Nat)
    (hd : 4*d ≤ m^3) (he : 2*e ≤ m^2)
    (hs : 2*s = d+e) :
    3*m^3+2*m^2 ≤ 4*(m^3+m^2-2*s) := by omega

theorem sharp_alternating_codim (m d e a : Nat)
    (hd : 4*d ≤ m^3) (ha : 2*a+e = d) :
    3*m^3 ≤ 4*(m^3-2*a) := by omega

#print axioms fourier_factor
#print axioms fourier_disk_bound
#print axioms sharp_ordered_codim
#print axioms sharp_symmetric_codim
#print axioms sharp_alternating_codim

end SquareDescentAgent21
