import Std
open Lean.Grind

namespace Review88

-- All sums are over explicit finite lists.  The polynomial is represented
-- by its coefficient function and a specified degree bound.
def weighted {K : Type} [Field K] (xs : List (K × K)) (f : K → K) : K :=
  match xs with
  | [] => 0
  | (x,w)::ys => w*f x + weighted ys f

def moment {K : Type} [Field K] (xs : List (K × K)) (j : Nat) : K :=
  weighted xs (fun x => x^j)

def poly {K : Type} [Field K] (q : Nat → K) (x : K) : Nat → K
  | 0 => 0
  | n+1 => poly q x n + q n*x^n

def dotMom {K : Type} [Field K] (q : Nat → K) (xs : List (K × K)) (j : Nat) : Nat → K
  | 0 => 0
  | n+1 => dotMom q xs j n + q n*moment xs (j+n)

section
variable {K : Type} [Field K]

theorem weighted_zero (xs : List (K × K)) (f : K → K)
    (hf : ∀ a ∈ xs, f a.1 = 0) : weighted xs f = 0 := by
  induction xs with
  | nil => rfl
  | cons a xs ih =>
    rcases a with ⟨x,w⟩
    have hx := hf (x,w) (by simp)
    have ht := ih (fun b hb => hf b (by simp [hb]))
    simp [weighted, hx, ht]
    grind

theorem weighted_add (xs : List (K × K)) (f g : K → K) :
    weighted xs (fun x => f x + g x) = weighted xs f + weighted xs g := by
  induction xs with
  | nil => simp [weighted]; grind
  | cons a xs ih => rcases a with ⟨x,w⟩; simp [weighted, ih]; grind

theorem weighted_scale (xs : List (K × K)) (f : K → K) (a : K) :
    weighted xs (fun x => a * f x) = a * weighted xs f := by
  induction xs with
  | nil => simp [weighted]; grind
  | cons b xs ih => rcases b with ⟨x,w⟩; simp [weighted, ih]; grind

theorem weighted_congr (xs : List (K × K)) (f g : K → K)
    (hf : ∀ x, f x = g x) : weighted xs f = weighted xs g := by
  induction xs with
  | nil => rfl
  | cons a xs ih => rcases a with ⟨x,w⟩; simp [weighted, hf, ih]

theorem convolution (q : Nat → K) (xs : List (K × K)) (j n : Nat) :
    weighted xs (fun x => x^j * poly q x n) = dotMom q xs j n := by
  induction n with
  | zero =>
    apply weighted_zero
    intro a ha
    simp [poly]; grind
  | succ n ih =>
    have h : ∀ x : K, x^j * poly q x (n+1) =
        x^j * poly q x n + q n * x^(j+n) := by
      intro x
      simp [poly, Semiring.pow_add]
      grind
    rw [weighted_congr xs _ _ h, weighted_add, ih, weighted_scale]
    rfl

-- A central point mass in a moment window isolates a coefficient.
theorem dot_single (q : Nat → K) (xs : List (K × K)) (j n c : Nat) (M : K)
    (hm : ∀ i, j ≤ i → i < j+n → moment xs i = if i=c then M else 0) :
    dotMom q xs j n = if j ≤ c ∧ c < j+n then q (c-j)*M else 0 := by
  induction n with
  | zero => simp [dotMom]; omega
  | succ n ih =>
    rw [dotMom, ih (fun i hi hj => hm i hi (by omega)), hm (j+n) (by omega) (by omega)]
    by_cases h : j+n=c
    · have h₁ : ¬ (j ≤ c ∧ c < j+n) := by omega
      have h₂ : j ≤ c ∧ c < j+(n+1) := by omega
      have h₃ : c-j=n := by omega
      simp [h, h₂, h₃]; grind
    · by_cases h₁ : j ≤ c ∧ c < j+n
      · have h₂ : j ≤ c ∧ c < j+(n+1) := by omega
        simp [h,h₁,h₂]; grind
      · have h₂ : ¬ (j ≤ c ∧ c < j+(n+1)) := by omega
        simp [h,h₁,h₂]; grind

-- If a polynomial of degree < h vanishes on the other nodes, then the
-- central coefficient identities imply that its distinguished weight is M/h.
-- No claim of formal construction of the annihilator polynomial is made here.
theorem coefficient_isolation (q : Nat → K) (xs : List (K × K))
    (a w M : K) (h c : Nat) (hc : h ≤ c+1)
    (ha : a^c=1) (hq : poly q a h ≠ 0)
    (hz : ∀ e ∈ xs, poly q e.1 h=0)
    (hm : ∀ i, c+1-h ≤ i → i < c+h →
        moment ((a,w)::xs) i = if i=c then M else 0) :
    M = OfNat.ofNat (α := K) h*w := by
  have coeff : ∀ j, j<h → q j*M = w*a^(c-j)*poly q a h := by
    intro j hj
    have hjc : j≤c := by omega
    have H := convolution q ((a,w)::xs) (c-j) h
    rw [dot_single q ((a,w)::xs) (c-j) h c M (fun i hi hi' => hm i (by omega) (by omega))] at H
    have hinside : c-j ≤ c ∧ c < c-j+h := by omega
    have hidx : c-(c-j)=j := by omega
    rw [ite_eq_left hinside, hidx] at H
    have htail : weighted xs (fun x => x^(c-j)*poly q x h)=0 := by
      apply weighted_zero
      intro e he
      rw [hz e he]; grind
    simp [weighted, htail] at H
    grind
  have term : ∀ j, j<h → M*(q j*a^j) = w*poly q a h := by
    intro j hj
    have H := coeff j hj
    have hp : a^(c-j)*a^j=1 := by
      rw [← Semiring.pow_add]
      have : c-j+j=c := by omega
      rw [this, ha]
    grind
  have sumEq : ∀ n, n≤h → M*poly q a n = OfNat.ofNat (α := K) n*w*poly q a h := by
    intro n
    induction n with
    | zero => intro hn; simp [poly]; grind
    | succ n ih =>
      intro hn
      have H := ih (by omega)
      have T := term n (by omega)
      rw [poly, Semiring.ofNat_succ]
      grind
  have H := sumEq h (by omega)
  grind

-- A single annihilating polynomial for the full support yields a zero
-- middle coefficient whenever its shifted exponents lie in the window.
theorem zero_middle_coefficient (q : Nat → K) (xs : List (K × K))
    (M : K) (n h c j : Nat) (hc : j≤c) (hj : j<n)
    (hl : c+1-h≤c-j) (hr : c-j+n≤c+h)
    (hM : M≠0) (hz : ∀ e ∈ xs, poly q e.1 n=0)
    (hm : ∀ i, c+1-h ≤ i → i < c+h →
        moment xs i = if i=c then M else 0) : q j=0 := by
  have H := convolution q xs (c-j) n
  rw [dot_single q xs (c-j) n c M (fun i hi hi' => hm i (by omega) (by omega))] at H
  have hinside : c-j ≤ c ∧ c < c-j+n := by omega
  have hidx : c-(c-j)=j := by omega
  rw [ite_eq_left hinside,hidx] at H
  have Z : weighted xs (fun x => x^(c-j)*poly q x n)=0 := by
    apply weighted_zero
    intro e he
    rw [hz e he]; grind
  grind

end

-- Deficit mass arithmetic, independent of the field.
theorem deficit_mass (t h b : Int) :
    (t-1)*(b-h)-b*(b-1) = h+(b*(t-b)-h*t) := by grind

-- The degree-14 polynomial is evaluated literally, not by an external oracle.
def coeff19 : List Nat := [11,0,8,0,15,0,17,0,16,0,8,0,17,0,4]
def eval19 (x : Nat) : List Nat → Nat
  | [] => 0
  | a::as => (a+x*eval19 x as)%19

theorem witness19_all : ∀ x : Fin 19, x.val ≠ 0 →
    eval19 x.val coeff19 = 0 ∨ eval19 x.val coeff19 = 1 := by decide

theorem witness19_both : eval19 1 coeff19=1 ∧ eval19 2 coeff19=0 := by decide

theorem witness19_degree : coeff19.length=15 ∧ coeff19.getLast?=some 4 := by decide

theorem witness19_ratio : 3*18 < 4*14 ∧ 14*14 < 11*18 := by decide

#print axioms coefficient_isolation
#print axioms zero_middle_coefficient
#print axioms deficit_mass
#print axioms witness19_all
#print axioms witness19_both
#print axioms witness19_degree
#print axioms witness19_ratio
end Review88
