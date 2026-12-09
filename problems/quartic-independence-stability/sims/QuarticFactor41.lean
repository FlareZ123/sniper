import Lean

open Lean

/-- The quartic third Hurwitz determinant, expressed through two real quadratics.
    Integer instance of a universal commutative-ring polynomial identity. -/
theorem factor_determinant (u v w z : Int) :
    let n := u + w
    let e := v + z + u*w
    let t := u*z + w*v
    let q := v*z
    n*e*t - t*t - n*n*q = u*w*((v-z)*(v-z)+n*t) := by
  dsimp
  grind

#print axioms factor_determinant

/-- The determinant-zero equation forces the rational root t/n to be integral.
    No division or approximation assumption is used in this conclusion. -/
theorem integral_ratio (n e t q : Nat) (hn : 0 < n)
    (h : n*e*t = t*t+n*n*q) : n ∣ t := by
  let g := Nat.gcd n t
  let s := n/g
  let r := t/g
  have hg : 0 < g := Nat.gcd_pos_of_pos_left t hn
  have hs : s*g = n := Nat.div_mul_cancel (Nat.gcd_dvd_left n t)
  have hr : r*g = t := Nat.div_mul_cancel (Nat.gcd_dvd_right n t)
  have hc : s.Coprime r := Nat.gcd_div_gcd_div_gcd_of_pos_left hn
  have eq1 : (s*e*r)*(g*g) = (r*r+s*s*q)*(g*g) := by
    rw [← hs, ← hr] at h
    grind
  have eq2 := Nat.mul_right_cancel (Nat.mul_pos hg hg) eq1
  have dv1 : s ∣ s*e*r := ⟨e*r, by grind⟩
  have dv2 : s ∣ s*s*q := ⟨s*q, by grind⟩
  have dv3 : s ∣ r*r+s*s*q := eq2 ▸ dv1
  have dv4 : s ∣ r*r := (Nat.dvd_add_iff_left dv2).mpr dv3
  have dv5 : s ∣ r := hc.dvd_of_dvd_mul_left dv4
  have dv6 : s ∣ 1 := hc.dvd_of_dvd_mul_left (by simpa using dv5 : s ∣ r*1)
  have ss : s = 1 := Nat.eq_one_of_dvd_one dv6
  exact ⟨r, by grind⟩

#print axioms integral_ratio

/-- Integer factorisation at a zero determinant. The smaller factor is forced
    by the clique ratio inequality 6t <= ne. -/
theorem boundary_factors (n e t q : Nat) (hn : 0 < n) (ht : 0 < t)
    (_hq : 0 < q) (h : n*e*t = t*t+n*n*q) (hclique : 6*t <= n*e) :
    ∃ a b : Nat, 0 < a ∧ 0 < b ∧ t = a*n ∧ e = a+b ∧ q = a*b ∧ 5*a <= b := by
  obtain ⟨a, ha⟩ := integral_ratio n e t q hn h
  have ha0 : 0 < a := by grind
  have hh : (e*a)*(n*n) = (a*a+q)*(n*n) := by
    rw [ha] at h
    grind
  have hq' := Nat.mul_right_cancel (Nat.mul_pos hn hn) hh
  have hc : 6*a <= e := by
    have h1 : (6*a)*n <= e*n := by rw [ha] at hclique; grind
    exact Nat.le_of_mul_le_mul_right h1 hn
  let b := e-a
  have he : e = a+b := by omega
  have hb : 5*a <= b := by omega
  have hb0 : 0 < b := by omega
  refine ⟨a,b,ha0,hb0,?_,he,?_,hb⟩
  · grind
  · rw [he] at hq'; grind

#print axioms boundary_factors

/-- The clique edge bound forces the two integer factors far apart. -/
theorem factor_separation (a b : Nat) (ha : 0 < a) (hb : 5*a <= b)
    (he : 36*(a*b) <= (a+b)^2) : 33*a < b := by
  have hab : a < b := by omega
  have h1 := Nat.mul_lt_mul_of_pos_left hab ha
  have h2 : 33*a*b < b*b := by grind
  by_cases h : 33*a < b
  · exact h
  · have h3 := Nat.mul_le_mul_right b (Nat.le_of_not_gt h)
    omega

/-- Cancellation of the factor a^3 in the normalized triangle inequality. -/
theorem boundary_triangle_bound (a b n : Nat) (ha : 0 < a)
    (ht : 256*(a*b)^3 <= (a*n)^4) : 256*b^3 <= a*n^4 := by
  have h1 : (256*b^3)*a^3 <= (a*n^4)*a^3 := by grind
  exact Nat.le_of_mul_le_mul_right h1 (Nat.pow_pos ha)

/-- For at most sixty vertices the small factor is exactly one, and the large
    factor lies in the finite interval 34..36. -/
theorem small_boundary_factors (a b n : Nat) (ha : 0 < a) (hb : 33*a < b)
    (hn : n <= 60) (ht : 256*b^3 <= a*n^4) : a = 1 ∧ 34 <= b ∧ b <= 36 := by
  have hn4 : n^4 <= 60^4 := Nat.pow_le_pow_left hn 4
  have h1 : (33*a)^3 <= b^3 := Nat.pow_le_pow_left (Nat.le_of_lt hb) 3
  have h2 : (256*33^3*a^2)*a <= (n^4)*a := by
    have hh := Nat.mul_le_mul_left 256 h1
    grind
  have h3 := Nat.le_of_mul_le_mul_right h2 ha
  have a1 : a = 1 := by
    by_cases h : a = 1
    · exact h
    · have hge : 2 <= a := by omega
      have hh := Nat.pow_le_pow_left hge 2
      have hh2 := Nat.mul_le_mul_left (256*33^3) hh
      omega
  have b1 : 34 <= b := by omega
  have b2 : b <= 36 := by
    by_cases h : b <= 36
    · exact h
    · have hge : 37 <= b := by omega
      have hh := Nat.pow_le_pow_left hge 3
      have hh2 := Nat.mul_le_mul_left 256 hh
      rw [a1, Nat.one_mul] at ht
      omega
  exact ⟨a1,b1,b2⟩

#print axioms factor_separation
#print axioms boundary_triangle_bound
#print axioms small_boundary_factors

/-- Finite FFK obligations and normalized clique inequalities imply the exact
    only boundary coefficient vector through order sixty. The FFK assumptions
    are graph theorems, not assumed conclusions about stability. -/
theorem boundary_minimum (n e t q : Nat)
    (hn : 0 < n) (ht : 0 < t) (hq : 0 < q)
    (hD : n*e*t = t*t+n*n*q)
    (h1 : 6*t <= n*e) (h2 : 36*q <= e^2) (h3 : 256*q^3 <= t^4)
    (ffk35 : e = 35 → t <= 52) (ffk36 : e = 36 → t <= 56)
    (ffk59 : t <= 59 → q <= 34) (hsmall : n <= 60) :
    n = 60 ∧ e = 37 ∧ t = 60 ∧ q = 36 := by
  obtain ⟨a,b,ha,hb,hta,hea,hqa,hba⟩ := boundary_factors n e t q hn ht hq hD h1
  rw [hea,hqa] at h2
  rw [hta,hqa] at h3
  have hsep := factor_separation a b ha hba h2
  have htb := boundary_triangle_bound a b n ha h3
  obtain ⟨ha1,hb1,hb2⟩ := small_boundary_factors a b n ha hsep hsmall htb
  subst a
  simp at hta hqa hea htb
  have h34 : b ≠ 34 := by
    intro h
    have he35 : e = 35 := by omega
    have hn52 : n <= 52 := by have := ffk35 he35; omega
    have hh := Nat.pow_le_pow_left hn52 4
    rw [h] at htb
    omega
  have h35 : b ≠ 35 := by
    intro h
    have he36 : e = 36 := by omega
    have hn56 : n <= 56 := by have := ffk36 he36; omega
    have hh := Nat.pow_le_pow_left hn56 4
    rw [h] at htb
    omega
  have h36 : b = 36 := by omega
  have h60 : n = 60 := by
    by_cases h : n = 60
    · exact h
    · have h59 : t <= 59 := by omega
      have := ffk59 h59
      omega
  omega

/-- A stronger universal density bound at the imaginary-axis boundary. -/
theorem boundary_edge_bound (n e t q : Nat)
    (hn : 0 < n) (ht : 0 < t) (hq : 0 < q)
    (hD : n*e*t = t*t+n*n*q)
    (h1 : 6*t <= n*e) (h2 : 36*q <= e^2) (h3 : 256*q^3 <= t^4) :
    75*e <= n^2 := by
  obtain ⟨a,b,ha,hb,hta,hea,hqa,hba⟩ := boundary_factors n e t q hn ht hq hD h1
  rw [hea,hqa] at h2
  rw [hta,hqa] at h3
  have hsep := factor_separation a b ha hba h2
  have htb := boundary_triangle_bound a b n ha h3
  have h4 : 33*(256*b^3) <= 33*(a*n^4) := Nat.mul_le_mul_left 33 htb
  have h5 : (33*a)*n^4 <= b*n^4 := Nat.mul_le_mul_right (n^4) (Nat.le_of_lt hsep)
  have h6 : (8448*b^2)*b <= n^4*b := by grind
  have h7 := Nat.le_of_mul_le_mul_right h6 hb
  have h8 : 90*b <= n^2 := by
    by_cases h : 90*b <= n^2
    · exact h
    · have hlt : n^2 < 90*b := by omega
      have h9 := Nat.pow_lt_pow_left hlt (by decide : 2 ≠ 0)
      have h10 : n^4 < 8100*b^2 := by grind
      omega
  omega

/-- For any order >=61, the above density bound excludes the edge minimum. -/
theorem larger_boundary_size (n e g : Nat) (hn : 61 <= n)
    (h : 2*g+2*e+n = n^2) (he : 75*e <= n^2) : 1733 < g := by
  have h1 := Nat.mul_le_mul_right n hn
  have h2 : 61*n <= n^2 := by grind
  omega

#print axioms boundary_minimum
#print axioms boundary_edge_bound
#print axioms larger_boundary_size

/-- Elementary symmetric count of cliques in a complete multipartite graph. -/
def symCount : Nat → List Nat → Nat
  | 0, _ => 1
  | _+1, [] => 0
  | k+1, x::xs => symCount (k+1) xs + x*symCount k xs

def turanCount (n k r : Nat) : Nat :=
  symCount k ((List.range r).map fun i => n/r + if i<n%r then 1 else 0)

/-- Each row gives the canonical (2,4) and (3,4) expansion values used
    by Frankl-Furedi-Kalai at e=31,...,36. The inequalities among the
    canonical indices are verified as well. -/
def edgeRows : List (Nat × Nat × Nat × Nat) :=
  [(1,0,44,24),(2,2,45,24),(3,3,47,25),(4,4,49,26),(5,5,52,28),(6,6,56,32)]

def checkEdgeRow (r : Nat × Nat × Nat × Nat) : Bool :=
  let (s,j,t,q) := r
  decide (9-9/4 > s ∧ (j=0 ∨ 9-9/4 > j) ∧
    turanCount 9 2 4 + turanCount s 1 3 = 30+s ∧
    turanCount 9 3 4 + turanCount s 2 3 = t ∧
    turanCount 9 3 4 + turanCount j 2 3 = t ∧
    turanCount 9 4 4 + turanCount j 3 3 = q)

theorem ffk_edge_rows : edgeRows.all checkEdgeRow = true := by decide

theorem ffk_59_row :
    9-9/4 > 6 ∧ 6-6/3 > 3 ∧
    turanCount 9 3 4 + turanCount 6 2 3 + turanCount 3 1 2 = 59 ∧
    turanCount 9 4 4 + turanCount 6 3 3 + turanCount 3 2 2 = 34 := by decide

/-- All six possible positive degrees below seven have an impossible
    total of four-cliques after a vertex deletion. -/
theorem low_degree_table :
    (edgeRows.reverse.zip (List.range 6)).all
      (fun (r,i) => decide (r.2.2.2 + turanCount (i+1) 3 3 < 36)) = true := by decide

/-- Actual 10-vertex complete four-partite witness core. The 50 additional
    isolated vertices of the complement add only to c_1. -/
theorem core_counts :
    turanCount 10 1 4 = 10 ∧ turanCount 10 2 4 = 37 ∧
    turanCount 10 3 4 = 60 ∧ turanCount 10 4 4 = 36 ∧
    turanCount 10 5 4 = 0 := by decide

theorem witness_boundary :
    60*37*60 = 60*60+60*60*36 ∧ 2*1733+2*37+60 = 60^2 := by decide

theorem core_order_bound (k : Nat) (h : 7*k <= 74) : k <= 10 := by omega

#print axioms ffk_edge_rows
#print axioms ffk_59_row
#print axioms low_degree_table
#print axioms core_counts
#print axioms witness_boundary
#print axioms core_order_bound
