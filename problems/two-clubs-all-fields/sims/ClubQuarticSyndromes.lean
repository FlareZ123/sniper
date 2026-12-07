import Lean
open Lean.Grind

/-! Algebraic identities and literal finite-field syndrome counts for the
quartic-carrier case. Geometry, finite field type distribution, and
conversion to rank-metric received words are in the analytic proof. -/
namespace ClubQuarticSyndromes
variable {F : Type} [Field F]

theorem discriminantIdentity (a b z u c t : F) :
  (2*a*b*t+a*z)^2-((a*z)^2+4*a*b*u*(u-c)) =
    4*a*b*((a*t)*(z+b*t)-u*(u-c)) := by grind only

theorem discriminantSquare (a b z u c : F) (ha : a≠0) (hb : b≠0)
    (h2 : (2:F)≠0) :
    (∃ t : F, (a*t)*(z+b*t)-u*(u-c)=0) ↔
    (∃ s : F, s^2=(a*z)^2+4*a*b*u*(u-c)) := by
  constructor
  · rintro ⟨t,ht⟩
    refine ⟨2*a*b*t+a*z,?_⟩
    have h := discriminantIdentity a b z u c t
    grind
  · rintro ⟨s,hs⟩
    refine ⟨(s-a*z)/(2*a*b),?_⟩
    have h2a : 2*a ≠ 0 := by
      intro h
      rcases Field.of_mul_eq_zero h with h | h
      · exact h2 h
      · exact ha h
    have hd : 2*a*b ≠ 0 := by
      intro h
      rcases Field.of_mul_eq_zero h with h | h
      · exact h2a h
      · exact hb h
    have hinv := Field.mul_inv_cancel hd
    have ht : 2*a*b*((s-a*z)/(2*a*b))+a*z=s := by
      rw [Field.div_eq_mul_inv]
      grind only
    have h := discriminantIdentity a b z u c ((s-a*z)/(2*a*b))
    rw [ht,hs] at h
    have hzero : (2*(2*a*b))*((a*((s-a*z)/(2*a*b)))*(z+b*((s-a*z)/(2*a*b)))-u*(u-c))=0 := by
      grind only
    rcases Field.of_mul_eq_zero hzero with hh | hh
    · rcases Field.of_mul_eq_zero hh with hh | hh
      · exact False.elim (h2 hh)
      · exact False.elim (hd hh)
    · exact hh

theorem discriminantShift (a b z u c : F) :
  (a*z)^2+4*a*b*u*(u-c) = (a*z)^2+a*b*(2*u-c)^2-a*b*c^2 := by grind only

theorem diagonalNormalized (a b z u c t : F) (ha : a≠0) (hz : z≠0) :
    (b*t/z)^2+(b*t/z)-(b/a)*u*(u-c)/z^2 =
    b*((a*t)*(z+b*t)-u*(u-c))/(a*z^2) := by grind

-- The trace coefficient in characteristic two is linear in u.  Trace is
-- only an explicit argument with additivity and Frobenius-invariance
-- hypotheses; no new axioms are added.
theorem traceCoefficient {B : Type} [Field B] (T : F → B)
    (hadd : ∀ x y, T (x+y)=T x+T y) (hsq : ∀ x, T (x^2)=T x)
    (h u c : F) : T ((h*u)^2+h^2*c*u)=T ((h+h^2*c)*u) := by
  rw [hadd,hsq]
  have he : (h+h^2*c)*u=h*u+h^2*c*u := by grind only
  rw [he,hadd]

theorem traceCoefficientZero (h c : F) (hh : h≠0) (h2 : (2:F)=0) :
    h+h^2*c=0 ↔ h*c=1 := by
  have hneg : -(1:F)=1 := by grind
  grind

theorem alternatingNormalized (a c z w t : F) (hc : c≠0) :
    (a*t/c)^2-a*t/c-z*w/c^2 = ((a*t)*(a*t-c)-z*w)/c^2 := by grind

-- Exact combined count, stated doubled to avoid division by two.
theorem oddCount (q : Int) :
    (q-1)*((q^2+q+1)*(q-1)^2-(q^2+1)) =
    q*(q-1)*(q^3-q^2-q-1) := by grind only

theorem evenCount (q : Int) :
    (q-1)*((q^2+q)*q*(q-2)+q*(q-1)) =
    q*(q-1)*(q^3-q^2-q-1) := by grind only

-- Complete literal enumeration for prime q=2,3. We use only exact
-- arithmetic mod q and the five independent product relations.
def dig (q i n : Nat) : Nat := n/q^i%q
def sub (q x y : Nat) : Nat := (x+q-y%q)%q
def syn (q f0 f1 f2 f3 x y : Nat) : Nat := Id.run do
  let m := fun i j => (dig q i y*dig q j x)%q
  let r0 := sub q (m 1 2) (m 2 1)
  let r1 := sub q (m 2 0) (m 0 2)
  let r2 := sub q (m 0 1) (m 1 0)
  let z0 := sub q (m 0 2) (m 1 1)
  let z1 := (m 2 2+f3*m 1 2+f2*m 0 2+f1*m 0 1+f0*m 0 0)%q
  return r0+q*r1+q^2*r2+q^3*z0+q^4*z1

def syms (q f0 f1 f2 f3 : Nat) : List Nat :=
  (List.range (q^3)).flatMap (fun x =>
    (List.range (q^3)).map (fun y => syn q f0 f1 f2 f3 x y))

def misses (q f0 f1 f2 f3 : Nat) : Nat :=
  q^5-(syms q f0 f1 f2 f3).eraseDups.length

def rootFreeQuartic (q f0 f1 f2 f3 : Nat) : Bool :=
  (List.range q).all (fun x => (x^4+f3*x^3+f2*x^2+f1*x+f0)%q != 0) &&
  (List.range q).all (fun a => (List.range q).all (fun b =>
    (List.range q).all (fun c => (List.range q).all (fun d =>
      !((a+c)%q == f3 && (b+d+a*c)%q == f2 &&
        (a*d+b*c)%q == f1 && (b*d)%q == f0)))))

-- A reducible monic quartic has a linear factor or two monic quadratic
-- factors. These finite predicates rule both out.
set_option maxRecDepth 20000 in
theorem quartic2_irreducible_check : rootFreeQuartic 2 1 0 0 1 = true := by decide
set_option maxRecDepth 20000 in
theorem quartic3_irreducible_check : rootFreeQuartic 3 1 0 1 1 = true := by decide
set_option maxRecDepth 20000 in
set_option maxHeartbeats 0 in
theorem quartic2_missing_count : misses 2 1 0 0 1 = 1 := by decide
set_option maxRecDepth 20000 in
set_option maxHeartbeats 0 in
theorem quartic3_missing_count : misses 3 1 0 1 1 = 42 := by decide

#print axioms discriminantIdentity
#print axioms discriminantSquare
#print axioms discriminantShift
#print axioms diagonalNormalized
#print axioms traceCoefficient
#print axioms traceCoefficientZero
#print axioms alternatingNormalized
#print axioms oddCount
#print axioms evenCount
#print axioms quartic2_irreducible_check
#print axioms quartic3_irreducible_check
#print axioms quartic2_missing_count
#print axioms quartic3_missing_count
end ClubQuarticSyndromes
