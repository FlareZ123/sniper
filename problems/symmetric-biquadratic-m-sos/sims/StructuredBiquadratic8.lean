import Std
open Lean.Grind Std
namespace StructuredBiquadratic8
set_option linter.unusedSectionVars false
variable {R : Type} [Field R] [LE R] [LT R] [LawfulOrderLT R]
  [IsLinearOrder R] [OrderedRing R]

 theorem sq_nonneg (x : R) : 0 <= x*x := by
  rcases (Std.le_total (a := (0 : R)) (b := x)) with h | h
  · exact OrderedRing.mul_nonneg h h
  · exact OrderedRing.mul_nonneg_of_nonpos_of_nonpos h h

 theorem sq_le_sq_iff (a b : R) (ha : 0 <= a) (hb : 0 <= b) :
    a*a <= b*b ↔ a <= b := by
  constructor
  · intro h
    apply Classical.byContradiction
    intro hn
    have h1 : 0 < a-b := by grind
    have h2 : 0 < a+b := by grind
    have hp := OrderedRing.mul_pos h1 h2
    grind
  · intro h
    have h1 : 0 <= b-a := by grind
    have h2 : 0 <= b+a := by grind
    have hp := OrderedRing.mul_nonneg h1 h2
    grind

 theorem cauchy_bound (p s a b : R) (hs : 0 <= s)
    (hp : p*p <= a*b) (h : s*s = a*b) : -s <= p := by
  apply Classical.byContradiction
  intro hn
  have h1 : 0 <= -p := by grind
  have h2 : (-p)*(-p) <= s*s := by grind
  have h3 := (sq_le_sq_iff (-p) s h1 hs).mp h2
  grind

-- The exact regular-orientation threshold. w = 2*r*sqrt(t*(t+1/r)).
 theorem threshold_factor (n r s t w : R) (hs : s*s=n*r)
    (hw : w*w=4*r*r*t*t+4*r*t) :
    (1-(n-2*r)*t)*(1-(n-2*r)*t)-w*w =
      (1-(n+2*s)*t)*(1-(n-2*s)*t) := by
  grind

 theorem regular_threshold (n r s t w : R) (hs : 0 < s) (hr : 0 < r)
    (ht : 0 <= t) (hnt : n*t <= 1) (hw0 : 0 <= w)
    (hsq : s*s=n*r) (hw : w*w=4*r*r*t*t+4*r*t) :
    0 <= -1+(n-2*r)*t+w ↔ 1 <= (n+2*s)*t := by
  have hrt : 0 <= r*t := OrderedRing.mul_nonneg (by grind) ht
  have hq : 0 <= 1-(n-2*r)*t := by grind
  have hpos : 0 < 1-(n-2*s)*t := by
    by_cases he : t=0
    · have hOne : (0:R) < 1 := OrderedRing.zero_lt_one
      have heq : 1-(n-2*s)*t = (1:R) := by grind
      rw [heq]
      exact hOne
    · have htpos : 0<t := by grind
      have hst := OrderedRing.mul_pos hs htpos
      grind
  have hf := threshold_factor n r s t w hsq hw
  constructor
  · intro h
    have hqw : 1-(n-2*r)*t <= w := by grind
    have hsqle := (sq_le_sq_iff _ _ hq hw0).mpr hqw
    apply Classical.byContradiction
    intro hn
    have hp : 0 < 1-(n+2*s)*t := by grind
    have hprod := OrderedRing.mul_pos hp hpos
    grind
  · intro h
    have hprod := OrderedRing.mul_nonneg_of_nonpos_of_nonpos
      (a := (1-(n+2*s)*t)) (b := -(1-(n-2*s)*t)) (by grind) (by grind)
    have hsqle : (1-(n-2*r)*t)*(1-(n-2*r)*t) <= w*w := by grind
    have hqw := (sq_le_sq_iff _ _ hq hw0).mp hsqle
    grind

-- The sign pattern comparing a Gram entry and the optimal Z-matrix entry.
 theorem z_comparison_entry (g h a b : R) (_hh : h <= 0) (hg : g <= h)
    (ha : 0 <= a) (hb : 0 <= b) : g*a*b <= h*a*b := by
  have hab := OrderedRing.mul_nonneg ha hb
  have hd : 0 <= h-g := by grind
  have hp := OrderedRing.mul_nonneg hd hab
  grind

-- Formal scalar condition used for four distinct index pairs.
-- Three nonzero correlations force the reciprocal-ratio compatibility.
 theorem ratio_eliminate (a b c d e f g h A C : R)
    (hA : A ≠ 0) (_hC : C ≠ 0)
    (heq : a*b*A = c*d*C) (heq2 : e*f*A = g*h*C) :
    a*b*g*h = e*f*c*d := by
  have hh : (a*b*g*h-e*f*c*d)*A = 0 := by grind
  grind

-- Finite sums and a fully quantified comparison of Gram quadratic forms.
abbrev Vec (R : Type) (n : Nat) := Fin n → R

def vsum : {n : Nat} → Vec R n → R
  | 0, _ => 0
  | n+1, f => f 0 + vsum (fun i : Fin n => f i.succ)

theorem vsum_mono {n : Nat} (f g : Vec R n) (h : ∀ i, f i <= g i) :
    vsum f <= vsum g := by
  induction n with
  | zero => simp only [vsum]; grind
  | succ n ih =>
    simp only [vsum]
    have h0 := h 0
    have ht := ih (fun i : Fin n => f i.succ) (fun i : Fin n => g i.succ)
      (fun i => h i.succ)
    grind

theorem vsum_add {n : Nat} (f g : Vec R n) :
    vsum (fun i => f i + g i) = vsum f + vsum g := by
  induction n with
  | zero => simp only [vsum]; grind
  | succ n ih => simp only [vsum]; rw [ih]; grind

theorem vsum_scale {n : Nat} (a : R) (f : Vec R n) :
    vsum (fun i => a * f i) = a * vsum f := by
  induction n with
  | zero => simp only [vsum]; grind
  | succ n ih => simp only [vsum]; rw [ih]; grind

theorem vsum_zero (n : Nat) : vsum (fun _ : Fin n => (0:R)) = 0 := by
  induction n with
  | zero => rfl
  | succ n ih => simp only [vsum, ih]; grind

theorem vsum_nonneg {n : Nat} (f : Vec R n) (h : ∀ i, 0 <= f i) : 0 <= vsum f := by
  rw [← vsum_zero (R := R) n]
  exact vsum_mono _ f h

theorem vsum_eq_zero_nonneg {n : Nat} (f : Vec R n) (h : ∀ i, 0 <= f i)
    (hz : vsum f = 0) : ∀ i, f i = 0 := by
  induction n with
  | zero => intro i; exact Fin.elim0 i
  | succ n ih =>
    simp only [vsum] at hz
    have ht := vsum_nonneg (fun i : Fin n => f i.succ) (fun i => h i.succ)
    have hh := h 0
    have h0 : f 0 = 0 := by grind
    have htail : vsum (fun i : Fin n => f i.succ) = 0 := by grind
    exact Fin.cases h0 (ih _ (fun i => h i.succ) htail)

def dot {n : Nat} (x y : Vec R n) : R := vsum (fun i => x i * y i)
def normSq {n : Nat} (x : Vec R n) : R := dot x x

theorem norm_nonneg {n : Nat} (x : Vec R n) : 0 <= normSq x :=
  vsum_nonneg _ (fun i => sq_nonneg (x i))

theorem norm_zero {n : Nat} (x : Vec R n) (h : normSq x = 0) : ∀ i, x i=0 := by
  have h' := vsum_eq_zero_nonneg (fun i => x i * x i) (fun i => sq_nonneg (x i)) h
  intro i
  have hi := h' i
  grind

theorem norm_combination {n : Nat} (a p : R) (u v : Vec R n) :
    normSq (fun i => a*v i-p*u i) =
      a*a*normSq v - 2*a*p*dot u v + p*p*normSq u := by
  unfold normSq dot
  have he : (fun i : Fin n => (a*v i-p*u i)*(a*v i-p*u i)) =
      (fun i => (a*a*(v i*v i) + (-2*a*p)*(u i*v i)) + p*p*(u i*u i)) := by
    funext i; grind
  rw [he, vsum_add, vsum_add, vsum_scale, vsum_scale, vsum_scale]
  grind

theorem finite_cauchy {n : Nat} (u v : Vec R n) :
    dot u v * dot u v <= normSq u * normSq v := by
  have h0 := norm_nonneg u
  by_cases hz : normSq u = 0
  · have hu := norm_zero u hz
    have hd : dot u v = 0 := by
      unfold dot
      have he : (fun i => u i * v i) = (fun _ => (0:R)) := by
        funext i; rw [hu i]; grind
      rw [he, vsum_zero]
    grind
  · have hn := norm_nonneg (fun i => normSq u*v i-dot u v*u i)
    rw [norm_combination] at hn
    have ha : 0 < normSq u := by grind
    apply Classical.byContradiction
    intro hbad
    have hd : 0 < dot u v*dot u v-normSq u*normSq v := by grind
    have hp := OrderedRing.mul_pos ha hd
    grind

noncomputable def absR (a : R) : R := by
  classical
  exact if 0 <= a then a else -a

theorem absR_nonneg (a : R) : 0 <= absR a := by
  classical
  by_cases h : 0 <= a
  · simp [absR, h]
  · have hn : 0 <= -a := by grind
    simp [absR, h]
    exact hn

theorem absR_sq (a : R) : absR a*absR a=a*a := by
  classical
  by_cases h : 0 <= a
  · simp [absR, h]
  · simp [absR, h]; grind

theorem absR_product (a b : R) : a*b <= absR a*absR b := by
  classical
  by_cases ha : 0 <= a <;> by_cases hb : 0 <= b
  · simp [absR, ha, hb]
  · have hbn : 0 <= -b := by grind
    have hp := OrderedRing.mul_nonneg ha hbn
    simp [absR, ha, hb]
    grind
  · have han : 0 <= -a := by grind
    have hp := OrderedRing.mul_nonneg han hb
    simp [absR, ha, hb]
    grind
  · simp [absR, ha, hb]
    grind

theorem z_abs_entry (h a b : R) (hh : h <= 0) :
    h*absR a*absR b <= h*a*b := by
  have hp := absR_product a b
  have hd : 0 <= absR a*absR b-a*b := by grind
  have hm := OrderedRing.mul_nonneg (a := -h) (by grind) hd
  grind

def quad {n : Nat} (M : Fin n → Fin n → R) (x : Vec R n) : R :=
  vsum (fun i => vsum (fun j => M i j * x i * x j))

theorem z_gram_comparison {n : Nat} (G H : Fin n → Fin n → R)
    (hdiag : ∀ i, G i i = H i i)
    (hentry : ∀ i j, i ≠ j → G i j <= H i j)
    (hz : ∀ i j, i ≠ j → H i j <= 0)
    (hG : ∀ x, 0 <= quad G x) : ∀ x, 0 <= quad H x := by
  intro x
  let y : Vec R n := fun i => absR (x i)
  have hy : ∀ i, 0 <= y i := fun i => absR_nonneg _
  have h0 := hG y
  have h1 : quad G y <= quad H y := by
    unfold quad
    apply vsum_mono
    intro i
    apply vsum_mono
    intro j
    by_cases hij : i=j
    · subst j; rw [hdiag]; grind
    · exact z_comparison_entry _ _ _ _ (hz i j hij) (hentry i j hij) (hy i) (hy j)
  have h2 : quad H y <= quad H x := by
    unfold quad
    apply vsum_mono
    intro i
    apply vsum_mono
    intro j
    by_cases hij : i=j
    · subst j
      have hs := absR_sq (x i)
      change H i i * absR (x i) * absR (x i) <= H i i * x i * x i
      have he : H i i * absR (x i) * absR (x i) = H i i * (absR (x i) * absR (x i)) := by grind
      rw [he, hs]
      have he2 : H i i * (x i * x i) = H i i * x i * x i := by grind
      rw [he2]
      grind
    · exact z_abs_entry _ _ _ (hz i j hij)
  grind

#print axioms sq_le_sq_iff
#print axioms cauchy_bound
#print axioms threshold_factor
#print axioms regular_threshold
#print axioms z_comparison_entry
#print axioms ratio_eliminate
#print axioms finite_cauchy
#print axioms norm_combination
#print axioms z_gram_comparison
end StructuredBiquadratic8
