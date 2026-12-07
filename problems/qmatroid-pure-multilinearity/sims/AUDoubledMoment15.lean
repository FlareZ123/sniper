import Std
open Lean.Grind

namespace AUDoubledMoment15

-- Coordinates of a two-by-two matrix in column-major order.
inductive Pos where
  | a | c | b | d
  deriving DecidableEq
open Pos

def idCoord {K : Type} [CommRing K] : Pos → K
  | a | d => 1
  | c | b => 0

-- Kernel-check the support argument for the second rank-one incidence
-- moment. S is the scalar-extended trace dual. The support axiom is precisely
-- the fact that its first-column kernel is the two-dimensional simple
-- carrier, with no vector supported on a single Frobenius block.
theorem incidenceMomentColumns {K I : Type} [CommRing K]
    (hc : (1 : K) + 1 = 0)
    (J : I → Pos → I → Pos → K) (l : I → I → K)
    (S : (I → Pos → K) → Prop)
    (hadd : ∀ v w, S v → S w → S (fun j p => v j p + w j p))
    (hcol : ∀ i p, S (fun j q => J j q i p))
    (hsupp : ∀ i v, S v → (∀ j, v j a = 0 ∧ v j c = 0) →
       (∀ j, j ≠ i → ∀ p, v j p = 0) → ∀ j p, v j p = 0)
    (hsym : ∀ i p j q, J i p j q = J j q i p)
    (hcross : ∀ i j, i ≠ j → ∀ p q,
      J i p j q = l i j * idCoord p * idCoord q)
    (hfirst : ∀ i, J i a i a = 0 ∧ J i a i c = 0 ∧
       J i c i a = 0 ∧ J i c i c = 0)
    (hdet : ∀ i, J i a i d = J i c i b) :
    (∀ i j p, J j p i c = 0) ∧
    (∀ i j p, J j p i a = J j p i d) ∧
    (∀ i, J i d i d = 0) := by
  have hzero : ∀ x : K, x + x = 0 := by
    intro x
    have h := congrArg (fun y : K => x*y) hc
    grind
  have hc0 : ∀ i j p, J j p i c = 0 := by
    intro i
    apply hsupp i (fun j p => J j p i c) (hcol i c)
    · intro j
      by_cases h : j = i
      · subst j
        exact ⟨(hfirst i).2.1, (hfirst i).2.2.2⟩
      · constructor <;> rw [hcross j i h] <;> simp [idCoord] <;> grind
    · intro j h p
      rw [hcross j i h]
      simp [idCoord]
      grind
  have had0 : ∀ i, J i a i d = 0 := by
    intro i
    rw [hdet i, hsym]
    exact hc0 i i b
  have had : ∀ i j p, J j p i a + J j p i d = 0 := by
    intro i
    apply hsupp i (fun j p => J j p i a + J j p i d)
      (hadd _ _ (hcol i a) (hcol i d))
    · intro j
      by_cases h : j = i
      · subst j
        constructor
        · rw [(hfirst i).1, had0 i]; grind
        · rw [(hfirst i).2.2.1, hsym i c i d, hc0 i i d]; grind
      · constructor <;> rw [hcross j i h, hcross j i h] <;>
          simp [idCoord] <;> grind
    · intro j h p
      rw [hcross j i h, hcross j i h]
      simp [idCoord]
      exact hzero _
  have heq : ∀ i j p, J j p i a = J j p i d := by
    intro i j p
    have h := had i j p
    have h' := hzero (J j p i d)
    grind
  refine ⟨hc0, heq, ?_⟩
  intro i
  rw [← heq i i d, hsym, had0 i]

-- A nonzero vector supported on one splitting block cannot belong to
-- a two-dimensional carrier with two distinct conjugate roots elsewhere.
theorem supportTwoRoots {K : Type} [Field K] (a b x y : K)
    (hxy : x ≠ y) (hx : a+b*x=0) (hy : a+b*y=0) : a=0 ∧ b=0 := by
  have h : b*(x-y)=0 := by grind
  have hb : b=0 := by
    grind
  grind

-- The rank-one adjugate symmetry: adding the unique scalar multiple of
-- I+lambda*N preserving rank one swaps the two projective coordinates.
theorem rankOneSwap {K : Type} [CommRing K] (hc : (1 : K)+1=0)
    (x y b l : K) :
    let z := y*(x+b+l)
    y*x+z = y*(b+l) ∧
    y*x*b+z*l = y*(b+l)*(x+l) ∧
    y*b+z = y*(x+l) := by
  dsimp
  have hz : ∀ a : K, a+a=0 := by
    intro a
    have h := congrArg (fun t : K => a*t) hc
    grind
  grind

-- Sum of the four affine vectors and of their beta-weighted products.
theorem affineFourSum {K : Type} [CommRing K] (hc : (1 : K)+1=0)
    (a v beta d e : K) :
    (a+(a+d*v)+(a+e*v)+(a+(d+e)*v)=0) ∧
    (beta*a+(beta+d)*(a+d*v)+(beta+e)*(a+e*v)+
      (beta+d+e)*(a+(d+e)*v)=0) := by
  have hz : ∀ x : K, x+x=0 := by
    intro x
    have h := congrArg (fun t : K => x*t) hc
    grind
  grind

-- Common-denominator numerator of the four reciprocal sum. A nonzero
-- denominator gives nonzero sum because d,e,d+e are all nonzero.
theorem fourReciprocalNumerator {K : Type} [CommRing K]
    (hc : (1 : K)+1=0) (r d e : K) :
    (r+d)*(r+e)*(r+d+e) + r*(r+e)*(r+d+e) +
    r*(r+d)*(r+d+e) + r*(r+d)*(r+e) = d*e*(d+e) := by
  have hz : ∀ x : K, x+x=0 := by
    intro x
    have h := congrArg (fun t : K => x*t) hc
    grind
  grind

-- The two independent head shifts force the three radical coefficients
-- to satisfy a polynomial relation of degree at most three in alpha.
theorem radicalRelation {K : Type} [CommRing K] (hc : (1 : K)+1=0)
    (a d e r z l0 l1 l2 : K)
    (hd : a*d=1) (he : (a+1)*e=1)
    (h0 : r*z=l0) (h1 : r*(d*z+d*d)=l1)
    (h2 : r*(e*z+e*e)=l2) :
    r=a*a*l1+a*l0 ∧ r=(a+1)*(a+1)*l2+(a+1)*l0 ∧
    a*a*l1+(a*a+1)*l2+l0=0 := by
  have hz : ∀ x : K, x+x=0 := by
    intro x
    have h := congrArg (fun t : K => x*t) hc
    grind
  have h11 := congrArg (fun t : K => a*a*t) h1
  have h22 := congrArg (fun t : K => (a+1)*(a+1)*t) h2
  grind

-- Degree <=3 coefficient independence (supplied by the exact degree of alpha)
-- identifies l0=l1=l2 in the preceding relation.
theorem radicalCoefficients {K : Type} [CommRing K] (hc : (1 : K)+1=0)
    (a a0 b0 a1 b1 a2 b2 : K)
    (hind : ∀ x0 x1 x2 x3 : K,
      (x0=0 ∨ x0=1) → (x1=0 ∨ x1=1) →
      (x2=0 ∨ x2=1) → (x3=0 ∨ x3=1) →
      x0+x1*a+x2*a*a+x3*a*a*a=0 →
      x0=0 ∧ x1=0 ∧ x2=0 ∧ x3=0)
    (ha0 : a0=0 ∨ a0=1) (hb0 : b0=0 ∨ b0=1)
    (ha1 : a1=0 ∨ a1=1) (hb1 : b1=0 ∨ b1=1)
    (ha2 : a2=0 ∨ a2=1) (hb2 : b2=0 ∨ b2=1)
    (h : a*a*(a1+b1*a)+(a*a+1)*(a2+b2*a)+(a0+b0*a)=0) :
    a0=a1 ∧ a1=a2 ∧ b0=b1 ∧ b1=b2 := by
  have hbit : ∀ x y : K, (x=0 ∨ x=1) → (y=0 ∨ y=1) →
      x+y=0 ∨ x+y=1 := by
    intro x y hx hy
    rcases hx with hx|hx <;> rcases hy with hy|hy <;> grind
  have hp : (a2+a0)+(b2+b0)*a+(a1+a2)*a*a+(b1+b2)*a*a*a=0 := by grind
  have hh := hind _ _ _ _ (hbit _ _ ha2 ha0) (hbit _ _ hb2 hb0)
    (hbit _ _ ha1 ha2) (hbit _ _ hb1 hb2) hp
  have hz : ∀ x : K, x+x=0 := by
    intro x
    have h := congrArg (fun t : K => x*t) hc
    grind
  grind

-- A nonzero scalar stabilizing the three nonzero elements of a binary
-- two-space and not equal to one has order three. The slope ratio cannot
-- have order three when alpha has degree at least three.
theorem slopeRatioOrderThree {K : Type} [CommRing K]
    (hc : (1 : K)+1=0) (a r : K)
    (hr : a*r=a+1) (hord : r*r+r+1=0) : a*a+a+1=0 := by
  have hz : ∀ x : K, x+x=0 := by
    intro x
    have h := congrArg (fun t : K => x*t) hc
    grind
  have h := congrArg (fun x : K => a*a*x) hord
  grind

-- GF(16), modulus X^4+X+1. The finite tail checks all affine cosets,
-- not just the colors actually occurring in any prospective pencil.
abbrev F16 := BitVec 4

def mulStep (x : F16) : F16 :=
  (x <<< 1) ^^^ (if x.getLsbD 3 then 3 else 0)

def mul (x y : F16) : F16 :=
  (if y.getLsbD 0 then x else 0) ^^^
  (if y.getLsbD 1 then mulStep x else 0) ^^^
  (if y.getLsbD 2 then mulStep (mulStep x) else 0) ^^^
  (if y.getLsbD 3 then mulStep (mulStep (mulStep x)) else 0)

def sq (x : F16) : F16 := mul x x

def xs : List F16 := (List.range 16).map (fun n => BitVec.ofNat 4 n)

def inv (x : F16) : F16 :=
  (xs.find? (fun y => mul x y == 1)).getD 0

def alpha : F16 := 2

def z : F16 := inv (mul alpha (alpha ^^^ 1))

def L : List F16 := [0,1,alpha,alpha ^^^ 1]

def F (x : F16) : F16 := sq x ^^^ mul z x

def mask (l offset : F16) : BitVec 16 :=
  xs.foldl (fun m x =>
    if L.any (fun v => F x == offset ^^^ mul (mul z (inv l)) v)
    then m ||| ((1 : BitVec 16) <<< x.toNat) else m) 0

def masks (l : F16) : List (BitVec 16) := 0 :: xs.map (mask l)

def covers (a b c : BitVec 16) : Bool :=
  (a &&& b == 0) && (a &&& c == 0) && (b &&& c == 0) &&
  (a ||| b ||| c == 65535)

theorem field16_inverse : xs.all (fun x => x == 0 || mul x (inv x) == 1) = true := by decide

theorem field16_z : z ≠ 0 := by decide

-- Each mask is the entire preimage of one coset of (z/l)*L, or empty.
-- No choice of three such masks is a disjoint cover of GF(16).
theorem field16_no_cover :
    ((masks 1).any (fun a => (masks alpha).any (fun b =>
      (masks (alpha ^^^ 1)).any (fun c => covers a b c)))) = false := by decide

theorem large_degree_count (d : Nat) (hd : 5 ≤ d) (h : 2^d ≤ 3*8) : False := by
  have hpow : 2^5 ≤ 2^d := Nat.pow_le_pow_right (by decide) hd
  omega

#print axioms incidenceMomentColumns
#print axioms supportTwoRoots
#print axioms rankOneSwap
#print axioms affineFourSum
#print axioms fourReciprocalNumerator
#print axioms radicalRelation
#print axioms radicalCoefficients
#print axioms slopeRatioOrderThree
#print axioms field16_inverse
#print axioms field16_z
#print axioms field16_no_cover
#print axioms large_degree_count

end AUDoubledMoment15
