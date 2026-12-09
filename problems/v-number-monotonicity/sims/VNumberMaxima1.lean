import Std

namespace VNumberMaxima1

/-- The factor indexed by i activates at power 2+2i. -/
def threshold (i : Nat) : Nat := 2+2*i
/-- The positive jump in the common linear slope is smaller than the drop. -/
def gap (r : Nat) : Nat := 2*(r+1)+1

def offset (r i : Nat) : Nat := (r-i)*gap r

def activeValue (r i k : Nat) : Nat := 2*k-1+offset r i

def penalty (r : Nat) : Nat := 2*threshold r+offset r 0+1

/-- The elementary finite minimum relation, not an assumed minimum operator. -/
def IsMin (r : Nat) (f : Nat → Nat) (a : Nat) : Prop :=
  (∃ i, i ≤ r ∧ f i = a) ∧ ∀ i, i ≤ r → a ≤ f i

theorem min_unique {r : Nat} {f : Nat → Nat} {a b : Nat}
    (ha : IsMin r f a) (hb : IsMin r f b) : a=b := by
  obtain ⟨⟨i, hi, hia⟩, hla⟩ := ha
  obtain ⟨⟨j, hj, hjb⟩, hlb⟩ := hb
  have := hla j hj
  have := hlb i hi
  omega

theorem offset_antitone {r i j : Nat} (h : i ≤ j) : offset r j ≤ offset r i := by
  unfold offset
  exact Nat.mul_le_mul_right _ (by omega)

theorem active_envelope (r : Nat) (v : Nat → Nat → Nat)
    (hactive : ∀ i k, i ≤ r → threshold i ≤ k → v i k = activeValue r i k)
    (hbefore : ∀ i k, i ≤ r → k < threshold i → penalty r ≤ v i k)
    (j k : Nat) (hj : j ≤ r) (hk : threshold j ≤ k)
    (hnext : j=r ∨ k < threshold (j+1)) :
    IsMin r (fun i => v i k) (activeValue r j k) := by
  constructor
  · exact ⟨j,hj,hactive j k hj hk⟩
  · intro i hi
    change activeValue r j k ≤ v i k
    by_cases hij : i ≤ j
    · have hti : threshold i ≤ k := by unfold threshold at *; omega
      rw [hactive i k hi hti]
      have := offset_antitone (r:=r) hij
      unfold activeValue
      omega
    · have hkb : k < threshold i := by
        rcases hnext with h | h
        · omega
        · unfold threshold at *; omega
      have hv := hbefore i k hi hkb
      have hkr : k < threshold r := by unfold threshold at *; omega
      have ho := offset_antitone (r:=r) (i:=0) (j:=j) (by omega)
      unfold activeValue penalty at *
      omega

def predicted (r j k : Nat) : Nat := 2*r*k+activeValue r j k

theorem predicted_rise (r j k : Nat) (hk : 1 ≤ k) :
    predicted r j k < predicted r j (k+1) := by
  unfold predicted activeValue
  rw [Nat.mul_succ]
  omega

theorem offset_step (r j : Nat) (hj : j<r) :
    offset r j = offset r (j+1)+gap r := by
  have h : r-j = (r-(j+1))+1 := by omega
  unfold offset
  rw [h, Nat.add_mul]
  simp

theorem predicted_drop (r j k : Nat) (hj : j<r) (hk : 1 ≤ k) :
    predicted r (j+1) (k+1) + 1 = predicted r j k := by
  have h := offset_step r j hj
  unfold gap at h
  unfold predicted activeValue
  rw [Nat.mul_succ]
  omega

def activeIndex (r k : Nat) : Nat := min r ((k-2)/2)

theorem index_bounds (r k : Nat) (hk : 2 ≤ k) :
    activeIndex r k ≤ r ∧ threshold (activeIndex r k) ≤ k ∧
      (activeIndex r k = r ∨ k < threshold (activeIndex r k+1)) := by
  unfold activeIndex threshold
  omega

theorem index_at (r j k : Nat) (hj : j ≤ r) (hk : threshold j ≤ k)
    (hnext : j=r ∨ k < threshold (j+1)) : activeIndex r k = j := by
  unfold activeIndex threshold at *
  omega

def seq (r k : Nat) : Nat := predicted r (activeIndex r k) k

def StrictPeak (f : Nat → Nat) (k : Nat) : Prop :=
  2 ≤ k ∧ f (k-1) < f k ∧ f (k+1) < f k

/-- Every asserted peak really has a rising left step and a falling right step. -/
theorem each_peak (r j : Nat) (hj : j<r) :
    StrictPeak (seq r) (threshold (j+1)-1) := by
  have h1 : activeIndex r (threshold (j+1)-1)=j := by
    apply index_at <;> (try unfold threshold at *) <;> omega
  have h2 : activeIndex r (threshold (j+1)-1-1)=j := by
    apply index_at <;> (try unfold threshold at *) <;> omega
  have h3 : activeIndex r (threshold (j+1)-1+1)=j+1 := by
    apply index_at <;> (try unfold threshold at *) <;> omega
  unfold StrictPeak seq
  rw [h1,h2,h3]
  constructor
  · unfold threshold; omega
  constructor
  · have h := predicted_rise r j (threshold (j+1)-1-1) (by unfold threshold; omega)
    have he : threshold (j+1)-1-1+1 = threshold (j+1)-1 := by unfold threshold; omega
    simpa only [he] using h
  · have h := predicted_drop r j (threshold (j+1)-1) hj (by unfold threshold; omega)
    omega

/-- The right step can fall only at one of the designated transition powers.
    Together with each_peak this gives exactly r interior strict maxima.
    No knowledge of the first power is needed. -/
theorem only_peak (r k : Nat) (hk : 2 ≤ k)
    (hfall : seq r (k+1) < seq r k) : ∃ j, j<r ∧ k=threshold (j+1)-1 := by
  let j := activeIndex r k
  obtain ⟨hj, hkj, hn⟩ := index_bounds r k hk
  change j ≤ r at hj
  change threshold j ≤ k at hkj
  change j=r ∨ k<threshold (j+1) at hn
  by_cases h : j<r ∧ k+1=threshold (j+1)
  · exact ⟨j,h.1,by omega⟩
  · have he : activeIndex r (k+1)=j := by
      apply index_at r j (k+1) hj (by omega)
      by_cases hjr : j=r
      · exact Or.inl hjr
      · right
        rcases hn with hh | hh
        · contradiction
        · have hjlt : j<r := by omega
          have hne : k+1 ≠ threshold (j+1) := fun he => h ⟨hjlt,he⟩
          omega
    unfold seq at hfall
    change predicted r (activeIndex r (k+1)) (k+1) < predicted r j k at hfall
    rw [he] at hfall
    have := predicted_rise r j k (by omega)
    omega

/-- Exact peak locus for any sequence equal to the proved envelope from k=2,
    including arbitrary first-power behavior. -/
theorem exact_peak_locus (r : Nat) (f : Nat → Nat)
    (hf : ∀ k, 2 ≤ k → f k=seq r k) (k : Nat) :
    StrictPeak f k ↔ ∃ j, j<r ∧ k=threshold (j+1)-1 := by
  constructor
  · intro hp
    obtain ⟨hk,_,hr⟩ := hp
    rw [hf (k+1) (by omega), hf k hk] at hr
    exact only_peak r k hk hr
  · rintro ⟨j,hj,rfl⟩
    have hp := each_peak r j hj
    unfold StrictPeak at *
    have h1 : 2 ≤ threshold (j+1)-1-1 := by unfold threshold; omega
    have h2 : 2 ≤ threshold (j+1)-1 := by unfold threshold; omega
    have h3 : 2 ≤ threshold (j+1)-1+1 := by unfold threshold; omega
    rwa [hf _ h1, hf _ h2, hf _ h3]

#print axioms active_envelope
#print axioms predicted_drop
#print axioms each_peak
#print axioms only_peak
#print axioms exact_peak_locus

end VNumberMaxima1
