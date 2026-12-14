import Agent34StochasticPositivity

/-!
Two rectangular stochastic systems with common mass at least 4/5.
All averaging operators below are actual finite sums.  This separate module
extends the one-vector 5/6 estimate without modifying its frozen source.
-/

namespace Agent34TwoVector

open Lean.Grind Agent34Stochastic

variable {K : Type} [Field K] [LE K] [LT K]
  [Std.IsLinearOrder K] [Std.LawfulOrderLT K] [OrderedRing K]

def RectStochastic (r c : Nat) (P : Fin r → Fin c → K) : Prop :=
  ∀ i, (∀ j, 0 ≤ P i j) ∧ finiteSum c (P i) = 1

def RectCommonMass (r c : Nat) (P : Fin r → Fin c → K) : Prop :=
  ∀ i k, ∃ q : Fin c → K,
    (∀ j, 0 ≤ q j ∧ q j ≤ P i j ∧ q j ≤ P k j) ∧
    4 ≤ 5*finiteSum c q

theorem common_mass_four_fifths (n : Nat) (a b q u : Fin n → K) (lo hi : K)
    (ha : finiteSum n a = 1) (hb : finiteSum n b = 1)
    (hqa : ∀ j, q j ≤ a j) (hqb : ∀ j, q j ≤ b j)
    (hmass : 4 ≤ 5*finiteSum n q)
    (hu : ∀ j, lo ≤ u j ∧ u j ≤ hi) (hlohi : lo ≤ hi) :
    5*(dot n a u-dot n b u) ≤ hi-lo := by
  have hna (j) : 0 ≤ a j-q j := by have := hqa j; grind
  have hnb (j) : 0 ≤ b j-q j := by have := hqb j; grind
  have hA := dot_bounds n (fun j => a j-q j) u lo hi hna hu
  have hB := dot_bounds n (fun j => b j-q j) u lo hi hnb hu
  rw [finiteSum_sub, ha, dot_sub] at hA
  rw [finiteSum_sub, hb, dot_sub] at hB
  have hdiff : dot n a u-dot n b u ≤ (1-finiteSum n q)*(hi-lo) := by grind
  have hsmall : 5*(1-finiteSum n q) ≤ 1 := by grind
  have hosc : 0 ≤ hi-lo := by grind
  have hs := OrderedRing.mul_le_mul_of_nonneg_left hdiff
    (OrderedRing.ofNat_nonneg (R := K) 5)
  have hm := OrderedRing.mul_le_mul_of_nonneg_right hsmall hosc
  grind

theorem rectangular_pairwise_contraction (r c : Nat)
    (P : Fin r → Fin c → K) (v : Fin c → K)
    (hP : RectStochastic r c P) (hcommon : RectCommonMass r c P)
    (vmin vmax : Fin c) (hv : Extrema c v vmin vmax) (i k : Fin r) :
    5*(dot c (P i) v-dot c (P k) v) ≤ v vmax-v vmin := by
  obtain ⟨q,hq,hm⟩ := hcommon i k
  exact common_mass_four_fifths c (P i) (P k) q v (v vmin) (v vmax)
    (hP i).2 (hP k).2 (fun j => (hq j).2.1) (fun j => (hq j).2.2)
    hm hv (hv vmin).2

/-- The two coupled oscillations are bounded simultaneously; no single-vector
equation or equality between P and Q is assumed. -/
theorem two_vector_oscillation (r c : Nat)
    (P : Fin r → Fin c → K) (Q : Fin c → Fin r → K)
    (u aVec : Fin r → K) (v bVec : Fin c → K)
    (hP : RectStochastic r c P) (hQ : RectStochastic c r Q)
    (hmP : RectCommonMass r c P) (hmQ : RectCommonMass c r Q)
    (umin umax : Fin r) (vmin vmax : Fin c)
    (hu : Extrema r u umin umax) (hv : Extrema c v vmin vmax)
    (hsP : ∀ i, u i+dot c (P i) v = aVec i)
    (hsQ : ∀ j, v j+dot r (Q j) u = bVec j)
    (a b : K) (ha : ∀ i, a ≤ aVec i ∧ aVec i ≤ b)
    (hb : ∀ j, a ≤ bVec j ∧ bVec j ≤ b) :
    4*(u umax-u umin) ≤ 5*(b-a) ∧
    4*(v vmax-v vmin) ≤ 5*(b-a) := by
  have hp := rectangular_pairwise_contraction r c P v hP hmP vmin vmax hv umin umax
  have hq := rectangular_pairwise_contraction c r Q u hQ hmQ umin umax hu vmin vmax
  have hpu0 := hsP umin
  have hpu1 := hsP umax
  have hqv0 := hsQ vmin
  have hqv1 := hsQ vmax
  have ha0 := ha umin
  have ha1 := ha umax
  have hb0 := hb vmin
  have hb1 := hb vmax
  grind

theorem sum_minima_lower_bound (r c : Nat)
    (P : Fin r → Fin c → K) (Q : Fin c → Fin r → K)
    (u aVec : Fin r → K) (v bVec : Fin c → K)
    (hP : RectStochastic r c P) (hQ : RectStochastic c r Q)
    (hmP : RectCommonMass r c P) (hmQ : RectCommonMass c r Q)
    (umin umax : Fin r) (vmin vmax : Fin c)
    (hu : Extrema r u umin umax) (hv : Extrema c v vmin vmax)
    (hsP : ∀ i, u i+dot c (P i) v = aVec i)
    (hsQ : ∀ j, v j+dot r (Q j) u = bVec j)
    (a b : K) (ha : ∀ i, a ≤ aVec i ∧ aVec i ≤ b)
    (hb : ∀ j, a ≤ bVec j ∧ bVec j ≤ b) :
    9*a-5*b ≤ 4*(u umin+v vmin) := by
  have hw := (two_vector_oscillation r c P Q u aVec v bVec hP hQ hmP hmQ
    umin umax vmin vmax hu hv hsP hsQ a b ha hb).2
  have hd := dot_bounds c (P umin) v (v vmin) (v vmax) (hP umin).1 hv
  rw [(hP umin).2, Semiring.one_mul, Semiring.one_mul] at hd
  have hs := hsP umin
  have hac := ha umin
  grind

omit [LE K] [LT K] [Std.IsLinearOrder K] [Std.LawfulOrderLT K] [OrderedRing K] in
theorem dot_shift (n : Nat) (a u : Fin n → K) (t : K) :
    dot n a (fun i => u i+t) = dot n a u+finiteSum n a*t := by
  unfold dot
  have heq : (fun i => a i*(u i+t)) = (fun i => a i*u i+a i*t) := by
    funext i
    grind
  rw [heq,finiteSum_add,finiteSum_mul_const]

/-- Opposite shifts preserve both stochastic systems, with genuine sums. -/
theorem gauge_preserves_systems (r c : Nat)
    (P : Fin r → Fin c → K) (Q : Fin c → Fin r → K)
    (u aVec : Fin r → K) (v bVec : Fin c → K)
    (hP : RectStochastic r c P) (hQ : RectStochastic c r Q)
    (hsP : ∀ i, u i+dot c (P i) v = aVec i)
    (hsQ : ∀ j, v j+dot r (Q j) u = bVec j) (t : K) :
    (∀ i, (u i+t)+dot c (P i) (fun j => v j-t) = aVec i) ∧
    (∀ j, (v j-t)+dot r (Q j) (fun i => u i+t) = bVec j) := by
  constructor
  · intro i
    have h := dot_shift c (P i) v (-t)
    rw [(hP i).2,Semiring.one_mul] at h
    have hs := hsP i
    grind
  · intro j
    have h := dot_shift r (Q j) u t
    rw [(hQ j).2,Semiring.one_mul] at h
    have hs := hsQ j
    grind

/-- The explicit gauge makes both vectors positive, with their sharp common
lower bound from the oscillation argument. -/
theorem positive_gauge (r c : Nat)
    (P : Fin r → Fin c → K) (Q : Fin c → Fin r → K)
    (u aVec : Fin r → K) (v bVec : Fin c → K)
    (hP : RectStochastic r c P) (hQ : RectStochastic c r Q)
    (hmP : RectCommonMass r c P) (hmQ : RectCommonMass c r Q)
    (umin umax : Fin r) (vmin vmax : Fin c)
    (hu : Extrema r u umin umax) (hv : Extrema c v vmin vmax)
    (hsP : ∀ i, u i+dot c (P i) v = aVec i)
    (hsQ : ∀ j, v j+dot r (Q j) u = bVec j)
    (a b : K) (ha : ∀ i, a ≤ aVec i ∧ aVec i ≤ b)
    (hb : ∀ j, a ≤ bVec j ∧ bVec j ≤ b) (hpos : 0 < 9*a-5*b) :
    ∃ t : K,
      u umin+t = v vmin-t ∧
      (∀ i, (9*a-5*b)/8 ≤ u i+t ∧ 0 < u i+t ∧ u i+t ≤ b) ∧
      (∀ j, (9*a-5*b)/8 ≤ v j-t ∧ 0 < v j-t ∧ v j-t ≤ b) ∧
      (∀ i, (u i+t)+dot c (P i) (fun j => v j-t) = aVec i) ∧
      (∀ j, (v j-t)+dot r (Q j) (fun i => u i+t) = bVec j) := by
  let t := (v vmin-u umin)/2
  have htwo : 2*t = v vmin-u umin := by
    have h := Field.div_mul_cancel (x := v vmin-u umin) (by grind : (2 : K) ≠ 0)
    dsimp [t]
    grind
  have hmin := sum_minima_lower_bound r c P Q u aVec v bVec hP hQ hmP hmQ
    umin umax vmin vmax hu hv hsP hsQ a b ha hb
  have hfrac : ((9*a-5*b)/8)*8 = 9*a-5*b :=
    Field.div_mul_cancel (by grind : (8 : K) ≠ 0)
  have hlowu : ∀ i, (9*a-5*b)/8 ≤ u i+t ∧ 0 < u i+t := by
    intro i
    have hi := hu i
    grind
  have hlowv : ∀ j, (9*a-5*b)/8 ≤ v j-t ∧ 0 < v j-t := by
    intro j
    have hj := hv j
    grind
  have hshift := gauge_preserves_systems r c P Q u aVec v bVec hP hQ hsP hsQ t
  have hupu : ∀ i, u i+t ≤ b := by
    intro i
    have hbounds := dot_bounds c (P i) (fun j => v j-t) 0 (v vmax-t)
      (hP i).1 (fun j => ⟨Std.le_of_lt (hlowv j).2, by have := hv j; grind⟩)
    rw [Semiring.mul_zero] at hbounds
    have hs := hshift.1 i
    have hai := ha i
    grind
  have hupv : ∀ j, v j-t ≤ b := by
    intro j
    have hbounds := dot_bounds r (Q j) (fun i => u i+t) 0 (u umax+t)
      (hQ j).1 (fun i => ⟨Std.le_of_lt (hlowu i).2, by have := hu i; grind⟩)
    rw [Semiring.mul_zero] at hbounds
    have hs := hshift.2 j
    have hbj := hb j
    grind
  refine ⟨t,by grind,?_,?_,hshift.1,hshift.2⟩
  · exact fun i => ⟨(hlowu i).1,(hlowu i).2,hupu i⟩
  · exact fun j => ⟨(hlowv j).1,(hlowv j).2,hupv j⟩

/-- Extrema and the gauge are constructed for arbitrary nonempty dimensions. -/
theorem positive_gauge_finite (r c : Nat) (hr : 0 < r) (hc : 0 < c)
    (P : Fin r → Fin c → K) (Q : Fin c → Fin r → K)
    (u aVec : Fin r → K) (v bVec : Fin c → K)
    (hP : RectStochastic r c P) (hQ : RectStochastic c r Q)
    (hmP : RectCommonMass r c P) (hmQ : RectCommonMass c r Q)
    (hsP : ∀ i, u i+dot c (P i) v = aVec i)
    (hsQ : ∀ j, v j+dot r (Q j) u = bVec j)
    (a b : K) (ha : ∀ i, a ≤ aVec i ∧ aVec i ≤ b)
    (hb : ∀ j, a ≤ bVec j ∧ bVec j ≤ b) (hpos : 0 < 9*a-5*b) :
    ∃ t : K,
      (∀ i, (9*a-5*b)/8 ≤ u i+t ∧ 0 < u i+t ∧ u i+t ≤ b) ∧
      (∀ j, (9*a-5*b)/8 ≤ v j-t ∧ 0 < v j-t ∧ v j-t ≤ b) ∧
      (∀ i, (u i+t)+dot c (P i) (fun j => v j-t) = aVec i) ∧
      (∀ j, (v j-t)+dot r (Q j) (fun i => u i+t) = bVec j) := by
  obtain ⟨umin,umax,hu⟩ := exists_extrema r hr u
  obtain ⟨vmin,vmax,hv⟩ := exists_extrema c hc v
  obtain ⟨t,_,hU,hV,hS,hT⟩ := positive_gauge r c P Q u aVec v bVec hP hQ hmP hmQ
    umin umax vmin vmax hu hv hsP hsQ a b ha hb hpos
  exact ⟨t,hU,hV,hS,hT⟩

theorem threecopy_constants (N : K) (hN : 0 < N) :
    (9*(2/(3*N))-5*(10/(9*N)))/8 = 1/(18*N) ∧
    0 < 9*(2/(3*N))-5*(10/(9*N)) := by
  have h3 : 0 < 3*N := OrderedRing.mul_pos (by grind) hN
  have h9 : 0 < 9*N := OrderedRing.mul_pos (by grind) hN
  have h18 : 0 < 18*N := OrderedRing.mul_pos (by grind) hN
  have hA : (2/(3*N))*(3*N) = 2 := Field.div_mul_cancel (by grind)
  have hB : (10/(9*N))*(9*N) = 10 := Field.div_mul_cancel (by grind)
  have hC : (1/(18*N))*(18*N) = 1 := Field.div_mul_cancel (by grind)
  have hD : ((9*(2/(3*N))-5*(10/(9*N)))/8)*8 =
      9*(2/(3*N))-5*(10/(9*N)) := Field.div_mul_cancel (by grind : (8 : K) ≠ 0)
  have heq : (9*(2/(3*N))-5*(10/(9*N)))/8 = 1/(18*N) := by grind
  have hinv := Field.IsOrdered.inv_pos_iff.mpr h18
  have hpositive : 0 < 1/(18*N) := by
    simpa only [Field.div_eq_mul_inv,Semiring.one_mul] using hinv
  exact ⟨heq,by grind⟩

/-- The literal two-vector positivity estimate required by the three-copy
counting manuscript.  Dimensions may differ; N is any positive field element.
Taking K=Rat gives a rational gauge and rational positive potentials. -/
theorem threecopy_positive_gauge_finite (r c : Nat) (hr : 0 < r) (hc : 0 < c)
    (P : Fin r → Fin c → K) (Q : Fin c → Fin r → K)
    (u aVec : Fin r → K) (v bVec : Fin c → K)
    (hP : RectStochastic r c P) (hQ : RectStochastic c r Q)
    (hmP : RectCommonMass r c P) (hmQ : RectCommonMass c r Q)
    (hsP : ∀ i, u i+dot c (P i) v = aVec i)
    (hsQ : ∀ j, v j+dot r (Q j) u = bVec j)
    (N : K) (hN : 0 < N)
    (ha : ∀ i, 2/(3*N) ≤ aVec i ∧ aVec i ≤ 10/(9*N))
    (hb : ∀ j, 2/(3*N) ≤ bVec j ∧ bVec j ≤ 10/(9*N)) :
    ∃ t : K,
      (∀ i, 1/(18*N) ≤ u i+t ∧ 0 < u i+t ∧ u i+t ≤ 10/(9*N)) ∧
      (∀ j, 1/(18*N) ≤ v j-t ∧ 0 < v j-t ∧ v j-t ≤ 10/(9*N)) ∧
      (∀ i, (u i+t)+dot c (P i) (fun j => v j-t) = aVec i) ∧
      (∀ j, (v j-t)+dot r (Q j) (fun i => u i+t) = bVec j) := by
  have hconst := threecopy_constants N hN
  obtain ⟨t,hU,hV,hS,hT⟩ := positive_gauge_finite r c hr hc P Q u aVec v bVec
    hP hQ hmP hmQ hsP hsQ (2/(3*N)) (10/(9*N)) ha hb hconst.2
  rw [hconst.1] at hU hV
  exact ⟨t,hU,hV,hS,hT⟩

end Agent34TwoVector

#print axioms Agent34TwoVector.common_mass_four_fifths
#print axioms Agent34TwoVector.rectangular_pairwise_contraction
#print axioms Agent34TwoVector.two_vector_oscillation
#print axioms Agent34TwoVector.sum_minima_lower_bound
#print axioms Agent34TwoVector.dot_shift
#print axioms Agent34TwoVector.gauge_preserves_systems
#print axioms Agent34TwoVector.positive_gauge
#print axioms Agent34TwoVector.positive_gauge_finite
#print axioms Agent34TwoVector.threecopy_constants
#print axioms Agent34TwoVector.threecopy_positive_gauge_finite
#check Agent34TwoVector.threecopy_positive_gauge_finite
