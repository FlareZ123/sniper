import Std

/-! Independent algebraic core of the Odake MP/continuous-Hahn review.
This file checks identities for arbitrary commutative rings, and the complete
algebraic Pearson-iteration and paired-adjoint argument under the explicitly
stated polynomial-shift and functional hypotheses. It is not a formalization
of the Casoratian source formulas, rational valuations or Laurent filtrations.
-/
namespace OdakePearson35
open Lean.Grind Std

-- The exact valuation exponent of a consecutive seed determinant divided by Xi.
theorem valuationBoundary (m u : Int) :
    m + max 0 (u-m) - u = max 0 (m-u) := by
  simp only [Int.max_def]
  split <;> split <;> omega

theorem replacementMonotonic (m u v : Int) (h : v ≤ u) :
    max 0 (m-u) ≤ max 0 (m-v) := by
  simp only [Int.max_def]
  split <;> split <;> omega

section Ring
variable {R : Type u} [CommRing R]

-- Exact cut summation by parts, including arbitrary finite window size.
def prefixSum (f : Nat → R) : Nat → R
  | 0 => 0
  | n+1 => prefixSum f n + f n

def weighted (z f : Nat → R) : Nat → R
  | 0 => 0
  | n+1 => weighted z f n + z n * f n

def cuts (z f : Nat → R) : Nat → R
  | 0 => 0
  | n+1 => cuts z f n + (z n-z (n+1))*prefixSum f (n+1)

theorem cutIdentity (z f : Nat → R) (n : Nat) :
    weighted z f n = z n * prefixSum f n + cuts z f n := by
  induction n with
  | zero => simp [weighted,prefixSum,cuts,Semiring.mul_zero,Semiring.add_zero]
  | succ n ih =>
    simp only [weighted,prefixSum,cuts] at *
    grind

-- For example, Good is membership in the polynomial subring of K(t).
theorem cutRegularity (z f xi y : Nat → R) (n : Nat) (Good : R → Prop)
    (hz : Good 0) (ha : ∀ a b, Good a → Good b → Good (a+b))
    (hm : ∀ a b, Good a → Good b → Good (a*b))
    (hy : ∀ r, Good (y r)) (hd : ∀ r, z r-z (r+1) = y r*xi r)
    (hc : ∀ r, Good (xi r*prefixSum f (r+1)))
    (hP : Good (prefixSum f n)) (hzn : Good (z n)) :
    Good (weighted z f n) := by
  have hcut : ∀ j, Good (cuts z f j) := by
    intro j
    induction j with
    | zero => exact hz
    | succ j ih =>
      have h := hm (y j) (xi j*prefixSum f (j+1)) (hy j) (hc j)
      have he : (z j-z (j+1))*prefixSum f (j+1) = y j*(xi j*prefixSum f (j+1)) := by
        rw [hd j]
        grind
      simp only [cuts,he]
      exact ha _ _ ih h
  rw [cutIdentity]
  exact ha _ _ (hm _ _ hzn hP) (hcut n)

-- Energy factorizations used both in the transfer and in the paired closure.
def energy (b n : R) : R := n*(n+b-1)
def virtual (s t d : R) : R := (d+1-s)*(d+t)

theorem physicalVirtualFactor (s t n d : R) :
    energy (s+t) n - virtual s t d = (n+s-d-1)*(n+t+d) := by
  grind [energy,virtual]

theorem sameTypeCollision (s t d e : R) :
    virtual s t d - virtual s t e = (d-e)*(d+e+1-s+t) := by
  grind [virtual]

theorem mixedTypeCollision (s t d e : R) :
    virtual s t d - virtual t s e = (d+e+1)*(d-e+t-s) := by
  grind [virtual]

theorem pairedSum (b n k : R) :
    (energy b (n+k)-energy b n)+(energy b (n-k)-energy b n) = 2*k*k := by
  grind [energy]

theorem pairedProduct (b n k : R) :
    (energy b (n+k)-energy b n)*(energy b (n-k)-energy b n) =
      k*k*(k*k-4*energy b n-(b-1)*(b-1)) := by
  grind [energy]

theorem frequencyFactor (b n k u : R) :
    (u-(energy b (n+k)-energy b n))*(u-(energy b (n-k)-energy b n)) =
      u*u-2*k*k*u+k*k*(k*k-4*energy b n-(b-1)*(b-1)) := by
  grind [energy]

theorem frequencyDifference (b n j k : R) :
    (energy b (n+j)-energy b n)-(energy b (n+k)-energy b n) =
      (j-k)*(2*n+b-1+j+k) := by
  grind [energy]

theorem triangularGap (b n j : R) :
    energy b n-energy b (n-j) = j*(2*n+b-1-j) := by
  grind [energy]

-- The subprincipal coefficients of the cH deformed H agree with t^ell H t^-ell.
-- In the Laurent expansion of a product, only the leading and next coefficients
-- matter here. A shifted Xi-ratio contributes -ell and its reverse contributes ell.
theorem gaugeDiagonalCancellation (a c ell : R) :
    -((a-ell)+ell)-((c+ell)-ell) = -(a+c) := by grind

theorem subprincipalGauge (a c ell : R) :
    (a-ell) + (c+ell) = a+c := by grind

-- B_infty of the ordinary continuous-Hahn recurrence.
-- u,v are constant coefficients after subtracting n/4 in the two cubic ratios.
theorem classicalMiddleLimit (a1 a2 c1 c2 u v B half : R)
    (hu : 4*u = (a1+a2+c1+c2) + (a1-a2) - half)
    (hv : 4*v = a2-a1-half)
    (hB : B = a1-u+v) :
    4*B = a1+a2-c1-c2 := by
  grind

end Ring

section Pearson
variable {R : Type u} [CommRing R]
variable {S : Type v} [CommRing S]

-- A shift is a ring automorphism; tau and sigma are inverses.
-- The first Pearson identity follows from L(Hf)=0 and surjectivity of the
-- forward finite difference on characteristic-zero polynomials.
theorem pearsonFromStationary
    (tau sigma : R → R) (A C : R) (L : R → S)
    (hsub : ∀ x y, L (x-y) = L x-L y)
    (hs : ∀ x y, sigma (x-y) = sigma x-sigma y)
    (hinv : ∀ x, sigma (tau x) = x)
    (hSurj : ∀ g, ∃ f, tau f-f = g)
    (hH : ∀ f, L (A*(tau f-f)-C*(f-sigma f)) = 0) :
    ∀ g, L (A*g) = L (C*sigma g) := by
  intro g
  obtain ⟨f,hf⟩ := hSurj g
  have hsg : sigma g = f-sigma f := by
    rw [←hf,hs,hinv]
  have hh := hH f
  rw [hsub,hf,←hsg] at hh
  grind

-- Natural iterates and multiplication by a forward/backward coefficient string.
def iter (tau : R → R) : Nat → R → R
  | 0,x => x
  | n+1,x => tau (iter tau n x)

def forward (tau : R → R) (A : R) : Nat → R
  | 0 => 1
  | n+1 => A*tau (forward tau A n)

def backward (sigma : R → R) (C : R) : Nat → R
  | 0 => 1
  | n+1 => backward sigma C n * iter sigma n C

theorem iterMul (tau : R → R) (hm : ∀ x y, tau (x*y)=tau x*tau y)
    (n : Nat) (x y : R) : iter tau n (x*y)=iter tau n x*iter tau n y := by
  induction n with
  | zero => rfl
  | succ n ih => simp only [iter,ih,hm]

omit [CommRing R] in
theorem iterCompose (tau : R → R) (n : Nat) (x : R) :
    iter tau n (tau x) = tau (iter tau n x) := by
  induction n with
  | zero => rfl
  | succ n ih => simp only [iter,ih]

omit [CommRing R] in
theorem iterInverse (tau sigma : R → R) (h : ∀ x, tau (sigma x)=x)
    (n : Nat) (x : R) : iter tau n (iter sigma n x)=x := by
  induction n with
  | zero => rfl
  | succ n ih =>
    simp only [iter]
    rw [← iterCompose tau n, h, ih]

omit [CommRing S] in
theorem pearsonIterate (tau sigma : R → R) (A C : R) (L : R → S)
    (hm : ∀ x y, tau (x*y)=tau x*tau y)
    (hinv : ∀ x, tau (sigma x)=x)
    (hp : ∀ f, L (A*tau f)=L (C*f)) :
    ∀ n f, L (forward tau A n * iter tau n f) = L (backward sigma C n * f) := by
  intro n
  induction n with
  | zero => intro f; simp [forward,backward,iter]
  | succ n ih =>
    intro f
    simp only [forward,iter,backward]
    have he : A*tau (forward tau A n)*tau (iter tau n f) =
        A*tau (forward tau A n * iter tau n f) := by
      rw [hm]
      grind
    rw [he,hp]
    have hh := ih (iter sigma n C*f)
    rw [iterMul tau hm,iterInverse tau sigma hinv] at hh
    calc
      L (C * (forward tau A n * iter tau n f)) = L (forward tau A n * (C * iter tau n f)) := congrArg L (by grind)
      _ = L (backward sigma C n * (iter sigma n C*f)) := hh
      _ = L (backward sigma C n * iter sigma n C * f) := congrArg L (by grind)

-- Generic paired-adjoint step: the polynomial coefficient h is supplied by
-- coprimality of forward and backward base factors in the manuscript.
omit [CommRing S] in
theorem pairedAdjoint (tau sigma : R → R) (A C : R) (L : R → S)
    (hm : ∀ x y, tau (x*y)=tau x*tau y)
    (hinv : ∀ x, tau (sigma x)=x)
    (hp : ∀ f, L (A*tau f)=L (C*f))
    (n : Nat) (p q h : R) :
    L (p*(forward tau A n*h)*iter tau n q) =
      L (q*(backward sigma C n*iter sigma n (p*h))) := by
  have hh := pearsonIterate tau sigma A C L hm hinv hp n (iter sigma n (p*h)*q)
  rw [iterMul tau hm,iterInverse tau sigma hinv] at hh
  calc
    _ = L (forward tau A n * (p*h*iter tau n q)) := congrArg L (by grind)
    _ = L (backward sigma C n * (iter sigma n (p*h)*q)) := hh
    _ = _ := congrArg L (by grind)

end Pearson

#print axioms valuationBoundary
#print axioms replacementMonotonic
#print axioms cutIdentity
#print axioms cutRegularity
#print axioms physicalVirtualFactor
#print axioms sameTypeCollision
#print axioms mixedTypeCollision
#print axioms pairedSum
#print axioms pairedProduct
#print axioms frequencyFactor
#print axioms frequencyDifference
#print axioms triangularGap
#print axioms gaugeDiagonalCancellation
#print axioms subprincipalGauge
#print axioms classicalMiddleLimit
#print axioms pearsonFromStationary
#print axioms iterMul
#print axioms iterCompose
#print axioms iterInverse
#print axioms pearsonIterate
#print axioms pairedAdjoint
end OdakePearson35
