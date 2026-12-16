import Std

/-! Arithmetic of the uniform onset and period theorem for Euler-Chow ray
series. All slopes may vary; the threshold depends only on fixed offsets. -/
namespace UniformRay108

theorem positive_slope (a b : Int) (n : Nat) (ha : 0 < a) (hn : b.natAbs < n) :
    b < (n : Int)*a := by
  have h1 : (1 : Int) ≤ a := by omega
  have h2 := Int.mul_le_mul_of_nonneg_left h1 (Int.natCast_nonneg n)
  rw [Int.mul_one] at h2
  have hb : b ≤ (b.natAbs : Int) := Int.le_natAbs
  omega

theorem negative_slope (a b : Int) (n : Nat) (ha : a < 0) (hn : b.natAbs < n) :
    (n : Int)*a < b := by
  have h := positive_slope (-a) (-b) n (by omega) (by simpa using hn)
  rw [Int.mul_neg] at h
  omega

/-- The equality status is independent of every n beyond |offset|. -/
theorem equality_stable (a b : Int) (n m : Nat) (hn : b.natAbs < n) (hm : b.natAbs < m) :
    ((n : Int)*a=b) ↔ ((m : Int)*a=b) := by
  by_cases ha : a=0
  · simp [ha]
  · by_cases hp : 0<a
    · have h1 := positive_slope a b n hp hn
      have h2 := positive_slope a b m hp hm
      omega
    · have h1 := negative_slope a b n (by omega) hn
      have h2 := negative_slope a b m (by omega) hm
      omega

/-- The half-space status is independent of every n beyond |offset|. -/
theorem inequality_stable (a b : Int) (n m : Nat) (hn : b.natAbs < n) (hm : b.natAbs < m) :
    (b ≤ (n : Int)*a) ↔ (b ≤ (m : Int)*a) := by
  by_cases ha : a=0
  · simp [ha]
  · by_cases hp : 0<a
    · have h1 := positive_slope a b n hp hn
      have h2 := positive_slope a b m hp hm
      omega
    · have h1 := negative_slope a b n (by omega) hn
      have h2 := negative_slope a b m (by omega) hm
      omega

def Integral (T n : Nat) (a b : Int) : Prop := ∃ k : Int, (n : Int)*a-b=(T : Int)*k

/-- The congruence condition is periodic with T for every signed slope. -/
theorem congruence_stable (T n : Nat) (a b : Int) : Integral T n a b ↔ Integral T (n+T) a b := by
  constructor
  · rintro ⟨k,hk⟩
    refine ⟨k+a,?_⟩
    rw [Int.natCast_add,Int.add_mul,Int.mul_add]
    omega
  · rintro ⟨k,hk⟩
    refine ⟨k-a,?_⟩
    rw [Int.natCast_add,Int.add_mul] at hk
    rw [Int.mul_sub]
    omega

inductive Kind where
  | equality
  | inequality
  | congruence

structure Atom where
  kind : Kind
  slope : Int
  offset : Int

def Holds (T n : Nat) (a : Atom) : Prop :=
  match a.kind with
  | .equality => (n : Int)*a.slope=a.offset
  | .inequality => a.offset ≤ (n : Int)*a.slope
  | .congruence => Integral T n a.slope a.offset

def cutoff (xs : List Atom) : Nat := (xs.map (fun a => a.offset.natAbs)).sum

theorem offset_le_cutoff (xs : List Atom) (a : Atom) (ha : a ∈ xs) : a.offset.natAbs ≤ cutoff xs := by
  induction xs with
  | nil => simp at ha
  | cons x xs ih =>
    rcases List.mem_cons.mp ha with h | h
    · subst x
      simp [cutoff]
    · have h' := ih h
      unfold cutoff at *
      simp only [List.map_cons,List.sum_cons]
      omega

/-- Every finite collection of span, half-space and congruence tests is
periodic beyond a cutoff independent of the slopes. -/
theorem all_tests_stable (T n : Nat) (xs : List Atom) (hn : cutoff xs < n) :
    (∀ a ∈ xs, Holds T n a) ↔ (∀ a ∈ xs, Holds T (n+T) a) := by
  have h : ∀ a ∈ xs, Holds T n a ↔ Holds T (n+T) a := by
    intro a ha
    have hb := offset_le_cutoff xs a ha
    have h1 : a.offset.natAbs < n := by omega
    have h2 : a.offset.natAbs < n+T := by omega
    cases a with
    | mk k s b =>
      cases k
      · exact equality_stable s b n (n+T) h1 h2
      · exact inequality_stable s b n (n+T) h1 h2
      · exact congruence_stable T n s b
  exact ⟨fun h0 a ha => (h a ha).mp (h0 a ha),fun h0 a ha => (h a ha).mpr (h0 a ha)⟩

theorem all_tests_multiple (T n k : Nat) (xs : List Atom) (hn : cutoff xs < n) :
    (∀ a ∈ xs, Holds T n a) ↔ (∀ a ∈ xs, Holds T (n+k*T) a) := by
  induction k with
  | zero => simp
  | succ k ih =>
    have h := all_tests_stable T (n+k*T) xs (by omega)
    rw [Nat.succ_mul,← Nat.add_assoc]
    exact ih.trans h

#print axioms positive_slope
#print axioms negative_slope
#print axioms equality_stable
#print axioms inequality_stable
#print axioms congruence_stable
#print axioms all_tests_stable
#print axioms all_tests_multiple
end UniformRay108
