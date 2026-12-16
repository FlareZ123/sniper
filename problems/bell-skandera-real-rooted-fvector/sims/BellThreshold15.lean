import Std

namespace Agent15BellThreshold
open Lean.Grind
open Std
attribute [local instance] Semiring.natCast

section Ordered
variable {F : Type} [Field F] [LE F] [LT F] [LawfulOrderLT F]
    [IsLinearOrder F] [OrderedRing F]

/-- Products of positive factors at least one never decrease. -/
theorem prod_ge_one (xs : List F) (h : ∀ x ∈ xs, (1:F) ≤ x) : 1 ≤ xs.prod := by
  induction xs with
  | nil => simp
  | cons x xs ih =>
    have hx := h x (by simp)
    have ht := ih (fun y hy => h y (by simp [hy]))
    simp only [List.prod_cons]
    have hxp : 0 ≤ x := by grind
    have hp := OrderedRing.mul_le_mul_of_nonneg_left ht hxp
    grind

/-- If all conjugates of a nonempty monic factor exceed k≥1,
    its absolute constant term exceeds k. -/
theorem big_root_product (xs : List F) (k : F) (hn : xs ≠ [])
    (hk : 1 ≤ k) (h : ∀ x ∈ xs, k < x) : k < xs.prod := by
  cases xs with
  | nil => contradiction
  | cons x xs =>
    have hx := h x (by simp)
    have ht : ∀ y ∈ xs, 1 ≤ y := by
      intro y hy
      have hy' := h y (by simp [hy])
      grind
    have hp := prod_ge_one xs ht
    have hxp : 0 ≤ x := by grind
    have hm := OrderedRing.mul_le_mul_of_nonneg_left hp hxp
    simp only [List.prod_cons]
    grind

/-- Integral constants of two nonconstant monic factors are nonzero,
    so their absolute values are at least one. These hypotheses and
    one factor's large roots contradict total absolute norm k. -/
theorem norm_factor_obstruction (xs : List F) (k other : F)
    (hn : xs ≠ []) (hk : 1 ≤ k) (hother : 1 ≤ other)
    (h : ∀ x ∈ xs, k < x) : xs.prod * other ≠ k := by
  have hp := big_root_product xs k hn hk h
  have hn' : 0 ≤ xs.prod := by grind
  have hmul := OrderedRing.mul_le_mul_of_nonneg_left hother hn'
  grind

/-- A list of conjugates with exactly one designated small root cannot
    have two positive-degree factors with positive integral absolute norms.
    Here the partition into factor-root lists is explicit, rather than a
    factorization axiom. -/
theorem no_norm_partition (left right : List F) (small k : F)
    (hl : left ≠ []) (hr : right ≠ []) (hk : 1 ≤ k)
    (hpl : 1 ≤ left.prod) (hpr : 1 ≤ right.prod)
    (hall : ∀ x ∈ left ++ right, x = small ∨ k < x)
    (hsmall : small ∉ left ∨ small ∉ right) : left.prod * right.prod ≠ k := by
  rcases hsmall with hs | hs
  · apply norm_factor_obstruction left k right.prod hl hk hpr
    intro x hx
    have he := hall x (by simp [hx])
    rcases he with he | he
    · subst x; contradiction
    · exact he
  · have h := norm_factor_obstruction right k left.prod hr hk hpl (by
      intro x hx
      have he := hall x (by simp [hx])
      rcases he with he | he
      · subst x; contradiction
      · exact he)
    intro he
    apply h
    grind

/-- Paired endpoint factors away from the one crossing root have
    the same sign, so their product contributes a positive number. -/
theorem pair_prod_pos (xs : List (F × F))
    (h : ∀ q ∈ xs, 0 < q.1*q.2) :
    0 < (xs.map Prod.fst).prod*(xs.map Prod.snd).prod := by
  induction xs with
  | nil => simp; grind
  | cons q qs ih =>
    have hq := h q (by simp)
    have ht := ih (fun r hr => h r (by simp [hr]))
    have hp := OrderedRing.mul_pos hq ht
    simp only [List.map_cons, List.prod_cons]
    grind

/-- Products of squared factors at least one are at least one. -/
theorem prod_square_ge_one (xs : List F) (h : ∀ x ∈ xs, 1 ≤ x*x) :
    1 ≤ xs.prod * xs.prod := by
  induction xs with
  | nil => simp; grind
  | cons x xs ih =>
    have hx := h x (by simp)
    have ht := ih (fun y hy => h y (by simp [hy]))
    have hn : 0 ≤ x*x := by grind
    have hm := OrderedRing.mul_le_mul_of_nonneg_left ht hn
    simp only [List.prod_cons]
    grind

/-- At a pair jM±1, the differences to any other root of the
    unperturbed integer-spaced product are uniformly separated. -/
theorem separated_factors (a b : F) (h : a+2 ≤ b ∨ b+2 ≤ a) :
    0 < (a-1-b)*(a+1-b) ∧
    1 ≤ (a-1-b)*(a-1-b) ∧ 1 ≤ (a+1-b)*(a+1-b) := by
  have sqbound (x : F) (hx : 1 ≤ x) : 1 ≤ x*x := by
    have hxp : 0 ≤ x := by grind
    have hm := OrderedRing.mul_le_mul_of_nonneg_left hx hxp
    grind
  rcases h with h | h
  · have h1 : a-1-b < 0 := by grind
    have h2 : a+1-b < 0 := by grind
    have hs1 := sqbound (b-a+1) (by grind)
    have hs2 := sqbound (b-a-1) (by grind)
    exact ⟨OrderedRing.mul_pos_of_neg_of_neg h1 h2, by grind, by grind⟩
  · have h1 : 0 < a-1-b := by grind
    have h2 : 0 < a+1-b := by grind
    exact ⟨OrderedRing.mul_pos h1 h2, sqbound _ (by grind), sqbound _ (by grind)⟩

/-- If the original endpoints have product negative and square magnitudes
    exceeding c², adding the constant c preserves a strict sign change. -/
theorem perturb_sign (u v c : F) (hs : u*v < 0)
    (hu : c*c < u*u) (hv : c*c < v*v) : (u+c)*(v+c) < 0 := by
  have h1 : 0 < u ∨ u < 0 := by grind
  rcases h1 with h1 | h1
  · have h2 : v < 0 := by
      apply Classical.byContradiction
      intro hn
      have hp := OrderedRing.mul_nonneg (Std.le_of_lt h1) (show 0 ≤ v by grind)
      grind
    have h3 : 0 < u+c := by
      apply Classical.byContradiction
      intro hn
      have hh : u ≤ -c := by grind
      have hp : 0 ≤ -c-u := by grind
      have hq : 0 ≤ -c+u := by grind
      have hprod := OrderedRing.mul_nonneg hp hq
      grind
    have h4 : v+c < 0 := by
      apply Classical.byContradiction
      intro hn
      have hp : 0 ≤ c+v := by grind
      have hq : 0 ≤ c-v := by grind
      have hprod := OrderedRing.mul_nonneg hp hq
      grind
    exact OrderedRing.mul_neg_of_pos_of_neg h3 h4
  · have h2 : 0 < v := by
      apply Classical.byContradiction
      intro hn
      have hp := OrderedRing.mul_nonneg_of_nonpos_of_nonpos (Std.le_of_lt h1) (show v ≤ 0 by grind)
      grind
    have h3 : u+c < 0 := by
      apply Classical.byContradiction
      intro hn
      have hp : 0 ≤ c+u := by grind
      have hq : 0 ≤ c-u := by grind
      have hprod := OrderedRing.mul_nonneg hp hq
      grind
    have h4 : 0 < v+c := by
      apply Classical.byContradiction
      intro hn
      have hp : 0 ≤ -c-v := by grind
      have hq : 0 ≤ -c+v := by grind
      have hprod := OrderedRing.mul_nonneg hp hq
      grind
    exact OrderedRing.mul_neg_of_neg_of_pos h3 h4

/-- The nonzero-root endpoints of the perturbed family. b is jM,
    ys is the list of the other positive centers. All distances are ≥2.
    We include the x=0 factor separately, and the crossing factor ±1. -/
theorem family_large_intervals (b c : F) (ys : List F)
    (hb : 1 < b) (hbc : c*c < (b-1)*(b-1))
    (hsep : ∀ y ∈ ys, b+2 ≤ y ∨ y+2 ≤ b) :
    (-(b-1)*(ys.map (fun y => b-1-y)).prod+c)*
    ((b+1)*(ys.map (fun y => b+1-y)).prod+c) < 0 := by
  let l := (ys.map (fun y => b-1-y)).prod
  let r := (ys.map (fun y => b+1-y)).prod
  have hp : 0 < l*r := by
    have h := pair_prod_pos (ys.map (fun y => (b-1-y,b+1-y))) (by
      intro q hq
      obtain ⟨y,hy,he⟩ := List.mem_map.mp hq
      subst q
      exact (separated_factors b y (hsep y hy)).1)
    simpa [l,r,List.map_map,Function.comp_def] using h
  have hl : 1 ≤ l*l := by
    apply prod_square_ge_one
    intro x hx
    obtain ⟨y,hy,he⟩ := List.mem_map.mp hx
    subst x
    exact (separated_factors b y (hsep y hy)).2.1
  have hr : 1 ≤ r*r := by
    apply prod_square_ge_one
    intro x hx
    obtain ⟨y,hy,he⟩ := List.mem_map.mp hx
    subst x
    exact (separated_factors b y (hsep y hy)).2.2
  have hb1 : 0 < b-1 := by grind
  have hb2 : 0 < b+1 := by grind
  have hbb : 0 ≤ (b-1)*(b-1) := OrderedRing.mul_nonneg (Std.le_of_lt hb1) (Std.le_of_lt hb1)
  have hbb' : 0 ≤ (b+1)*(b+1) := OrderedRing.mul_nonneg (Std.le_of_lt hb2) (Std.le_of_lt hb2)
  have hml := OrderedRing.mul_le_mul_of_nonneg_left hl hbb
  have hmr := OrderedRing.mul_le_mul_of_nonneg_left hr hbb'
  have hs : (-(b-1)*l)*((b+1)*r) < 0 := by
    have h1 := OrderedRing.mul_pos hb1 hb2
    have h2 := OrderedRing.mul_pos h1 hp
    grind
  have hcl : c*c < (-(b-1)*l)*(-(b-1)*l) := by grind
  have hcr : c*c < ((b+1)*r)*((b+1)*r) := by grind
  exact perturb_sign _ _ _ hs hcl hcr

omit [LE F] [LT F] [LawfulOrderLT F] [IsLinearOrder F] [OrderedRing F] in
/-- The product of negations has exactly the parity sign of the length. -/
theorem negated_product (xs : List F) :
    (xs.map (fun x => -x)).prod = (-1:F)^xs.length * xs.prod := by
  induction xs with
  | nil => simp [Semiring.pow_zero]; grind
  | cons x xs ih =>
    simp only [List.map_cons, List.prod_cons, List.length_cons, Semiring.pow_succ, ih]
    grind

theorem parity_square (n : Nat) : ((-1:F)^n)*((-1:F)^n)=1 := by
  induction n with
  | zero => simp [Semiring.pow_zero]; grind
  | succ n ih =>
    rw [Semiring.pow_succ]
    grind

/-- The first interval (0,1), for the sign of the prescribed norm k. -/
theorem family_small_interval (ys : List F) (k : F)
    (hk : 1 ≤ k) (hn : ys ≠ []) (hy : ∀ y ∈ ys, k+1 < y) :
    let c := (-1:F)^(ys.length+1)*k
    c * ((ys.map (fun y => 1-y)).prod+c) < 0 := by
  dsimp
  let rs := ys.map (fun y => y-1)
  have hnr : rs ≠ [] := by
    intro h
    have hl := congrArg List.length h
    simp [rs] at hl
    exact hn hl
  have hr : ∀ r ∈ rs, k < r := by
    intro r hr
    obtain ⟨y,hy',he⟩ := List.mem_map.mp hr
    have hy'' := hy y hy'
    grind
  have hbig := big_root_product rs k hnr hk hr
  have he : (ys.map (fun y => 1-y)).prod = (-1:F)^ys.length*rs.prod := by
    have h := negated_product rs
    have he : rs.map (fun x => -x) = ys.map (fun y => 1-y) := by
      simp only [rs,List.map_map,Function.comp_def]
      apply congrArg (fun f => List.map f ys)
      funext y
      grind
    rw [he,List.length_map] at h
    exact h
  rw [he,Semiring.pow_succ]
  have hpar := parity_square (F:=F) ys.length
  have hneg : k-rs.prod < 0 := by grind
  have hkpos : 0 < k := by grind
  have hm := OrderedRing.mul_neg_of_pos_of_neg hkpos hneg
  grind

/-- Exact expression for the value at any point in the product family. -/
def family (ys : List F) (k x : F) : F :=
    x*(ys.map (fun y => x-y)).prod+(-1:F)^(ys.length+1)*k

omit [LE F] [LT F] [LawfulOrderLT F] [IsLinearOrder F] [OrderedRing F] in
theorem family_at_zero (ys : List F) (k : F) :
    family ys k 0 = (-1:F)^(ys.length+1)*k := by
  unfold family
  grind

theorem family_small_sign (ys : List F) (k : F)
    (hk : 1 ≤ k) (hn : ys ≠ []) (hy : ∀ y ∈ ys, k+1 < y) :
    family ys k 0 * family ys k 1 < 0 := by
  rw [family_at_zero]
  have h := family_small_interval ys k hk hn hy
  unfold family
  grind

/-- Large-interval test for the full polynomial family, separating out
    the one center that crosses the evaluation interval. -/
theorem family_large_sign (ys : List F) (k b : F)
    (hk : 1 ≤ k) (hb : k+1 < b)
    (hsep : ∀ y ∈ ys, b+2 ≤ y ∨ y+2 ≤ b) :
    family (b::ys) k (b-1)*family (b::ys) k (b+1) < 0 := by
  let c := (-1:F)^((b::ys).length+1)*k
  have hc : c*c=k*k := by
    have hp := parity_square (F:=F) ((b::ys).length+1)
    dsimp [c]
    grind
  have hb' : 1 < b := by grind
  have hp : 0 < b-1+k := by grind
  have hq : 0 < b-1-k := by grind
  have hm := OrderedRing.mul_pos hp hq
  have hbc : c*c < (b-1)*(b-1) := by grind
  have h := family_large_intervals b c ys hb' hbc hsep
  unfold family
  simp only [List.map_cons,List.prod_cons]
  dsimp [c] at h
  grind

end Ordered

#print axioms prod_ge_one
#print axioms big_root_product
#print axioms norm_factor_obstruction
#print axioms no_norm_partition
#print axioms pair_prod_pos
#print axioms prod_square_ge_one
#print axioms separated_factors
#print axioms perturb_sign
#print axioms family_large_intervals
#print axioms negated_product
#print axioms parity_square
#print axioms family_small_interval
#print axioms family_at_zero
#print axioms family_small_sign
#print axioms family_large_sign
end Agent15BellThreshold
