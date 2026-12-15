import Std

namespace SparseThreshold25

/-- Independent literal translation of sums over consecutive entries. -/
def mass (f : Nat → Nat) (h : Nat) : Nat → Nat
  | 0 => 0
  | k+1 => mass f h k + f (h+k)

def heavyCount (f : Nat → Nat) (n p q : Nat) : Nat :=
  mass (fun i => if p*mass f 0 n ≤ q*n*f i then 1 else 0) 0 n

def Sparse (f : Nat → Nat) (n p q : Nat) : Prop :=
  q*heavyCount f n p q ≤ p*n

theorem mass_mono (f g : Nat → Nat) (h k : Nat)
    (H : ∀ i, h ≤ i → i < h+k → f i ≤ g i) : mass f h k ≤ mass g h k := by
  induction k with
  | zero => exact Nat.le_refl 0
  | succ k ih =>
    unfold mass
    exact Nat.add_le_add (ih (fun i hi hj => H i hi (by omega))) (H (h+k) (by omega) (by omega))

/-- Both changes when increasing a sparsity threshold are in the favorable direction. -/
theorem sparse_mono (f : Nat → Nat) (n p q r s : Nat)
    (hq : 0 < q) (hs : 0 < s) (hcross : p*s ≤ r*q)
    (H : Sparse f n p q) : Sparse f n r s := by
  let S := mass f 0 n
  have hcount : heavyCount f n r s ≤ heavyCount f n p q := by
    unfold heavyCount
    apply mass_mono
    intro i _ _
    by_cases h : r*S ≤ s*n*f i
    · have hsmall : p*S ≤ q*n*f i := by
        apply Nat.le_of_mul_le_mul_left _ hs
        calc
          s*(p*S) = (p*s)*S := by ac_rfl
          _ ≤ (r*q)*S := Nat.mul_le_mul_right _ hcross
          _ = q*(r*S) := by ac_rfl
          _ ≤ q*(s*n*f i) := Nat.mul_le_mul_left _ h
          _ = s*(q*n*f i) := by ac_rfl
      change (if r*S ≤ s*n*f i then 1 else 0) ≤ (if p*S ≤ q*n*f i then 1 else 0)
      simp [h, hsmall]
    · change (if r*S ≤ s*n*f i then 1 else 0) ≤ (if p*S ≤ q*n*f i then 1 else 0)
      simp [h]
  unfold Sparse at H ⊢
  apply Nat.le_of_mul_le_mul_left _ hq
  calc
    q*(s*heavyCount f n r s) = s*(q*heavyCount f n r s) := by ac_rfl
    _ ≤ s*(q*heavyCount f n p q) := Nat.mul_le_mul_left _ (Nat.mul_le_mul_left _ hcount)
    _ ≤ s*(p*n) := Nat.mul_le_mul_left _ H
    _ = (p*s)*n := by ac_rfl
    _ ≤ (r*q)*n := Nat.mul_le_mul_right _ hcross
    _ = q*(r*n) := by ac_rfl

/-- An arbitrary positive rational input threshold u/v dominates 1/v. -/
theorem reciprocal_to_rational (f : Nat → Nat) (n u v : Nat)
    (hu : 0 < u) (hv : 0 < v) (H : Sparse f n 1 v) : Sparse f n u v := by
  exact sparse_mono f n 1 v u v hv hv (Nat.mul_le_mul_right v (by omega)) H

/-- Source-level rational assertion, with all grouping choices made after the witness. -/
def RationalNegation : Prop :=
  ∀ p q m u v L : Nat, 0<p → p<q → 0<m → 0<u → 0<v →
    ∃ (n : Nat) (f : Nat → Nat), m≤n ∧ L≤n ∧ (∀ i, i<n → 0<f i) ∧ Sparse f n u v ∧
      ∀ mp h k, 0<mp → mp≤m → 0<k → h+mp*k≤n →
        ¬Sparse (fun j => mass f (h+j*k) k) mp p q

/-- Pure logical transfer from a reciprocal-input theorem of the author's strength. -/
theorem lift_counterexample
    (H : ∀ p q m d L : Nat, 0<p → p<q → 0<m → 0<d →
      ∃ (n : Nat) (f : Nat → Nat), m≤n ∧ L≤n ∧ (∀ i, i<n → 0<f i) ∧ Sparse f n 1 d ∧
        ∀ mp h k, 0<mp → mp≤m → 0<k → h+mp*k≤n →
          (∀ i, i<mp → ∀ j, j<mp → p*mass f (h+i*k) k < q*mass f (h+j*k) k) ∧
          ¬Sparse (fun j => mass f (h+j*k) k) mp p q) : RationalNegation := by
  intro p q m u v L hp hpq hm hu hv
  obtain ⟨n,f,hnm,hnL,hpos,hsp,hgroup⟩ := H p q m v L hp hpq hm hv
  exact ⟨n,f,hnm,hnL,hpos,reciprocal_to_rational f n u v hu hv hsp,
    fun mp h k hmp hmpm hk hb => (hgroup mp h k hmp hmpm hk hb).2⟩

#print axioms sparse_mono
#print axioms reciprocal_to_rational
#print axioms lift_counterexample
end SparseThreshold25
