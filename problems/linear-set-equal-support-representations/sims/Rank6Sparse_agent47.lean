import Std

/-! Core algebra and finite root avoidance for the trace-plane construction.
The manuscript supplies finite-field norms, irreducible-cubic roots in K,
trace/image equality and Moore/adjoint rank facts. -/
namespace Sniper47Sparse
open Lean.Grind
variable {F : Type} [Field F]

theorem factor_cancel (a b : F) (ha : a ≠ 0) : a*b = 0 ↔ b = 0 := by
  constructor
  · intro h; exact (Field.of_mul_eq_zero h).resolve_left ha
  · intro h; subst b; grind

-- A finite parameter set, a linear dependence on the parameter at every
-- potential root, and at least one potential root which never occurs.
theorem affine_family_no_root (xs : List F) (hn : xs.Nodup)
    (hc : ∀ x : F, x ∈ xs) (a b : F → F) (c : F)
    (hbc : b c = 0)
    (hb : ∀ x : F, b x = 0 → a x ≠ 0) :
    ∃ t : F, ∀ x : F, a x + t*b x ≠ 0 := by
  classical
  let dom := xs.filter (fun x => decide (b x ≠ 0))
  let img := dom.map (fun x => -a x / b x)
  have hlt : dom.length < xs.length := by
    apply List.length_filter_lt_length_iff_exists.mpr
    exact ⟨c, hc c, by simp [hbc]⟩
  apply Classical.byContradiction
  intro h
  have hsub : xs ⊆ img := by
    intro t ht
    have hex : ∃ x : F, a x + t*b x = 0 := by
      apply Classical.byContradiction
      intro hno
      apply h
      refine ⟨t, fun x hz => hno ⟨x,hz⟩⟩
    obtain ⟨x, hx⟩ := hex
    have hb0 : b x ≠ 0 := by
      intro hz
      have hh := hb x hz
      apply hh
      grind
    have hmem : x ∈ dom := List.mem_filter.mpr ⟨hc x, by simp [hb0]⟩
    apply List.mem_map.mpr
    refine ⟨x, hmem, ?_⟩
    grind
  have hle := hn.length_le_of_subset hsub
  have heq : img.length = dom.length := by simp [img]
  omega

-- Trace-plane polynomial product P_S^q - a*P_S.
theorem trace_plane_coeff (x0 x1 x2 x3 a : F) :
    (x3+x2+x1)-a*(x2+x1+x0)=x3-(a-1)*x2-(a-1)*x1-a*x0 := by grind

-- Prescribe the norm in the ground field via a cubic with norm -1.
theorem ground_cubic_at_zero (s n : F) :
    (0:F)^3-s*0^2+(s-n-2)*0+1=1 := by grind

theorem ground_cubic_at_one (s n : F) :
    (1:F)^3-s*1^2+(s-n-2)*1+1= -n := by grind

theorem ground_cubic_no_root (xs : List F) (hn : xs.Nodup)
    (hc : ∀ x : F, x ∈ xs) (n : F) (h : n ≠ 0) :
    ∃ s : F, ∀ x : F, x^3-s*x^2+(s-n-2)*x+1 ≠ 0 := by
  obtain ⟨s, hs⟩ := affine_family_no_root xs hn hc
    (fun x => x^3-(n+2)*x+1) (fun x => x-x^2) 0 (by grind) (by
      intro x hx
      have hz : x*(1-x)=0 := by grind
      rcases Field.of_mul_eq_zero hz with h0|h1
      · subst x; grind
      · have : x=1 := by grind
        subst x; grind)
  exact ⟨s, fun x hz => hs x (by grind)⟩

-- Norm numerator and denominator for odd-characteristic y=1+theta*b.
theorem pair_sum_product (b0 b1 b2 : F) :
    (b0+b1)*(b1+b2)*(b2+b0)=
      (b0+b1+b2)*(b0*b1+b1*b2+b2*b0)-b0*b1*b2 := by grind

theorem odd_denominator (b0 b1 b2 theta : F) :
    (1+theta*b0)*(1+theta*b1)*(1+theta*b2)=
      1+theta*(b0+b1+b2)+theta^2*(b0*b1+b1*b2+b2*b0)+theta^3*b0*b1*b2 := by grind

-- s=(delta+beta)/alpha, c=beta/alpha, u=c*t-1/alpha.
theorem odd_family (alpha beta delta t : F) (ha : alpha ≠ 0) :
    let s := (delta+beta)/alpha
    let c := beta/alpha
    let u := c*t-1/alpha
    let D := s*t-u
    1+delta*t=alpha*D ∧ s+delta*u=beta*D ∧
      c^3-s*c^2+1/alpha=(1-delta*c^2)/alpha := by
  dsimp; grind

theorem odd_no_root_family (xs : List F) (hn : xs.Nodup)
    (hc : ∀ x : F, x ∈ xs) (alpha beta delta : F) (ha : alpha ≠ 0)
    (hns : ∀ c : F, 1-delta*c^2 ≠ 0) :
    ∃ t : F, ∀ x : F,
      x^3-((delta+beta)/alpha)*x^2+t*(x-beta/alpha)+1/alpha ≠ 0 := by
  let s := (delta+beta)/alpha
  let c := beta/alpha
  have hh := (odd_family alpha beta delta 0 ha).2.2
  have h0 : c^3-s*c^2+1/alpha ≠ 0 := by
    change (beta/alpha)^3-((delta+beta)/alpha)*(beta/alpha)^2+1/alpha ≠ 0
    rw [hh]
    have he := hns (beta/alpha)
    grind
  obtain ⟨t, ht⟩ := affine_family_no_root xs hn hc
    (fun x => x^3-s*x^2+1/alpha) (fun x => x-c) c (by grind) (by
      intro x hx
      have : x=c := by grind
      subst x; exact h0)
  refine ⟨t, fun x hx => ht x ?_⟩
  change x^3-s*x^2+t*(x-c)+1/alpha=0 at hx
  grind

theorem odd_D_zero_has_root (alpha beta delta t : F) (ha : alpha ≠ 0)
    (hD : ((delta+beta)/alpha)*t-(beta/alpha*t-1/alpha)=0) :
    let s := (delta+beta)/alpha
    let u := beta/alpha*t-1/alpha
    s^3-s*s^2+t*s-u=0 := by
  dsimp; grind

-- Characteristic two: θ²+θ=δ and y=b+θ.
theorem even_numerator (b0 b1 b2 : F) (h2 : (2:F)=0) :
    let s := b0+b1+b2
    let t := b0*b1+b1*b2+b2*b0
    let u := b0*b1*b2
    (b0+b1+1)*(b1+b2+1)*(b2+b0+1)=(s+1)^2+(s+1)*t+u := by
  dsimp
  grind

theorem even_denominator (b0 b1 b2 theta delta : F)
    (h2 : (2:F)=0) (hd : theta^2+theta=delta) :
    let s := b0+b1+b2
    let t := b0*b1+b1*b2+b2*b0
    let u := b0*b1*b2
    (theta+b0)*(theta+b1)*(theta+b2)=
      delta*(1+s)+u+theta*(delta+1+s+t) := by
  dsimp
  grind

theorem even_family (alpha beta delta t : F) (h2 : (2:F)=0) (hb : beta ≠ 0) :
    let s := 1+(1+alpha)/beta
    let c := alpha/beta
    let u := c*t+delta*(1+s+c)+c*(1+s)
    let D := (s+1)^2+(s+1)*t+u
    delta*(1+s)+u=alpha*D ∧ delta+1+s+t=beta*D ∧
      c^3+s*c^2+delta*(1+s+c)+c*(1+s)=(c^2+c+delta)/beta := by
  dsimp; grind

theorem even_no_root_family (xs : List F) (hn : xs.Nodup)
    (hc : ∀ x : F, x ∈ xs) (alpha beta delta : F) (h2 : (2:F)=0) (hb : beta ≠ 0)
    (hirr : ∀ c : F, c^2+c+delta ≠ 0) :
    ∃ t : F, ∀ x : F,
      let s := 1+(1+alpha)/beta
      let c := alpha/beta
      let u := c*t+delta*(1+s+c)+c*(1+s)
      x^3+s*x^2+t*x+u ≠ 0 := by
  let s := 1+(1+alpha)/beta
  let c := alpha/beta
  let d := delta*(1+s+c)+c*(1+s)
  have h0 : c^3+s*c^2+d ≠ 0 := by
    have he := hirr c
    have hEq : c^3+s*c^2+d=(c^2+c+delta)/beta := by
      dsimp [c,s,d]; grind
    rw [hEq]
    grind
  obtain ⟨t, ht⟩ := affine_family_no_root xs hn hc
    (fun x => x^3+s*x^2+d) (fun x => x+c) c (by grind) (by
      intro x hx
      have : x=c := by grind
      subst x; exact h0)
  refine ⟨t, fun x hx => ht x ?_⟩
  change x^3+s*x^2+t*x+(c*t+delta*(1+s+c)+c*(1+s))=0 at hx
  grind

theorem even_D_zero_has_root (s t u : F) (h2 : (2:F)=0)
    (hD : (s+1)^2+(s+1)*t+u=0) :
    (s+1)^3+s*(s+1)^2+t*(s+1)+u=0 := by grind

#print axioms affine_family_no_root
#print axioms trace_plane_coeff
#print axioms ground_cubic_no_root
#print axioms pair_sum_product
#print axioms odd_denominator
#print axioms odd_family
#print axioms odd_no_root_family
#print axioms odd_D_zero_has_root
#print axioms even_numerator
#print axioms even_denominator
#print axioms even_family
#print axioms even_no_root_family
#print axioms even_D_zero_has_root
end Sniper47Sparse
