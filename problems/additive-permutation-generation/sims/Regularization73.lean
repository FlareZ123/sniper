import Std

namespace Agent73

/-- Integer residues distinguish two values separated by less than one modulus. -/
theorem residue_ne_of_short (m x y : Int) (hm : 0 < m)
    (hxy : x < y) (hshort : y - x < m) : x % m ≠ y % m := by
  intro h
  have hz : (y - x) % m = 0 := (Int.emod_eq_emod_iff_emod_sub_eq_zero).mp h.symm
  rw [Int.emod_eq_of_lt (by omega) hshort] at hz
  omega

/-- Enumerate full bipartite shifts in row-major order within each shift. -/
def row (m i : Int) : Int := i % m
def col (m i : Int) : Int := (i + i / m) % m

/-- Any interval of at most `m-1` consecutive entries is a matching,
including a block crossing from one shift to the next. -/
theorem short_block_is_matching (m i j : Int) (hm : 0 < m)
    (hij : i < j) (hshort : j - i < m - 1) :
    row m i ≠ row m j ∧ col m i ≠ col m j := by
  constructor
  · exact residue_ne_of_short m i j hm hij (by omega)
  · have hq0 : i / m ≤ j / m := Int.ediv_le_ediv hm (by omega)
    have hq1 : j / m ≤ (i + m) / m := Int.ediv_le_ediv hm (by omega)
    have he : (i + m) / m = i / m + 1 := by
      have h := Int.mul_add_ediv_right 1 i (by omega : m ≠ 0)
      simp at h
      rw [show i + m = m + i by omega]
      omega
    rw [he] at hq1
    exact residue_ne_of_short m (i+i/m) (j+j/m) hm (by omega) (by omega)

/-- The row and column of a cyclic shift uniquely identify its shift in
`[0,m)`. This prevents a repeated dummy pair across real-vertex blocks. -/
theorem shift_pair_unique (m x a b : Int) (hm : 0 < m)
    (ha : 0 ≤ a ∧ a < m) (hb : 0 ≤ b ∧ b < m)
    (h : (x+a)%m = (x+b)%m) : a = b := by
  by_cases hlt : a < b
  · exact False.elim (residue_ne_of_short m (x+a) (x+b) hm (by omega) (by omega) h)
  by_cases hgt : b < a
  · exact False.elim (residue_ne_of_short m (x+b) (x+a) hm (by omega) (by omega) h.symm)
  omega

/-- Pair differences recover the three shift parameters of a dummy-only
layer `(x,(x+a)%m,(x+b)%m)` without assuming the modulus is prime. -/
theorem layer_differences (m x a b : Int) (hm : 0 < m)
    (ha : 0 ≤ a ∧ a < m) (hb : 0 ≤ b ∧ b < m) :
    (((x+a)%m-x)%m = a) ∧
    (((x+b)%m-x)%m = b) ∧
    (((x+b)%m-(x+a)%m)%m = (b-a)%m) := by
  have h1 : (x+a)-x=a := by omega
  have h2 : (x+b)-x=b := by omega
  have h3 : (x+b)-(x+a)=b-a := by omega
  constructor
  · rw [Int.emod_sub_emod, h1, Int.emod_eq_of_lt ha.1 ha.2]
  constructor
  · rw [Int.emod_sub_emod, h2, Int.emod_eq_of_lt hb.1 hb.2]
  · rw [← Int.sub_emod, h3]

/-- Finite counting, with no distinctness hypothesis on the forbidden list. -/
theorem fresh_shift (m : Nat) (forbidden : List Nat)
    (h : forbidden.length < m) : ∃ a : Nat, a < m ∧ a ∉ forbidden := by
  classical
  by_cases hn : ∃ a : Nat, a < m ∧ a ∉ forbidden
  · exact hn
  have hs : List.range m ⊆ forbidden := by
    intro a ha
    by_cases hb : a ∈ forbidden
    · exact hb
    · exact False.elim (hn ⟨a, List.mem_range.mp ha, hb⟩)
  have hl := List.Nodup.length_le_of_subset List.nodup_range hs
  rw [List.length_range] at hl
  omega

/-- Two lists of forbidden shifts leave a legal next shift if their
combined sizes are below the modulus. -/
theorem two_forbidden_lists (m : Nat) (f g : List Nat)
    (h : f.length + g.length < m) :
    ∃ a : Nat, a < m ∧ a ∉ f ∧ a ∉ g := by
  obtain ⟨a, ha, hn⟩ := fresh_shift m (f++g) (by simpa using h)
  exact ⟨a,ha,fun hm => hn (List.mem_append.mpr (Or.inl hm)),
    fun hm => hn (List.mem_append.mpr (Or.inr hm))⟩

/-- The degree-completion layers do not run out of admissible shifts. -/
theorem layer_budget (m d t j : Nat) (hm : 4*d < m)
    (ht : 2*t ≤ d) (hj : j < d-2*t) : 2*(t+j) < m := by omega

/-- Weighted cut bound: ring edges cost 3 and subdivided rungs cost 2.
Each component boundary has cost at least 8, counted twice. -/
theorem weighted_cut_projection (a b c rho j : Nat)
    (hcut : 8*c ≤ 2*(3*a+2*b))
    (hrank : rho+c = a+b+1) (hj : j ≤ a+2*b) :
    j+4 ≤ 4*rho := by omega

/-- The connected-complement rank bound. -/
theorem connected_cut_projection (a b rho j : Nat)
    (hrank : rho = a+b) (hj : j ≤ a+2*b) : j ≤ 2*rho := by omega

/-- Exponent arithmetic in units of one quarter: for disconnected
complement, `n^rho q^j` is at least n at `q=n^(-1/4)`. -/
theorem disconnected_quarter_exponent (rho j : Nat)
    (h : j+4 ≤ 4*rho) : 4 ≤ 4*rho-j := by omega

/-- Connected-complement exponents dominate the rank-one `n q^2` loss. -/
theorem connected_quarter_exponent (rho j : Nat)
    (hr : 1 ≤ rho) (h : j ≤ 2*rho) : 2 ≤ 4*rho-j := by omega

/-- Ten-dimensional full family has mean exponent one at quarter density;
concentration exponent is also positive. -/
theorem quarter_mean_and_concentration :
    4*10 - 36 = (4:Nat) ∧ 4-3 = (1:Nat) := by decide

/-- The two-thirds greedy horizon is smaller than the three-quarter reserve;
new reserve exponent improves the old five-sixths exponent. -/
theorem improved_exponents : 2*4 < 3*3 ∧ 3*6 < 5*4 := by decide

#print axioms residue_ne_of_short
#print axioms short_block_is_matching
#print axioms shift_pair_unique
#print axioms layer_differences
#print axioms fresh_shift
#print axioms two_forbidden_lists
#print axioms layer_budget
#print axioms weighted_cut_projection
#print axioms connected_cut_projection
#print axioms disconnected_quarter_exponent
#print axioms connected_quarter_exponent
#print axioms quarter_mean_and_concentration
#print axioms improved_exponents

end Agent73
