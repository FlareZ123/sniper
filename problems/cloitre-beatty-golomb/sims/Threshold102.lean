import Std

namespace BeattyThreshold102

def Iter (a : Int → Int) : Nat → Int → Int
  | 0, x => x
  | k+1, x => a (Iter a k x)

def InvIter (b : Int → Int) : Nat → Int → Int
  | 0, m => m
  | k+1, m => InvIter b k (b m)

theorem iterate_threshold (a b : Int → Int)
    (h : ∀ x m, m ≤ a x ↔ b m ≤ x) (k : Nat) (x m : Int) :
    m ≤ Iter a k x ↔ InvIter b k m ≤ x := by
  induction k generalizing m with
  | zero => rfl
  | succ k ih =>
    simp only [Iter, InvIter]
    rw [h, ih]

theorem equality_from_thresholds (u v : Int)
    (h : ∀ m : Int, m ≤ u ↔ m ≤ v) : u = v := by
  have hu := (h u).mp (by omega)
  have hv := (h v).mpr (by omega)
  omega

theorem threshold_pair (T : Int → Int) (R B : Int)
    (hmono : ∀ x y, x ≤ y → T x ≤ T y)
    (hhi : B ≤ T (max R B))
    (hlo : R < B → T (B-1) < B) (n : Int) (hn : R ≤ n) :
    B ≤ T n ↔ B ≤ n := by
  constructor
  · intro h
    by_cases hnB : B ≤ n
    · exact hnB
    · have hb : n ≤ B-1 := by omega
      have ht := hmono n (B-1) hb
      have hh := hlo (by omega)
      omega
  · intro h
    have hmax : max R B ≤ n := by omega
    have ht := hmono _ _ hmax
    omega

theorem threshold_pair_necessary (T : Int → Int) (R B : Int)
    (h : ∀ n, R ≤ n → (B ≤ T n ↔ B ≤ n)) :
    B ≤ T (max R B) ∧ (R < B → T (B-1) < B) := by
  constructor
  · apply (h _ (by omega)).mpr
    omega
  · intro hr
    by_cases ht : T (B-1) < B
    · exact ht
    · have hb : B ≤ T (B-1) := by omega
      have hh := (h (B-1) (by omega)).mp hb
      omega

theorem iterate_defect_equiv (a b T : Int → Int)
    (h : ∀ x m, m ≤ a x ↔ b m ≤ x) (j : Nat) (R : Int) :
    (∀ n, R ≤ n → Iter a j (T n) = Iter a j n) ↔
    (∀ m n, R ≤ n → (InvIter b j m ≤ T n ↔ InvIter b j m ≤ n)) := by
  constructor
  · intro hs m n hn
    rw [← iterate_threshold a b h, ← iterate_threshold a b h, hs n hn]
  · intro hs n hn
    apply equality_from_thresholds
    intro m
    rw [iterate_threshold a b h, iterate_threshold a b h]
    exact hs m n hn

theorem iterate_stabilizes_from_first (a T : Int → Int) (R : Int)
    (h : ∀ n, R ≤ n → a (T n) = a n) (j : Nat) (n : Int) (hn : R ≤ n) :
    Iter a (j+1) (T n) = Iter a (j+1) n := by
  induction j with
  | zero => simpa [Iter] using h n hn
  | succ j ih => exact congrArg a ih

theorem floor_shift_bounds (D L U : Int) (hDL : L ≤ D) (hDU : D < U) :
    0 ≤ D-L ∧ D-U < 0 := by omega

-- A nonzero constant displacement cannot preserve a monotone unbounded map on a tail.
theorem no_nonzero_constant_defect (f : Int → Int) (R mu : Int)
    (hmono : ∀ x y, x ≤ y → f x ≤ f y)
    (hunb : ∀ M, ∃ n, R ≤ n ∧ M < f n)
    (h : ∀ n, R ≤ n → f (n+mu) = f n) : mu = 0 := by
  by_cases hmu : mu = 0
  · exact hmu
  · have hone : ∀ n, R ≤ n → f (n+1) = f n := by
      intro n hn
      by_cases hp : 0 < mu
      · have h1 := hmono n (n+1) (by omega)
        have h2 := hmono (n+1) (n+mu) (by omega)
        rw [h n hn] at h2
        omega
      · have hn' : R ≤ n+1 := by omega
        have h1 := hmono (n+1+mu) n (by omega)
        rw [h (n+1) hn'] at h1
        have h2 := hmono n (n+1) (by omega)
        omega
    have hconst : ∀ k : Nat, f (R+k) = f R := by
      intro k
      induction k with
      | zero => simp
      | succ k ih =>
        have h' := hone (R+(k : Int)) (by omega)
        have eq : R + (Nat.succ k : Int) = R + (k : Int) + 1 := by omega
        rw [eq, h', ih]
    obtain ⟨n, hn, hgt⟩ := hunb (f R)
    let k := (n-R).toNat
    have heq : n = R+(k : Int) := by dsimp [k]; omega
    rw [heq, hconst] at hgt
    omega

#print axioms iterate_threshold
#print axioms equality_from_thresholds
#print axioms threshold_pair
#print axioms threshold_pair_necessary
#print axioms iterate_defect_equiv
#print axioms iterate_stabilizes_from_first
#print axioms floor_shift_bounds
#print axioms no_nonzero_constant_defect
end BeattyThreshold102
