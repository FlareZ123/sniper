import Std
open Lean.Grind

namespace AUMultislope15

def diff {R : Type} [Sub R] (g : Nat → R) (j : Nat) : R := g (j+1) - g j

def diffs {R : Type} [Sub R] (g : Nat → R) : Nat → Nat → R
  | 0 => g
  | k+1 => diff (diffs g k)

-- Restriction to a socle vector permits arbitrary-order normalization,
-- not merely a prime-power shift.
theorem diff_mul_agree {R : Type} [CommRing R]
    (g h : Nat → R) (w : R) (ha : ∀ j, g j * w = h j * w)
    (k j : Nat) : diffs g k j * w = diffs h k j * w := by
  induction k generalizing j with
  | zero => exact ha j
  | succ k ih =>
    change (diffs g k (j+1) - diffs g k j) * w =
      (diffs h k (j+1) - diffs h k j) * w
    have h0 := ih j
    have h1 := ih (j+1)
    grind

-- The two normalizing scalars agree modulo the radical.  This transports
-- every binomial difference on vectors killed by that radical.
theorem pow_mul_agree {R : Type} [CommRing R]
    (a b w : R) (h : (a-b)*w=0) (k : Nat) : a^k*w=b^k*w := by
  induction k with
  | zero => grind
  | succ k ih =>
    have he : a*w=b*w := by grind
    have e1 : a^(k+1)*w = a^k*(a*w) := by grind
    have e2 : b^(k+1)*w = b*(b^k*w) := by grind
    rw [e1,e2,←ih,he]
    grind

theorem row_difference_on_socle {R : Type} [CommRing R]
    (C : Nat → R) (a b w : R) (h : (a-b)*w=0) (k j : Nat) :
    diffs (fun l => C l * a^l) k j * w =
    diffs (fun l => C l * b^l) k j * w := by
  apply diff_mul_agree
  intro l
  have he := pow_mul_agree a b w h l
  grind

-- The rational-function directions use (1-eta)(theta+a)=a, so powers
-- of eta and powers of the simple pole have triangular changes of basis.
theorem pole_identity {R : Type} [CommRing R]
    (theta a eta : R) (h : eta*(theta+a)=theta) :
    (1-eta)*(theta+a)=a := by grind

-- The two trace directions add one degree to the common denominator.
theorem radical_dimension (m q d k r : Nat)
    (hm : d+1 ≤ m*(q-1)) (hr : r ≤ d)
    (hd : k+r=m*(q-1)+2) : 3 ≤ k := by omega

theorem clipped_radical_dimension (m q d k r : Nat)
    (hm : d+1 ≤ m*(q-1)) (hdim : d+3 ≤ r)
    (hd : k+d=min r (m*(q-1)+2)) : 3 ≤ k := by omega

-- After the finite-grid coefficient comparison the highest nonzero
-- difference kills three vectors proportional to 1,r,r²; scaling
-- cannot destroy the underlying F-linear independence.
theorem scaled_three {F K : Type} [Zero F] [Field K]
    (emb : F → K) (r s : K) (hs : s ≠ 0)
    (ind : ∀ a b c : F, emb a + emb b*r + emb c*r^2 = 0 →
       a=0 ∧ b=0 ∧ c=0) (a b c : F)
    (h : emb a*s + emb b*(s*r) + emb c*(s*r^2)=0) :
    a=0 ∧ b=0 ∧ c=0 := by
  apply ind
  have he : s*(emb a + emb b*r + emb c*r^2)=0 := by grind
  grind

-- Quadratic polarization, also independently useful when the second
-- normalized difference vanishes.
theorem quadratic_polarization {R : Type} [CommRing R]
    (a b c z w : R) :
    (a+b*(z+w)+c*(z+w)^2) - (a+b*z+c*z^2) -
      (a+b*w+c*w^2) + a = 2*c*z*w := by grind

#print axioms diff_mul_agree
#print axioms pow_mul_agree
#print axioms row_difference_on_socle
#print axioms pole_identity
#print axioms radical_dimension
#print axioms clipped_radical_dimension
#print axioms scaled_three
#print axioms quadratic_polarization
end AUMultislope15
