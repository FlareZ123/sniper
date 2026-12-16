import Std

/- The arithmetic core of the two-chain transfer lemma.  `forced i` means
   membership at i in every positive-mass word.  `jumpFrom/To` indicate
   allowed long edges of the given parity.  Adjacent marginal capacities
   forbid consecutive forced positions.  The propagation hypotheses are
   consequences of a walk with jumps 1, 2, or a listed long edge. -/
namespace ModuleParity18

theorem forward
    (forced jumpFrom : Nat → Prop) (L a : Nat)
    (hLa : L ≤ a) (hstart : forced L)
    (hnojump : ∀ i, L ≤ i → i < a → (i - L) % 2 = 0 → ¬ jumpFrom i)
    (hstep : ∀ i, forced i → ¬ jumpFrom i → i + 2 ≤ a → forced (i+2)) :
    ∀ t, L + 2*t ≤ a → forced (L + 2*t) := by
  intro t
  induction t with
  | zero => intro _; simpa using hstart
  | succ t ih =>
    intro ht
    have hi : L + 2*t ≤ a := by omega
    have hj : ¬ jumpFrom (L + 2*t) := by
      apply hnojump <;> omega
    have hs := hstep (L + 2*t) (ih hi) hj (by omega)
    have heq : L + 2 * (t+1) = L + 2*t+2 := by omega
    rw [heq]
    exact hs

theorem backward
    (forced jumpTo : Nat → Prop) (b R : Nat)
    (hbR : b ≤ R) (hend : forced R)
    (hnojump : ∀ i, b < i → i ≤ R → (R - i) % 2 = 0 → ¬ jumpTo i)
    (hstep : ∀ i, forced i → ¬ jumpTo i → b+2 ≤ i → forced (i-2)) :
    ∀ t, b + 2*t ≤ R → forced (R - 2*t) := by
  intro t
  induction t with
  | zero => intro _; simpa using hend
  | succ t ih =>
    intro ht
    have hi : b + 2*t ≤ R := by omega
    have hj : ¬ jumpTo (R - 2*t) := by
      apply hnojump <;> omega
    have hs := hstep (R - 2*t) (ih hi) hj (by omega)
    have heq : R - 2 * (t+1) = R - 2*t-2 := by omega
    rw [heq]
    exact hs

/-- Forward and backward forced parities collide if their intervals touch. -/
theorem collision
    (forced jumpFrom jumpTo : Nat → Prop) (L a b R : Nat)
    (ha : L ≤ a) (hb : L < b) (hbr : b ≤ R)
    (hcover : b ≤ a+1) (hpar : (b-L) % 2 = 1) (hparR : (R-b) % 2 = 0)
    (hstart : forced L) (hend : forced R)
    (hnoF : ∀ i, L ≤ i → i < a → (i-L)%2=0 → ¬ jumpFrom i)
    (hnoB : ∀ i, b < i → i ≤ R → (R-i)%2=0 → ¬ jumpTo i)
    (hforward : ∀ i, forced i → ¬ jumpFrom i → i+2≤a → forced (i+2))
    (hbackward : ∀ i, forced i → ¬ jumpTo i → b+2≤i → forced (i-2))
    (hcap : ∀ i, ¬ (forced i ∧ forced (i+1))) : False := by
  have hf := forward forced jumpFrom L a ha hstart hnoF hforward ((b-1-L)/2) (by omega)
  have he := backward forced jumpTo b R hbr hend hnoB hbackward ((R-b)/2) (by omega)
  have hf' : forced (b-1) := by
    have h : L + 2*((b-1-L)/2) = b-1 := by omega
    rwa [h] at hf
  have he' : forced b := by
    have h : R - 2*((R-b)/2) = b := by omega
    rwa [h] at he
  have h : b-1+1=b := by omega
  exact hcap (b-1) ⟨hf', h.symm ▸ he'⟩

/-- In a sorted special-position list with all L-parity positions before
    the other parity, a late forward long jump and an early backward
    long jump have stopping indices a=u-1 and b=v+1 with b<=a+1. -/
theorem ordered_stops (u v : Nat) (h : v < u) : v+1 ≤ (u-1)+1 := by omega

#print axioms forward
#print axioms backward
#print axioms collision
#print axioms ordered_stops
end ModuleParity18
