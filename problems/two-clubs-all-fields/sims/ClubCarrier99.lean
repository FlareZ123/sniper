import Lean
open Lean.Grind

/-! Algebraic and finite-cardinality core for the all-extension distance-three
carrier theorem. The companion manuscript supplies finite-field trace duality,
linearized-polynomial coordinates, the rank/coset bridge, and Hasse--Weil. -/
namespace ClubCarrier99

-- The actual graph-product expansion before summing simple tensors.
theorem graphProduct {K : Type} [Field K] (x xq y yq beta gamma : K) :
    (y+gamma*yq)*(x+beta*xq) =
      y*x + beta*gamma*(yq*xq) + beta*(y*xq) + gamma*(yq*x) := by
  grind

-- These are the two H-coordinates once beta^2=s+t*beta and gamma=h*beta.
theorem quadraticCoordinates {K : Type} [Field K]
    (beta h s t z zq u vq : K) (hbeta : beta^2=s+t*beta) :
    z+beta*(h*beta)*zq+beta*u+(h*beta)*vq =
      (z+h*s*zq)+beta*(h*t*zq+u+h*vq) := by
  have hsq : beta*beta=s+t*beta := by grind
  calc
    _ = z+h*(beta*beta)*zq+beta*(u+h*vq) := by grind
    _ = _ := by rw [hsq]; grind

-- Injectivity of a pair of coefficient coordinates, not an assertion that
-- beta and gamma could be independent over K itself. E and K are distinct.
theorem independentGraphPair {E K : Type} [Field E] [Field K]
    (emb : E → K) (sigma : E → E) (beta gamma : K)
    (hsub : ∀ a b, emb (a-b)=emb a-emb b)
    (hlin : ∀ a b : E, beta*emb a+gamma*emb b=0 → a=0 ∧ b=0)
    (hsigma : Function.Injective sigma) :
    Function.Injective (fun p : E × E => beta*emb p.1+gamma*emb (sigma p.2)) := by
  intro a b hab
  have h : beta*emb (a.1-b.1)+gamma*emb (sigma a.2-sigma b.2)=0 := by
    rw [hsub,hsub]
    grind
  have h0 := hlin _ _ h
  apply Prod.ext
  · grind
  · apply hsigma; grind

-- Once gamma is proportional to beta, relative degree >=3 supplies these
-- independent coordinates 1,beta,beta^2. The z0,z1 slice alone is injective.
theorem degreeThreeGraphPair {E K : Type} [Field E] [Field K]
    (emb : E → K) (sigma : E → E) (beta : K) (h : E)
    (hsub : ∀ a b, emb (a-b)=emb a-emb b)
    (hlin : ∀ a b c : E, emb a+beta*emb b+beta^2*emb c=0 → a=0 ∧ b=0 ∧ c=0) :
    Function.Injective (fun p : E × E => emb p.1+beta*emb p.2+beta^2*emb (h*sigma p.1)) := by
  intro a b hab
  have h0 : emb (a.1-b.1)+beta*emb (a.2-b.2)+
      beta^2*emb (h*sigma a.1-h*sigma b.1)=0 := by
    rw [hsub,hsub,hsub]
    grind
  have hh := hlin _ _ _ h0
  apply Prod.ext <;> grind

-- A finite injection into a finite range forces the cardinal inequality.
theorem finInjectionBound {a b : Nat} (f : Fin a → Fin b)
    (hf : Function.Injective f) : a ≤ b := by
  have hn : (List.map f (List.finRange a)).Nodup := by
    exact List.Pairwise.map f (fun x y h e => h (hf e)) (List.nodup_finRange a)
  have hs : List.map f (List.finRange a) ⊆ List.finRange b := by
    intro x hx
    exact List.mem_finRange x
  have h := List.Nodup.length_le_of_subset hn hs
  simpa using h

-- The quotient-remainder pair encodes n^2 distinct ordered pairs.
def pairDecode (n : Nat) (hn : 0<n) (i : Fin (n*n)) : Fin n × Fin n :=
  (⟨i.val/n, Nat.div_lt_of_lt_mul i.isLt⟩, ⟨i.val%n, Nat.mod_lt _ hn⟩)

theorem pairDecodeInjective (n : Nat) (hn : 0<n) :
    Function.Injective (pairDecode n hn) := by
  intro a b hab
  have h1 : a.val/n=b.val/n := congrArg (fun p : Fin n × Fin n => p.1.val) hab
  have h2 : a.val%n=b.val%n := congrArg (fun p : Fin n × Fin n => p.2.val) hab
  apply Fin.ext
  calc
    a.val = n*(a.val/n)+a.val%n := (Nat.div_add_mod _ _).symm
    _ = n*(b.val/n)+b.val%n := by rw [h1,h2]
    _ = b.val := Nat.div_add_mod _ _

-- If the graph-product image contains an injective E^2 slice and E has q^3
-- elements, the image cannot inject into a set of size q^d with d<=5.
theorem noSmallCarrierImage {E K : Type} (q d : Nat) (hq : 2≤q) (hd : d≤5)
    (e : Fin (q^3) → E) (he : Function.Injective e)
    (p : E × E → K) (hp : Function.Injective p)
    (index : K → Fin (q^d))
    (hi : ∀ a b : E × E, index (p a)=index (p b) → p a=p b) : False := by
  have hpos : 0<q^3 := Nat.pow_pos (by omega)
  let f : Fin ((q^3)*(q^3)) → Fin (q^d) := fun i =>
    let x := pairDecode (q^3) hpos i
    index (p (e x.1,e x.2))
  have hf : Function.Injective f := by
    intro a b hab
    have hh := hp (hi _ _ hab)
    have h1 := he (congrArg Prod.fst hh)
    have h2 := he (congrArg Prod.snd hh)
    exact pairDecodeInjective _ _ (Prod.ext h1 h2)
  have hc := finInjectionBound f hf
  have hpow : q^6 = q^3*q^3 := by
    exact Nat.pow_add q 3 3
  rw [← hpow] at hc
  have hlt : q^d < q^6 := Nat.pow_lt_pow_right (by omega) (by omega)
  omega

-- Norm-one obstruction in the nonsingular three-space used for sufficiency.
-- These are three consecutive Frobenius values, so the cyclic product of
-- the three conjugate equations cancels the nonzero factors exactly.
theorem normObstruction {K : Type} [Field K]
    (z0 z1 z2 r0 r1 r2 h0 h1 h2 : K)
    (hz0 : z0≠0) (hz1 : z1≠0) (hz2 : z2≠0)
    (hr0 : r0≠0) (hr1 : r1≠0) (hr2 : r2≠0)
    (e0 : z0*r2=h0*z1*r1) (e1 : z1*r0=h1*z2*r2)
    (e2 : z2*r1=h2*z0*r0) : h0*h1*h2=1 := by
  have hn : z0*z1*z2*r0*r1*r2 ≠ 0 := by grind
  have h : (z0*r2)*(z1*r0)*(z2*r1) =
      (h0*z1*r1)*(h1*z2*r2)*(h2*z0*r0) := by rw [e0,e1,e2]
  have h' : (z0*z1*z2*r0*r1*r2)*(1-h0*h1*h2)=0 := by grind
  grind

-- Count the additional degree-six scalar classes; e=gcd(2,q-1).
theorem extraOrbitCount (q e : Int) :
    (q-2)*(q^3+1)-(q-1-e)=(q-2)*q^3+e-1 := by grind

-- Division-free rectangular Hankel obstruction, expressed directly as the
-- inconsistency of the prescribed six differences of a rank-one tensor.
theorem rectangularHankel99 {K : Type} [Field K]
    (a b c u v w z : K)
    (h1 : a*v-b*u=1) (h2 : a*w-b*v=0) (h3 : a*z-b*w=1)
    (h4 : b*v-c*u=1) (h5 : b*w-c*v=0) (h6 : b*z-c*w=0) : False := by
  have e1 : a*(b*w-c*v)-b*((b*v-c*u)+(a*w-b*v))+c*(a*v-b*u)=0 := by grind
  have e2 : a*(b*z-c*w)-b*((b*w-c*v)+(a*z-b*w))+c*(a*w-b*v)=0 := by grind
  rw [h1,h2,h4,h5] at e1
  rw [h2,h3,h5,h6] at e2
  have hb : b=0 := by grind
  have hc : c=0 := by grind
  grind

-- For the q>=3 proof and for the binary census-free witness, the nonzero
-- alternating 2x2 minor forces zero first coordinates of both factors.
theorem alternatingSupport99 {K : Type} [Field K]
    (a b c u v w : K) (h1 : a*v-b*u=0) (h2 : a*w-c*u=0)
    (h3 : b*w-c*v≠0) : a=0 ∧ u=0 := by
  have ha : a*(b*w-c*v)=0 := by grind
  have hu : u*(b*w-c*v)=0 := by grind
  grind

-- The quadratic-head displacement equality in an abstract quadratic field.
-- If b-a*alpha=-a and the base coefficients a,b are independent from alpha,
-- the prescribed nonzero displacement is impossible.
theorem quadraticHead99 {K : Type} [Field K]
    (a b c alpha u v d : K)
    (h1 : (b-a*alpha)*u=0) (h2 : (b-a*alpha)*v=d)
    (h3 : c*u-a*v=d) (hd : d≠0)
    (hind : b-a*alpha = -a → a=0 ∧ b=0) : False := by
  have hu : u=0 := by grind
  have hv : v≠0 := by grind
  have he : b-a*alpha = -a := by grind
  have hz := hind he
  grind

#print axioms graphProduct
#print axioms quadraticCoordinates
#print axioms independentGraphPair
#print axioms degreeThreeGraphPair
#print axioms finInjectionBound
#print axioms pairDecodeInjective
#print axioms noSmallCarrierImage
#print axioms normObstruction
#print axioms extraOrbitCount
#print axioms rectangularHankel99
#print axioms alternatingSupport99
#print axioms quadraticHead99
end ClubCarrier99
