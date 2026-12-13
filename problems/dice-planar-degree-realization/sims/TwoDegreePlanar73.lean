import Lean

namespace TwoDegreePlanar73

-- Algebraic form of the Euler and bipartite planar edge inequalities.
theorem high_degree_budget (H L eA eB D a b : Int)
    (ha : a = 3*H-6-eA) (hb : b = 2*(H+L)-4-eB)
    (hd : D = 2*eA+eB) : D = 8*H+2*L-16-2*a-b := by omega

theorem even_bound (H L eA eB D : Int)
    (ha : eA ≤ 3*H-6) (hb : eB ≤ 2*(H+L)-4)
    (hd : D = 2*eA+eB) : D ≤ 8*H+2*L-16 := by omega

theorem odd_bound (H L eA eB D O a b : Int)
    (ha : a = 3*H-6-eA) (hb : b = 2*(H+L)-4-eB)
    (ha0 : 0 ≤ a) (_hb0 : 0 ≤ b)
    (hd : D = 2*eA+eB) (ho : O ≤ 4*a+3*b) :
    3*D+O ≤ 24*H+6*L-48 := by omega

-- Here ell is total boundary walk length, t the number of boundary circles,
-- s the number of isolated high vertices on those circles.  The marked
-- vertices in a nontriangular face are at most four times its defect.
theorem face_mark_budget (ell t s : Int)
    (ht : 1 ≤ t) (hs : 0 ≤ s ∧ s ≤ t) (hl : 0 ≤ ell)
    (h1 : t = 1 → 4 ≤ ell ∧ s = 0)
    (h2 : t = 2 → 2 ≤ ell) :
    ell+s ≤ 4*(ell+3*t-6) := by omega

theorem face_defect_nonnegative (ell t : Int)
    (ht : 1 ≤ t) (hl : 0 ≤ ell)
    (h1 : t = 1 → 3 ≤ ell) (h2 : t = 2 → 2 ≤ ell) :
    0 ≤ ell+3*t-6 := by omega

-- Sum the topological face defects and local bipartite defects.
-- Euler and boundary identities are explicit hypotheses, not encoded as axioms.
theorem sum_face_defects (H L eA eB c F ell t kap delta : Int)
    (he : F = eA-H+c+1) (hl : ell = 2*eA)
    (ht : t = eA-H+2*c)
    (hk : kap = ell+3*t-6*F)
    (hb : delta = 2*L+ell+2*t-4*F-eB) :
    kap = 3*H-6-eA ∧ delta = 2*(H+L)-4-eB := by omega

-- Capped bipartite graph: one high copy per corner, a single isolated
-- high vertex per length-zero walk, and one dummy low per nonzero walk.
theorem capped_face_budget (L ell t eB E V : Int)
    (hv : V = L+ell+t) (he : E = eB+ell) (hb : E ≤ 2*V-4) :
    eB ≤ 2*L+ell+2*t-4 := by omega

-- In a saturated triangular face at most one low has three high neighbors;
-- all other lows have at most two.  If the cross surplus is exactly one,
-- every noncentral low has exactly two. This integer lemma models the counts.
theorem triangular_saturation (n0 n1 n2 n3 L E : Int)
    (h0 : 0 ≤ n0) (h1 : 0 ≤ n1) (h3 : n3 ≤ 1)
    (hl : L = n0+n1+n2+n3) (he : E = n1+2*n2+3*n3)
    (hs : E = 2*L+1) : n0 = 0 ∧ n1 = 0 ∧ n3 = 1 := by omega

-- For a high vertex meeting only saturated triangular faces, its degree is
-- its high-degree a plus the contributions 1+2k of its a incident faces.
theorem all_good_even (d a k : Int) (h : d = a+(a+2*k)) : d % 2 = 0 := by omega

-- Counts in the two extremal cylinder constructions.
-- w = (d-12)/2 (even case), H high vertices; 12 boundary vertices need
-- one extra pair-incidence each. Every inserted pair consists of 2 lows.
theorem even_construction_count (H w d L : Int)
    (hd : d = 12+2*w) (hl : L = 2*H-4+w*H+12) :
    2*L = (d-8)*H+16 := by
  subst d
  simp only [Int.sub_mul, Int.add_mul, Int.mul_assoc]
  omega

-- Odd case: H = 3q, q omitted triangular faces; 6 boundary vertices need
-- two extra pair-incidences each. w = (d-11)/2.
theorem odd_construction_count (H q w d L : Int)
    (hH : H = 3*q) (hd : d = 11+2*w)
    (hl : L = 2*H-4-q+w*H+12) :
    6*L = (3*d-23)*H+48 := by
  subst d
  simp only [Int.mul_add, Int.sub_mul, Int.add_mul, Int.mul_assoc, Int.reduceMul]
  omega

-- An intermediate triangulated strip has r selected face incidences per
-- interior vertex, each center counts once against three incidences.
theorem strip_count_error (H r C defect : Int)
    (h : 3*C = r*H-defect) (hdef : 0 ≤ defect ∧ defect ≤ 12*r) :
    r*H-12*r ≤ 3*C ∧ 3*C ≤ r*H := by omega

-- Every even number of degree-three vertices >=4 can be filled by copies
-- of K4 and the triangular prism, of sizes 4 and 6 respectively.
theorem cubic_repair (L : Nat) (hL : 4 ≤ L) (hp : L % 2 = 0) :
    ∃ a b : Nat, L = 4*a+6*b := by
  by_cases hh : L % 4 = 0
  · exact ⟨L/4, 0, by omega⟩
  · exact ⟨(L-6)/4, 1, by omega⟩

#print axioms high_degree_budget
#print axioms even_bound
#print axioms odd_bound
#print axioms face_mark_budget
#print axioms face_defect_nonnegative
#print axioms sum_face_defects
#print axioms capped_face_budget
#print axioms triangular_saturation
#print axioms all_good_even
#print axioms even_construction_count
#print axioms odd_construction_count
#print axioms strip_count_error
#print axioms cubic_repair

end TwoDegreePlanar73
