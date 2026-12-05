import Std

/-!
Independent check of the integer lifting and synchronization mechanisms in
Agent3's three-zero avoidance theorem. No `sorry` or external axioms.
The Boolean game below uses the nonbottom rows of the lattice as its type;
`le` is the lattice order restricted to those rows. This file checks the
unbounded integer inequalities and generic projection/gluing lemmas, NOT the
entire finite-lattice theorem or its Mobius recursions.
-/
namespace NCIThreeZeroReview

def Band (Q l t : Int) : Prop := l ≤ t ∧ t ≤ Q - l

def Compatible (Q A B s : Int) (p : Bool) : Prop :=
  (s < A → p = true) ∧ (Q - B < s → p = false)

def OldTotal (v s : Int) (p : Bool) : Int := if p then s else s - v

/-- The actual positive guard and both old endpoint-band guards are equivalent. -/
theorem guard_iff_band (Q a b s : Int) :
    (b ≤ s ∧ s ≤ Q - a) ↔
    (Band Q (min a b) s ∧ Band Q (min a b) (s + a - b)) := by
  by_cases h : a ≤ b
  · simp only [Band, Int.min_eq_left h]
    omega
  · have h' : b ≤ a := by omega
    simp only [Band, Int.min_eq_right h']
    omega

/-- Both compatible copies are linked by the legal singleton y toggle.
The band has lower endpoint B when v=A-B≥0. -/
theorem compatible_switch (Q A B s : Int) (h : B ≤ A) :
    (Compatible Q A B s true ∧ Compatible Q A B s false) ↔
    (Band Q B (s - (A-B)) ∧ Band Q B s) := by
  simp [Compatible, Band]
  omega

/-- The bounds derived from actual resource intersections, allowing one
coordinate to be -1 in the disjoint-join-top case, even after reflection. -/
theorem intersection_bounds (K C a b A B : Int)
    (hK : 0 ≤ K) (hC : 0 ≤ C)
    (hA : 0 ≤ A ∧ A ≤ K) (hB : 0 ≤ B ∧ B ≤ C)
    (ha : -1 ≤ a ∧ a ≤ K) (hb : -1 ≤ b ∧ b ≤ C)
    (hAB : B ≤ A)
    (hint : (∃ r : Int, 0 ≤ r ∧ r ≤ a ∧ r ≤ b ∧ r ≤ A ∧ r ≤ B ∧
        a + A ≤ K + r ∧ b + B ≤ C + r) ∨
        (a + A ≤ K ∧ b + B ≤ C)) :
    a ≤ K+C-A ∧ b ≤ K+C-A ∧
    a-b ≤ K+C-A-B+1 ∧ b-a ≤ K+C-A-B+1 ∧
    a+b+(A-B) ≤ K+C := by
  rcases hint with ⟨r, hr⟩ | hd
  · omega
  · omega

/-- The essential nonminimum-margin incomparable-edge lift. No finite bound
on the resource masses is imposed. The same y bit is chosen at both endpoints. -/
theorem compatible_edge (Q A B a b s t : Int)
    (hAB : B ≤ A)
    (hSwitch : A ≤ Q-B)
    (ha : a ≤ Q-A) (hb : b ≤ Q-A)
    (hGap1 : a-b ≤ Q-A-B+1) (hGap2 : b-a ≤ Q-A-B+1)
    (hSum : a+b+(A-B) ≤ Q)
    (ht : t = s+a-b)
    (hs : Band (Q+(A-B)) (min a b) s)
    (ht' : Band (Q+(A-B)) (min a b) t) :
    ∃ p : Bool, Compatible Q A B s p ∧ Compatible Q A B t p ∧
      Band Q (min a b) (OldTotal (A-B) s p) ∧
      Band Q (min a b) (OldTotal (A-B) t p) := by
  have hno1 : s < A → t ≤ Q-B := by omega
  have hno2 : t < A → s ≤ Q-B := by omega
  by_cases hlo : s < A ∨ t < A
  · refine ⟨true, ?_⟩
    simp [Compatible, OldTotal, Band] at *
    rcases hlo with hlo | hlo
    · by_cases h : a ≤ b
      · simp only [Int.min_eq_left h] at *
        omega
      · have h' : b ≤ a := by omega
        simp only [Int.min_eq_right h'] at *
        omega
    · by_cases h : a ≤ b
      · simp only [Int.min_eq_left h] at *
        omega
      · have h' : b ≤ a := by omega
        simp only [Int.min_eq_right h'] at *
        omega
  · have hlo' : A ≤ s ∧ A ≤ t := by omega
    by_cases hhi : Q-B < s ∨ Q-B < t
    · refine ⟨false, ?_⟩
      simp [Compatible, OldTotal, Band] at *
      rcases hhi with hhi | hhi
      · by_cases h : a ≤ b
        · simp only [Int.min_eq_left h] at *
          omega
        · have h' : b ≤ a := by omega
          simp only [Int.min_eq_right h'] at *
          omega
      · by_cases h : a ≤ b
        · simp only [Int.min_eq_left h] at *
          omega
        · have h' : b ≤ a := by omega
          simp only [Int.min_eq_right h'] at *
          omega
    · have hhi' : s ≤ Q-B ∧ t ≤ Q-B := by omega
      by_cases hcap : s ≤ Q-min a b ∧ t ≤ Q-min a b
      · refine ⟨true, ?_⟩
        simp [Compatible, OldTotal, Band] at *
        omega
      · refine ⟨false, ?_⟩
        simp [Compatible, OldTotal, Band] at *
        by_cases h : a ≤ b
        · simp only [Int.min_eq_left h] at *
          omega
        · have h' : b ≤ a := by omega
          simp only [Int.min_eq_right h'] at *
          omega

/-- Comparable edges need y absent at the source, present at the target. -/
theorem comparable_edge (Q A B s t : Int)
    (hAB : B ≤ A) (hl : B ≤ t) (hu : t ≤ Q-B)
    (hsource : B ≤ s-(A-B)) :
    Compatible Q A B s false ∧ Compatible Q A B t true := by
  simp [Compatible]
  omega

/-- Reflection of endpoint bands used for v<0. -/
theorem reflect_band (Q l s : Int) : Band Q l s ↔ Band Q l (Q-s) := by
  simp [Band]
  omega

/-- The reflected absent/present totals have exactly the positive-v form. -/
theorem reflect_copies (Q v s : Int) (p : Bool) :
    Q - (if p then s+v else s) =
      OldTotal (-v) (Q-v-s) p := by
  cases p <;> simp [OldTotal] <;> omega

/-- Empty and full representatives obey the same compatibility conditions. -/
theorem endpoint_compatibility (K C A B : Int)
    (hA : A ≤ K) (hB : B ≤ C) :
    Compatible (K+C) A B (C+A-B) false ∧
    Compatible (K+C) A B K true := by
  simp [Compatible]
  omega

#print axioms guard_iff_band
#print axioms compatible_switch
#print axioms intersection_bounds
#print axioms compatible_edge
#print axioms comparable_edge
#print axioms reflect_band
#print axioms reflect_copies
#print axioms endpoint_compatibility

end NCIThreeZeroReview
