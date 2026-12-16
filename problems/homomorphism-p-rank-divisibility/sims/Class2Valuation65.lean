import Std

namespace Class2Valuation65

/-- Uniform orbit exponents give a uniform divisor of every stratum. -/
theorem sum_divisibility (p e : Nat) (xs : List (Nat × Nat))
    (h : ∀ x ∈ xs, e ≤ x.1) :
    p^e ∣ (xs.map (fun x => p^x.1 * x.2)).sum := by
  induction xs with
  | nil => simp
  | cons x xs ih =>
    simp only [List.map_cons, List.sum_cons]
    have hx : e ≤ x.1 := h x (by simp)
    have hrest : ∀ y ∈ xs, e ≤ y.1 := by
      intro y hy
      exact h y (by simp [hy])
    exact Nat.dvd_add (Nat.dvd_trans (Nat.pow_dvd_pow p hx)
      (Nat.dvd_mul_right _ _)) (ih hrest)

/-- Rank of the contraction relation space is at most d-1; the
    twisting fiber has exponent 2d-r. -/
theorem relation_lower (d r rmax : Nat) (hd : 0 < d)
    (hr : r ≤ rmax) (hm : rmax < d) :
    d+1 ≤ 2*d-rmax ∧ 2*d-rmax ≤ 2*d-r := by omega

/-- Two-stratum valuation with an arbitrary normalized relation sum. -/
theorem exact_unit_stratum (p B E u : Nat) (hp : 0 < p)
    (h : E < B) (hu : ¬ p ∣ u) :
    p^E ∣ p^B + p^E*u ∧ ¬ p^(E+1) ∣ p^B + p^E*u := by
  have he : E+(B-E)=B := Nat.add_sub_of_le (Nat.le_of_lt h)
  have hpow : p^B = p^E * p^(B-E) := by
    calc
      p^B = p^(E+(B-E)) := congrArg (fun x : Nat => p^x) he.symm
      _ = p^E*p^(B-E) := Nat.pow_add p E (B-E)
  have heq : p^B+p^E*u=p^E*(p^(B-E)+u) := by
    rw [hpow, Nat.mul_add]
  rw [heq]
  constructor
  · exact Nat.dvd_mul_right _ _
  · rw [Nat.pow_succ, Nat.mul_dvd_mul_iff_left (Nat.pow_pos hp)]
    have hdiv : p ∣ p^(B-E) := by
      simpa using Nat.pow_dvd_pow p (show 1 ≤ B-E by omega)
    exact fun h => hu ((Nat.dvd_add_iff_right hdiv).mpr h)

/-- Given q<=d-1, the odd-prime pure cyclotomic length realizes every
    offset j>q in the first two d-intervals, except j=d which is cyclic. -/
theorem choose_pure_length (d q j p : Nat) (hd : 0 < d)
    (hq : q < d) (hj : q < j) (hlt : j < 2*d) (hne : j ≠ d)
    (hp : 5 ≤ p) :
    let a := j+1-q
    2 ≤ a ∧ a+d-1+q = d+j ∧ d+j < d*min a (p-1) := by
  dsimp
  have ha : 2 ≤ j+1-q := by omega
  have he : j+1-q+d-1+q=d+j := by omega
  refine ⟨ha, he, ?_⟩
  by_cases h : j < d
  · have hm : 2 ≤ min (j+1-q) (p-1) := by omega
    have hl := Nat.mul_le_mul_left d hm
    omega
  · have hm : 3 ≤ min (j+1-q) (p-1) := by omega
    have hl := Nat.mul_le_mul_left d hm
    omega

/-- At p=3 the mixed module has three p-torsion dimensions, independent
    of the chosen cyclotomic length. -/
theorem choose_mixed_length (d q j : Nat) (hq : q < d)
    (hj : q < j) (hlt : j < 2*d) :
    let a := j+1-q
    2 ≤ a ∧ a+d-1+q = d+j ∧ d+j < 3*d := by
  dsimp
  omega

/-- The gap-free tail of the first two intervals extends by cyclic products. -/
theorem extend_tail (d q n : Nat) (hd : 0 < d) (_hq : q < d)
    (hn : d+1+q ≤ n) :
    ∃ b k : Nat, d+1+q ≤ b ∧ b < 2*d+1+q ∧ n=b+k*d := by
  let e := d+1+q
  refine ⟨e+(n-e)%d, (n-e)/d, ?_, ?_, ?_⟩
  · dsimp [e]; omega
  · have h := Nat.mod_lt (n-e) hd
    dsimp [e] at *; omega
  · have h := Nat.mod_add_div (n-e) d
    rw [Nat.mul_comm ((n-e)/d) d]
    dsimp [e] at *; omega

/-- Integral lift of the length-three Jordan action on the 3-torsion
    subspace, in coordinates v, pi*v, added generator. -/
def act (x : Int × Int × Int) : Int × Int × Int :=
    (x.1+x.2.2, x.2.1+x.1, x.2.2)

theorem norm_coordinates (u v y : Int) :
    let x := (u,v,y)
    let b := act x
    let c := act b
    (x.1+b.1+c.1, x.2.1+b.2.1+c.2.1, x.2.2+b.2.2+c.2.2) =
      (3*(u+y), 3*(v+u)+y, 3*y) := by
  simp [act]
  omega

theorem third_action (u v y : Int) :
    act (act (act (u,v,y))) = (u+3*y,v+3*(u+y),y) := by
  simp [act]
  omega

end Class2Valuation65

#print axioms Class2Valuation65.sum_divisibility
#print axioms Class2Valuation65.relation_lower
#print axioms Class2Valuation65.exact_unit_stratum
#print axioms Class2Valuation65.choose_pure_length
#print axioms Class2Valuation65.choose_mixed_length
#print axioms Class2Valuation65.extend_tail
#print axioms Class2Valuation65.norm_coordinates
#print axioms Class2Valuation65.third_action
