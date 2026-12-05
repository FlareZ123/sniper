import Std

/-! Finite algebraic part of the proof of Desai's Question 17.4.
All identities and bounds below are universal over rational inputs.  The
real-rootedness and limiting/integral arguments are separate analytic proof
obligations, proved in the accompanying manuscript, not assumed discharged
by this file. -/
namespace DesaiParity

def factor (p s : Rat) : Rat := 1 - (1+s)*p
def var (p : Rat) : Rat := p*(1-p)
def envelope (p s : Rat) : Rat := 1-2*(1+s)*var p

theorem factor_square (p s : Rat) (hs : 0 ≤ s) (hs' : s ≤ 1) :
    factor p s ^ 2 ≤ envelope p s := by
  have h1 : 0 ≤ 1+s := by grind
  have h2 : 0 ≤ 1-s := by grind
  have h3 := Rat.mul_nonneg (Rat.mul_nonneg (by
    by_cases h : 0 ≤ p
    · exact Rat.mul_nonneg h h
    · have h' : 0 ≤ -p := by grind
      have hh := Rat.mul_nonneg h' h'
      grind) h1) h2
  have he : envelope p s - factor p s ^ 2 = p*p*(1+s)*(1-s) := by
    unfold envelope factor var
    grind
  grind

theorem factor_square_nonneg (p s : Rat) : 0 ≤ factor p s ^ 2 := by
  by_cases h : 0 ≤ factor p s
  · exact Rat.pow_nonneg h
  · have h' : 0 ≤ -(factor p s) := by grind
    have hh := Rat.pow_nonneg (n:=2) h'
    grind

theorem envelope_nonneg (p s : Rat) (hs : 0 ≤ s) (hs' : s ≤ 1) :
    0 ≤ envelope p s := Rat.le_trans (factor_square_nonneg p s) (factor_square p s hs hs')

theorem var_nonneg (p : Rat) (h0 : 0 ≤ p) (h1 : p ≤ 1) : 0 ≤ var p :=
  Rat.mul_nonneg h0 (by grind)

theorem var_quarter (p : Rat) : 4*var p ≤ 1 := by
  have h : 0 ≤ (2*p-1)^2 := by
    by_cases h : 0 ≤ 2*p-1
    · exact Rat.pow_nonneg h
    · have h' : 0 ≤ -(2*p-1) := by grind
      have hh := Rat.pow_nonneg (n:=2) h'
      grind
  have he : 1-4*var p = (2*p-1)^2 := by unfold var; grind
  apply (Rat.le_iff_sub_nonneg _ _).mpr
  rw [he]
  exact h

theorem envelope_le_one (p s : Rat) (h0 : 0 ≤ p) (h1 : p ≤ 1) (hs : 0 ≤ s) :
    envelope p s ≤ 1 := by
  have h := Rat.mul_nonneg (Rat.mul_nonneg (show (0:Rat) ≤ 2 by decide) (show 0 ≤ 1+s by grind)) (var_nonneg p h0 h1)
  unfold envelope
  grind

def kernel (ps : List Rat) (s : Rat) : Rat := (ps.map (fun p => factor p s)).prod
def bound (ps : List Rat) (s : Rat) : Rat := (ps.map (fun p => envelope p s)).prod

theorem bound_nonneg (ps : List Rat) (s : Rat) (hs : 0 ≤ s) (hs' : s ≤ 1) :
    0 ≤ bound ps s := by
  induction ps with
  | nil => simp [bound]; decide
  | cons p ps ih =>
    simp only [bound,List.map_cons,List.prod_cons] at *
    exact Rat.mul_nonneg (envelope_nonneg p s hs hs') ih

/-- The factor-square inequality multiplies, with no assumption that the
signed factors or their product are positive.  In the analytic proof,
1-u <= exp(-u) then gives the exponential variance bound. -/
theorem kernel_square_bound (ps : List Rat) (s : Rat) (hs : 0 ≤ s) (hs' : s ≤ 1) :
    kernel ps s ^ 2 ≤ bound ps s := by
  induction ps with
  | nil => simp [kernel,bound]; decide
  | cons p ps ih =>
    change (factor p s * kernel ps s)^2 ≤ envelope p s * bound ps s
    have hprod : (factor p s * kernel ps s)^2 = factor p s^2 * kernel ps s^2 := by grind
    rw [hprod]
    exact Rat.le_trans (Rat.mul_le_mul_of_nonneg_left ih (factor_square_nonneg p s))
      (Rat.mul_le_mul_of_nonneg_right (factor_square p s hs hs') (bound_nonneg ps s hs hs'))

/-- Product of numbers in [0,1] and its elementary first-order lower bound. -/
theorem product_union_bound (qs : List Rat) (hq : ∀ q ∈ qs, 0 ≤ q ∧ q ≤ 1) :
    0 ≤ (qs.map (fun q => 1-q)).prod ∧
    (qs.map (fun q => 1-q)).prod ≤ 1 ∧
    1-qs.sum ≤ (qs.map (fun q => 1-q)).prod := by
  induction qs with
  | nil => simp; decide +kernel
  | cons q qs ih =>
    have hp := hq q (by simp)
    obtain ⟨hl,hu,hlo⟩ := ih (fun q h => hq q (by simp [h]))
    simp only [List.map_cons,List.prod_cons,List.sum_cons]
    have hqn : 0 ≤ 1-q := by grind
    have hqu : 1-q ≤ 1 := by grind
    have hn := Rat.mul_nonneg hqn hl
    have hm := Rat.mul_le_mul_of_nonneg_left hu hqn
    have he := Rat.mul_nonneg hp.1 (show 0 ≤ 1-(qs.map (fun q => 1-q)).prod by grind)
    have hpoly : (1-q)*(qs.map (fun q => 1-q)).prod =
        (qs.map (fun q => 1-q)).prod - q + q*(1-(qs.map (fun q => 1-q)).prod) := by grind
    constructor
    · exact hn
    constructor <;> grind

/-- Signed Taylor remainder when the Bernoulli odds are at most one:
0 <= product(1-s*q)-1+s*sum q <= s*sum q for every 0 <= s <= 1.
This is the positive sparse-window integral, not an absolute-value guess. -/
theorem sparse_remainder (qs : List Rat) (s : Rat) (hs : 0 ≤ s) (hs' : s ≤ 1)
    (hq : ∀ q ∈ qs, 0 ≤ q ∧ q ≤ 1) :
    0 ≤ (qs.map (fun q => 1-s*q)).prod-1+s*qs.sum ∧
    (qs.map (fun q => 1-s*q)).prod-1+s*qs.sum ≤ s*qs.sum := by
  have hsums : ((qs.map (fun q => s*q)).sum) = s*qs.sum := by
    induction qs with
    | nil => simp
    | cons q qs ih => simp only [List.map_cons,List.sum_cons]; rw [ih (fun q h => hq q (by simp [h]))]; grind
  have hq' : ∀ z ∈ qs.map (fun q => s*q), 0 ≤ z ∧ z ≤ 1 := by
    intro z hz
    obtain ⟨q,hqmem,rfl⟩ := List.mem_map.mp hz
    have hp := hq q hqmem
    exact ⟨Rat.mul_nonneg hs hp.1, Rat.le_trans (Rat.mul_le_mul_of_nonneg_left hp.2 hs) (by grind)⟩
  obtain ⟨_,hu,hl⟩ := product_union_bound _ hq'
  simp only [List.map_map,Function.comp_def,hsums] at hu hl
  constructor <;> grind

/-- Denominator-cleared coefficient of P2 in Theorem 1.9 after cancelling
(m-1). This is the exact oscillation weight, including both private lists. -/
theorem weight_numerator (k m : Rat) :
    m*m*(m+1) + 2*(k-m)*(k-m-1)*m + 2*(k-m)*(m+k)*(m+1)
      = m*m*(m+1) + k*(k-m)*(4*m+2) := by grind

/-- Denominator-cleared partial-fraction identity for the leading weight. -/
theorem partial_numerator (m : Rat) :
    (m+1)*(m+2) + 2*m*(m+2) - 3*m*(m+1) = 4*m+2 := by grind

/-- The positive integral kernel s*h(s)=(1-s)(3s+1). -/
theorem kernel_identity (s : Rat) : 1+2*s-3*s*s = (1-s)*(3*s+1) := by grind

theorem kernel_nonneg (s : Rat) (hs : 0 ≤ s) (hs' : s ≤ 1) :
    0 ≤ 1+2*s-3*s*s := by
  rw [kernel_identity]
  exact Rat.mul_nonneg (by grind) (by grind)

/-- At m=2 the leading numerator divided by m(m+1)(m+2)=24 is 5/12. -/
theorem w_two : (4*(2:Rat)+2)/(2*(2+1)*(2+2)) = (5:Rat)/12 := by decide +kernel

#print axioms factor_square
#print axioms kernel_square_bound
#print axioms sparse_remainder
#print axioms weight_numerator
#print axioms kernel_nonneg
end DesaiParity
