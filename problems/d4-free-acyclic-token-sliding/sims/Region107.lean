import Std

/-! Core arithmetic of the barrier/wrap characterization.
No external axioms; integers are universal-cover positions. The graph-model
identification and the reachability/path-lifting arguments are in the paper. -/
namespace Region107

-- A strictly increasing integer sequence grows by at least the index distance.
theorem lower_step (x : Nat → Int) (m : Nat)
    (inc : ∀ i, i+1<m → x i+1 ≤ x (i+1)) :
    ∀ i, i<m → x 0+(i:Int) ≤ x i := by
  intro i hi
  induction i with
  | zero => simp
  | succ i ih =>
    have h := ih (by omega)
    have h' := inc i hi
    omega

theorem interval_step (x : Nat → Int) (m : Nat)
    (inc : ∀ i, i+1<m → x i+1 ≤ x (i+1)) (i d : Nat)
    (hi : i+d<m) : x i+(d:Int) ≤ x (i+d) := by
  induction d with
  | zero => simp
  | succ d ih =>
    have h := ih (by omega)
    have h' := inc (i+d) (by omega)
    rw [show i+(d+1) = i+d+1 by omega] at hi ⊢
    omega

-- A backward wrap crossing barrier s retains exactly its k-1 positions
-- after s. This rules out a wrap skipping two barriers.
theorem forced_prefix (x : Nat → Int) (m : Nat) (s : Int)
    (hm : 0<m) (hstart : s<x 0)
    (hend : x (m-1)≤s+(m:Int))
    (inc : ∀ i, i+1<m → x i+1≤x (i+1)) :
    ∀ i, i<m → x i=s+1+(i:Int) := by
  intro i hi
  have h := lower_step x m inc i hi
  have h' := interval_step x m inc i (m-1-i) (by omega)
  rw [show i+(m-1-i)=m-1 by omega] at h'
  omega

-- No nonwrap slide across a barrier: k distinct positions strictly after s
-- cannot fit in a window ending at s+k-1.
theorem cannot_cross (x : Nat → Int) (k : Nat) (s : Int)
    (hk : 0<k) (hstart : s<x 0)
    (hend : x (k-1)≤s+(k:Int)-1)
    (inc : ∀ i, i+1<k → x i+1≤x (i+1)) : False := by
  have h := lower_step x k inc (k-1) (by omega)
  omega

-- The lexicographically/coordinatewise minimal feasible prefix for a chosen
-- donor block. h is the start of the earliest allowed block.
def clip (a : Nat → Int) (h : Int) : Nat → Int
  | 0 => max (a 0) h
  | i+1 => max (a (i+1)) (clip a h i+1)

theorem clip_ge (a : Nat → Int) (h : Int) (i : Nat) : a i ≤ clip a h i := by
  cases i <;> simp [clip, Int.le_max_left]

theorem clip_inc (a : Nat → Int) (h : Int) (i : Nat) :
    clip a h i+1 ≤ clip a h (i+1) := by
  simp [clip, Int.le_max_right]

-- Every feasible prefix dominates the canonical clip.
theorem clip_le (a u : Nat → Int) (h : Int) (m : Nat)
    (hu : ∀ i, i<m → a i≤u i) (hstart : h≤u 0)
    (inc : ∀ i, i+1<m → u i+1≤u (i+1)) :
    ∀ i, i<m → clip a h i≤u i := by
  intro i hi
  induction i with
  | zero =>
    have h0 := hu 0 hi
    exact Int.max_le.mpr ⟨h0,hstart⟩
  | succ i ih =>
    have h1 := ih (by omega)
    have h2 := inc i hi
    have h3 := hu (i+1) hi
    simp [clip]; omega

-- In the same region, donor blocks increase the clipping lower bound;
-- thus the first feasible donor is componentwise minimal.
theorem clip_monotone (a b : Nat → Int) (h g : Int) (m : Nat)
    (hab : ∀ i, i<m → a i≤b i) (hhg : h≤g) :
    ∀ i, i<m → clip a h i≤clip b g i := by
  apply clip_le
  · intro i hi; exact Int.le_trans (hab i hi) (clip_ge b g i)
  · simp [clip]; omega
  · intro i _; exact clip_inc b g i

-- For a postwrap state the first block contains a single token. The earliest
-- donor threshold h is therefore <= a 1. Inserting a new first token and
-- dropping the old last cannot increase the tuple: the prefix shift inequality.
theorem clip_shift_le (a : Nat → Int) (h : Int) (m : Nat)
    (hh : h≤a 1) (inc : ∀ i, i+1<m+1 → a i+1≤a (i+1)) :
    ∀ i, i<m → clip a h i≤a (i+1) := by
  intro i hi
  induction i with
  | zero =>
    have h1 : a 0+1≤a 1 := inc 0 (by omega)
    change max (a 0) h≤a 1
    exact Int.max_le.mpr ⟨by omega,hh⟩
  | succ i ih =>
    have h1 := ih (by omega)
    have h2 := inc (i+1) (by omega)
    simp [clip]; omega

-- Periodic weighted regularity of an odd cyclic quotient forces all weights
-- equal. This is used in the separate regular U5-free triple theorem.
theorem max_step (r M : Nat) (s : Nat → Nat)
    (period : ∀ i, s (i+(2*r+1))=s i)
    (balance : ∀ i, s i+s (i+1)=2*s (i+r+1))
    (bound : ∀ i, s i≤M) {j : Nat} (hj : s j=M) : s (j+r+1)=M := by
  have h := balance (j+r)
  rw [show j+r+r+1=j+(2*r+1) by omega, period j, hj] at h
  have h1 := bound (j+r)
  have h2 := bound (j+r+1)
  omega

theorem max_next (r M : Nat) (s : Nat → Nat)
    (period : ∀ i, s (i+(2*r+1))=s i)
    (balance : ∀ i, s i+s (i+1)=2*s (i+r+1))
    (bound : ∀ i, s i≤M) {j : Nat} (hj : s j=M) : s (j+1)=M := by
  have h := max_step r M s period balance bound hj
  have h' := max_step r M s period balance bound h
  rw [show j+r+1+r+1=j+1+(2*r+1) by omega, period (j+1)] at h'
  exact h'

theorem max_all (r M : Nat) (s : Nat → Nat)
    (period : ∀ i, s (i+(2*r+1))=s i)
    (balance : ∀ i, s i+s (i+1)=2*s (i+r+1))
    (bound : ∀ i, s i≤M) {j : Nat} (hj : s j=M) : ∀ i, s i=M := by
  have tail : ∀ d, s (j+d)=M := by
    intro d; induction d with
    | zero => simpa using hj
    | succ d ih =>
      have h := max_next r M s period balance bound ih
      simpa [Nat.add_assoc] using h
  have per : ∀ i d, s (i+d*(2*r+1))=s i := by
    intro i d; induction d with
    | zero => simp
    | succ d ih =>
      rw [Nat.succ_mul, ← Nat.add_assoc, period, ih]
  intro i
  have hle : j≤i+j*(2*r+1) := by
    have h : j*1≤j*(2*r+1) := Nat.mul_le_mul_left j (by omega)
    omega
  have h := tail (i+j*(2*r+1)-j)
  rw [show j+(i+j*(2*r+1)-j)=i+j*(2*r+1) by omega, per i j] at h
  exact h

#print axioms forced_prefix
#print axioms cannot_cross
#print axioms clip_le
#print axioms clip_monotone
#print axioms clip_shift_le
#print axioms max_all
end Region107
