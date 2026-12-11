import Std
namespace Mobius111

/-- A position and its reflected partner both lie in [0,w]
    exactly when it lies in the intersection of the two strips. -/
theorem intersection (w c x : Int) :
    (0 ≤ x ∧ x ≤ w ∧ 0 ≤ c-x ∧ c-x ≤ w) ↔
    (max 0 (c-w) ≤ x ∧ x ≤ min w c) := by
  simp only [Int.max_le, Int.le_min]
  omega

theorem intersectionWidth (w c : Int) (hw : 0 ≤ w) (hc : 0 ≤ c ∧ c ≤ 2*w) :
    min w c - max 0 (c-w) = min c (2*w-c) := by
  by_cases h : c ≤ w
  · rw [Int.min_eq_right h, Int.max_eq_left (by omega : c-w ≤ 0), Int.min_eq_left (by omega : c ≤ 2*w-c)]
    omega
  · rw [Int.min_eq_left (by omega : w ≤ c), Int.max_eq_right (by omega : 0 ≤ c-w), Int.min_eq_right (by omega : 2*w-c ≤ c)]
    omega

theorem reflectedAfterShift (w c x : Int) :
    c-x - max 0 (c-w) =
      (min w c - max 0 (c-w)) - (x-max 0 (c-w)) := by
  by_cases h : c ≤ w
  · rw [Int.min_eq_right h, Int.max_eq_left (by omega : c-w ≤ 0)]
    omega
  · rw [Int.min_eq_left (by omega : w ≤ c), Int.max_eq_right (by omega : 0 ≤ c-w)]
    omega

/-- Ordinary major-index descents in complementary halves pair into turns. -/
def desc (a b : Bool) : Nat := (a && !b).toNat

def turn (a b : Bool) : Nat := (a != b).toNat

theorem pairedTurn (a b : Bool) : desc a b + desc (!a) (!b) = turn a b := by
  cases a <;> cases b <;> decide

theorem pairedMaj (a b : Bool) (n i : Nat) :
    i*desc a b + (n+i)*desc (!a) (!b) =
      i*turn a b + n*desc (!a) (!b) := by
  cases a <;> cases b <;> simp [desc, turn] <;> omega

theorem boundaryPair (a : Bool) : desc true a + desc false (!a) = turn true a := by
  cases a <;> decide

/-- Repeated ordinary periodic shifts. -/
theorem repeatSame (f : Nat → Bool) (g : Nat) (h : ∀ i, f (i+g) = f i) (i d : Nat) :
    f (i+g*d) = f i := by
  induction d with
  | zero => simp
  | succ d ih =>
    rw [Nat.mul_succ, ← Nat.add_assoc, h, ih]

def flipN (d : Nat) (b : Bool) : Bool := if d % 2 = 0 then b else !b

theorem flipSucc (d : Nat) (b : Bool) : (!flipN d b) = flipN (d+1) b := by
  unfold flipN
  by_cases h : d % 2 = 0
  · have h' : (d+1)%2 ≠ 0 := by omega
    simp [h,h']
  · have h' : (d+1)%2 = 0 := by omega
    simp [h,h']

theorem repeatAnti (f : Nat → Bool) (g : Nat) (h : ∀ i, f (i+g) = !f i) (i d : Nat) :
    f (i+g*d) = flipN d (f i) := by
  induction d with
  | zero => simp [flipN]
  | succ d ih => rw [Nat.mul_succ, ← Nat.add_assoc, h, ih, flipSucc]

theorem quotientFixedOdd (f : Nat → Bool) (g d : Nat)
    (anti : ∀ i, f (i+g*d) = !f i)
    (fixed : (∀ i, f (i+g) = f i) ∨ (∀ i, f (i+g) = !f i)) :
    d % 2 = 1 ∧ ∀ i, f (i+g) = !f i := by
  have contra (b : Bool) : b ≠ !b := by cases b <;> decide
  rcases fixed with hs | ha
  · exfalso
    exact contra (f 0) ((repeatSame f g hs 0 d).symm.trans (anti 0))
  · refine ⟨?_,ha⟩
    apply Classical.byContradiction
    intro hm
    have he : d % 2 = 0 := by omega
    have hh := repeatAnti f g ha 0 d
    simp [flipN,he] at hh
    exact contra (f 0) (hh.symm.trans (by simpa using anti 0))

theorem oddAntiConversely (f : Nat → Bool) (g d : Nat)
    (ha : ∀ i, f (i+g) = !f i) (hd : d%2 = 1) :
    ∀ i, f (i+g*d) = !f i := by
  intro i
  simpa [flipN,show d%2 ≠ 0 by omega] using repeatAnti f g ha i d

/-- Chebyshev recurrence F_0=1,F_-1=0. -/
def Fpair (z : Int) : Nat → Int × Int
| 0 => (1,0)
| n+1 => let (a,b) := Fpair z n; (z*a-b,a)

def norm (z : Int) (p : Int × Int) : Int := p.1*p.1 + p.2*p.2 - z*p.1*p.2

theorem normStep (z a b : Int) : norm z (z*a-b,a) = norm z (a,b) := by
  simp only [norm, Int.sub_eq_add_neg, Int.mul_add, Int.add_mul, Int.mul_neg, Int.neg_mul, Int.neg_add, Int.neg_neg, Int.mul_comm, Int.mul_left_comm, Int.mul_assoc]
  omega

theorem normOne (z : Int) (n : Nat) : norm z (Fpair z n) = 1 := by
  induction n with
  | zero => simp [norm,Fpair]
  | succ n ih =>
    simp only [Fpair]
    cases hp : Fpair z n with
    | mk a b =>
      simp only [hp] at ih ⊢
      exact (normStep z a b).trans ih

/-- Determinant of two successive Chebyshev pairs has unit norm. -/
theorem adjacentDet (z : Int) (n : Nat) :
    (Fpair z n).1*(Fpair z n).1 - (Fpair z (n+1)).1*(Fpair z n).2 = 1 := by
  have h := normOne z n
  cases hp : Fpair z n with
  | mk a b =>
    simp only [norm,hp] at h
    simp only [Fpair,hp]
    simp only [Int.sub_eq_add_neg, Int.mul_add, Int.mul_neg, Int.neg_add, Int.neg_neg, Int.mul_assoc, Int.mul_comm, Int.mul_left_comm] at h ⊢
    omega

/-- The Casoratian identity used in the reflection-sector irreducibility proof. -/
theorem casoratian (z : Int) (a m : Nat) :
    (Fpair z a).1*(Fpair z (a+m)).1 - (Fpair z (a+m+1)).1*(Fpair z a).2 = (Fpair z m).1 ∧
    (Fpair z a).1*(Fpair z (a+m)).2 - (Fpair z (a+m+1)).2*(Fpair z a).2 = (Fpair z m).2 := by
  induction m with
  | zero =>
    simp only [Nat.add_zero,Fpair]
    constructor
    · simpa [Fpair] using adjacentDet z a
    · cases hp : Fpair z a with
      | mk u v => simp [hp,Int.mul_comm]
  | succ m ih =>
    have he : a+(m+1)+1 = (a+m+1)+1 := by omega
    have he' : a+(m+1) = a+m+1 := by omega
    rw [he,he']
    have hnext (j : Nat) : (Fpair z (j+1)).1 = z*(Fpair z j).1-(Fpair z j).2 := by
      cases hp : Fpair z j <;> simp [Fpair,hp]
    have hprev (j : Nat) : (Fpair z (j+1)).2 = (Fpair z j).1 := by
      cases hp : Fpair z j <;> simp [Fpair,hp]
    constructor
    · rw [hnext (a+m+1), hnext (a+m), hnext m]
      rw [← ih.1, ← ih.2]
      rw [hnext (a+m), hprev (a+m)]
      simp only [Int.sub_eq_add_neg, Int.mul_add, Int.add_mul, Int.mul_neg, Int.neg_mul, Int.neg_add, Int.neg_neg, Int.mul_comm, Int.mul_left_comm, Int.mul_assoc]
      omega
    · rw [hprev (a+m), hprev (a+m+1), hprev m]
      exact ih.1

#print axioms intersection
#print axioms intersectionWidth
#print axioms reflectedAfterShift
#print axioms pairedTurn
#print axioms pairedMaj
#print axioms boundaryPair
#print axioms quotientFixedOdd
#print axioms oddAntiConversely
#print axioms normOne
#print axioms adjacentDet
#print axioms casoratian
end Mobius111
