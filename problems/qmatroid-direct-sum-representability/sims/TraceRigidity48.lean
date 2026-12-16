import Std

/-! Degree-eleven trace rigidity: exact ternary arithmetic and finite quadratic
    isotropy certificate. The field geometry and incidence identifications are
    proved separately in the manuscript. No native reflection or Mathlib. -/
namespace TraceRigidity48

def digit (n i : Nat) : Nat := n / 3^i % 3

def ternaryQ (c v : Nat) : Nat :=
  let x := digit v 0
  let y := digit v 1
  let z := digit v 2
  (digit c 0 * x*x + digit c 1 * y*y + digit c 2 * z*z +
   digit c 3 * x*y + digit c 4 * x*z + digit c 5 * y*z) % 3

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem ternary_quadratic_isotropic (c : Fin 729) :
    ∃ v : Fin 26, ternaryQ c.val (v.val+1) = 0 := by
  have h : ∀ a : Fin 729, ∃ v : Fin 26, ternaryQ a.val (v.val+1) = 0 := by decide
  exact h c

-- The numerical cross-term obstruction at s=4, C dimension six:
-- the projection T onto the 4-by-2 cross block is full because any
-- nonzero annihilator would have rank >= 3, but its rank is <= 2.
-- Thus E=0 and the image of Sym^2(D) would have dimension eleven.
theorem cross_term_contradiction (dimL0 dimT : Nat)
    (hL0 : dimL0 = 10-3) (hFull : dimT = 4*2)
    (hProj : dimT ≤ dimL0) : False := by omega

-- A kernel of dimension j contains the indicated number of lines/planes.
theorem ternary_constants :
    (3^5-1)/2 = (121 : Nat) ∧ (3^6-1)/2 = 364 ∧
    (3^11-1)/2 = 88573 ∧
    ((3^5-1)*(3^4-1))/((3^2-1)*(3-1)) = 1210 ∧
    (3^3-1)/2 = 13 ∧ (3^2-1)/2 = 4 := by decide

-- All nonzero projective trace matrices have rank >= 2. A rank-two
-- matrix has a 3-dimensional radical, a rank-three one a 2-dimensional
-- radical. Count two-spaces and lines in the radicals.
theorem trace_distribution (z r3 r4 r5 : Nat)
    (h2 : r3 + 13*z = 1210)
    (h1 : 13*z + 4*r3 + r4 = 121*364)
    (ht : z + r3 + r4 + r5 = 88573) :
    r3 + 13*z = 1210 ∧ r4 = 39204 + 39*z ∧
    r5 + 27*z = 48159 := by omega

-- For pairwise-disjoint projective lines in PG(4,3), a hyperplane
-- contains one point of every line not contained in it, and four of each
-- line contained in it. The holes inside are h = 40-z-3*t.
theorem hole_lower_29 (t h : Nat) (hh : h + 29 + 3*t = 40) : 2 ≤ h := by omega
theorem hole_lower_30 (t h : Nat) (hh : h + 30 + 3*t = 40) : 1 ≤ h := by omega

theorem sum_lower (xs : List Nat) (k : Nat)
    (h : ∀ x ∈ xs, k ≤ x) : k * xs.length ≤ xs.sum := by
  induction xs with
  | nil => simp
  | cons x xs ih =>
    have hx : k ≤ x := h x (by simp)
    have hxs : ∀ y ∈ xs, k ≤ y := by
      intro y hy
      exact h y (by simp [hy])
    have hh := ih hxs
    simp only [List.length_cons, List.sum_cons, Nat.mul_succ]
    omega

-- This consumes only the literal projective incidence identities:
-- 121 hyperplanes; 40 hyperplanes through a point; 121 total points;
-- four points per disjoint line. It proves the sharp packing ceiling 28.
theorem partial_spread_bound (z holes : Nat) (hs : List (Nat × Nat))
    (hpack : 4*z + holes = 121)
    (hlen : hs.length = 121)
    (hlocal : ∀ p ∈ hs, p.2 + z + 3*p.1 = 40)
    (hinc : (hs.map Prod.snd).sum = 40*holes) : z ≤ 28 := by
  by_cases h : z ≤ 28
  · exact h
  have hz : z = 29 ∨ z = 30 := by omega
  rcases hz with hz | hz
  · subst z
    have hl : ∀ x ∈ hs.map Prod.snd, 2 ≤ x := by
      intro x hx
      obtain ⟨p,hp,rfl⟩ := List.mem_map.mp hx
      exact hole_lower_29 p.1 p.2 (hlocal p hp)
    have hh := sum_lower (hs.map Prod.snd) 2 hl
    simp only [List.length_map, hlen, hinc] at hh
    omega
  · subst z
    have hl : ∀ x ∈ hs.map Prod.snd, 1 ≤ x := by
      intro x hx
      obtain ⟨p,hp,rfl⟩ := List.mem_map.mp hx
      exact hole_lower_30 p.1 p.2 (hlocal p hp)
    have hh := sum_lower (hs.map Prod.snd) 1 hl
    simp only [List.length_map, hlen, hinc] at hh
    omega

-- The rank-three tensors are partitioned by their 3-space support.
-- Of 1210 such supports z have product span 10, others span 11.
-- In each support kernel dimension is 5 or 4 respectively.
-- Count 4-space supports (121 of them) for ranks 3 and 4.
theorem multiplication_kernel_distribution (z b3 b4 b5 : Nat)
    (h3 : b3 + 80*z = 1210*80 + 242*z)
    (h4 : 4*b3 + b4 = 121*(3^9-1))
    (ht : b3+b4+b5 = 3^14-1) :
    b3 = 96800+162*z ∧ b4+648*z = 1994322 ∧
    b5 = 2691846+486*z := by omega

theorem product_weights :
    121*121 - (121*40+81*13) = (8748 : Nat) ∧
    121*121 - (121*40+81*4) = 9477 ∧
    121*121 - (121*40+81) = 9720 ∧
    121*121 - 121*40 = 9801 := by decide

#print axioms ternary_quadratic_isotropic
#print axioms cross_term_contradiction
#print axioms ternary_constants
#print axioms trace_distribution
#print axioms partial_spread_bound
#print axioms multiplication_kernel_distribution
#print axioms product_weights
end TraceRigidity48
