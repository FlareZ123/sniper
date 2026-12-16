import Std
open Lean.Grind

/-! Elementary ring identities for the global cubic norm factorization.
The manuscript supplies finite-field interpolation, UFD and Chevalley--Warning.
All declarations are ordinary kernel checked. -/
namespace AUGlobalCubic77
variable {R : Type} [CommRing R]

-- Cyclic permutation products and the three odd permutation products.
theorem even_odd_product (a b c d e f g h i : R) :
    (a*e*i)*(b*f*g)*(c*d*h) = (a*f*h)*(b*d*i)*(c*e*g) := by grind

-- A cofactor entry times its matching entry is the difference of the
-- even and odd permutation products using that entry.
theorem row0_cofactors (a b c d e f g h i : R) :
    a*(e*i-f*h) = a*e*i-a*f*h ∧
    b*(f*g-d*i) = b*f*g-b*d*i ∧
    c*(d*h-e*g) = c*d*h-c*e*g := by
  constructor
  · grind
  constructor <;> grind

theorem row1_cofactors (a b c d e f g h i : R) :
    d*(c*h-b*i) = c*d*h-b*d*i ∧
    e*(a*i-c*g) = a*e*i-c*e*g ∧
    f*(b*g-a*h) = b*f*g-a*f*h := by
  constructor
  · grind
  constructor <;> grind

theorem row2_cofactors (a b c d e f g h i : R) :
    g*(b*f-c*e) = b*f*g-c*e*g ∧
    h*(c*d-a*f) = c*d*h-a*f*h ∧
    i*(a*e-b*d) = a*e*i-b*d*i := by
  constructor
  · grind
  constructor <;> grind

-- On the coordinate plane x=0, changing the three diagonal entries from
-- 1 to tau exchanges the last two restricted factors up to scalars.
theorem boundary_swap (b c f h tau y z : R) (ht : f*h=tau) :
    (b*y+c*z)*(tau*y+f*z)*(h*y+tau*z) =
      tau*((b*y+c*z)*(y+f*z)*(h*y+z)) := by
  rw [← ht]
  grind

-- Multiplying through by tau^2 avoids division in the mixed coefficient
-- of the two product forms, with e1*e2=tau^3.
theorem delta_factor (tau e1 e2 : R) (hprod : e1*e2=tau^3) :
    (1-tau)*(e1-tau)*(e2-tau) =
      tau^2*(1-tau^2)+tau*(tau-1)*(e1+e2) := by grind

-- If delta is the unnormalized xyz difference, its cross-multiplied
-- form equals the product of the even-minus-odd terms.
theorem delta_general (d0 d1 d2 t : R) (hprod : d0*d1*d2=t^3) :
    (d0-t)*(d1-t)*(d2-t) =
      t^2*(d0+d1+d2)-t*(d0*d1+d0*d2+d1*d2) := by grind

-- Transport the graph identity through a nonzero determinant D.
-- The inverse hypotheses express legitimate division in a field.
theorem transport_odd (D Di t ti t' w0 w1 w2 d0 d1 d2 : R)
    (hD : D*Di=1) (ht : t*ti=1)
    (h0 : D*w0=d0-t) (h1 : D*w1=d1-t) (h2 : D*w2=d2-t)
    (hprod : (d0-t)*(d1-t)*(d2-t)=D^3*t^2)
    (hodd : w0*w1*w2=t*t') : t'=t := by
  have hw : D^3*(w0*w1*w2)=D^3*t^2 := by
    calc
      _ = (D*w0)*(D*w1)*(D*w2) := by grind
      _ = _ := by rw [h0,h1,h2,hprod]
  have hcancel : w0*w1*w2=t^2 := by
    calc
      _ = Di^3*(D^3*(w0*w1*w2)) := by grind
      _ = Di^3*(D^3*t^2) := by rw [hw]
      _ = _ := by grind
  grind

-- Conversely the two odd products agree => the graph factor relation,
-- once the cofactor relation and the transposition product are known.
theorem recover_delta (D t w0 w1 w2 d0 d1 d2 : R)
    (h0 : D*w0=d0-t) (h1 : D*w1=d1-t) (h2 : D*w2=d2-t)
    (hodd : w0*w1*w2=t*t) :
    (d0-t)*(d1-t)*(d2-t)=D^3*t^2 := by
  rw [← h0, ← h1, ← h2]
  calc
    _ = D^3*(w0*w1*w2) := by grind
    _ = _ := by rw [hodd]; grind

-- Explicit product of the nine cofactors for matrix
-- [a b 0; 0 e f; g 0 i] (all six displayed entries nonzero).
theorem two_support_product (a b e f g i : R) :
    (e*i)*(-b*i)*(b*f)*(f*g)*(a*i)*(-a*f)*(-e*g)*(b*g)*(a*e) =
      -(a*b*e*f*g*i)^3 := by grind

-- A base-q exponent with three digits <= 6 is below q^3 if q>=7.
theorem digit_bound (q a b c : Nat) (hq : 7 ≤ q)
    (ha : a ≤ 6) (hb : b ≤ 6) (hc : c ≤ 6) :
    a + b*q + c*q*q < q*q*q := by
  have h0 : 6 ≤ q-1 := by omega
  have h1 := Nat.mul_le_mul_right q hb
  have h2 := Nat.mul_le_mul_right q (Nat.mul_le_mul_right q hc)
  have h3 := Nat.mul_le_mul_right (1+q+q*q) h0
  have hq1 : q-1+1=q := by omega
  have h4 : (q-1)*(1+q+q*q)+1=q*q*q := by
    generalize hk : q-1 = k at *
    have he : q=k+1 := by omega
    rw [he]
    grind
  have h5 : a + b*q + c*q*q ≤ 6*(1+q+q*q) := by grind
  omega

-- Uniqueness of three base-q digits by modular cancellation.
theorem digit_injective (q a b c a' b' c' : Nat) (hq : 0 < q)
    (ha : a < q) (hb : b < q) (hc : c < q)
    (ha' : a' < q) (hb' : b' < q) (hc' : c' < q)
    (he : a + b*q + c*q*q = a' + b'*q + c'*q*q) :
    a=a' ∧ b=b' ∧ c=c' := by
  have hm := congrArg (fun x : Nat => x % q) he
  have ham : a=a' := by
    simpa [Nat.add_mod, Nat.mod_eq_of_lt ha, Nat.mod_eq_of_lt ha'] using hm
  subst a'
  have he2 : b*q+c*q*q = b'*q+c'*q*q := by omega
  have he3 : (b+c*q)*q=(b'+c'*q)*q := by
    simpa [Nat.add_mul] using he2
  have he4 : b+c*q=b'+c'*q := Nat.eq_of_mul_eq_mul_right hq he3
  have hm2 := congrArg (fun x : Nat => x % q) he4
  have hbm : b=b' := by
    simpa [Nat.add_mod, Nat.mod_eq_of_lt hb, Nat.mod_eq_of_lt hb'] using hm2
  subst b'
  have hcq : c*q=c'*q := by omega
  exact ⟨rfl,rfl,Nat.eq_of_mul_eq_mul_right hq hcq⟩

end AUGlobalCubic77
#print axioms AUGlobalCubic77.even_odd_product
#print axioms AUGlobalCubic77.row0_cofactors
#print axioms AUGlobalCubic77.row1_cofactors
#print axioms AUGlobalCubic77.row2_cofactors
#print axioms AUGlobalCubic77.boundary_swap
#print axioms AUGlobalCubic77.delta_factor
#print axioms AUGlobalCubic77.delta_general
#print axioms AUGlobalCubic77.transport_odd
#print axioms AUGlobalCubic77.recover_delta
#print axioms AUGlobalCubic77.two_support_product
#print axioms AUGlobalCubic77.digit_bound
#print axioms AUGlobalCubic77.digit_injective
