import Std

namespace OverlapPeel77

-- Elementary pair transfer: the quadratic constant increases, linear and
-- leading coefficients stay fixed. Rational roots are the actual domain.
theorem pair_transfer (x y d : Rat) (hd : 0 ≤ d) (h : y ≤ x - d) :
    x*y ≤ (x-d)*(y+d) := by
  have h' : 0 ≤ x-y-d := by grind
  have hm : 0 ≤ d*(x-y-d) := Rat.mul_nonneg hd h'
  grind

theorem pair_sum (x y d : Rat) : (x-d)+(y+d) = x+y := by grind

-- Multiplying two nonnegative coefficient arrays by a common nonnegative
-- coefficient preserves a termwise lower bound; used in product comparison.
theorem mul_preserve (a b c : Rat) (hab : a ≤ b) (hc : 0 ≤ c) : a*c ≤ b*c := by
  exact Rat.mul_le_mul_of_nonneg_right hab hc

-- If the retained residue mass at the top endpoint is strictly below one,
-- a nonnegative original top coordinate suffices (it need not be >= 1).
theorem top_residue_int (n : Int) (h : -1 < n) : 0 ≤ n := by omega

-- Residual exponent bound in the quarter-deficit complement.
theorem half_exponent (q z i j k e l b : Nat)
    (hq : q = z+i+j) (hk : k ≤ j) (hb : k ≤ b) (hl : l ≤ i)
    (hi : 4*i ≤ 4*z+k) (he : e + k + 2*l = q+z+b) :
    q ≤ 2*e := by omega

-- Analytic common-factor mass estimates use n=k+l <= q-z.
theorem quotient_degree (q z i j k l : Nat)
    (hq : q=z+i+j) (hk:k≤j) (hl:l≤i) : k+l+z≤q := by omega

end OverlapPeel77

namespace RootMajorization77

abbrev Coeffs := Nat → Rat

def Nonneg (p : Coeffs) : Prop := ∀ n, 0 ≤ p n
def CoeffLE (p q : Coeffs) : Prop := ∀ n, p n ≤ q n

def linear (a : Rat) (p : Coeffs) : Coeffs
  | 0 => a * p 0
  | n+1 => a * p (n+1) + p n

def one : Coeffs
  | 0 => 1
  | _+1 => 0

def poly : List Rat → Coeffs
  | [] => one
  | a::r => linear a (poly r)

def gapSum : List (Rat × Rat) → Rat
  | [] => 0
  | (v,q)::r => (v-q)+gapSum r

theorem linear_nonneg (a : Rat) (p : Coeffs) (ha : 0 ≤ a) (hp : Nonneg p) :
    Nonneg (linear a p) := by
  intro n
  cases n with
  | zero => exact Rat.mul_nonneg ha (hp 0)
  | succ n =>
    change 0 ≤ a*p (n+1)+p n
    have h := Rat.mul_nonneg ha (hp (n+1))
    have h' := hp n
    grind

theorem poly_nonneg (r : List Rat) (h : ∀ a ∈ r, 0 ≤ a) : Nonneg (poly r) := by
  induction r with
  | nil =>
    intro n
    cases n with
    | zero => change 0 ≤ (1 : Rat); decide
    | succ n => change 0 ≤ (0 : Rat); decide
  | cons a r ih =>
    exact linear_nonneg a (poly r) (h a (by simp))
      (ih (fun b hb => h b (by simp [hb])))

theorem linear_mono (a : Rat) (p q : Coeffs) (ha : 0 ≤ a) (h : CoeffLE p q) :
    CoeffLE (linear a p) (linear a q) := by
  intro n
  cases n with
  | zero => exact Rat.mul_le_mul_of_nonneg_left (h 0) ha
  | succ n =>
    change a*p (n+1)+p n ≤ a*q (n+1)+q n
    have h1 := Rat.mul_le_mul_of_nonneg_left (h (n+1)) ha
    have h2 := h n
    grind

theorem linear_comm (a b : Rat) (p : Coeffs) : linear a (linear b p) = linear b (linear a p) := by
  funext n
  cases n with
  | zero => simp [linear]; grind
  | succ n =>
    cases n with
    | zero => simp [linear]; grind
    | succ n => simp [linear]; grind

theorem pair_transfer_poly (x y d : Rat) (p : Coeffs)
    (hd : 0 ≤ d) (h : y ≤ x-d) (hp : Nonneg p) :
    CoeffLE (linear x (linear y p)) (linear (x-d) (linear (y+d) p)) := by
  have hxy := OverlapPeel77.pair_transfer x y d hd h
  intro n
  have hm := Rat.mul_le_mul_of_nonneg_right hxy (hp n)
  cases n with
  | zero => simp [linear]; grind
  | succ n =>
    cases n with
    | zero => simp [linear] at *; grind
    | succ n => simp [linear] at *; grind

theorem gapSum_nonneg (r : List (Rat × Rat))
    (h : ∀ a ∈ r, a.2 ≤ a.1) : 0 ≤ gapSum r := by
  induction r with
  | nil => decide
  | cons a r ih =>
    have h1 := h a (by simp)
    have h2 := ih (fun b hb => h b (by simp [hb]))
    rcases a with ⟨v,q⟩
    simp [gapSum] at *
    grind

-- All targets q are below the corresponding v, and all v are below x.
-- Concentrate their sum of gaps at x; transferring each gap back gives a
-- coefficientwise smaller product before the transfer, for arbitrary list size.
theorem effective_root (x : Rat) (r : List (Rat × Rat))
    (_hx : 0 ≤ x)
    (h : ∀ a ∈ r, 0 ≤ a.2 ∧ a.2 ≤ a.1 ∧ a.1 ≤ x) :
    CoeffLE (poly ((x+gapSum r)::r.map Prod.snd))
            (poly (x::r.map Prod.fst)) := by
  induction r with
  | nil => simp [gapSum, poly, CoeffLE]; intro n; grind
  | cons a r ih =>
    rcases a with ⟨v,q⟩
    have ha := h (v,q) (by simp)
    have hr : ∀ a ∈ r, 0 ≤ a.2 ∧ a.2 ≤ a.1 ∧ a.1 ≤ x :=
      fun b hb => h b (by simp [hb])
    have hd : 0 ≤ v-q := by grind
    have hg : 0 ≤ gapSum r := gapSum_nonneg r (fun b hb => (hr b hb).2.1)
    have hp : Nonneg (poly (r.map Prod.snd)) := by
      apply poly_nonneg
      intro b hb
      simp only [List.mem_map] at hb
      obtain ⟨a,ha',rfl⟩ := hb
      exact (hr a ha').1
    let c := x + ((v-q)+gapSum r)
    have hc : c-(v-q)=x+gapSum r := by dsimp [c]; grind
    have hv : q+(v-q)=v := by grind
    have hq : q ≤ c-(v-q) := by rw [hc]; grind
    have h1 := pair_transfer_poly c q (v-q) (poly (r.map Prod.snd)) hd hq hp
    rw [hc,hv,linear_comm (x+gapSum r) v] at h1
    have h2 := linear_mono v _ _ (by grind : 0 ≤ v) (ih hr)
    simp only [poly] at h2
    rw [linear_comm v x] at h2
    intro n
    have ht1 := h1 n
    have ht2 := h2 n
    change linear c (linear q (poly (r.map Prod.snd))) n ≤
      linear x (linear v (poly (r.map Prod.fst))) n
    grind

end RootMajorization77

#print axioms RootMajorization77.effective_root
#print axioms OverlapPeel77.top_residue_int
#print axioms OverlapPeel77.half_exponent
