import Std.Tactic

/- Arithmetic and finite-list checks for the all-cutoff argument.  The
   group-theoretic, graph-fragment and measure-theoretic reductions are
   given in the accompanying manuscript, not asserted as Lean axioms. -/
namespace AllCutoff13
set_option maxHeartbeats 0
set_option maxRecDepth 10000

/-- Sorted distances in a connected graph with J vertices satisfy d_i <= i.
This lemma verifies the exact finite averaging step, allowing a starting
index b.  No graph-specific hypothesis is hidden in the proof. -/
theorem indexedDistanceSum (l : List Nat) (b : Nat)
    (hi : forall i (h : i < l.length), l[i] <= b+i) :
    2*l.sum + l.length <= l.length*(2*b+l.length) := by
  induction l generalizing b with
  | nil => simp
  | cons a t ih =>
    have ha := hi 0 (by simp)
    simp at ha
    have ht : forall i (h : i < t.length), t[i] <= (b+1)+i := by
      intro i h
      have hh := hi (i+1) (by simp; omega)
      rw [List.getElem_cons_succ] at hh
      omega
    have hs := ih (b+1) ht
    simp only [List.sum_cons, List.length_cons]
    grind

/-- The diagonal-free count of good ordered pairs is at most k times
    the largest label-coset size. -/
theorem sumSquaresBound (l : List Nat) (m : Nat)
    (hm : forall a, a ∈ l -> a <= m) :
    (l.map (fun x => x*x)).sum <= m*l.sum := by
  induction l with
  | nil => simp
  | cons a t ih =>
    have ha : a <= m := hm a (by simp)
    have hh := Nat.mul_le_mul_right a ha
    have ht := ih (by intro x hx; exact hm x (by simp [hx]))
    simp only [List.map_cons, List.sum_cons]
    grind

/-- The atom-block count in the matching case.  Here u is the largest
    intersection of S with a double translate of the atom subgroup. -/
theorem atomProduct (k L j m u : Rat)
    (hk : 0 <= k) (hL : 1 <= L) (hj : 0 <= j) (_hm : 0 <= m)
    (hu : 0 <= u) (hcount : L-1 <= k*(j+1)*u)
    (hcube : u^3 <= 15*m) (hboundary : j*m <= L-1) :
    j*(L-1)^3 <= 15*(j+1)^3*k^3*L := by
  have h0 : 0 <= L-1 := by grind
  have hj1 : 0 <= j+1 := by grind
  have hp : 0 <= k*(j+1)*u := Rat.mul_nonneg (Rat.mul_nonneg hk hj1) hu
  have hsq := Rat.mul_le_mul_of_nonneg_left hcount h0
  have hsq' := Rat.mul_le_mul_of_nonneg_left hcount hp
  have hs : (L-1)^2 <= (k*(j+1)*u)^2 := by grind
  have hc1 := Rat.mul_le_mul_of_nonneg_left hs h0
  have hc2 := Rat.mul_le_mul_of_nonneg_left hcount (Rat.pow_nonneg hp (n:=2))
  have hc : (L-1)^3 <= (k*(j+1)*u)^3 := by grind
  have hleft := Rat.mul_le_mul_of_nonneg_left hc hj
  have hfac : 0 <= j*(j+1)^3*k^3 := Rat.mul_nonneg
    (Rat.mul_nonneg hj (Rat.pow_nonneg hj1)) (Rat.pow_nonneg hk)
  have hright := Rat.mul_le_mul_of_nonneg_left hcube hfac
  have hfac2 : 0 <= 15*(j+1)^3*k^3 := Rat.mul_nonneg
    (Rat.mul_nonneg (by decide) (Rat.pow_nonneg hj1)) (Rat.pow_nonneg hk)
  have hlast := Rat.mul_le_mul_of_nonneg_left hboundary hfac2
  have hlast2 := Rat.mul_le_mul_of_nonneg_left (show L-1 <= L by grind) hfac2
  grind

/-- Combining the Schreier averaging inequality with the internal
    word-metric estimate, with all denominators cleared.  Here b is
    the cutoff lambda times the degree cap d; u and v are normalized
    mean defects; J is the subgroup index; h is the subgroup order. -/
theorem metricCombination (k c J h b u v e : Rat)
    (hk : 0 <= k) (hc : 0 <= c) (hJ : 0 <= J)
    (hu : u <= J*v+e) (hv : 2*c*k*v <= b*(2*c+h)) :
    2*c*k*(u-e) <= b*(2*J*c+J*h) := by
  have h1 := Rat.mul_le_mul_of_nonneg_left hu
    (Rat.mul_nonneg (Rat.mul_nonneg (by decide : (0:Rat) <= 2) hc) hk)
  have h2 := Rat.mul_le_mul_of_nonneg_left hv hJ
  grind

/-- Exact triangular grid sum, valid without division or nonintegral
    endpoints.  These are the lower-Riemann-sum coefficients in the
    final tail integration. -/
theorem rangeSum (n : Nat) : 2*(List.range n).sum+n=n*n := by
  induction n with
  | zero => decide
  | succ n ih =>
    rw [List.range_succ, List.sum_append]
    simp only [List.sum_cons, List.sum_nil, Nat.add_zero]
    grind

/-- General finite-grid bound: if m C_i <= N(b+i), then the sum of
    the C_i is bounded by the triangular sum of the right-hand sides. -/
theorem scaledGridSum (l : List Nat) (m N b : Nat)
    (hi : forall i (h : i < l.length), m*l[i] <= N*(b+i)) :
    2*m*l.sum+N*l.length <= N*l.length*(2*b+l.length) := by
  induction l generalizing b with
  | nil => simp
  | cons a t ih =>
    have ha := hi 0 (by simp)
    simp at ha
    have ht : forall i (h : i < t.length), m*t[i] <= N*((b+1)+i) := by
      intro i h
      have hh := hi (i+1) (by simp; omega)
      rw [List.getElem_cons_succ] at hh
      have he : b+(i+1)=b+1+i := by omega
      rwa [he] at hh
    have hs := ih (b+1) ht
    simp only [List.sum_cons, List.length_cons]
    grind

/-- In particular, the lower tail mass for the uniform grid. -/
theorem uniformGridTail (l : List Nat) (m N : Nat) (hlen : l.length=m)
    (hi : forall i (h : i < l.length), m*l[i] <= N*i) :
    2*m*l.sum+N*m <= N*m*m := by
  have h := scaledGridSum l m N 0 (by simpa using hi)
  simpa [hlen] using h

/-- Exact rational numerical margin for the optional strict improvement
    to 797/200.  The analytic proof bounds the uniform characteristic
    function below by the left side and above by the right side. -/
theorem characteristicMargin :
    2*((278:Rat)/1000-((7:Rat)/25)^3/6)/7 >
      (1:Rat)/16+((7:Rat)/4)*((3:Rat)/400) := by grind

theorem characteristicInputs :
    ((8:Rat)/5)*((3:Rat)/400) < ((11:Rat)/100)^2 /\
    ((7:Rat)/50)*((797:Rat)/200)/2 > (278:Rat)/1000 /\
    ((44:Rat)/7)/((797:Rat)/200) < (8:Rat)/5 /\
    (44:Rat)/7 + (7:Rat)/50*4 < 7 /\
    (8:Rat)/5+(7:Rat)/50 < (7:Rat)/4 := by grind

#print axioms indexedDistanceSum
#print axioms sumSquaresBound
#print axioms atomProduct
#print axioms metricCombination
#print axioms rangeSum
#print axioms scaledGridSum
#print axioms uniformGridTail
#print axioms characteristicMargin
#print axioms characteristicInputs
end AllCutoff13
