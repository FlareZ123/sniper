import Std

/-! A72: algebraic peel, apolar coefficient bridge, mandatory-multiplicity
and Wronskian degree inequalities. No Mathlib or external axioms. -/
namespace RankTwo72

-- The coefficient of z in a product in R[z]/(z²), and its constant coefficient.
structure Dual (R : Type) where
  c0 : R
  c1 : R

def dualMul {R : Type} [Mul R] [Add R] (a b : Dual R) : Dual R :=
  ⟨a.c0 * b.c0, a.c1 * b.c0 + a.c0 * b.c1⟩

-- A generic commutative-semiring identity (laws are explicit hypotheses,
-- not axioms). If (a+c*z)h is constant, then its constant is divisible
-- by a² after multiplying by c. In a field algebra c≠0 is invertible.
theorem dual_peel {R : Type} [Mul R] [Add R] [Zero R]
    (ma : ∀ a b c : R, (a*b)*c = a*(b*c))
    (mc : ∀ a b : R, a*b = b*a)
    (md : ∀ a b c : R, a*(b+c) = a*b+a*c)
    (mz : ∀ a : R, a*0 = 0)
    (a c h0 h1 : R)
    (hz : (dualMul ⟨a,c⟩ ⟨h0,h1⟩).c1 = 0) :
    c * (dualMul ⟨a,c⟩ ⟨h0,h1⟩).c0 + (a*a)*h1 = 0 := by
  change c*h0 + a*h1 = 0 at hz
  change c*(a*h0) + (a*a)*h1 = 0
  calc
    c*(a*h0) + (a*a)*h1 = a*(c*h0 + a*h1) := by
      rw [md, ← ma c a h0, mc c a, ma a c h0, ma a a h1]
    _ = 0 := by rw [hz, mz]

-- The exact coefficient weight for a monomial X^p Y^q evaluated on
-- a list of p+q distinct column vectors. This recurrence counts each
-- assignment to the two factors, before the p! q! orderings.
def ways : List (Int × Int) → Nat → Int
  | [], q => if q = 0 then 1 else 0
  | (u,v)::cs, q => u * ways cs q +
      (if q = 0 then 0 else v * ways cs (q-1))

def fac : Nat → Int
  | 0 => 1
  | n+1 => (Int.ofNat (n+1)) * fac n

-- Actual directional differentiation of a single monomial, evaluated
-- after one derivative per listed distinct column. Zero unless all
-- exponents have been consumed. This definition retains the exponent
-- factors and excludes repeated differentiation of a zero exponent.
def jet : List (Int × Int) → Nat → Nat → Int
  | [], p, q => if p = 0 ∧ q = 0 then 1 else 0
  | (u,v)::cs, p, q =>
      (if p = 0 then 0 else Int.ofNat p * u * jet cs (p-1) q) +
      (if q = 0 then 0 else Int.ofNat q * v * jet cs p (q-1))

theorem ways_over (cs : List (Int × Int)) (q : Nat)
    (h : cs.length < q) : ways cs q = 0 := by
  induction cs generalizing q with
  | nil => simp [ways]; omega
  | cons c cs ih =>
    rcases c with ⟨u,v⟩
    simp only [ways, List.length_cons] at *
    have hq : q ≠ 0 := by omega
    have h1 : cs.length < q := by omega
    have h2 : cs.length < q-1 := by omega
    rw [ite_eq_right hq, ih q h1, ih (q-1) h2]
    simp

-- The squarefree coefficient and the apolar derivative agree, with
-- the correct factorial weights, for every degree and every column list.
theorem jet_ways (cs : List (Int × Int)) (p q : Nat)
    (h : cs.length = p+q) : jet cs p q = fac p * fac q * ways cs q := by
  induction cs generalizing p q with
  | nil =>
    have hp : p = 0 := by simp at h; omega
    have hq : q = 0 := by simp at h; omega
    subst p; subst q; simp [jet, ways, fac]
  | cons c cs ih =>
    rcases c with ⟨u,v⟩
    cases p with
    | zero =>
      cases q with
      | zero => simp at h
      | succ q =>
        have hl : cs.length = q := by simp at h; omega
        have ho : ways cs (q+1) = 0 := ways_over cs (q+1) (by omega)
        simp only [jet, ways, fac, Nat.succ_ne_zero, ite_false, ite_true,
          Nat.add_sub_cancel, Nat.zero_sub] at *
        rw [ih 0 q (by omega), ho]
        simp [fac]
        grind
    | succ p =>
      cases q with
      | zero =>
        have hl : cs.length = p := by simp at h; omega
        simp only [jet, ways, fac, Nat.succ_ne_zero, ite_false, ite_true,
          Nat.add_sub_cancel, Nat.zero_sub]
        rw [ih p 0 (by omega)]
        simp [fac]
        grind
      | succ q =>
        have hl : cs.length = p+q+1 := by simp at h; omega
        simp only [jet, ways, fac, Nat.succ_ne_zero, ite_false,
          Nat.add_sub_cancel]
        rw [ih p (q+1) (by omega), ih (p+1) q (by omega)]
        simp [fac]
        grind

-- Exact multiplicity budget for an arbitrary selected set of mandatory
-- directions. Integer formulation avoids saturating subtraction.
theorem mandatory_sum (ms : List Int) (h : Int) :
    (ms.map (fun m => m-h)).sum = ms.sum - (Int.ofNat ms.length)*h := by
  induction ms with
  | nil => simp
  | cons m ms ih =>
    simp [ih]
    grind

theorem mandatory_budget (ms : List Int) (d h : Int)
    (hs : ms.sum ≤ d+h) :
    (ms.map (fun m => m-h)).sum ≤ d-(Int.ofNat ms.length-1)*h := by
  rw [mandatory_sum]
  have he : d - (Int.ofNat ms.length - 1) * h =
      d + h - Int.ofNat ms.length * h := by grind
  rw [he]
  omega

-- The all-parameter Wronskian contradiction. The lower degree bound
-- comes from independent high-power columns and replacing one column
-- by their sum at every root of P. Coincident roots add their bounds.
theorem wronskian_contradiction (d q t R h degW : Int)
    (hq : q ≥ 2) (ht : t ≥ 1) (hh : h ≥ t-1)
    (hR : R ≤ d-(q-1)*h)
    (lo : q*(d-q+2)-R+d-t*(q-1) ≤ degW)
    (hi : degW ≤ q*(d-q+1)) : False := by
  have hm : 0 ≤ (q-1)*(h-(t-1)) := Int.mul_nonneg (by omega) (by omega)
  have he : (q-1)*(h-(t-1)) = (q-1)*h-(q-1)*(t-1) := by grind
  rw [he] at hm
  have hid : (q-1)*(t-1) = t*(q-1)-(q-1) := by grind
  rw [hid] at hm
  have hd : q*(d-q+2) = q*(d-q+1)+q := by grind
  rw [hd] at lo
  omega

-- A separate two-block gap lemma arithmetic certificate: a nonzero
-- Wronskian of low/high parts has degree strictly less than the sum
-- of forced nonzero-root multiplicities, even when roots coincide.
theorem binary_gap_contradiction (k m t P Q L H degW : Int)
    (hN : P+Q ≥ 2*k+m+t-1)
    (hL : L = k+m-P) (hH : H = k+m-Q)
    (lo : m-t ≤ degW) (hi : degW ≤ L+H-2) : False := by omega

-- Exact private-factor count and support budget used in the S6 proof.
theorem private_budget (k j i s delta r p t ell : Int)
    (hs : s = 2*(k+j)+i-delta) (hr : 2*r < delta)
    (hp : p ≥ delta-r) (ht : t ≤ p) (hr0 : r ≥ 0)
    (he : ell = k+j-r-2*p) :
    s ≥ 2*ell+i+2*p+t := by omega

theorem j2_low_k (k r p ell : Int) (hk : k ≤ 1)
    (hr : r = 0) (hp : p ≥ 2) (he : ell = k+2-r-2*p) : ell < 0 := by omega

#print axioms dual_peel
#print axioms ways_over
#print axioms jet_ways
#print axioms mandatory_sum
#print axioms mandatory_budget
#print axioms wronskian_contradiction
#print axioms binary_gap_contradiction
#print axioms private_budget
#print axioms j2_low_k
end RankTwo72
