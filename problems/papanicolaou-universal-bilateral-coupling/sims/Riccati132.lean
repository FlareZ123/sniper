import Lean
namespace Riccati132

-- A differential monomial in the Laurent potential V.
inductive Monomial where
  | atom : Monomial
  | deriv : Monomial → Monomial
  | mul : Monomial → Monomial → Monomial
  deriving Repr

def atoms : Monomial → Nat
  | .atom => 1
  | .deriv t => atoms t
  | .mul l r => atoms l + atoms r

def derivs : Monomial → Nat
  | .atom => 0
  | .deriv t => derivs t + 1
  | .mul l r => derivs l + derivs r

def weight : Monomial → Nat
  | .atom => 1
  | .deriv t => weight t + 1
  | .mul l r => weight l + weight r + 1

theorem atoms_pos (t : Monomial) : 0 < atoms t := by
  induction t with
  | atom => decide
  | deriv t ih => exact ih
  | mul l r ihl ihr => simp [atoms]; omega

theorem weight_identity (t : Monomial) : weight t + 1 = 2*atoms t + derivs t := by
  induction t with
  | atom => decide
  | deriv t ih => simp [weight,atoms,derivs]; omega
  | mul l r ihl ihr => simp [weight,atoms,derivs]; omega

-- If zero Fourier frequency needs at least L potential factors,
-- then all earlier formal coefficients have zero constant term.
theorem no_early_return (t : Monomial) (L : Nat) (hw : weight t + 1 < 2*L) : atoms t < L := by
  have h := weight_identity t
  omega

-- At the first possible return the monomial is derivative free.
theorem first_return_derivative_free (t : Monomial) (L : Nat)
    (hw : weight t+1 ≤ 2*L) (ha : L ≤ atoms t) :
    atoms t=L ∧ derivs t=0 ∧ weight t+1=2*L := by
  have h := weight_identity t
  omega

inductive Pure : Monomial → Prop where
  | atom : Pure .atom
  | mul {l r : Monomial} : Pure l → Pure r → Pure (.mul l r)

theorem zero_derivs_pure (t : Monomial) (h : derivs t=0) : Pure t := by
  induction t with
  | atom => exact .atom
  | deriv t ih => simp [derivs] at h
  | mul l r ihl ihr =>
    simp [derivs] at h
    exact .mul (ihl (by omega)) (ihr (by omega))

-- A full binary product tree of L atoms has L-1 product operations.
def products : Monomial → Nat
  | .atom => 0
  | .deriv t => products t
  | .mul l r => products l + products r + 1

theorem products_count (t : Monomial) : products t+1=atoms t := by
  induction t with
  | atom => decide
  | deriv t ih => exact ih
  | mul l r ihl ihr => simp [products,atoms]; omega

-- Coprime shifts: every nonempty returning word contains at least p+q letters.
theorem primitive_counts (a b p q : Nat) (hp : 0<p) (hq : 0<q)
    (hc : p.Coprime q) (hapos : 0<a+b) (he : a*p=b*q) :
    p+q ≤ a+b ∧ (a+b=p+q → a=q ∧ b=p) := by
  have ha : q ∣ a := (hc.symm.dvd_of_dvd_mul_right (show q ∣ a*p by rw [he]; exact Nat.dvd_mul_left q b))
  have hb : p ∣ b := (hc.dvd_of_dvd_mul_right (show p ∣ b*q by rw [←he]; exact Nat.dvd_mul_left p a))
  obtain ⟨r, hr⟩ := ha
  obtain ⟨s, hs⟩ := hb
  have hapos' : 0<a := by
    by_cases h : a=0
    · have hh : b*q=0 := by simp [←he,h]
      have hb0 := (Nat.mul_eq_zero.mp hh).resolve_right (by omega)
      omega
    · omega
  have hbpos' : 0<b := by
    by_cases h : b=0
    · have hh : a*p=0 := by simp [he,h]
      have ha0 := (Nat.mul_eq_zero.mp hh).resolve_right (by omega)
      omega
    · omega
  have hrp : 0<r := by
    by_cases h : r=0
    · simp [h] at hr; omega
    · omega
  have hsp : 0<s := by
    by_cases h : s=0
    · simp [h] at hs; omega
    · omega
  have h1 := Nat.mul_le_mul_left q (show 1≤r by omega)
  have h2 := Nat.mul_le_mul_left p (show 1≤s by omega)
  simp at h1 h2
  constructor
  · omega
  · intro hsize; omega

-- Uniform norm error comparison after subtracting the finite ansatz.
theorem error_comparison (e a z : Rat) (he : 0≤e) (_ha : 0≤a)
    (hz : z≤1/2) (herr : e≤z*e+a) : e≤2*a := by
  have h := Rat.mul_le_mul_of_nonneg_right hz he
  grind

-- If the approximation error is smaller than the leading term,
-- its modulus is strictly positive by the reverse triangle inequality.
theorem mean_nonzero (lead err actual : Rat) (hL : 0<lead)
    (herr : err≤lead/2) (hrev : lead-err≤actual) : 0<actual := by grind

#print axioms weight_identity
#print axioms no_early_return
#print axioms first_return_derivative_free
#print axioms zero_derivs_pure
#print axioms products_count
#print axioms primitive_counts
#print axioms error_comparison
#print axioms mean_nonzero
end Riccati132
