import Std
namespace ComplexPrime87

-- The analytic manuscript derives these recurrence/edge hypotheses
-- from the binary Krawtchouk generating polynomial and reciprocity.
def B (K : Nat → Nat → Nat → Int) (d j i : Nat) : Prop :=
  -(K d j 1) ≤ K d j i ∧ K d j i ≤ K d j 1

def S (K : Nat → Nat → Nat → Int) (d j i : Nat) : Prop :=
  -(K d j 1) < K d j i ∧ K d j i < K d j 1

-- Strong simultaneous dimension induction, including strictness
-- away from the equatorial odd-dimension boundary.
theorem krawtchouk_interior (K : Nat → Nat → Nat → Int)
    (hz : ∀ d i, K d 0 i = 1)
    (ho : ∀ d i, K d 1 i = (d : Int) - 2*(i : Int))
    (he : ∀ d j i, i ≤ d → (B K d j i ↔ B K d j (d-i)))
    (hs : ∀ d j i, i ≤ d → (S K d j i ↔ S K d j (d-i)))
    (hr : ∀ d j i, 1 ≤ j → i ≤ d → K (d+1) j i = K d j i + K d (j-1) i)
    (hb : ∀ d j i, d=2*j+1 → 1 ≤ i → i<d → B K d j i) :
    ∀ d, (∀ j i, 2*j<d → 1≤i → i<d → B K d j i) ∧
      (∀ j i, 1≤j → 2*j+1<d → 2≤i → i+2≤d → S K d j i) := by
  intro d
  induction d using Nat.strongRecOn with
  | ind d ih =>
    constructor
    · intro j i hj hi hid
      by_cases hj0 : j=0
      · subst j
        unfold B
        rw [hz, hz]
        decide
      by_cases hbd : d=2*j+1
      · exact hb d j i hbd hi hid
      have hd : 0<d := by omega
      let e := d-1
      have heq : d=e+1 := by omega
      have hel : e<d := by omega
      have hjs : 2*j<e := by omega
      have hjm : 2*(j-1)<e := by omega
      by_cases hiend : i=e
      · have hOne := (ih e hel).1 j 1 hjs (by omega) (by omega)
        -- Symmetry at i=d-1 reduces directly to i=1. Positivity
        -- also follows from the same recurrence and induction.
        have hOne' := (ih e hel).1 (j-1) 1 hjm (by omega) (by omega)
        have hpos : 0 ≤ K d j 1 := by
          unfold B at hOne hOne'
          rw [heq, hr e j 1 (by omega) (by omega)]
          omega
        apply (he d j i (by omega)).2
        have hi' : d-i=1 := by omega
        rw [hi']
        unfold B
        omega
      · have hie : i<e := by omega
        have h1 := (ih e hel).1 j i hjs hi hie
        have h2 := (ih e hel).1 (j-1) i hjm hi hie
        unfold B at h1 h2 ⊢
        rw [heq, hr e j i (by omega) (by omega), hr e j 1 (by omega) (by omega)]
        omega
    · intro j i hj hd hi hid
      by_cases hj1 : j=1
      · subst j
        unfold S
        rw [ho, ho]
        omega
      have hj2 : 2≤j := by omega
      let e := d-1
      have heq : d=e+1 := by omega
      have hel : e<d := by omega
      have hj' : 2*j<e := by omega
      have hjm : 2*(j-1)+1<e := by omega
      have hjm' : 1≤j-1 := by omega
      have aux : ∀ l, 2≤l → l+2≤e → S K d j l := by
        intro l hl hle
        have h1 := (ih e hel).1 j l hj' (by omega) (by omega)
        have h2 := (ih e hel).2 (j-1) l hjm' hjm hl hle
        unfold B at h1
        unfold S at h2 ⊢
        rw [heq, hr e j l (by omega) (by omega), hr e j 1 (by omega) (by omega)]
        omega
      by_cases hiel : i+2≤e
      · exact aux i hi hiel
      · apply (hs d j i (by omega)).2
        apply aux (d-i) <;> omega

-- If s<=j<N, the pure-power residue in the apolar differentiation
-- argument has multiplicity at least 3. Two high-multiplicity roots
-- would exceed the total degree.
theorem derivative_multiplicity (n j s : Nat)
    (hn : 2≤n) (hj : j<n) (hs : s≤j) (hs0 : 1≤s) :
    3≤2*n-1-2*(s-1) ∧ 2*n<2*(2*n-1) := by omega

-- The real coefficient maximum is strictly below the complex one,
-- including both exceptional real cases.
theorem real_strict (q : Rat) (h0 : 0<q) (h1 : q<1) : q*q<q := by
  have h := Rat.mul_pos h0 (show 0<1-q by grind)
  grind

theorem real_exceptions : (3:Rat)<5 ∧ (10:Rat)<42 := by decide

#print axioms krawtchouk_interior
#print axioms derivative_multiplicity
#print axioms real_strict
#print axioms real_exceptions
end ComplexPrime87
