import Std
open Lean.Grind

namespace AUParityIncidence15

-- On each pair of output coordinates, the same-embedding covariance is
-- balanced for the nilpotent Jordan shift in the input coordinates.
theorem balancedZero {K : Type} [Zero K] (h : Nat) (B : Nat → Nat → K)
    (hshift : ∀ u v, u+1<h → v+1<h → B (u+1) v = B u (v+1))
    (hbound : ∀ v, v+1<h → B 0 v=0) :
    ∀ u v, u+v+1<h → B u v=0 := by
  intro u
  induction u with
  | zero => intro v hv; apply hbound; omega
  | succ u ih =>
    intro v hv
    rw [hshift u v (by omega) (by omega)]
    exact ih (v+1) (by omega)

-- If the sum of indices reaches the last-column antidiagonal, repeated
-- balanced shifts reach its unique last-column entry.
theorem balancedLast {K : Type} (h : Nat) (B : Nat → Nat → K)
    (hshift : ∀ u v, u+1<h → v+1<h → B (u+1) v = B u (v+1)) :
    ∀ k u v, u<h → v<h → h-1≤u+v → h-1-v=k →
      B u v=B (u+v-(h-1)) (h-1) := by
  intro k
  induction k with
  | zero =>
    intro u v hu hv hs hk
    have he : v=h-1 := by omega
    subst v
    simp
  | succ k ih =>
    intro u v hu hv hs hk
    have hu0 : 0<u := by omega
    have hv1 : v+1<h := by omega
    have he : u=(u-1)+1 := by omega
    calc
      B u v = B ((u-1)+1) v := by rw [← he]
      _ = B (u-1) (v+1) := hshift (u-1) v (by omega) hv1
      _ = B (u-1+(v+1)-(h-1)) (h-1) := ih (u-1) (v+1) (by omega) hv1 (by omega) (by omega)
      _ = B (u+v-(h-1)) (h-1) := by congr 1 <;> omega

-- Multiplying the mixed inverse-square moment by the head sum produces
-- the inverse first-power moment. The coefficient at odd row exponent r
-- is exactly the previous even row, since both odd directions of J vanish.
def headMultiply {K : Type} [Ring K] (c : K) (J : Nat → Nat → K)
    (r s : Nat) : K :=
  c*J r s + (if r=0 then 0 else J (r-1) s) +
  (if s=0 then 0 else J r (s-1))

theorem oddRowMatches {K : Type} [Ring K] (c : K) (J : Nat → Nat → K)
    (hrow : ∀ r s, r%2=1 → J r s=0) (r s : Nat) (hr : r%2=0) :
    headMultiply c J (r+1) s=J r s := by
  have h1 : (r+1)%2=1 := by omega
  unfold headMultiply
  rw [hrow _ _ h1]
  simp
  by_cases hs : s=0
  · simp [hs]; grind
  · simp [hs,hrow _ _ h1]; grind

-- S k p q is the antidiagonal coefficient of the same-block rank-one
-- covariance. Its column at (p,u) has entries S (u+v) p q.
-- The support premise is exactly: an isolated matrix supported on one
-- input column is rank <=1, hence vanishes in the K-linear trace dual.
-- All columns isolate when h is even; if h is odd the sole exception
-- is the upper-right matrix coordinate.
theorem stripCovariance {K : Type} [Zero K] (h : Nat) (hh : 1≤h)
    (S : Nat → Nat → Nat → K)
    (hbase : ∀ k p q, k+1<h → S k p q=0)
    (hstrip : ∀ p u, p<h → u<h → (p≠0 ∨ u+1<h ∨ h%2=0) →
      (∀ q v, q<h → v+1<h → S (u+v) p q=0) →
      ∀ q, q<h → S (u+(h-1)) p q=0) :
    ∀ k p q, k+1<2*h-1 → p<h → q<h → S k p q=0 := by
  intro k
  induction k using Nat.strongRecOn with
  | ind k ih =>
    intro p q hk hp hq
    by_cases hsmall : k+1<h
    · exact hbase k p q hsmall
    · let u := k-(h-1)
      have hu : u<h := by omega
      have hul : u+1<h := by omega
      have heq : u+(h-1)=k := by omega
      have h := hstrip p u hp hu (Or.inr (Or.inl hul)) (by
        intro q' v hq' hv
        apply ih (u+v) (by omega) p q' (by omega) hp hq') q hq
      rwa [heq] at h

theorem evenCovarianceZero {K : Type} [Zero K] (h : Nat) (hh : 1≤h)
    (he : h%2=0) (S : Nat → Nat → Nat → K)
    (hbase : ∀ k p q, k+1<h → S k p q=0)
    (hstrip : ∀ p u, p<h → u<h → (p≠0 ∨ u+1<h ∨ h%2=0) →
      (∀ q v, q<h → v+1<h → S (u+v) p q=0) →
      ∀ q, q<h → S (u+(h-1)) p q=0) :
    ∀ k p q, k<2*h-1 → p<h → q<h → S k p q=0 := by
  intro k p q hk hp hq
  by_cases hl : k+1<2*h-1
  · exact stripCovariance h hh S hbase hstrip k p q (by omega) hp hq
  · have hk' : k=(h-1)+(h-1) := by omega
    have h := hstrip p (h-1) hp (by omega) (Or.inr (Or.inr he)) (by
      intro q' v hq' hv
      exact stripCovariance h hh S hbase hstrip _ _ _ (by omega) hp hq') q hq
    rwa [← hk'] at h

theorem oddCovarianceSupport {K : Type} [Zero K] (h : Nat) (hh : 1≤h)
    (S : Nat → Nat → Nat → K)
    (hbase : ∀ k p q, k+1<h → S k p q=0)
    (hsym : ∀ k p q, S k p q=S k q p)
    (hstrip : ∀ p u, p<h → u<h → (p≠0 ∨ u+1<h ∨ h%2=0) →
      (∀ q v, q<h → v+1<h → S (u+v) p q=0) →
      ∀ q, q<h → S (u+(h-1)) p q=0) :
    (∀ k p q, k+1<2*h-1 → p<h → q<h → S k p q=0) ∧
    (∀ p q, p<h → q<h → (p≠0 ∨ q≠0) → S (2*h-2) p q=0) := by
  constructor
  · intro k p q hk hp hq
    exact stripCovariance h hh S hbase hstrip k p q (by omega) hp hq
  · have hlast : ∀ p q, p<h → q<h → p≠0 → S (2*h-2) p q=0 := by
      intro p q hp hq hne
      have hres := hstrip p (h-1) hp (by omega) (Or.inl hne) (by
        intro q' v hq' hv
        exact stripCovariance h hh S hbase hstrip _ _ _ (by omega) hp hq') q hq
      have heq : (h-1)+(h-1)=2*h-2 := by omega
      rwa [heq] at hres
    intro p q hp hq hne
    rcases hne with hn|hn
    · exact hlast p q hp hq hn
    · rw [hsym]
      exact hlast q p hq hp hn

-- A proper nonzero multiplication-chain subspace cannot stop shrinking
-- unless it contains a nonzero invariant subspace. This verifies the
-- dimension arithmetic in the odd length 2^k-1 Loewner argument.
theorem chainBudget (d p r k : Nat) (hd : 3≤d) (hp : 4≤p)
    (hr : r<d) (hk : d-2≤k) (hdrop : k+p-1≤r) : False := by omega

-- The rank-two displacement calculation: if S_ij=(1+mu*(a_i+a_j))q_i q_j,
-- applying the squared head commutator gives the symmetric alternating
-- rank-two term plus a rank-four Vandermonde term.
theorem displacementEntry {K : Type} [CommRing K] (hc : (1:K)+1=0)
    (a b q r mu : K) :
    (a*a+b*b)*(1+mu*(a+b))*q*r =
      q*r*(a*a+b*b+mu*(a*a*a+a*a*b+a*b*b+b*b*b)) := by grind

#print axioms balancedZero
#print axioms balancedLast
#print axioms oddRowMatches
#print axioms stripCovariance
#print axioms evenCovarianceZero
#print axioms oddCovarianceSupport
#print axioms chainBudget
#print axioms displacementEntry
end AUParityIncidence15
