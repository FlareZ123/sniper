import Std

/- Arithmetic/finite-list kernels for the shifted odd-spectrum FPT proof.
   No axioms beyond those of Lean's standard library. The graph and ILP
   reduction are analytic. -/
namespace ShiftedAllocation56

-- The exact change in the two-coordinate squared-error potential.
theorem swap_potential (a b d : Int) :
    (a+d)*(a+d)+(b-d)*(b-d) - (a*a+b*b) = 2*d*(a-b+d) := by
  grind

theorem improving_swap (a b d : Int) (hd : 0 < d) (h : d < b-a) :
    (a+d)*(a+d)+(b-d)*(b-d) < a*a+b*b := by
  have hn : a-b+d < 0 := by omega
  have hp : 0 < 2*d := by omega
  have hh : 2*d*(a-b+d) < 0 := Int.mul_neg_of_pos_of_neg hp hn
  have he := swap_potential a b d
  omega

-- A swap of adjacent indices transfers one unit of the first moment.
theorem unit_transfer (a b x : Int) :
    a-x+(x+1) = a+1 ∧ b-(x+1)+x = b-1 := by omega

-- Equal-distance exchange around a cycle preserves each first moment.
theorem equal_distance_cycle_vertex (s incoming outgoing D : Int)
    (hi : incoming + D = outgoing) : s + incoming - outgoing + D = s := by omega

-- Squared-objective change at a directed transition.
theorem second_moment_swap (wa wb x : Int) :
    wa*(x+1)*(x+1)+wb*x*x - (wa*x*x+wb*(x+1)*(x+1)) =
    (wa-wb)*(2*x+1) := by grind

-- Tangent representation of the doubled triangular number, valid for
-- all integer arguments, with equality at the integer tangent j=u.
theorem adjacent_integer_product (x : Int) : 0 ≤ x*(x-1) := by
  by_cases h : x ≤ 0
  · have h' : x-1 ≤ 0 := by omega
    exact Int.mul_nonneg_of_nonpos_of_nonpos h h'
  · have h' : 0 ≤ x-1 := by omega
    exact Int.mul_nonneg (by omega) h'

theorem triangular_tangent (u j : Int) :
    2*j*u-j*(j+1) ≤ u*(u-1) := by
  have h := adjacent_integer_product (u-j)
  have he : u*(u-1) - (2*j*u-j*(j+1)) = (u-j)*(u-j-1) := by grind
  omega

theorem triangular_tangent_exact (u : Int) :
    2*u*u-u*(u+1) = u*(u-1) := by grind

-- For the fixed-cut candidate list, the adjacent prefix increment.
def prefixMass (A b : Int) : Int := A*b+b*(b-1)

theorem prefix_increment (A b : Int) :
    prefixMass A (b+1) - prefixMass A b = A+2*b := by unfold prefixMass; grind

theorem prefix_growth (A b c : Int) (hb : 0 ≤ b) (hbc : b ≤ c) :
    A*(c-b) ≤ prefixMass A c - prefixMass A b := by
  have h1 : 0 ≤ c-b := by omega
  by_cases hc : c=b
  · simp [hc]
  · have h2 : 0 ≤ c+b-1 := by omega
    have h3 := Int.mul_nonneg h1 h2
    have he : prefixMass A c - prefixMass A b - A*(c-b) = (c-b)*(c+b-1) := by
      unfold prefixMass; grind
    omega

theorem cut_span (A U b c K D : Int) (hA : 0 < A) (hb : 0 ≤ b)
    (hbc : b ≤ c) (hU : U ≤ 33*A) (hD : 0 ≤ D)
    (hl : K-D*U ≤ prefixMass A b) (hh : prefixMass A c ≤ K+D*U) :
    c-b ≤ 66*D := by
  have hg := prefix_growth A b c hb hbc
  have hm := Int.mul_le_mul_of_nonneg_left hU hD
  by_cases hn : c-b ≤ 66*D
  · exact hn
  · have hdiff : 0 < c-b-66*D := by omega
    have hp := Int.mul_pos hA hdiff
    have h1 : A*(c-b)-66*(D*A) = A*(c-b-66*D) := by grind
    have h2 : D*(33*A) = 33*(D*A) := by grind
    omega

-- Small-shift safety margins for the two- or three-item residue repair.
theorem small_shift_pair_bounds (A M H F K B U D v : Int)
    (hA : 1 ≤ A) (_hH : 0 ≤ H) (_hF : 0 ≤ F)
    (_hM : 16*H ≤ M) (_hshift : 16*A ≤ M)
    (hK : K = 4*A+H) (hU : U = A+2*(M-1))
    (hB : B = A+U) (hD0 : K ≤ D) (hD1 : D < K+B)
    (hv0 : 0 ≤ v) (hv1 : v ≤ A+2*F) :
    H-2*F ≤ D-v-2*A ∧ 2*U-(D-v) > 2*(M-1)-K := by omega

-- Distinct-pair index range: the smaller summand can vary over
-- [max(0,S-(M-1)), floor((S-1)/2)], where y=S-x.
theorem pair_index (M S x : Int) (h1 : 0 ≤ x) (_h2 : x ≤ M-1)
    (h3 : S-(M-1) ≤ x) (h4 : 2*x < S) :
    0 ≤ S-x ∧ S-x ≤ M-1 ∧ x < S-x := by omega

-- Isolate reservation and total shifted mass arithmetic.
theorem shifted_mass (I M : Int) :
    prefixMass (2*I+1) M = (I+M)*(I+M)-I*I := by unfold prefixMass; grind

-- The one-unit subtree transfer bound used in the tree repair.
theorem sum_abs_bound (xs : List Int) (E : Int)
    (_hE : 0 ≤ E) (h : ∀ x ∈ xs, -E ≤ x ∧ x ≤ E) :
    -(Int.ofNat xs.length)*E ≤ xs.sum ∧ xs.sum ≤ (Int.ofNat xs.length)*E := by
  induction xs with
  | nil => simp
  | cons a xs ih =>
    have ha := h a (by simp)
    have ht : ∀ x ∈ xs, -E ≤ x ∧ x ≤ E := by
      intro x hx; exact h x (by simp [hx])
    have hi := ih ht
    simp only [List.sum_cons, List.length_cons]
    have hc : Int.ofNat (xs.length+1) = Int.ofNat xs.length+1 := rfl
    rw [hc]
    have he : (Int.ofNat xs.length+1)*E = (Int.ofNat xs.length)*E+E := by grind
    have he' : -(Int.ofNat xs.length+1)*E = -(Int.ofNat xs.length)*E-E := by grind
    rw [he, he']; omega

#print axioms swap_potential
#print axioms improving_swap
#print axioms unit_transfer
#print axioms equal_distance_cycle_vertex
#print axioms second_moment_swap
#print axioms adjacent_integer_product
#print axioms triangular_tangent
#print axioms triangular_tangent_exact
#print axioms prefix_increment
#print axioms prefix_growth
#print axioms cut_span
#print axioms small_shift_pair_bounds
#print axioms pair_index
#print axioms shifted_mass
#print axioms sum_abs_bound
end ShiftedAllocation56
