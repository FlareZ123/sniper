import Std

/-! Independent finite rational core for Desai Q17.4 and the new
odds/root bound. The root energy inequality, probability representation,
integrals and asymptotic statements are proved analytically in the manuscript;
this file does not claim to formalize integration or the entire problem. -/
namespace DesaiOdds

def wnum (k m : Rat) : Rat := m*m*(m+1)+k*(k-m)*(4*m+2)
def cnum (k m : Rat) : Rat := m*m*(m+1)+2*(k-m)*(k-m-1)*m+2*(k-m)*(m+k)*(m+1)

theorem exact_source_numerator (k m : Rat) : cnum k m = wnum k m := by
  unfold cnum wnum
  grind

theorem full_partial_fraction_cleared (k m : Rat) :
    wnum k m = m*(m+1)*(m+2) + k*k*(m+1)*(m+2) +
       2*k*(k+1)*m*(m+2) - (3*k*k+6*k+2)*m*(m+1) := by
  unfold wnum
  grind

theorem signed_factor_gap (p s : Rat) :
    (1-2*(1+s)*p*(1-p))-(1-(1+s)*p)^2 = p*p*(1+s)*(1-s) := by grind

private theorem sq_nonneg (x : Rat) : 0 ≤ x^2 := by
  by_cases h : 0 ≤ x
  · exact Rat.pow_nonneg h
  · have hn : 0 ≤ -x := by grind
    have hs := Rat.pow_nonneg (n:=2) hn
    grind

theorem signed_factor_bound (p s : Rat) (h0 : 0 ≤ s) (h1 : s ≤ 1) :
    (1-(1+s)*p)^2 ≤ 1-2*(1+s)*p*(1-p) := by
  have hp : 0 ≤ p*p := by have := sq_nonneg p; grind
  have h := Rat.mul_nonneg (Rat.mul_nonneg hp (show 0 ≤ 1+s by grind)) (show 0 ≤ 1-s by grind)
  have he := signed_factor_gap p s
  grind

def oddsProd (qs : List Rat) (s : Rat) : Rat := (qs.map (fun q => 1-s*q)).prod

theorem odds_prod_bounds (qs : List Rat) (s : Rat) (hs : 0 ≤ s) (hs1 : s ≤ 1)
    (hq : ∀ q ∈ qs, 0 ≤ q ∧ q ≤ 1) :
    0 ≤ oddsProd qs s ∧ oddsProd qs s ≤ 1 ∧ 1-s*qs.sum ≤ oddsProd qs s := by
  induction qs with
  | nil => simp [oddsProd]; decide +kernel
  | cons q qs ih =>
    have hp := hq q (by simp)
    obtain ⟨hl,hu,hlo⟩ := ih (fun q h => hq q (by simp [h]))
    have hz : 0 ≤ s*q := Rat.mul_nonneg hs hp.1
    have hz' : s*q ≤ 1 := Rat.le_trans (Rat.mul_le_mul_of_nonneg_left hp.2 hs) (by grind)
    have hn : 0 ≤ 1-s*q := by grind
    have hm := Rat.mul_le_mul_of_nonneg_left hu hn
    have hprod := Rat.mul_nonneg hn hl
    have he := Rat.mul_nonneg hz (show 0 ≤ 1-oddsProd qs s by grind)
    change 0 ≤ (1-s*q)*oddsProd qs s ∧ (1-s*q)*oddsProd qs s ≤ 1 ∧
      1-s*(q+qs.sum) ≤ (1-s*q)*oddsProd qs s
    constructor
    · exact hprod
    constructor <;> grind

theorem truncated_product_nonneg (qs : List Rat) (s : Rat) (hs : 0 ≤ s) (hs1 : s ≤ 1)
    (hq : ∀ q ∈ qs, 0 ≤ q ∧ q ≤ 1) :
    0 ≤ oddsProd qs s-1+s*qs.sum ∧ oddsProd qs s-1+s*qs.sum ≤ s*qs.sum := by
  obtain ⟨_,hu,hl⟩ := odds_prod_bounds qs s hs hs1 hq
  constructor <;> grind

/-- Cauchy--Schwarz and integration by parts give the hypotheses with
A = alpha+2, y the root, D=(k-1)(k+alpha), t a derivative pairing.
This lemma proves the resulting energy bound without square roots. -/
theorem root_energy_bound (A y D t : Rat) (hA : 0 < A) (hy : 0 < y)
    (hpair : A*y ≤ 1+2*t) (hcauchy : t*t ≤ y*D) :
    A*A*y ≤ 2*A+4*D := by
  have hpos : 0 ≤ 2*A*y := Rat.mul_nonneg (Rat.mul_nonneg (by decide) (Rat.le_of_lt hA)) (Rat.le_of_lt hy)
  have hmul := Rat.mul_le_mul_of_nonneg_right hpair hpos
  have hsq := sq_nonneg (A*y-2*t)
  have h4 := Rat.mul_le_mul_of_nonneg_left hcauchy (show (0:Rat) ≤ 4 by decide)
  have hcancel : y*(A*A*y) ≤ y*(2*A+4*D) := by grind
  exact Rat.le_of_mul_le_mul_left hcancel hy

/-- Under alpha >= 10*k, the energy bound gives a uniform p <= 11/25.
The real-analytic root energy estimate itself is not encoded here. -/
theorem sparse_root_bound (k alpha y : Rat) (hk : 1 ≤ k) (ha : 10*k ≤ alpha)
    (_hy : 0 < y) (he : (alpha+2)*(alpha+2)*y ≤ 2*(alpha+2)+4*(k-1)*(k+alpha)) :
    25*y ≤ 11 := by
  have h0 : 0 ≤ alpha := by grind
  have h1 : 0 ≤ alpha-10*k := by grind
  have h2 : 0 ≤ 11*alpha+10*k := by grind
  have hp := Rat.mul_nonneg h1 h2
  have h3 : 2*(alpha+2)+4*(k-1)*(k+alpha) ≤ 4*k*(k+alpha) := by grind
  have h4 : 100*k*(k+alpha) ≤ 11*alpha*alpha := by grind
  have h5 : 11*alpha*alpha ≤ 11*(alpha+2)*(alpha+2) := by grind
  have h6 := Rat.mul_le_mul_of_nonneg_left (Rat.le_trans he h3) (show (0:Rat) ≤ 25 by decide)
  have hcancel : ((alpha+2)*(alpha+2))*(25*y) ≤ ((alpha+2)*(alpha+2))*11 := by grind
  have hpos : 0 < (alpha+2)*(alpha+2) := Rat.mul_pos (by grind) (by grind)
  exact Rat.le_of_mul_le_mul_left hcancel hpos

/-- q=p/(1-p), expressed division-free, then q <= 11/14. -/
theorem root_odds_bound (p q : Rat) (hp : 25*p ≤ 11) (hq : 0 ≤ q) (he : q*(1-p)=p) :
    14*q ≤ 11 := by
  have h := Rat.mul_nonneg hq (show 0 ≤ 11-25*p by grind)
  grind

/-- For complements c <= n/12 the logarithmic derivative bound B <= 7c/15
leaves a >= 3n/4 in the integral. -/
theorem complement_exponent (n c B : Rat) (hc : 0 ≤ c) (hn : 12*c ≤ n) (hB : 15*B ≤ 7*c) :
    4*(n-2*c-B) ≥ 3*n ∧ 2*(c+B) ≤ 3*c := by
  constructor <;> grind

/-- Exact coefficient of Q after integrating the affine terms of the kernel:
int s*h = 1, int s*(2-6s) = -1, int s^2 = 1/3. -/
theorem exact_sparse_linear_coeff (k Q : Rat) :
    Q+k*k*Q-k*Q-2*Q/3 = (k*k-k+1/3)*Q := by grind

/-- Odds second-power sum from the first two elementary symmetric sums,
with the exact hypergeometric coefficients cleared of denominators. -/
theorem odds_second_numerator (k a : Rat) :
    k^4*(a+2) - k*k*(k-1)*(k-1)*(a+1) =
    k*k*(k*k+(2*k-1)*(a+1)) := by grind

/-- Stronger Cauchy--Schwarz using the variance of u under the squared
orthogonal polynomial. The integration-by-parts identity is A*y=1+2*t. -/
theorem root_energy_sharp (A y D t : Rat) (hy : 0 < y)
    (hpair : A*y = 1+2*t) (hcauchy : t*t ≤ D*y*(1-y)) :
    (A*A+4*D)*y < 2*A+4*D := by
  have h4 := Rat.mul_le_mul_of_nonneg_left hcauchy (show (0:Rat) ≤ 4 by decide)
  have he : (A*y-1)*(A*y-1) = 4*(t*t) := by grind
  have hl : (A*y-1)*(A*y-1) = A*A*y*y-2*A*y+1 := by grind
  have hineq : A*A*y*y-2*A*y+1 ≤ 4*(D*y*(1-y)) := by
    rw [← hl, he]
    exact h4
  have hr : 4*(D*y*(1-y)) = 4*D*y-4*D*y*y := by grind
  rw [hr] at hineq
  have hmul : y*((A*A+4*D)*y) < y*(2*A+4*D) := by grind
  exact Rat.lt_of_mul_lt_mul_left hmul (Rat.le_of_lt hy)

/-- Root bound p < 4*k*(n-k)/n^2, denominator cleared. -/
theorem sharp_hypergeom_root (n k y : Rat) (hk : 1 ≤ k) (hn : 2*k ≤ n)
    (he : ((n-2*k+2)^2+4*(k-1)*(n-k))*y <
      2*(n-2*k+2)+4*(k-1)*(n-k)) : n*n*y < 4*k*(n-k) := by
  let a := (n-2*k+2)^2+4*(k-1)*(n-k)
  let b := 4*k*(n-k)
  have ha : a = n*n-4*k+4 := by dsimp [a]; grind
  have hb : 2*(n-2*k+2)+4*(k-1)*(n-k) = b-2*n+4 := by dsimp [b]; grind
  have hs := sq_nonneg (n-2*k)
  have hbmax : b ≤ n*n := by dsimp [b]; grind
  have h4 : 0 ≤ 4*k-4 := by grind
  have h4' : 4*k-4 ≤ 2*n-4 := by grind
  have hn2 : 0 ≤ n*n := by have := sq_nonneg n; grind
  have hc := Rat.le_trans (Rat.mul_le_mul_of_nonneg_right hbmax h4)
      (Rat.mul_le_mul_of_nonneg_left h4' hn2)
  have hcross : n*n*(b-2*n+4) ≤ a*b := by grind
  have hn2p : 0 < n*n := Rat.mul_pos (by grind) (by grind)
  have he' : a*y < b-2*n+4 := by rw [<- hb]; exact he
  have hmul := Rat.mul_lt_mul_of_pos_right he' hn2p
  have hcancel : a*(n*n*y) < a*b := by grind
  have hap : 0 ≤ a := by
    have hprod := Rat.mul_nonneg (show 0 ≤ 4*(k-1) by grind) (show 0 ≤ n-k by grind)
    have hsq := sq_nonneg (n-2*k+2)
    dsimp [a]
    grind
  exact Rat.lt_of_mul_lt_mul_left hcancel hap

/-- n >= 5*k gives p ≤ 16/25 and q ≤ 16/9. -/
theorem fifth_density_root (n k p : Rat) (hk : 1 ≤ k) (hn : 5*k ≤ n)
    (he : n*n*p ≤ 4*k*(n-k)) : 25*p ≤ 16 := by
  have hp := Rat.mul_nonneg (show 0 ≤ n-5*k by grind) (show 0 ≤ 16*n-20*k by grind)
  have h25 := Rat.mul_le_mul_of_nonneg_left he (show (0:Rat) ≤ 25 by decide)
  have hcancel : (n*n)*(25*p) ≤ (n*n)*16 := by grind
  have hn2p : 0 < n*n := Rat.mul_pos (by grind) (by grind)
  exact Rat.le_of_mul_le_mul_left hcancel hn2p

theorem fifth_density_odds (p q : Rat) (hp : 25*p ≤ 16) (hq : 0 ≤ q) (he : q*(1-p)=p) :
    9*q ≤ 16 := by
  have h := Rat.mul_nonneg hq (show 0 ≤ 16-25*p by grind)
  grind

private theorem signed_mul_bounds (x y : Rat) (hx : -1 ≤ x) (hx' : x ≤ 1)
    (hy : -1 ≤ y) (hy' : y ≤ 1) : -1 ≤ x*y ∧ x*y ≤ 1 := by
  have h1 := Rat.mul_nonneg (show 0 ≤ 1-x by grind) (show 0 ≤ 1-y by grind)
  have h2 := Rat.mul_nonneg (show 0 ≤ 1+x by grind) (show 0 ≤ 1+y by grind)
  have h3 := Rat.mul_nonneg (show 0 ≤ 1-x by grind) (show 0 ≤ 1+y by grind)
  have h4 := Rat.mul_nonneg (show 0 ≤ 1+x by grind) (show 0 ≤ 1-y by grind)
  constructor <;> grind

private theorem sum_nonneg (qs : List Rat) (hq : ∀ q ∈ qs, 0 ≤ q) : 0 ≤ qs.sum := by
  induction qs with
  | nil => simp
  | cons q qs ih =>
    have hp := hq q (by simp)
    have hr := ih (fun q h => hq q (by simp [h]))
    simp only [List.sum_cons]
    grind

/-- The first-order Bonferroni bound survives signed factors in [-1,1],
not just the nonnegative factors used in the original proof. -/
theorem signed_odds_product (qs : List Rat) (s : Rat) (hs : 0 ≤ s) (hs1 : s ≤ 1)
    (hq : ∀ q ∈ qs, 0 ≤ q ∧ q ≤ 2) :
    -1 ≤ oddsProd qs s ∧ oddsProd qs s ≤ 1 ∧ 1-s*qs.sum ≤ oddsProd qs s := by
  induction qs with
  | nil => simp [oddsProd]; decide +kernel
  | cons q qs ih =>
    have hp := hq q (by simp)
    obtain ⟨hl,hu,hlo⟩ := ih (fun q h => hq q (by simp [h]))
    have hz : 0 ≤ s*q := Rat.mul_nonneg hs hp.1
    have hz' : s*q ≤ 2 := Rat.le_trans (Rat.mul_le_mul_of_nonneg_left hp.2 hs) (by grind)
    have hsums := sum_nonneg qs (fun q h => (hq q (by simp [h])).1)
    have hS := Rat.mul_nonneg hs hsums
    change -1 ≤ (1-s*q)*oddsProd qs s ∧ (1-s*q)*oddsProd qs s ≤ 1 ∧
      1-s*(q+qs.sum) ≤ (1-s*q)*oddsProd qs s
    obtain ⟨hml,hmu⟩ := signed_mul_bounds (1-s*q) (oddsProd qs s) (by grind) (by grind) hl hu
    refine ⟨hml,hmu,?_⟩
    by_cases h : s*q ≤ 1
    · have hmul := Rat.mul_le_mul_of_nonneg_left hlo (show 0 ≤ 1-s*q by grind)
      have hh := Rat.mul_nonneg hz hS
      grind
    · have hh := Rat.mul_nonneg (show 0 ≤ s*q-1 by grind) (show 0 ≤ 1-oddsProd qs s by grind)
      grind

/-- The stronger signed product still gives a nonnegative truncated kernel. -/
theorem signed_remainder_nonneg (qs : List Rat) (s : Rat) (hs : 0 ≤ s) (hs1 : s ≤ 1)
    (hq : ∀ q ∈ qs, 0 ≤ q ∧ q ≤ 2) :
    0 ≤ oddsProd qs s-1+s*qs.sum ∧ oddsProd qs s-1+s*qs.sum ≤ s*qs.sum := by
  obtain ⟨_,hu,hl⟩ := signed_odds_product qs s hs hs1 hq
  constructor <;> grind

/-- Uniform absolute envelope on the signed part of the interval when q≤16/9. -/
theorem signed_tail_factor (q s : Rat) (hq : 0 ≤ q) (hq' : 9*q ≤ 16)
    (hs : 1/4 ≤ s) (hs' : s ≤ 1) :
    -(1-q/8) ≤ 1-s*q ∧ 1-s*q ≤ 1-q/8 := by
  have h1 := Rat.mul_le_mul_of_nonneg_right hs hq
  have h2 := Rat.mul_le_mul_of_nonneg_right hs' hq
  constructor <;> grind

/-- Negative derivative of the finite product, defined algebraically. -/
def negDeriv : List Rat → Rat → Rat
  | [], _ => 0
  | q::qs, s => q*oddsProd qs s+(1-s*q)*negDeriv qs s

def remProd (qs : List Rat) (s : Rat) : Rat := oddsProd qs s-1+s*qs.sum

/-- The derivative of the truncated polynomial is nonnegative, even
when the original factors have mixed signs. -/
theorem negDeriv_bound (qs : List Rat) (s : Rat) (hs : 0 ≤ s) (hs1 : s ≤ 1)
    (hq : ∀ q ∈ qs, 0 ≤ q ∧ q ≤ 2) : -qs.sum ≤ negDeriv qs s ∧ negDeriv qs s ≤ qs.sum := by
  induction qs with
  | nil => simp [negDeriv]
  | cons q qs ih =>
    have hp := hq q (by simp)
    have hrq : ∀ q ∈ qs, 0 ≤ q ∧ q ≤ 2 := fun q h => hq q (by simp [h])
    obtain ⟨hl,hu⟩ := ih hrq
    obtain ⟨hpl,hpu,_⟩ := signed_odds_product qs s hs hs1 hrq
    have hz : 0 ≤ s*q := Rat.mul_nonneg hs hp.1
    have hz' : s*q ≤ 2 := Rat.le_trans (Rat.mul_le_mul_of_nonneg_left hp.2 hs) (by grind)
    have hS := sum_nonneg qs (fun q h => (hrq q h).1)
    have h1 := Rat.mul_le_mul_of_nonneg_left hpl hp.1
    have h2 := Rat.mul_le_mul_of_nonneg_left hpu hp.1
    have hx : -1 ≤ 1-s*q := by grind
    have hx' : 1-s*q ≤ 1 := by grind
    have h3 := Rat.mul_nonneg (show 0 ≤ 1-(1-s*q) by grind) (show 0 ≤ qs.sum-negDeriv qs s by grind)
    have h4 := Rat.mul_nonneg (show 0 ≤ 1+(1-s*q) by grind) (show 0 ≤ qs.sum+negDeriv qs s by grind)
    have h5 := Rat.mul_nonneg (show 0 ≤ 1-(1-s*q) by grind) (show 0 ≤ qs.sum+negDeriv qs s by grind)
    have h6 := Rat.mul_nonneg (show 0 ≤ 1+(1-s*q) by grind) (show 0 ≤ qs.sum-negDeriv qs s by grind)
    change -(q+qs.sum) ≤ q*oddsProd qs s+(1-s*q)*negDeriv qs s ∧
      q*oddsProd qs s+(1-s*q)*negDeriv qs s ≤ q+qs.sum
    constructor <;> grind

theorem rem_derivative_nonneg (qs : List Rat) (s : Rat) (hs : 0 ≤ s) (hs1 : s ≤ 1)
    (hq : ∀ q ∈ qs, 0 ≤ q ∧ q ≤ 2) : 0 ≤ qs.sum-negDeriv qs s := by
  have h := (negDeriv_bound qs s hs hs1 hq).2
  grind

/-- One omitted list for each factor. Repeated odds retain multiplicity. -/
def deleted : List Rat → List (List Rat)
  | [] => []
  | q::qs => qs::(deleted qs).map (List.cons q)

def countR {α : Type} : List α → Rat
  | [] => 0
  | _::xs => 1+countR xs

private theorem count_map {α β : Type} (f : α → β) (xs : List α) :
    countR (xs.map f) = countR xs := by
  induction xs with
  | nil => rfl
  | cons x xs ih => simp [countR,ih]

private theorem deleted_count (qs : List Rat) : countR (deleted qs) = countR qs := by
  induction qs with
  | nil => rfl
  | cons q qs ih => simp [deleted,countR,count_map,ih]

private theorem sum_scale {α : Type} (f : α → Rat) (xs : List α) (c : Rat) :
    (xs.map (fun x => c*f x)).sum = c*(xs.map f).sum := by
  induction xs with
  | nil => simp
  | cons x xs ih => simp only [List.map_cons,List.sum_cons,ih]; grind

private theorem sum_shift {α : Type} (f : α → Rat) (xs : List α) (c : Rat) :
    (xs.map (fun x => c+f x)).sum = c*countR xs+(xs.map f).sum := by
  induction xs with
  | nil => simp [countR]; grind
  | cons x xs ih => simp only [List.map_cons,List.sum_cons,countR,ih]; grind

private theorem sum_add {α : Type} (f g : α → Rat) (xs : List α) :
    (xs.map (fun x => f x+g x)).sum = (xs.map f).sum+(xs.map g).sum := by
  induction xs with
  | nil => simp; grind
  | cons x xs ih => simp only [List.map_cons,List.sum_cons,ih]; grind

private theorem omit_prod_identity (qs : List Rat) (s : Rat) :
    ((deleted qs).map (fun zs => oddsProd zs s)).sum = countR qs*oddsProd qs s+s*negDeriv qs s := by
  induction qs with
  | nil => simp [deleted,countR,oddsProd,negDeriv]; grind
  | cons q qs ih =>
    change oddsProd qs s+(((deleted qs).map (fun zs => q::zs)).map (fun zs => oddsProd zs s)).sum =
      (1+countR qs)*((1-s*q)*oddsProd qs s)+s*(q*oddsProd qs s+(1-s*q)*negDeriv qs s)
    rw [List.map_map]
    change oddsProd qs s+((deleted qs).map (fun zs => (1-s*q)*oddsProd zs s)).sum = _
    rw [sum_scale,ih]
    grind

private theorem omit_sum_identity (qs : List Rat) :
    ((deleted qs).map List.sum).sum = (countR qs-1)*qs.sum := by
  induction qs with
  | nil => simp [deleted,countR]
  | cons q qs ih =>
    change qs.sum+(((deleted qs).map (fun zs => q::zs)).map List.sum).sum = (1+countR qs-1)*(q+qs.sum)
    rw [List.map_map]
    change qs.sum+((deleted qs).map (fun zs => q+zs.sum)).sum = _
    rw [sum_shift,deleted_count,ih]
    grind

private theorem omit_mem (qs zs : List Rat) (hz : zs ∈ deleted qs) :
    ∀ q ∈ zs, q ∈ qs := by
  induction qs generalizing zs with
  | nil => simp [deleted] at hz
  | cons x xs ih =>
    simp only [deleted,List.mem_cons] at hz
    rcases hz with h | h
    · subst zs; intro q hq; exact List.mem_cons_of_mem _ hq
    · obtain ⟨ws,hw,rfl⟩ := List.mem_map.mp h
      intro q hq
      simp only [List.mem_cons] at hq
      rcases hq with rfl | hq
      · simp
      · exact List.mem_cons_of_mem _ (ih ws hw q hq)

/-- Exact deletion identity: the factor k-M in the source weight is
represented by all one-factor-deleted truncated kernels. -/
theorem deletion_remainder_identity (qs : List Rat) (s : Rat) :
    ((deleted qs).map (fun zs => remProd zs s)).sum =
      countR qs*remProd qs s-s*(qs.sum-negDeriv qs s) := by
  unfold remProd
  have h : (fun zs : List Rat => oddsProd zs s-1+s*zs.sum) =
      (fun zs => (-1+oddsProd zs s)+s*zs.sum) := by funext zs; grind
  rw [h,sum_add,sum_shift,sum_scale,deleted_count,omit_prod_identity,omit_sum_identity]
  grind

/-- Pointwise positivity of the private-list part of the exact source
integrand under the stronger signed-factor hypothesis. -/
theorem deletion_remainder_nonneg (qs : List Rat) (s : Rat) (hs : 0 ≤ s) (hs1 : s ≤ 1)
    (hq : ∀ q ∈ qs, 0 ≤ q ∧ q ≤ 2) :
    0 ≤ countR qs*remProd qs s-s*(qs.sum-negDeriv qs s) := by
  rw [← deletion_remainder_identity]
  apply sum_nonneg
  intro v hv
  obtain ⟨zs,hz,rfl⟩ := List.mem_map.mp hv
  exact (signed_remainder_nonneg zs s hs hs1 (fun q h => hq q (omit_mem qs zs hz q h))).1

#print axioms exact_source_numerator
#print axioms full_partial_fraction_cleared
#print axioms signed_factor_bound
#print axioms truncated_product_nonneg
#print axioms root_energy_bound
#print axioms sparse_root_bound
#print axioms root_odds_bound
#print axioms complement_exponent
#print axioms exact_sparse_linear_coeff
#print axioms odds_second_numerator
#print axioms root_energy_sharp
#print axioms sharp_hypergeom_root
#print axioms fifth_density_root
#print axioms fifth_density_odds
#print axioms signed_odds_product
#print axioms signed_remainder_nonneg
#print axioms signed_tail_factor
#print axioms negDeriv_bound
#print axioms rem_derivative_nonneg
#print axioms deletion_remainder_identity
#print axioms deletion_remainder_nonneg
end DesaiOdds
