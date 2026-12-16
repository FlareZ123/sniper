import Std
open Lean.Grind
namespace R6Boundary94
set_option warningAsError true
set_option maxHeartbeats 0
set_option maxRecDepth 10000

/-- Integer homogenization of the interior of a univariate polynomial.
    Each term has positive exponent in both numerator and denominator. -/
def interior (D p q : Nat) (terms : List (Nat × Int)) : Int :=
  (terms.map fun (j,c) => c * (p:Int)^j * (q:Int)^(D-j)).sum

theorem dvd_pow_pos (p : Int) (j : Nat) (h : 0<j) : p ∣ p^j := by
  cases j with
  | zero => omega
  | succ j => rw [Int.pow_succ]; exact Int.dvd_mul_left _ _

theorem interior_divisible (D p q : Nat) (terms : List (Nat × Int))
    (h : ∀ t ∈ terms, 0<t.1 ∧ t.1<D) :
    (p:Int) ∣ interior D p q terms ∧ (q:Int) ∣ interior D p q terms := by
  induction terms with
  | nil => exact ⟨Int.dvd_zero _,Int.dvd_zero _⟩
  | cons t ts ih =>
    have ht := h t (by simp)
    have hh : ∀ t ∈ ts, 0<t.1 ∧ t.1<D := by
      intro a ha
      exact h a (by simp [ha])
    have hs := ih hh
    unfold interior at *
    simp only [List.map_cons,List.sum_cons]
    constructor
    . exact Int.dvd_add (Int.dvd_mul_of_dvd_left (Int.dvd_mul_of_dvd_right (dvd_pow_pos _ _ ht.1))) hs.1
    . exact Int.dvd_add (Int.dvd_mul_of_dvd_right (dvd_pow_pos _ _ (by omega))) hs.2

/-- A rational root of an integer polynomial with both endpoint coefficients
    -1, after clearing denominators in lowest terms, must have numerator and
    denominator equal to one. The list allows repeated interior exponents. -/
theorem monic_unit_rational_root (D p q : Nat) (terms : List (Nat × Int))
    (hD : 0<D) (hcop : p.Coprime q)
    (h : ∀ t ∈ terms, 0<t.1 ∧ t.1<D)
    (hz : -(p:Int)^D-(q:Int)^D+interior D p q terms=0) : p=1 ∧ q=1 := by
  have hd := interior_divisible D p q terms h
  have hp := dvd_pow_pos (p:Int) D hD
  have hq := dvd_pow_pos (q:Int) D hD
  have hv : (p:Int)^D+(q:Int)^D=interior D p q terms := by omega
  have hpq : (p:Int) ∣ (q:Int)^D := by
    have he : (q:Int)^D=interior D p q terms-(p:Int)^D := by omega
    rw [he]
    exact Int.dvd_sub hd.1 hp
  have hqp : (q:Int) ∣ (p:Int)^D := by
    have he : (p:Int)^D=interior D p q terms-(q:Int)^D := by omega
    rw [he]
    exact Int.dvd_sub hd.2 hq
  rw [← Int.natCast_pow,Int.natCast_dvd_natCast] at hpq hqp
  exact ⟨(hcop.pow_right D).eq_one_of_dvd hpq,(hcop.symm.pow_right D).eq_one_of_dvd hqp⟩

/-- Clearing a common rational parameter in the boundary polynomial
    creates exponent a*i+b*(N-j). These endpoints are unique. -/
theorem boundary_exponents (M N a b i j : Nat)
    (ha : 0<a) (hb : 0<b) (hi : i≤M) (hj : j≤N) :
    (a*i+b*(N-j)=0 ↔ i=0 ∧ j=N) ∧
    (a*i+b*(N-j)=a*M+b*N ↔ i=M ∧ j=0) := by
  constructor
  . constructor
    . intro he
      have hz1 : a*i=0 := by omega
      have hz2 : b*(N-j)=0 := by omega
      have hi0 : i=0 := by
        rcases Nat.mul_eq_zero.mp hz1 with h | h <;> omega
      have hj0 : N-j=0 := by
        rcases Nat.mul_eq_zero.mp hz2 with h | h <;> omega
      omega
    . rintro ⟨rfl,rfl⟩
      simp
  . constructor
    . intro he
      have hsum : a*i+b*(N-j)+a*(M-i)+b*j=a*M+b*N := by
        have hm : i+(M-i)=M := by omega
        have hn : (N-j)+j=N := by omega
        grind
      have hz1 : a*(M-i)=0 := by omega
      have hz2 : b*j=0 := by omega
      have hi0 : M-i=0 := by
        rcases Nat.mul_eq_zero.mp hz1 with h | h <;> omega
      have hj0 : j=0 := by
        rcases Nat.mul_eq_zero.mp hz2 with h | h <;> omega
      omega
    . rintro ⟨rfl,rfl⟩
      simp

/-- The coefficient of the integration-by-parts derivative after the two
    linear factors have been separated. In the analytic proof, H0 and H1
    are the zeroth and first moments of the common product. -/
theorem moment_derivative {K : Type u} [CommRing K] (a b m n H0 H1 : K) :
    m*(1-a)*(b*H0+(1-b)*H1)+n*(1-b)*(a*H0+(1-a)*H1) =
      (m*(1-a)*b+n*(1-b)*a)*H0+(m+n)*(1-a)*(1-b)*H1 := by grind

/-- The moment sign of the derivative along the path follows from this
    identity; the inequality/strict integral positivity is analytic. -/
theorem root_derivative_moment {K : Type u} [CommRing K] (r s I0 I1 : K)
    (h : I1-r*I0=0) : I1-s*I0=(r-s)*I0 := by grind

#print axioms dvd_pow_pos
#print axioms interior_divisible
#print axioms monic_unit_rational_root
#print axioms boundary_exponents
#print axioms moment_derivative
#print axioms root_derivative_moment
end R6Boundary94
