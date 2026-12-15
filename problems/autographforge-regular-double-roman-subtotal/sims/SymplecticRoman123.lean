import Std
namespace SymplecticRoman123

def pts (q : Nat) : Nat → Nat
  | 0 => 0
  | k+1 => 1+q*pts q k

theorem ptsMono (q k : Nat) (hq : 1≤q) : pts q k + 1 ≤ pts q (k+1) := by
  rw [pts]
  have h := Nat.mul_le_mul_right (pts q k) hq
  simp at h
  omega

theorem binaryLarge (k : Nat) (hk : 3≤k) : 2*k ≤ pts 2 k := by
  induction k with
  | zero => omega
  | succ k ih =>
    by_cases h : k=2
    · subst k; decide
    · have h3 : 3≤k := by omega
      have H := ih h3
      rw [pts]
      omega

theorem largerField (q k : Nat) (hq : 3≤q) (hk : 2≤k) : 2*k ≤ pts q k := by
  induction k with
  | zero => omega
  | succ k ih =>
    by_cases h : k=1
    · subst k; simp [pts]; omega
    · have h2 : 2≤k := by omega
      have H := ih h2
      have hm := Nat.mul_le_mul_right (pts q k) hq
      rw [pts]
      omega

-- A coisotropic support S spanning W and containing every radical point
-- has size at least dim(W/K)+#P(K). If |S|<d, only k=1, or k=2 over F2.
theorem smallSupport (q d k s : Nat) (hq : 2≤q) (h2k : 2*k≤d)
    (hs : d-2*k+pts q k≤s) (hsmall : s<d) :
    (k=1 ∧ s=d-1) ∨ (q=2 ∧ k=2 ∧ s=d-1) := by
  by_cases hk0 : k=0
  · subst k; simp [pts] at hs; omega
  by_cases hk1 : k=1
  · left; subst k; simp [pts] at hs; omega
  right
  by_cases hq2 : q=2
  · subst q
    by_cases hk2 : k=2
    · subst k; simp [pts] at hs; omega
    · have H := binaryLarge k (by omega)
      omega
  · have H := largerField q k (by omega) (by omega)
    omega

theorem kOneWeight (d w : Nat) (hd : 4≤d) (hw : 2+3*(d-2)≤w) : 2*d≤w := by omega

theorem kTwoWeight (d w : Nat) (hd : 6≤d) (hw : 6+3*(d-4)≤w) : 2*d≤w := by omega

theorem kTwoException (w : Nat) (hw : 6≤w) : 6≤w := hw

-- The degree-sum invariant is 2 in a regular graph with d<n≤2d.
theorem subTotalTwo (n d : Nat) (h1 : d<n) (h2 : n≤2*d) :
    n≤2*d ∧ ¬ n≤d ∧ ¬ n≤0 := by omega

theorem regularRefute (w : Nat) (hw : 12≤w) : 2*2+6<w ∧ 4*2<w := by omega

-- Roman weight: r is span dimension, t radical dimension in W,
-- j selected 2-labels in K, P is all projective points in K.
theorem romanSupport (s r j t P w : Nat) (_hj : j≤P) (hs : r≤s)
    (hspan : r+j≤s+t) (hw : w=2*s+P-j) : 2*r+P≤w+t := by omega

theorem romanBinaryMinimum (k : Nat) : 3*k ≤ pts 2 k+3 := by
  induction k with
  | zero => simp [pts]
  | succ k ih =>
    by_cases h : k≤2
    · have hcases : k=0 ∨ k=1 ∨ k=2 := by omega
      rcases hcases with h0 | h1 | h2
      · subst k; decide
      · subst k; decide
      · subst k; decide
    · have H := binaryLarge k (by omega)
      rw [pts]
      omega

theorem romanLargerMinimum (q k : Nat) (hq : 3≤q) : 3*k≤pts q k+2 := by
  induction k with
  | zero => simp [pts]
  | succ k ih =>
    by_cases h : k=0
    · subst k; simp [pts]
    · have Hp := ptsMono q (k-1) (by omega)
      have hp : 1≤pts q k := by
        have he : k-1+1=k := by omega
        rw [←he,pts]; omega
      have H := Nat.mul_le_mul_right (pts q k) hq
      rw [pts]
      omega

end SymplecticRoman123
#print axioms SymplecticRoman123.ptsMono
#print axioms SymplecticRoman123.binaryLarge
#print axioms SymplecticRoman123.largerField
#print axioms SymplecticRoman123.smallSupport
#print axioms SymplecticRoman123.kOneWeight
#print axioms SymplecticRoman123.kTwoWeight
#print axioms SymplecticRoman123.kTwoException
#print axioms SymplecticRoman123.subTotalTwo
#print axioms SymplecticRoman123.regularRefute
#print axioms SymplecticRoman123.romanSupport
#print axioms SymplecticRoman123.romanBinaryMinimum
#print axioms SymplecticRoman123.romanLargerMinimum
