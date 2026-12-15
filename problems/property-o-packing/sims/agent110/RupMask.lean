import Lean
namespace Packing110
abbrev Val := Nat → Bool
abbrev Clause := Nat
abbrev CNF := List Clause

def litVal (v : Val) (i : Nat) : Bool := if i % 2 = 0 then v (i / 2) else !v (i / 2)
def flipIdx (i : Nat) : Nat := if i % 2 = 0 then i + 1 else i - 1

theorem litVal_flip (v : Val) (i : Nat) : litVal v (flipIdx i) = !litVal v i := by
  by_cases h : i % 2 = 0
  · have hm : (i+1)%2 ≠ 0 := by omega
    have hd : (i+1)/2 = i/2 := by omega
    simp [litVal, flipIdx, h, hm, hd]
  · have hm : (i-1)%2 = 0 := by omega
    have hd : (i-1)/2 = i/2 := by omega
    simp [litVal, flipIdx, h, hm, hd]

def sat (v : Val) (c : Clause) : Prop := ∃ i, c.testBit i = true ∧ litVal v i = true

def models (v : Val) (cs : CNF) : Prop := ∀ i : Fin cs.length, sat v (cs[i])

def falseMask (v : Val) (f : Nat) : Prop := ∀ i, f.testBit i = true → litVal v i = false

def remMask (d f : Nat) : Nat := d &&& (d ^^^ f)

theorem remBit (d f i : Nat) : (remMask d f).testBit i = (d.testBit i && !f.testBit i) := by
  simp only [remMask, Nat.testBit_and, Nat.testBit_xor]
  cases d.testBit i <;> cases f.testBit i <;> rfl

abbrev Hint := Clause × Option Nat

def allSat (v : Val) : List Hint → Prop
  | [] => True
  | (d,_) :: hs => sat v d ∧ allSat v hs

def rupCheck (f : Nat) : List Hint → Bool
  | [] => false
  | (d,none) :: _ => remMask d f == 0
  | (d,some i) :: hs => (remMask d f == 2^i) && rupCheck (f ||| 2^(flipIdx i)) hs

theorem rupFalse (v : Val) (f : Nat) (hs : List Hint)
    (hf : falseMask v f) (hp : allSat v hs) (hc : rupCheck f hs = true) : False := by
  induction hs generalizing f with
  | nil => simp [rupCheck] at hc
  | cons h hs ih =>
    rcases h with ⟨d,k⟩
    obtain ⟨j,hj,hv⟩ := hp.1
    have hfnot : f.testBit j = false := by
      cases he : f.testBit j
      · rfl
      · have hz := hf j he
        simp_all
    have hr : (remMask d f).testBit j = true := by simp [remBit, hj, hfnot]
    cases k with
    | none =>
      have hz : remMask d f = 0 := by simpa [rupCheck] using hc
      rw [hz] at hr
      simp at hr
    | some i =>
      have hz : remMask d f = 2^i ∧ rupCheck (f ||| 2^(flipIdx i)) hs = true := by
        simpa [rupCheck] using hc
      have hij : i = j := by
        rw [hz.1, Nat.testBit_two_pow] at hr
        simpa using hr
      subst j
      have hf' : falseMask v (f ||| 2^(flipIdx i)) := by
        intro j hj
        rw [Nat.testBit_or, Bool.or_eq_true, Nat.testBit_two_pow] at hj
        rcases hj with hj | hj
        · exact hf j hj
        · have heq : flipIdx i = j := by simpa using hj
          subst j
          simp [litVal_flip, hv]
      exact ih (f ||| 2^(flipIdx i)) hf' hp.2 hz.2

theorem rupSound (v : Val) (c : Clause) (hs : List Hint)
    (h : rupCheck c hs = true) (hSat : allSat v hs) : sat v c := by
  apply Classical.byContradiction
  intro hn
  have hf : falseMask v c := by
    intro j hj
    cases hv : litVal v j
    · rfl
    · exact False.elim (hn ⟨j,hj,hv⟩)
  exact rupFalse v c hs hf hSat h

theorem noSatEmpty (v : Val) : ¬ sat v 0 := by simp [sat]

#print axioms rupSound
end Packing110
