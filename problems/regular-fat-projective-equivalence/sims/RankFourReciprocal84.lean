import Std

namespace RankFourReciprocal84
open Lean.Grind

private theorem pow_mul {F : Type} [CommSemiring F] (a : F) (m n : Nat) :
    a^(m*n) = (a^m)^n := by
  induction n with
  | zero => simp [Semiring.pow_zero]
  | succ n ih => rw [Nat.mul_succ, Semiring.pow_add, ih, Semiring.pow_succ]

-- The exact homogeneous reciprocal-coefficient identities, after scaling
-- the ratio variable so that the reciprocity multiplier is 1. Set q=n+1;
-- t=a/c, u=b/d, U=a^(q+1)/b^q, V=c^(q+1)/d^q, k=C23/C01.
-- hmin is C13=k C02, hmax is the definition of k, hsq from applying
-- inversion twice, hUV is the defining invariant ratio, and hcross
-- is C12=k C03 after clearing denominators and using hmax.
theorem reciprocal_invariant_ratio {F : Type} [Field F]
    (n : Nat) (t u U V k : F) (hu : u ≠ 0) (hU : U ≠ 0) (hV : V ≠ 0)
    (hne : U ≠ V)
    (hmin : t^n * u = k) (hmax : u^(n+2) = k) (hsq : k*k = 1)
    (hUV : U*u^(n+1) = V*t^(n+2))
    (hcross : V-1 = (u^(n+1)*u^(n+1))*(U-1)) :
    let rho := U/V
    rho^((n+1)*(n+1)) = rho ∧ rho^(n+1) ≠ rho ∧
      (rho^(n+1)-1)*V = rho^n-1 := by
  dsimp
  let rho : F := U/V
  have hrV : rho*V = U := by dsimp [rho]; grind
  have hrne : rho ≠ 0 := by intro h; rw [h, Semiring.zero_mul] at hrV; exact hU hrV.symm
  have hr1 : rho ≠ 1 := by intro h; rw [h, Semiring.one_mul] at hrV; exact hne hrV.symm
  have hup : u^(n+1) ≠ 0 := by intro h; exact hu (Field.of_pow_eq_zero u _ h)
  have ht : t^n = u^(n+1) := by
    have h : u^(n+1)*u = k := by rw [← Semiring.pow_succ u (n+1)]; exact hmax
    grind
  have ht2 : t^(n+2) = u^(n+1)*(t*t) := by
    rw [Semiring.pow_succ t (n+1), Semiring.pow_succ t n, ht]
    grind
  have hr : rho = t*t := by rw [ht2] at hUV; grind
  have hrn : rho^n = u^(n+1)*u^(n+1) := by rw [hr, CommSemiring.mul_pow, ht]
  have hnorm : rho^(n*(n+2)) = 1 := by
    rw [pow_mul, hrn, CommSemiring.mul_pow, ← pow_mul, Nat.mul_comm (n+1) (n+2), pow_mul, hmax]
    rw [← CommSemiring.mul_pow, hsq, Semiring.one_pow]
  have hdeg : (n+1)*(n+1) = n*(n+2)+1 := by grind
  have hfixed : rho^((n+1)*(n+1)) = rho := by rw [hdeg, Semiring.pow_succ, hnorm, Semiring.one_mul]
  have hc : V-1 = rho^n*(U-1) := by rwa [hrn]
  have hrq : rho^(n+1) = rho^n*rho := Semiring.pow_succ rho n
  have hout : rho^(n+1) ≠ rho := by
    intro h
    have he : rho^n = 1 := by grind
    rw [he, Semiring.one_mul] at hc
    grind
  have hform : (rho^(n+1)-1)*V = rho^n-1 := by grind
  exact ⟨hfixed,hout,hform⟩

-- The one-subfield-factor obstruction. Three reciprocal E-directions lie
-- in a 2-dimensional E-space, so their dependence becomes a nonzero
-- quadratic equation for x after multiplying by x(1+x).
theorem three_reciprocals {F : Type} [Field F]
    (x a b c : F) (hx : x ≠ 0) (hx1 : 1+x ≠ 0)
    (h : a+b/x+c/(1+x)=0) :
    a*x^2+(a+b+c)*x+b=0 := by grind

theorem nonzero_quadratic {F : Type} [Field F] (a b c : F)
    (h : a ≠ 0 ∨ b ≠ 0 ∨ c ≠ 0) : a ≠ 0 ∨ a+b+c ≠ 0 ∨ b ≠ 0 := by grind

-- The known scalar invariant recovery is unaffected by vanishing middle
-- minors; the product and shifted product determine the sum over any field.
theorem unordered_sum {F : Type} [CommRing F] (U V U' V' : F)
    (h1 : U*V=U'*V') (h2 : (U-1)*(V-1)=(U'-1)*(V'-1)) : U+V=U'+V' := by grind

-- In the nonzero-invariant case, the two inverse invariants have trace 1
-- in the quadratic field: s=r^q and r^q^2=r exchange r and s.
theorem inverse_invariants {F : Type} [Field F]
    (r s U V : F) (hrs : r ≠ s) (hUV : U=r*V)
    (h : (s-1)*U=s-r) :
    U⁻¹ = (s-1)/(s-r) ∧ V⁻¹ = r*(s-1)/(s-r) := by grind

theorem trace_pair {F : Type} [Field F] (r s : F) (h : r ≠ s) :
    (s-1)/(s-r)+(r-1)/(r-s)=1 ∧
    r*(s-1)/(s-r)+s*(r-1)/(r-s)=1 := by grind

private theorem div_pow {F : Type} [Field F] (a b : F) (n : Nat) :
    (a/b)^n = a^n/b^n := by
  rw [Field.div_eq_mul_inv, CommSemiring.mul_pow, ← Field.inv_pow, ← Field.div_eq_mul_inv]

-- If the roots of X^(q^2)+a X^q+b X lie in F_(q^4), reducing X^(q^4)=X
-- by the subspace-polynomial recurrence gives the two displayed identities.
-- q=n+1. The conclusion is the exact scalar-class invariant condition;
-- its inverse therefore has trace 1 over F_q.
theorem degree_four_invariant {F : Type} [Field F]
    (n : Nat) (a b : F) (ha : a ≠ 0) (hb : b ≠ 0)
    (h1 : (a^((n+1)*(n+1)+(n+1))-b^((n+1)*(n+1)))*b = -1)
    (h2 : a^((n+1)*(n+1))*b^(n+1)*b = -a) :
    let U := a^(n+2)/b^(n+1)
    U^(n+1)-U^n=1 := by
  dsimp
  have he1 : (n+1)*(n+1)+(n+1)=(n+2)*(n+1) := by grind
  have he2 : (n+1)*(n+1)=(n+2)*n+1 := by grind
  have he3 : (n+1)*(n+1)=(n+1)*n+(n+1) := by grind
  have ha2 : a^((n+1)*(n+1))=a^((n+2)*n)*a := by rw [he2, Semiring.pow_succ]
  have hb2 : b^((n+1)*(n+1))=b^((n+1)*n)*b^(n+1) := by rw [he3, Semiring.pow_add]
  have hp1 : b^((n+1)*(n+1)) ≠ 0 := by intro h; exact hb (Field.of_pow_eq_zero b _ h)
  have hp2 : b^((n+1)*n) ≠ 0 := by intro h; exact hb (Field.of_pow_eq_zero b _ h)
  have hp3 : b^(n+1) ≠ 0 := by intro h; exact hb (Field.of_pow_eq_zero b _ h)
  rw [he1] at h1
  rw [ha2] at h2
  have h2' : a^((n+2)*n)*b^(n+1)*b = -1 := by grind
  simp only [div_pow, ← pow_mul]
  have hq : a^((n+2)*(n+1))/b^((n+1)*(n+1))=1-1/(b^((n+1)*(n+1))*b) := by grind
  have hn : a^((n+2)*n)/b^((n+1)*n)= -1/(b^((n+1)*(n+1))*b) := by rw [hb2]; grind
  rw [hq,hn]
  grind

#print axioms inverse_invariants
#print axioms trace_pair
#print axioms degree_four_invariant
#print axioms reciprocal_invariant_ratio
#print axioms three_reciprocals
#print axioms nonzero_quadratic
#print axioms unordered_sum
end RankFourReciprocal84
