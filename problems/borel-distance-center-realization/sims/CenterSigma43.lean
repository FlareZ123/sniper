import Std

/-! Ordered additive core for the F_sigma center rigidity theorem.
    Integer coordinates, with `d` the full separation (twice the distance).
    The Baire-category and real convexity arguments are in the manuscript. -/
namespace CenterSigma43

def Defect (H : Int -> Prop) (d : Int) : Prop :=
  0 < d ∧ ∃ u v : Int, H u ∧ H v ∧ v - u = d ∧
    ∀ x : Int, 2*x = u+v → ¬ H x

def Consecutive (H : Int -> Prop) (a b : Int) : Prop :=
  H a ∧ H b ∧ a < b ∧ ∀ x : Int, a < x → x < b → ¬ H x

theorem adjacent_defect {H : Int -> Prop} {a b : Int}
    (h : Consecutive H a b) : Defect H (b-a) := by
  obtain ⟨ha,hb,hab,he⟩ := h
  refine ⟨by omega,a,b,ha,hb,rfl,?_⟩
  intro x hx
  exact he x (by omega) (by omega)

theorem unequal_consecutive_sum {H : Int -> Prop} {a b c : Int}
    (hab : Consecutive H a b) (hbc : Consecutive H b c)
    (hne : b-a ≠ c-b) : Defect H ((b-a)+(c-b)) := by
  obtain ⟨ha,hb,hab,he⟩ := hab
  obtain ⟨_,hc,hbc,hf⟩ := hbc
  refine ⟨by omega,a,c,ha,hc,by omega,?_⟩
  intro x hx
  have hxb : x ≠ b := by omega
  by_cases hlt : x < b
  · exact he x (by omega) hlt
  · exact hf x (by omega) (by omega)

theorem sumfree_adjacent_equal {H : Int -> Prop} {a b c : Int}
    (hab : Consecutive H a b) (hbc : Consecutive H b c)
    (hs : ∀ d e : Int, Defect H d → Defect H e → ¬ Defect H (d+e)) :
    b-a = c-b := by
  by_cases hn : b-a = c-b
  · exact hn
  · exact False.elim (hs (b-a) (c-b) (adjacent_defect hab) (adjacent_defect hbc)
      (unequal_consecutive_sum hab hbc hn))

/-- An allowed large-distance midpoint halves any pair on one side. -/
theorem remote_half_pair {a b w x y M : Int}
    (hab : a < b) (hM : 0 ≤ M) (hfar : 2*M < w-b)
    (hx : 2*x = a+w) (hy : 2*y = b+w) :
    2*M < w-a ∧ a < x ∧ x < y ∧ y < w ∧ 0 < y-x ∧ y-x < b-a := by
  omega

/-- A midpoint of a segment of length >4M splits both sides into
    distances >2M from the opposite endpoint. -/
theorem opposite_extreme {l r m a b M : Int}
    (h : 4*M < r-l) (hm : 2*m = l+r) (ha : l ≤ a) (hb : b ≤ r)
    (hab : a < b) (hside : b ≤ m ∨ m ≤ a) :
    (2*M < r-b ∧ 2*M < r-a) ∨ (2*M < a-l ∧ 2*M < b-l) := by
  omega

/-- Two points in a symmetric pair of holes at positive coordinates
    give an excluded half-distance between the two hole magnitudes. -/
theorem opposite_hole_average {u v t a b : Int}
    (hu : u = -a) (hv : v = b) (ht : 2*t = v-u)
    (hab : a ≤ b) : a ≤ t ∧ t ≤ b := by omega

/-- Exterior holes cannot interact with an interior hole at half-distance <= M. -/
theorem exterior_isolation {u v t M : Int}
    (hM : 0 < M) (hu : u < -3*M) (hv : -M ≤ v) (ht : 2*t = v-u) :
    M < t := by omega

/-- Integer bands of distinct centers separated by >2B cannot overlap. -/
theorem band_disjoint {a b x B : Int}
    (h : 2*B < b-a) (ha : a-B ≤ x) (ha' : x ≤ a+B)
    (hb : b-B ≤ x) (hb' : x ≤ b+B) : False := by omega

/-- Exact cardinality consequence of a diameter bound and a uniform gap. -/
theorem count_from_gaps {n d M span : Int}
    (hd : 0 < d) (hg : 2*(d*(n-1)) ≤ span) (hs : span ≤ 4*M) :
    d*(n-1) ≤ 2*M := by omega

#print axioms adjacent_defect
#print axioms unequal_consecutive_sum
#print axioms sumfree_adjacent_equal
#print axioms remote_half_pair
#print axioms opposite_extreme
#print axioms opposite_hole_average
#print axioms exterior_isolation
#print axioms band_disjoint
#print axioms count_from_gaps
end CenterSigma43
