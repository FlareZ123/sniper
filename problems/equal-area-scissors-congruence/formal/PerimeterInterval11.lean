import Std

/-! Core exact rational algebra for the prescribed-perimeter construction.
The analytic proof obtains a nondegenerate interval [a,b] of possible perimeters
of two convex pieces of a triangle. Any rational interior subinterval suffices.
The real-valued chord, continuity, similarity and scissors-congruence steps
are in the manuscript, not asserted as Lean theorems here. -/
namespace PerimeterInterval11

/-- A positive interval of attainable perimeters absorbs every sufficiently small
    rational target after an integer similarity subdivision. -/
theorem scale_into_interval (a b p : Rat) (ha : 0 < a) (hp : 0 < p)
    (hgap : p < b-a) :
    ∃ n : Int, 0 < n ∧ a < (n : Rat)*p ∧ (n : Rat)*p < b := by
  let x := a / p
  let n := x.floor + 1
  have hpn : p ≠ 0 := by grind
  have hx : x * p = a := Rat.div_mul_cancel hpn
  have hfloor : (x.floor : Rat) ≤ x := Rat.floor_le x
  have hceil : x < ((x.floor+1 : Int) : Rat) := Rat.lt_floor_add_one x
  have hlow := Rat.mul_lt_mul_of_pos_right hceil hp
  have hu := Rat.mul_le_mul_of_nonneg_right hfloor (Rat.le_of_lt hp)
  have hpos : (0 : Rat) < (n : Rat)*p := by grind
  have hn : 0 < n := Rat.intCast_lt_intCast.mp ((Rat.mul_pos_iff_of_pos_right hp).mp hpos)
  refine ⟨n, hn, ?_, ?_⟩
  · grind
  · have hadd : (n : Rat)*p = (x.floor : Rat)*p + p := by
      dsimp [n]
      simp only [Rat.intCast_add, Rat.intCast_one, Rat.add_mul, Rat.one_mul]
    grind

/-- Exact perimeter identity for a chord whose boundary arcs sum to the perimeter.
    The common chord is counted once in each resulting piece. -/
theorem equal_chord_perimeters (l r c P : Rat) (h : l+r=P) :
    l+c = r+c ↔ l=P/2 ∧ r=P/2 := by grind

/-- Nonparallel directed sides have a nonzero quadratic chord-length variation.
    Squared chord length is the polynomial F(t). If it agrees at three distinct
    parameters, the two directed side velocities are equal. -/
def F (x y u v t : Rat) : Rat := (x+u*t)^2+(y+v*t)^2

theorem chord_midpoint_curvature (x y u v t d : Rat) :
    F x y u v (t+d)+F x y u v (t-d)-2*F x y u v t =
      2*d^2*(u^2+v^2) := by
  simp only [F]
  grind

/-- Two distinct rational velocity vectors give strict discrete convexity. -/
theorem chord_nonconstant (x y u v t d : Rat) (hd : d ≠ 0)
    (hvel : u ≠ 0 ∨ v ≠ 0) :
    F x y u v (t+d) ≠ F x y u v t ∨
    F x y u v (t-d) ≠ F x y u v t := by
  have hcurv := chord_midpoint_curvature x y u v t d
  have sqpos (z : Rat) (hz : z ≠ 0) : 0 < z^2 := by
    by_cases h : 0 < z
    · exact Rat.pow_pos h
    · have hneg : 0 < -z := by grind
      have hp : 0 < (-z)^2 := Rat.pow_pos hneg
      have he : (-z)^2 = z^2 := by grind
      rwa [he] at hp
  have sqnonneg (z : Rat) : 0 ≤ z^2 := by
    by_cases h : z = 0
    · subst z; decide
    · exact Rat.le_of_lt (sqpos z h)
  have hd2 := sqpos d hd
  have huv : 0 < u^2+v^2 := by
    have hu := sqnonneg u
    have hv := sqnonneg v
    rcases hvel with h | h
    · have hp := sqpos u h
      grind
    · have hp := sqpos v h
      grind
  have hp : 0 < 2*d^2*(u^2+v^2) := Rat.mul_pos (Rat.mul_pos (by decide) hd2) huv
  grind


/-- A finite collection of nonempty positive rational intervals can absorb all
    common positive rational target perimeters below a uniform threshold. -/
theorem finite_intervals_uniform (L : List (Rat × Rat))
    (h : ∀ I ∈ L, 0 < I.1 ∧ I.1 < I.2) :
    ∃ eps : Rat, 0 < eps ∧ ∀ p : Rat, 0 < p → p < eps →
      ∀ I ∈ L, ∃ n : Int, 0 < n ∧ I.1 < (n : Rat)*p ∧ (n : Rat)*p < I.2 := by
  induction L with
  | nil =>
    exact ⟨1, by decide, fun _ _ _ I hI => False.elim (List.not_mem_nil hI)⟩
  | cons I L ih =>
    have hI := h I (List.mem_cons_self)
    have hL : ∀ J ∈ L, 0 < J.1 ∧ J.1 < J.2 :=
      fun J hJ => h J (List.mem_cons_of_mem I hJ)
    obtain ⟨e, he, hrest⟩ := ih hL
    let eps := if I.2-I.1 < e then I.2-I.1 else e
    have heps : 0 < eps := by dsimp [eps]; split <;> grind
    have hgap : eps ≤ I.2-I.1 := by dsimp [eps]; split <;> grind
    have he' : eps ≤ e := by dsimp [eps]; split <;> grind
    refine ⟨eps, heps, ?_⟩
    intro p hp hpe J hJ
    rcases List.mem_cons.mp hJ with hJI | hJL
    · subst J
      exact scale_into_interval I.1 I.2 p hI.1 hp (by grind)
    · exact hrest p hp (by grind) J hJL

end PerimeterInterval11

#print axioms PerimeterInterval11.scale_into_interval
#print axioms PerimeterInterval11.equal_chord_perimeters
#print axioms PerimeterInterval11.chord_midpoint_curvature
#print axioms PerimeterInterval11.chord_nonconstant

#print axioms PerimeterInterval11.finite_intervals_uniform
