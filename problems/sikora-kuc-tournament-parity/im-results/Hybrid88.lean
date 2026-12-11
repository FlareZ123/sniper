import Std

namespace Hybrid88

def sqSum (xs : List Int) : Int := (xs.map (fun x => x*x)).sum

theorem sq_nonneg (x : Int) : 0 ≤ x*x := by
  rcases Int.le_total 0 x with h | h
  · exact Int.mul_nonneg h h
  · exact Int.mul_nonneg_of_nonpos_of_nonpos h h

theorem sqSum_nonneg (xs : List Int) : 0 ≤ sqSum xs := by
  induction xs with
  | nil => decide
  | cons x xs ih =>
    simp [sqSum] at *
    exact Int.add_nonneg (sq_nonneg x) ih

theorem cauchy_step (n s q x : Int) (hn : 0 < n)
    (h : s*s ≤ n*q) : (s+x)*(s+x) ≤ (n+1)*(q+x*x) := by
  have h1 : 0 ≤ (n+1)*(n*q-s*s) := Int.mul_nonneg (by omega) (by omega)
  have h2 := sq_nonneg (s-n*x)
  have hid : n*((n+1)*(q+x*x)-(s+x)*(s+x)) =
      (n+1)*(n*q-s*s)+(s-n*x)*(s-n*x) := by grind
  have h3 : 0 ≤ n*((n+1)*(q+x*x)-(s+x)*(s+x)) := by omega
  have h4 : 0 ≤ (n+1)*(q+x*x)-(s+x)*(s+x) := by
    by_cases hneg : 0 ≤ (n+1)*(q+x*x)-(s+x)*(s+x)
    · exact hneg
    · have h5 : (n+1)*(q+x*x)-(s+x)*(s+x) < 0 := by omega
      have := Int.mul_neg_of_pos_of_neg hn h5
      omega
  omega

theorem cauchy (xs : List Int) : xs.sum*xs.sum ≤ (xs.length : Int)*sqSum xs := by
  induction xs with
  | nil => decide
  | cons x xs ih =>
    cases xs with
    | nil => simp [sqSum]
    | cons y ys =>
      have hn : 0 < ((y::ys).length : Int) := by simp
      have h := cauchy_step ((y::ys).length : Int) (y::ys).sum (sqSum (y::ys)) x hn ih
      simpa [sqSum, List.sum_cons, List.length_cons, Int.add_comm, Int.add_left_comm,
        Int.add_assoc] using h

def fourthSum (xs : List Int) : Int := (xs.map (fun x => (x*x)*(x*x))).sum

theorem fourth (xs : List Int) :
    (xs.sum*xs.sum)*(xs.sum*xs.sum) ≤
      (xs.length : Int)*(xs.length : Int)*(xs.length : Int)*fourthSum xs := by
  let n : Int := xs.length
  let s := xs.sum
  let q := sqSum xs
  let r := fourthSum xs
  have hn : 0 ≤ n := by simp [n]
  have hq : 0 ≤ q := sqSum_nonneg xs
  have hs : 0 ≤ s*s := sq_nonneg s
  have h1 : s*s ≤ n*q := cauchy xs
  have h2 : q*q ≤ n*r := by
    have h := cauchy (xs.map (fun x => x*x))
    simpa [n,q,r,sqSum,fourthSum,List.map_map,Function.comp_def] using h
  have h3 := Int.mul_le_mul_of_nonneg_left h1 hs
  have h4 := Int.mul_le_mul_of_nonneg_right h1 (Int.mul_nonneg hn hq)
  have h5 := Int.mul_le_mul_of_nonneg_left h2 (Int.mul_nonneg hn hn)
  change (s*s)*(s*s) ≤ n*n*n*r
  calc
    (s*s)*(s*s) ≤ (s*s)*(n*q) := h3
    _ ≤ (n*q)*(n*q) := h4
    _ = (n*n)*(q*q) := by grind
    _ ≤ (n*n)*(n*r) := h5
    _ = n*n*n*r := by grind

-- The actual scalar budgeting step after the combinatorial construction.
theorem covered_mass (m h b c lost : Int) (hb : b ≤ m) (hc : c ≤ 2*m)
    (hl : 16*lost ≤ b+c) : 16*(m-h-lost) ≥ 13*m-16*h := by omega

theorem hybrid_budget (m h lost : Int) (_hm : 0 ≤ m) (hh : 2*h ≤ m)
    (hl : 16*lost ≤ 3*m) : 16*(m-h-lost) ≥ 5*m := by omega

-- Mass of a light group whose final increment is below 1/48 of its total.
-- All masses here are in units of 1/D; a=1/16.
theorem small_group (G last D : Int) (hD : 0 < D)
    (hpre : 16*(G-last) < D) (hlast : 48*last < G) : G < D := by omega

#print axioms cauchy
#print axioms fourth
#print axioms covered_mass
#print axioms hybrid_budget
#print axioms small_group
end Hybrid88
