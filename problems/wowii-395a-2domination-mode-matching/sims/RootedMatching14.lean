import RootedFormula14

namespace Agent14.RootedMatching

open Agent14.RootedFormula (bit count count_cons count_nil count_append count_map bit_true bit_false)

inductive Edge (E : Type) where
  | old : E -> Edge E
  | au | ur | rv | vb
  deriving DecidableEq

open Edge

-- F x lists the old edges incident with x. Each edge occurs exactly once
-- in the exhaustive edge list, and in the incidence list of each endpoint.
def Matching {V E : Type} (F : V -> List E) (s : E -> Bool) : Prop :=
  ∀ x, count s (F x) <= 1

def Avoids {V E : Type} (F : V -> List E) (a : V) (s : E -> Bool) : Prop :=
  count s (F a) = 0

def qInc {V E : Type} [DecidableEq V] (F : V -> List E) (a b : V) :
    RootedFormula.Vertex V -> List (Edge E)
  | .old x => (F x).map old ++ (if x = a then [au] else if x = b then [vb] else [])
  | .u => [au,ur]
  | .r => [ur,rv]
  | .v => [rv,vb]

def QMatching {V E : Type} [DecidableEq V] (F : V -> List E) (a b : V)
    (s : Edge E -> Bool) : Prop := ∀ x, count s (qInc F a b x) <= 1

def restr {E : Type} (s : Edge E -> Bool) : E -> Bool := fun e => s (old e)

def extend {E : Type} (T : E -> Bool) (A U R B : Bool) : Edge E -> Bool
  | old e => T e
  | au => A
  | ur => U
  | rv => R
  | vb => B

@[simp] theorem restr_extend {E : Type} (T : E -> Bool) (A U R B : Bool) :
    restr (extend T A U R B) = T := rfl

def qEdges {E : Type} (es : List E) : List (Edge E) := es.map old ++ [au,ur,rv,vb]

@[simp] theorem q_count {E : Type} (es : List E) (s : Edge E -> Bool) :
    count s (qEdges es) = count (restr s) es + bit (s au) + bit (s ur) + bit (s rv) + bit (s vb) := by
  simp [qEdges, Nat.add_assoc] <;> rfl

theorem inc_a {V E : Type} [DecidableEq V] (F : V -> List E) (a b : V)
    (s : Edge E -> Bool) : count s (qInc F a b (.old a)) = count (restr s) (F a) + bit (s au) := by
  simp [qInc]
  rfl

theorem inc_b {V E : Type} [DecidableEq V] (F : V -> List E) (a b : V)
    (hab : a ≠ b) (s : Edge E -> Bool) : count s (qInc F a b (.old b)) = count (restr s) (F b) + bit (s vb) := by
  simp [qInc, Ne.symm hab]
  rfl

theorem inc_other {V E : Type} [DecidableEq V] (F : V -> List E) (a b x : V)
    (ha : x ≠ a) (hb : x ≠ b) (s : Edge E -> Bool) :
    count s (qInc F a b (.old x)) = count (restr s) (F x) := by
  simp [qInc, ha, hb]
  rfl

theorem valid_iff {V E : Type} [DecidableEq V] (F : V -> List E) (a b : V)
    (hab : a ≠ b) (s : Edge E -> Bool) : QMatching F a b s ↔
    Matching F (restr s) ∧
    (s au = true -> Avoids F a (restr s)) ∧
    (s vb = true -> Avoids F b (restr s)) ∧
    bit (s au) + bit (s ur) <= 1 ∧
    bit (s ur) + bit (s rv) <= 1 ∧
    bit (s rv) + bit (s vb) <= 1 := by
  constructor
  · intro h
    have hAu := h (.old a)
    have hVb := h (.old b)
    rw [inc_a] at hAu
    rw [inc_b F a b hab] at hVb
    have hU := h .u
    have hR := h .r
    have hV := h .v
    simp [qInc] at hU hR hV
    refine ⟨?_, ?_, ?_, hU, hR, hV⟩
    · intro x
      by_cases ha : x = a
      · subst x
        omega
      · by_cases hb : x = b
        · subst x
          omega
        · have hx := h (.old x)
          rwa [inc_other F a b x ha hb] at hx
    · intro ha
      simp [ha] at hAu
      exact hAu
    · intro hb
      simp [hb] at hVb
      exact hVb
  · rintro ⟨hF, hA, hB, hU, hR, hV⟩
    intro x
    cases x with
    | old x =>
      have hx := hF x
      by_cases ha : x = a
      · subst x
        rw [inc_a]
        cases hsa : s au
        · simpa [hsa] using hx
        · have hz := hA hsa
          unfold Avoids at hz
          simp [hz]
      · by_cases hb : x = b
        · subst x
          rw [inc_b F a b hab]
          cases hsb : s vb
          · simpa [hsb] using hx
          · have hz := hB hsb
            unfold Avoids at hz
            simp [hz]
        · rwa [inc_other F a b x ha hb]
    | u => simpa [qInc] using hU
    | r => simpa [qInc] using hR
    | v => simpa [qInc] using hV

theorem exact_matching {V E : Type} [DecidableEq V] (F : V -> List E) (a b : V)
    (hab : a ≠ b) (es : List E) (A B C : Nat)
    (hA : ∀ s, Matching F s -> count s es <= A)
    (hB : ∀ s, Matching F s -> Avoids F a s -> count s es <= B)
    (hC : ∀ s, Matching F s -> Avoids F b s -> count s es <= C)
    (sA : E -> Bool) (hsA : Matching F sA) (hnA : count sA es = A)
    (sB : E -> Bool) (hsB : Matching F sB) (haB : Avoids F a sB) (hnB : count sB es = B)
    (sC : E -> Bool) (hsC : Matching F sC) (hbC : Avoids F b sC) (hnC : count sC es = C) :
    (∀ s, QMatching F a b s -> count s (qEdges es) <= max (A+1) (max (B+2) (C+2))) ∧
    (∃ s, QMatching F a b s ∧ count s (qEdges es) = max (A+1) (max (B+2) (C+2))) := by
  constructor
  · intro s hs
    obtain ⟨hm, ha, hb, hu, hr, hv⟩ := (valid_iff F a b hab s).mp hs
    have h0 := hA (restr s) hm
    have l := Nat.le_max_left (A+1) (max (B+2) (C+2))
    have bnd := Nat.le_max_right (A+1) (max (B+2) (C+2))
    have lb := Nat.le_max_left (B+2) (C+2)
    have lc := Nat.le_max_right (B+2) (C+2)
    rw [q_count]
    cases hsa : s au <;> cases hsb : s vb <;> cases hsu : s ur <;> cases hsr : s rv <;>
      simp [hsa, hsb, hsu, hsr, bit] at ha hb hu hr hv ⊢
    all_goals try omega
    all_goals first | (have h := hB (restr s) hm ha; omega) | (have h := hC (restr s) hm hb; omega)
  · by_cases h : max (B+2) (C+2) <= A+1
    · refine ⟨extend sA false true false false, ?_, ?_⟩
      · apply (valid_iff F a b hab _).mpr
        exact ⟨hsA, by simp [extend], by simp [extend], by simp [extend], by simp [extend], by simp [extend]⟩
      · rw [Nat.max_eq_left h]
        simp [q_count, extend, hnA]
    · have h' : A+1 <= max (B+2) (C+2) := by omega
      by_cases hBC : C+2 <= B+2
      · refine ⟨extend sB true false true false, ?_, ?_⟩
        · apply (valid_iff F a b hab _).mpr
          exact ⟨hsB, by simpa [extend] using haB, by simp [extend], by simp [extend], by simp [extend], by simp [extend]⟩
        · rw [Nat.max_eq_right h', Nat.max_eq_left hBC]
          simp [q_count, extend, hnB]
      · have hCB : B+2 <= C+2 := by omega
        refine ⟨extend sC false true false true, ?_, ?_⟩
        · apply (valid_iff F a b hab _).mpr
          exact ⟨hsC, by simp [extend], by simpa [extend] using hbC, by simp [extend], by simp [extend], by simp [extend]⟩
        · rw [Nat.max_eq_right h', Nat.max_eq_right hCB]
          simp [q_count, extend, hnC]

-- Scalar consequences of the two exact formulas. The inequalities involving
-- A and B are supplied by the Tutte-Berge/max-cut argument in the manuscript.
def dValue (n A B : Nat) : Nat := n+3-max (A+1) (B+2)
def muValue (k ka kb : Nat) : Nat := max (k+1) (max (ka+2) (kb+2))

theorem defect_le_one (n A B k ka kb : Nat) (hA : n <= A+k) :
    dValue n A B <= muValue k ka kb + 1 := by
  unfold dValue muValue
  have h1 := Nat.le_max_left (A+1) (B+2)
  have h2 := Nat.le_max_left (k+1) (max (ka+2) (kb+2))
  omega

theorem general_defect_iff (n A B k ka kb k0 : Nat)
    (hA : n <= A+k) (hB : n <= B+k0+2)
    (ha : ka <= k ∧ k <= ka+1) (hb : kb <= k ∧ k <= kb+1)
    (h0a : k0 <= ka) :
    muValue k ka kb < dValue n A B ↔
      A+k=n ∧ B+k+1=n ∧ ka+1=k ∧ kb+1=k := by
  unfold muValue dValue
  have h1 := Nat.le_max_left (A+1) (B+2)
  have h2 := Nat.le_max_right (A+1) (B+2)
  have h3 := Nat.le_max_left (k+1) (max (ka+2) (kb+2))
  have h4 := Nat.le_max_right (k+1) (max (ka+2) (kb+2))
  have h5 := Nat.le_max_left (ka+2) (kb+2)
  have h6 := Nat.le_max_right (ka+2) (kb+2)
  constructor
  · intro h
    omega
  · rintro ⟨hA',hB',ha',hb'⟩
    have he : A+1 = B+2 := by omega
    have he2 : ka+2 = k+1 := by omega
    have he3 : kb+2 = k+1 := by omega
    rw [← he, he2, he3, Nat.max_self, Nat.max_self, Nat.max_self]
    omega

theorem defect_exact_one (n A B k ka kb : Nat) (hA : n <= A+k)
    (h : muValue k ka kb < dValue n A B) :
    dValue n A B = muValue k ka kb + 1 := by
  have h' := defect_le_one n A B k ka kb hA
  omega

#print axioms valid_iff
#print axioms exact_matching
#print axioms defect_le_one
#print axioms general_defect_iff
#print axioms defect_exact_one

end Agent14.RootedMatching
