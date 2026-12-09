import Regularity109

namespace RegularityCrossover109
open Regularity109

/-- Power monotonicity on the nonnegative rationals. -/
theorem pow_mono (n : Nat) (x y : Rat) (hx : 0 ≤ x) (hxy : x ≤ y) :
    x^n ≤ y^n := by
  have hy : 0 ≤ y := by grind
  induction n with
  | zero => simp [Rat.pow_zero]
  | succ n ih =>
    have hp : 0 ≤ y^n := Rat.pow_nonneg hy
    have h1 := Rat.mul_le_mul_of_nonneg_right ih hx
    have h2 := Rat.mul_le_mul_of_nonneg_left hxy hp
    simp only [Rat.pow_succ]
    grind

/-- The loss term in the additive minimax lower bound is uniformly small,
including when the forced cross contribution is arbitrarily large. -/
theorem one_le_sum_power (n : Nat) (y : Rat) (hy : 0 ≤ y) :
    y ≤ 1+y^(n+1) := by
  by_cases h : y ≤ 1
  · have hh : 0 ≤ y^(n+1) := Rat.pow_nonneg hy
    grind
  · have h1 : (1:Rat) ≤ y := by grind
    have hp := pow_mono n 1 y (by decide) h1
    rw [one_pow] at hp
    have hmul := Rat.mul_le_mul_of_nonneg_right hp hy
    simp only [Rat.pow_succ]
    grind

theorem additive_lower (n : Nat) (x y beta h : Rat)
    (hx : 0 ≤ x) (hy : 0 ≤ y) (hb : 0 ≤ beta)
    (hh : 0 ≤ h) (hh_y : h ≤ y) (hxy : 1 ≤ x+beta*y) :
    (1-((n+1:Nat):Rat)*beta)*(1+h^(n+1)) ≤ x^(n+1)+y^(n+1) := by
  have hn : 0 ≤ ((n+1:Nat):Rat) := Rat.natCast_nonneg
  have hnp : 0 ≤ ((n+1:Nat):Rat)*beta := Rat.mul_nonneg hn hb
  have hp0 : 0 ≤ x^(n+1) := Rat.pow_nonneg hx
  have hp1 : 0 ≤ y^(n+1) := Rat.pow_nonneg hy
  have hp2 : 0 ≤ h^(n+1) := Rat.pow_nonneg hh
  by_cases hcoef : 0 ≤ 1-((n+1:Nat):Rat)*beta
  · have ht := young_tangent n x 1 hx (by decide)
    rw [one_pow,one_pow] at ht
    have hfirst := Rat.mul_le_mul_of_nonneg_left hxy hn
    have hybound := one_le_sum_power n y hy
    have hloss := Rat.mul_le_mul_of_nonneg_left hybound hnp
    have hhpow := pow_mono (n+1) h y hh hh_y
    have hcomp := Rat.mul_le_mul_of_nonneg_left (show 1+h^(n+1) ≤ 1+y^(n+1) by grind) hcoef
    simp only [Rat.natCast_add] at ht hfirst hloss hcomp ⊢
    grind
  · have hneg : 1-((n+1:Nat):Rat)*beta ≤ 0 := by grind
    have hmul := Rat.mul_le_mul_of_nonneg_right hneg (show 0 ≤ 1+h^(n+1) by grind)
    grind

/-- Exact expansion of the near-extremal two-by-two block into its mean,
row and column components, and doubly centered component. -/
theorem centered_block_expansion (q t x y : Rat) :
    x*y+t*(1-x)*(1-y) =
      q^2+t*(1-q)^2 + (q-t*(1-q))*((x-q)+(y-q))+
        (1+t)*(x-q)*(y-q) := by grind

theorem cross_coefficient (q t mu : Rat) (hmu : mu=q^2+t*(1-q)^2) :
    (q-t*(1-q))*(1-q)=q-mu := by grind

theorem centered_coefficient (q t mu : Rat) (hmu : mu=q^2+t*(1-q)^2) :
    (1+t)*q*(1-q)^2=q*(1-2*q+mu) := by grind

/-- Feasibility of the extremal block: t is in [0,1] and the 11 block is
strictly epsilon-irregular. No division is assumed in this statement. -/
theorem block_feasible (e q eta mu t : Rat)
    (he : 1/2 ≤ e) (hq : e ≤ q) (hq1 : q < 1)
    (heta : 0 < eta) (hmu : mu=1-e-eta) (hfit : q^2 ≤ mu)
    (ht : t*(1-q)^2=mu-q^2) :
    0 ≤ t ∧ t ≤ 1 ∧ e < 1-mu := by
  have hpos : 0 < 1-q := by grind
  have hsq := pow_pos (1-q) 2 hpos
  have hdelta : 0 ≤ mu-q^2 := by grind
  have h0 := Rat.le_of_mul_le_mul_right (show (0:Rat)*(1-q)^2 ≤ t*(1-q)^2 by grind) hsq
  have hz : 0 ≤ q-1/2 := by grind
  have hsq2 := Rat.mul_nonneg hz hz
  have h1 : t*(1-q)^2 ≤ 1*(1-q)^2 := by grind
  have h2 := Rat.le_of_mul_le_mul_right h1 hsq
  grind

/-- In the high regime the centered singular coefficient never exceeds
1/2, hence it cannot exceed the low-regime extrapolation e^2/(1-e). -/
theorem centered_bound (q t e lam : Rat)
    (hq0 : 0 ≤ q) (hq1 : q ≤ 1) (ht0 : 0 ≤ t) (ht1 : t ≤ 1)
    (he : 1/2 ≤ e) (he1 : e < 1) (hlam : lam*(1-e)=e^2) :
    0 ≤ (1+t)*q*(1-q) ∧ (1+t)*q*(1-q) ≤ 1/2 ∧ 1/2 ≤ lam := by
  have hq' : 0 ≤ 1-q := by grind
  have hqt := Rat.mul_nonneg hq0 hq'
  have hprod := Rat.mul_nonneg (show 0 ≤ 1+t by grind) hqt
  have hmul := Rat.mul_le_mul_of_nonneg_right (show 1+t ≤ 2 by grind) hqt
  have hsq : 0 ≤ (q-1/2)*(q-1/2) := by
    by_cases h : 0 ≤ q-1/2
    · exact Rat.mul_nonneg h h
    · have h' : 0 ≤ 1/2-q := by grind
      have hh := Rat.mul_nonneg h' h'
      grind
  have hel : 0 ≤ e-1/2 := by grind
  have hh := Rat.mul_nonneg hel (show 0 ≤ e+1 by grind)
  have hlam' : (1/2:Rat)*(1-e) ≤ lam*(1-e) := by grind
  have hfin := Rat.le_of_mul_le_mul_right hlam' (show 0 < 1-e by grind)
  grind

/-- The high-threshold row/column coefficient is nonnegative, and its
normalization agrees exactly with the forced local lower coefficient when
q=e and the strict gap tends to zero. -/
theorem cross_limit (e q eta mu a : Rat)
    (he : 1/2 ≤ e) (hq : e ≤ q) (hq1 : q < 1) (heta : 0 ≤ eta)
    (hmu : mu=1-e-eta) (ha : a*(1-q)=q-mu) :
    0 ≤ a ∧ a*(1-q)=(2*e-1)+(q-e)+eta := by
  have hpos : 0 < 1-q := by grind
  have hh : (0:Rat)*(1-q) ≤ a*(1-q) := by grind
  have ha0 := Rat.le_of_mul_le_mul_right hh hpos
  grind

/-- Relative power perturbation, by convexity. This is uniform in the size
of the cross term and is used when rounding balanced subset sizes. -/
theorem relative_perturbation (n : Nat) (x eps : Rat)
    (hx : 0 ≤ x) (heps : 0 ≤ eps) (_heps1 : eps ≤ 1) :
    (x+eps)^(n+1) ≤ (1+eps)^n*(x^(n+1)+eps) := by
  have h := weighted_jensen n 1 eps x 1 (by decide) heps hx (by decide)
  rw [one_pow] at h
  have hl : 1*x+eps*1=x+eps := by grind
  have hr : 1*x^(n+1)+eps*1=x^(n+1)+eps := by grind
  rw [hl,hr] at h
  exact h

/-- The crossover estimate controls all mixed trace words by a single
vanishing factor. Algebraic normalization: if d=z^p and x/z=u, then
x^j/(d+x^p) ≤ z^(j-p) for 0≤j≤p. We avoid division and fractional powers. -/
theorem lower_power_le (a b : Nat) (x : Rat) (hx : 1 ≤ x) (hab : a ≤ b) :
    x^a ≤ x^b := by
  obtain ⟨c,hc⟩ := Nat.exists_eq_add_of_le hab
  subst b
  induction c with
  | zero => simp
  | succ c ih =>
    have h0 : 0 ≤ x^(a+c) := Rat.pow_nonneg (by grind)
    have h1 := Rat.mul_le_mul_of_nonneg_left hx h0
    simp only [Nat.add_succ,Rat.pow_succ]
    grind

theorem mixed_word_bound (a p : Nat) (x z : Rat)
    (ha : a ≤ p) (hx : 0 ≤ x) (hz : 1 ≤ z) :
    x^a*z^p ≤ z^a*(z^p+x^p) := by
  by_cases h : x ≤ z
  · have hm := pow_mono a x z hx h
    have hz0 : 0 ≤ z^p := Rat.pow_nonneg (by grind)
    have hm' := Rat.mul_le_mul_of_nonneg_right hm hz0
    have hp0 : 0 ≤ x^p := Rat.pow_nonneg hx
    have hp1 : 0 ≤ z^a := Rat.pow_nonneg (by grind)
    have hp2 := Rat.mul_nonneg hp0 hp1
    grind
  · have hzx : z ≤ x := by grind
    have hxp : 0 < x := by grind
    obtain ⟨b,hb⟩ := Nat.exists_eq_add_of_le ha
    subst p
    have hpowadd (v : Rat) (n m : Nat) : v^(n+m)=v^n*v^m := by
      induction m with
      | zero => simp [Rat.pow_zero]
      | succ m ih => simp only [Nat.add_succ,Rat.pow_succ,ih]; grind
    rw [hpowadd z a b,hpowadd x a b]
    have hpow := pow_mono b z x (by grind) hzx
    have hp0 : 0 ≤ x^a*z^a := Rat.mul_nonneg (Rat.pow_nonneg hx) (Rat.pow_nonneg (by grind))
    have hm := Rat.mul_le_mul_of_nonneg_left hpow hp0
    have hpos := Rat.mul_nonneg (Rat.pow_nonneg (show 0 ≤ z by grind) : 0 ≤ z^a) (Rat.mul_nonneg (Rat.pow_nonneg (show 0 ≤ z by grind) : 0 ≤ z^a) (Rat.pow_nonneg (show 0 ≤ z by grind) : 0 ≤ z^b))
    grind

/-- The incidence-matrix calculation is checked for arbitrary finite rows.
Repeated labels are allowed, so this is not just a regular-graph instance. -/
def indicator (u v : Nat) : Rat := if u=v then 1 else 0

def countR (u : Nat) (xs : List Nat) : Rat := (xs.map (indicator u)).sum

def pairCount (u v : Nat) (xs ys : List Nat) : Rat :=
    (xs.flatMap fun x => ys.map fun y => indicator u x * indicator v y).sum

theorem sum_mul_map (a : Rat) (u : Nat) (ys : List Nat) :
    (ys.map fun y => a*indicator u y).sum = a*countR u ys := by
  induction ys with
  | nil => simp [countR]
  | cons y ys ih =>
    simp only [List.map_cons,List.sum_cons,ih,countR]
    grind

theorem pair_count_product (u v : Nat) (xs ys : List Nat) :
    pairCount u v xs ys = countR u xs*countR v ys := by
  induction xs with
  | nil => simp [pairCount,countR]
  | cons x xs ih =>
    simp only [pairCount,List.flatMap_cons,List.sum_append]
    have hp := sum_mul_map (indicator u x) v ys
    change (ys.map fun y => indicator u x * indicator v y).sum + pairCount u v xs ys =
      countR u (x::xs)*countR v ys
    rw [hp,ih]
    simp only [countR,List.map_cons,List.sum_cons]
    grind

theorem indicator_product (u v x : Nat) :
    indicator u x*indicator v x=indicator u v*indicator u x := by
  unfold indicator
  split <;> split <;> split <;> grind

theorem diagonal_count (u v : Nat) (xs : List Nat) :
    (xs.map fun x => indicator u x*indicator v x).sum = indicator u v*countR u xs := by
  induction xs with
  | nil => simp [countR]
  | cons x xs ih =>
    simp only [List.map_cons,List.sum_cons]
    rw [ih,indicator_product]
    simp only [countR,List.map_cons,List.sum_cons]
    grind

def rowGram (u v : Nat) (rows : List (List Nat)) : Rat :=
    (rows.map fun xs => countR u xs*countR v xs).sum

def allCount (u : Nat) (rows : List (List Nat)) : Rat :=
    (rows.map (countR u)).sum

def scaledGramEntry (d : Rat) (u v : Nat) (rows : List (List Nat)) : Rat :=
    (rows.map fun xs => d*(xs.map fun x => indicator u x*indicator v x).sum -
      pairCount u v xs xs).sum

/-- The exact identity behind B G B*: d times the diagonal incidence term
minus the common-neighbor Gram. When every column incidence is d, this is
d^2 I - A^T A, with no numerical matrix assumption. -/
theorem scaled_gram (d : Rat) (u v : Nat) (rows : List (List Nat)) :
    scaledGramEntry d u v rows = d*indicator u v*allCount u rows-rowGram u v rows := by
  induction rows with
  | nil => simp [scaledGramEntry,allCount,rowGram]; grind
  | cons xs rows ih =>
    change d*(xs.map fun x => indicator u x*indicator v x).sum - pairCount u v xs xs +
      scaledGramEntry d u v rows = d*indicator u v*allCount u (xs::rows)-rowGram u v (xs::rows)
    rw [diagonal_count,pair_count_product,ih]
    simp only [allCount,rowGram,List.map_cons,List.sum_cons]
    grind

theorem regular_gram (d : Rat) (u v : Nat) (rows : List (List Nat))
    (h : allCount u rows=d) :
    scaledGramEntry d u v rows = d^2*indicator u v-rowGram u v rows := by
  rw [scaled_gram,h]
  grind

#print axioms pow_mono
#print axioms one_le_sum_power
#print axioms additive_lower
#print axioms centered_block_expansion
#print axioms cross_coefficient
#print axioms centered_coefficient
#print axioms block_feasible
#print axioms centered_bound
#print axioms cross_limit
#print axioms relative_perturbation
#print axioms lower_power_le
#print axioms mixed_word_bound
#print axioms sum_mul_map
#print axioms pair_count_product
#print axioms indicator_product
#print axioms diagonal_count
#print axioms scaled_gram
#print axioms regular_gram
end RegularityCrossover109
