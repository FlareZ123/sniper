import Lean

namespace DaoBinaryRigidity36

-- Upper bound on the z-degree after cancelling the two squared factors.
theorem wronskian_degree (q d u w p h : Int) (hu : u ≤ q-3) (hp : p ≤ q-3)
    (heq : u+3*d=w+3*q) (hh : h ≤ p+w+q-1-2*d) : h ≤ d-7 := by omega

theorem borderline (q d u w p h : Int) (hq : q ≤ 7) (hd : d ≤ q)
    (hu : u ≤ q-3) (hw : w ≤ q-3) (hp : p ≤ q-3)
    (heq : u+3*d=w+3*q) (hh : h ≤ p+w+q-1-2*d) (h0 : 0 ≤ h) :
    q=7 ∧ d=7 ∧ u=4 ∧ w=4 ∧ p=4 ∧ h=0 := by
  have H := wronskian_degree q d u w p h hu hp heq hh
  omega

-- gcd exclusion at a common root of both cube factors.
theorem common_cube_root (a d u w : Int) (ha : 1 ≤ a) (hd : 1 ≤ d)
    (hu : 0 ≤ u) (hw : 0 ≤ w) : 2*(a+d) < (u+3*d)+(w+3*a)-1 := by omega

theorem cross_root (a e w : Int) (ha : 1 ≤ a) (he : 1 ≤ e) (hw : 0 ≤ w) :
    2*a < e+w+3*a-1 := by omega

theorem simple_cube_root (d e : Int) (hd : 1 ≤ d) (he : 0 ≤ e)
    (h : e+3*d-1=2*d) : d=1 ∧ e=0 := by omega

theorem infinity_order : (25:Int)-4=21 := by decide

-- A nontrivial root-set symmetry has order dividing the high infinity ramification.
-- A seven-element set and a four-element set are unions of nonzero orbits,
-- and possibly one fixed zero. The only possible nontrivial order is three,
-- which forces zero in both seven-element sets.
theorem orbit_order (m : Nat) (hm : 1 < m) (hM : m ≤ 21) (hd : 21%m=0)
    (h7 : 7%m=0 ∨ 7%m=1) (h4 : 4%m=0 ∨ 4%m=1) : m=3 := by
  have H : m=2 ∨ m=3 ∨ m=4 ∨ m=5 ∨ m=6 ∨ m=7 ∨ m=8 ∨ m=9 ∨ m=10 ∨
    m=11 ∨ m=12 ∨ m=13 ∨ m=14 ∨ m=15 ∨ m=16 ∨ m=17 ∨ m=18 ∨ m=19 ∨ m=20 ∨ m=21 := by omega
  rcases H with h|h|h|h|h|h|h|h|h|h|h|h|h|h|h|h|h|h|h|h <;> subst m <;> omega

theorem fixed_zero (m k b : Nat) (hm : m=3) (hb : b≤1) (h : 7=m*k+b) : b=1 := by
  subst m
  omega

-- The top graded quotient after dividing by a monic degree-seven parameter.
theorem top_residue_degree (j : Int) (hj : 0 ≤ j) (hJ : j ≤ 6)
    (hs : 18-j ≤ 12) : j=6 := by omega

theorem residue_divisible : (12:Nat) ≥ 7 := by decide

-- Pure monomial separated parameter, arbitrary common degree:
-- the low and high pieces of the logarithmic-derivative identity cannot overlap.
theorem separated_gap (q : Int) : (q-3)+(2*q-3)-1 < 3*q-1 := by omega

theorem low_residue (q e d : Int) (hd : 0≤d) (h : e+3*d≤q-3) : e+2*d<q-1 := by omega

theorem high_residue (q e d : Int) (hd : d≤q) (hq : 0≤q)
    (h : 3*q≤e+3*d) : q-1<e+2*d := by omega

#print axioms wronskian_degree
#print axioms borderline
#print axioms common_cube_root
#print axioms cross_root
#print axioms simple_cube_root
#print axioms infinity_order
#print axioms orbit_order
#print axioms fixed_zero
#print axioms top_residue_degree
#print axioms residue_divisible
#print axioms separated_gap
#print axioms low_residue
#print axioms high_residue
end DaoBinaryRigidity36
