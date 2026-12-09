import Std
open Lean.Grind

namespace AUPrimary31

-- Ring-valued finite differences, for cyclic algebras with nilpotents.
def stepDiff {R : Type} [CommRing R] (s : Nat) (g : Nat -> R) (j : Nat) : R :=
  g (j+s) - g j

def iterDiff {R : Type} [CommRing R] (g : Nat -> R) : Nat -> Nat -> R
  | 0 => g
  | d+1 => stepDiff 1 (iterDiff g d)

theorem iter_add {R : Type} [CommRing R] (g : Nat -> R) (a b : Nat) :
    iterDiff g (a+b) = iterDiff (iterDiff g a) b := by
  induction b with
  | zero => rfl
  | succ b ih =>
    change stepDiff 1 (iterDiff g (a+b)) = stepDiff 1 (iterDiff (iterDiff g a) b)
    rw [ih]

theorem iter_zero_ge {R : Type} [CommRing R] (g : Nat -> R) (d k : Nat)
    (h : forall j, iterDiff g d j = 0) : forall j, iterDiff g (d+k) j = 0 := by
  induction k with
  | zero => exact h
  | succ k ih =>
    intro j
    change iterDiff g (d+k) (j+1) - iterDiff g (d+k) j = 0
    rw [ih (j+1), ih j]
    grind

theorem twice_step {R : Type} [CommRing R] (g : Nat -> R) (s : Nat)
    (hchar : (2:R)=0) : stepDiff s (stepDiff s g) = stepDiff (2*s) g := by
  funext j
  unfold stepDiff
  have he : j+s+s = j+2*s := by omega
  rw [he]
  grind

theorem thrice_step {R : Type} [CommRing R] (g : Nat -> R) (s : Nat)
    (hchar : (3:R)=0) : stepDiff s (stepDiff s (stepDiff s g)) = stepDiff (3*s) g := by
  funext j
  unfold stepDiff
  have h2 : j+s+s = j+2*s := by omega
  have h3 : j+s+s+s = j+3*s := by omega
  rw [h3,h2]
  grind

theorem pow2_difference {R : Type} [CommRing R] (hchar : (2:R)=0) :
    forall k (g : Nat -> R), iterDiff g (2^k) = stepDiff (2^k) g := by
  intro k
  induction k with
  | zero => intro g; rfl
  | succ k ih =>
    intro g
    have he : 2^(k+1) = 2^k+2^k := by rw [Nat.pow_succ]; omega
    rw [he, iter_add, ih, ih]
    have ht := twice_step g (2^k) hchar
    have hx : 2*2^k = 2^k+2^k := by omega
    rw [hx] at ht
    exact ht

theorem pow3_difference {R : Type} [CommRing R] (hchar : (3:R)=0) :
    forall k (g : Nat -> R), iterDiff g (3^k) = stepDiff (3^k) g := by
  intro k
  induction k with
  | zero => intro g; rfl
  | succ k ih =>
    intro g
    have he : 3^(k+1) = 3^k+3^k+3^k := by rw [Nat.pow_succ]; omega
    rw [he, iter_add, iter_add, ih, ih, ih]
    have ht := thrice_step g (3^k) hchar
    have hx : 3*3^k = 3^k+3^k+3^k := by omega
    rw [hx] at ht
    exact ht

theorem periodic_char2 {R : Type} [CommRing R] (g : Nat -> R) (d k : Nat)
    (hchar : (2:R)=0) (hle : d <= 2^k) (hz : forall j, iterDiff g d j=0) :
    forall j, g (j+2^k) = g j := by
  intro j
  have he : d+(2^k-d)=2^k := by omega
  have hh := iter_zero_ge g d (2^k-d) hz j
  rw [he, pow2_difference hchar k g] at hh
  unfold stepDiff at hh
  grind

theorem periodic_char3 {R : Type} [CommRing R] (g : Nat -> R) (d k : Nat)
    (hchar : (3:R)=0) (hle : d <= 3^k) (hz : forall j, iterDiff g d j=0) :
    forall j, g (j+3^k) = g j := by
  intro j
  have he : d+(3^k-d)=3^k := by omega
  have hh := iter_zero_ge g d (3^k-d) hz j
  rw [he, pow3_difference hchar k g] at hh
  unfold stepDiff at hh
  grind

-- Balance with one common scalar reparameterization forces multiplicativity.
theorem common_balance_mul {K V Y : Type} [Field K]
    (F : V -> K -> Y) (smul : K -> V -> V) (rho : K -> K) (u : V)
    (hs : forall a b v, smul (a*b) v = smul a (smul b v))
    (hb : forall a v k, F (smul a v) k = F v (rho a*k))
    (hi : forall k l, F u k = F u l -> k=l) (a b : K) :
    rho (a*b) = rho a*rho b := by
  have h1 := hb (a*b) u 1
  have h2 := hb a (smul b u) 1
  have h3 := hb b u (rho a*1)
  rw [hs] at h1
  have he : F u (rho (a*b)*1) = F u (rho b*(rho a*1)) := h1.symm.trans (h2.trans h3)
  have hh := hi _ _ he
  grind

-- For the resulting semilinear kernel graph, Ty cannot lie in the graph
-- when the two quadratic roots have different minimal polynomials.
theorem graph_mismatch {K : Type} [Field K] (rho : K -> K)
    (hm : forall a b, rho (a*b) = rho a*rho b)
    (alpha beta lam : K) (hn : beta ≠ rho alpha) (hl : rho lam ≠ 0)
    (h : beta*rho lam = rho (alpha*lam)) : False := by
  rw [hm] at h
  grind

#print axioms periodic_char2
#print axioms periodic_char3
#print axioms common_balance_mul
#print axioms graph_mismatch
end AUPrimary31
