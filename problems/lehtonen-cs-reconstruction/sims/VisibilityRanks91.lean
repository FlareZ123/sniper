import Std

/-! Arithmetic and finite-rank certificates for the exact individual
    higher-block reconstruction criterion in the visibility range. -/
namespace VisibilityRanks91

/-- The L=1 residue deficit cannot accommodate two residue-one labels. -/
theorem oneSurplusAtMostOneSingleton (t k n m : Nat)
    (ht : 2 ≤ t) (hn : t*k < n) (hdef : m*(t-1) + n ≤ t*k+t) : m ≤ 1 := by
  by_cases hm : m ≤ 1
  · exact hm
  have hm2 : 2 ≤ m := by omega
  have hp := Nat.mul_le_mul_right (t-1) hm2
  omega

/-- The L=1 positive support must be the full alphabet. -/
theorem oneSurplusFullSupport (t k n s : Nat)
    (hn : t*k < n) (hs : s ≤ k) (hres : n ≤ t*s+t) : s = k := by
  by_cases hne : s = k
  · exact hne
  have hsk : s+1 ≤ k := by omega
  have hp := Nat.mul_le_mul_left t hsk
  rw [Nat.mul_add, Nat.mul_one] at hp
  omega

/-- Above visibility, two heavy labels and at least two singletons
    cannot exhaust a complement of exactly two blocks. -/
theorem goodMarkComplement (t k n l : Nat)
    (ht : 2 ≤ t) (hn : t*k < n) (hl : 2 ≤ l)
    (hk : l+2 ≤ k) (hb : 2*(t+1)+l ≤ n) :
    2*(t+1)+l < n := by
  have hk4 : 4 ≤ k := by omega
  have heq : t*k = t*(k-2)+2*t := by
    have h : k = (k-2)+2 := by omega
    calc
      t*k = t*((k-2)+2) := congrArg (t * ·) h
      _ = t*(k-2)+2*t := by rw [Nat.mul_add, Nat.mul_comm t 2]
  have hp := Nat.mul_le_mul_right (k-2) ht
  omega

/-- For t>=3 a shared mismatch's long common interval supports all
    singleton orientations needed at negative deficit h>=2. -/
theorem commonDomainLarge (t k n m h a D : Nat)
    (ht : 3 ≤ t) (hh : 2 ≤ h) (hk : m ≤ k)
    (hn : t*k < n) (hm : t*h < m)
    (ha : a < h) (hD : n ≤ D+2*t+2+a) : m+2 ≤ D := by
  have hp := Nat.mul_le_mul_right h ht
  have hm3 : 3*h < m := by omega
  have hk2 : 2 ≤ k := by omega
  have heq : t*k = t*(k-2)+2*t := by
    have he : k = (k-2)+2 := by omega
    calc
      t*k = t*((k-2)+2) := congrArg (t * ·) he
      _ = t*(k-2)+2*t := by rw [Nat.mul_add, Nat.mul_comm t 2]
  have hmul := Nat.mul_le_mul_right (k-2) ht
  omega

/-- For t=2, if the full orientation-domain bound fails, either the
    special slot has the maximal early rank or one precise 11-point
    exception remains. The latter requires a separate rank argument. -/
theorem twoSurplusDomainExceptions (k n m h a D : Nat)
    (hh : 2 ≤ h) (hk : m ≤ k) (hn : 2*k < n)
    (hm : n+2*h ≤ 2*k+m) (ha : a < h)
    (hD : n ≤ D+6+a)
    (hfail : (k=m ∧ D<m+1) ∨ (m<k ∧ D<m+2)) :
    a+1=h ∨ (k=5 ∧ m=5 ∧ n=11 ∧ h=2 ∧ a=0 ∧ D=5) := by
  rcases hfail with h1 | h2
  · omega
  · omega

/-- The maximal-early-rank exceptional cases still fit every possible
    singleton list into the common interval. -/
theorem twoSurplusExceptionalCapacity (k n m h a D : Nat)
    (hh : 2 ≤ h) (hk : m ≤ k) (hn : 2*k < n)
    (hm : n+2*h ≤ 2*k+m) (ha : a+1=h)
    (hD : n ≤ D+6+a) :
    h+1 ≤ D ∧ (k=m → m-1≤D) ∧ (m<k → m≤D) := by omega

/-- The exceptional late-special-slot comparison needs only the
    four-element median argument instead of two-deletion orientation. -/
theorem twoLateDomain (k n m h D : Nat)
    (hh : 2 ≤ h) (hk : m ≤ k) (hn : 2*k < n)
    (hm : n+2*h ≤ 2*k+m) (hD : n ≤ D+h+5) :
    m ≤ D ∨ (k=5 ∧ m=5 ∧ n=11 ∧ h=2 ∧ D=4) := by omega

/-- The 11-point case is the only possible short star domain when t=2. -/
theorem twoStarSize (k n m h : Nat)
    (hh : 2 ≤ h) (hk : m ≤ k) (hn : 2*k < n)
    (hm : n+2*h ≤ 2*k+m) :
    12 ≤ n ∨ (n=11 ∧ k=5 ∧ m=5 ∧ h=2) := by omega

/-- For t>=3, A6's disjoint-star size hypotheses follow from visibility
    and a nonconstant negative-deficit class with h>=2. -/
theorem largeStarSize (t k n m h : Nat)
    (ht : 3 ≤ t) (hh : 2 ≤ h) (hk : m ≤ k)
    (hn : t*k < n) (hm : t*h < m) :
    (t+1)*(t+1)+(t+1) ≤ n ∧ 5*(t+1)-3 ≤ n := by
  have hp := Nat.mul_le_mul_left t hh
  have hkbig : 2*t+1 ≤ k := by omega
  have htk := Nat.mul_le_mul_left t hkbig
  have hx : t*(2*t+1)=2*(t*t)+t := by
    rw [Nat.mul_add, Nat.mul_one, ← Nat.mul_assoc, Nat.mul_comm t 2, Nat.mul_assoc]
  rw [hx] at htk
  have hy : (t+1)*(t+1)+(t+1)=t*t+3*t+2 := by
    rw [Nat.add_mul, Nat.mul_add, Nat.mul_one, Nat.one_mul]
    omega
  rw [hy]
  have hsq := Nat.mul_le_mul_right t ht
  omega

/-- The improved rank-shift comparison excludes only two blocks.
    At h=2 the direct first-rank argument needs just one surviving slot. -/
theorem twoRankShiftDomain (n h D : Nat)
    (hh : 2 ≤ h) (hn : 4*h+3 ≤ n) (hD : n ≤ D+6+h) :
    h+2 ≤ D ∨ (h=2 ∧ 1≤D) := by omega

theorem largeRankShiftDomain (t k n m h D : Nat)
    (ht : 3 ≤ t) (hh : 2 ≤ h) (hk : m ≤ k)
    (hn : t*k < n) (hm : t*h < m)
    (hD : n ≤ D+2*(t+1)+h) : h+2 ≤ D := by
  have hp := Nat.mul_le_mul_right h ht
  have hk2 : 2 ≤ k := by omega
  have heq : t*k = t*(k-2)+2*t := by
    have he : k = (k-2)+2 := by omega
    calc
      t*k = t*((k-2)+2) := congrArg (t * ·) he
      _ = t*(k-2)+2*t := by rw [Nat.mul_add, Nat.mul_comm t 2]
  have hmul := Nat.mul_le_mul_right (k-2) ht
  omega

/-- The rank after deleting a different element from a total order. -/
def afterDelete (p q : Fin 5) : Nat := p.val - (if q.val < p.val then 1 else 0)

/-- Five-point exceptional orientation certificate: if the third
    element agrees on all four-subsets, the last three physical
    positions agree, and only the first two may be swapped. -/
theorem fivePointRankThree :
    ∀ a b c d e : Fin 5,
      (a≠b ∧ a≠c ∧ a≠d ∧ a≠e ∧ b≠c ∧ b≠d ∧ b≠e ∧ c≠d ∧ c≠e ∧ d≠e) →
      afterDelete d a = 2 → afterDelete d b = 2 → afterDelete d c = 2 →
      afterDelete c d = 2 → afterDelete c e = 2 →
      c.val=2 ∧ d.val=3 ∧ e.val=4 := by
  intro a b c d e hd hab hbb hcb hdc hec
  rcases hd with ⟨habN,hacN,hadN,haeN,hbcN,hbdN,hbeN,hcdN,hceN,hdeN⟩
  have ab : a.val ≠ b.val := fun h => habN (Fin.ext h)
  have ac : a.val ≠ c.val := fun h => hacN (Fin.ext h)
  have ad : a.val ≠ d.val := fun h => hadN (Fin.ext h)
  have ae : a.val ≠ e.val := fun h => haeN (Fin.ext h)
  have bc : b.val ≠ c.val := fun h => hbcN (Fin.ext h)
  have bd : b.val ≠ d.val := fun h => hbdN (Fin.ext h)
  have be : b.val ≠ e.val := fun h => hbeN (Fin.ext h)
  have cd : c.val ≠ d.val := fun h => hcdN (Fin.ext h)
  have ce : c.val ≠ e.val := fun h => hceN (Fin.ext h)
  have de : d.val ≠ e.val := fun h => hdeN (Fin.ext h)
  simp only [afterDelete] at hab hbb hcb hdc hec
  split at hab <;> split at hbb <;> split at hcb <;> split at hdc <;> split at hec <;> omega

/-- Three points cannot all be on pairwise opposite sides of a pivot. -/
theorem threeSides : ∀ a b c : Bool, a=b ∨ a=c ∨ b=c := by decide

#print axioms oneSurplusAtMostOneSingleton
#print axioms oneSurplusFullSupport
#print axioms goodMarkComplement
#print axioms commonDomainLarge
#print axioms twoSurplusDomainExceptions
#print axioms twoSurplusExceptionalCapacity
#print axioms twoLateDomain
#print axioms twoStarSize
#print axioms largeStarSize
#print axioms twoRankShiftDomain
#print axioms largeRankShiftDomain
#print axioms fivePointRankThree
#print axioms threeSides
end VisibilityRanks91
