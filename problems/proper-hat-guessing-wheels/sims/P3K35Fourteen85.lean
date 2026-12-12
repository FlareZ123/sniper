import Std
namespace P3K35Fourteen85
abbrev C := Fin 8
structure Rules where
  L : Array Nat
  M : Array Nat
  R : Array Nat

def guess (row : Nat) (h : C) : C := Fin.ofNat 8 ((row / 8^h.val) % 8)
def left (T : Rules) (h c : C) : C := guess T.L[c.val]! h
def right (T : Rules) (h c : C) : C := guess T.R[c.val]! h
def mid (T : Rules) (h a b : C) : C := guess T.M[a.val*8+b.val]! h
def EndpointLegal (T : Rules) : Prop := ∀ h c : C, h ≠ c →
  left T h c ≠ h ∧ left T h c ≠ c ∧ right T h c ≠ h ∧ right T h c ≠ c
def MiddleLegal (T : Rules) : Prop := ∀ h a b : C, h ≠ a → h ≠ b →
  mid T h a b ≠ h ∧ mid T h a b ≠ a ∧ mid T h a b ≠ b
def Hit (T : Rules) (h a c b : C) : Prop := left T h c = a ∨ mid T h a b = c ∨ right T h c = b
def Proper (h k a c b : C) : Prop :=
  a ≠ c ∧ c ≠ b ∧ a ≠ h ∧ a ≠ k ∧ c ≠ h ∧ c ≠ k ∧ b ≠ h ∧ b ≠ k
def Sep (T : Rules) (h k : C) : Prop := ∀ a c b, Proper h k a c b → Hit T h a c b ∨ Hit T k a c b
instance (T : Rules) : Decidable (EndpointLegal T) := by unfold EndpointLegal; infer_instance
instance (T : Rules) : Decidable (MiddleLegal T) := by unfold MiddleLegal; infer_instance
instance (T : Rules) (h k : C) : Decidable (Sep T h k) := by unfold Sep Proper Hit; infer_instance
set_option maxRecDepth 20000
set_option maxHeartbeats 0

def k35 : Rules := ⟨#[9582672,9598978,9598977,11784630,13601857,8142354,6422381,1412022],
  #[7189480,13331712,12048944,13046056,7179768,14446296,8501752,486696,7189952,12807493,2093059,12808517,7179719,14446275,10599367,1334150,9574424,12807172,2093107,9596982,7179327,14446107,8501311,1181750,10383440,9854978,1863729,9859073,3964946,1859666,8450050,1466449,6652904,11799430,12552755,11796918,6393343,8130486,10587135,1313718,9205840,9439234,9205761,9465857,2884114,786514,8419330,1050705,10639952,10639874,10508801,10637313,2130450,4203585,10521090,154193,866408,1267714,479747,1265665,819730,799810,47106,1267793],
  #[14679904,13724869,7188535,14676049,11995666,9463858,8534530,906305]⟩
theorem legalEnds : EndpointLegal k35 := by decide
theorem legalMiddle : MiddleLegal k35 := by decide
theorem edge03 : Sep k35 0 3 := by decide
theorem edge04 : Sep k35 0 4 := by decide
theorem edge05 : Sep k35 0 5 := by decide
theorem edge06 : Sep k35 0 6 := by decide
theorem edge07 : Sep k35 0 7 := by decide
theorem edge13 : Sep k35 1 3 := by decide
theorem edge14 : Sep k35 1 4 := by decide
theorem edge15 : Sep k35 1 5 := by decide
theorem edge17 : Sep k35 1 7 := by decide
theorem edge23 : Sep k35 2 3 := by decide
theorem edge24 : Sep k35 2 4 := by decide
theorem edge25 : Sep k35 2 5 := by decide
theorem edge26 : Sep k35 2 6 := by decide
theorem edge27 : Sep k35 2 7 := by decide
theorem witness : EndpointLegal k35 ∧ MiddleLegal k35 ∧
  Sep k35 0 3 ∧
  Sep k35 0 4 ∧
  Sep k35 0 5 ∧
  Sep k35 0 6 ∧
  Sep k35 0 7 ∧
  Sep k35 1 3 ∧
  Sep k35 1 4 ∧
  Sep k35 1 5 ∧
  Sep k35 1 7 ∧
  Sep k35 2 3 ∧
  Sep k35 2 4 ∧
  Sep k35 2 5 ∧
  Sep k35 2 6 ∧
  Sep k35 2 7 :=
  ⟨legalEnds,legalMiddle,edge03,edge04,edge05,edge06,edge07,edge13,edge14,edge15,edge17,edge23,edge24,edge25,edge26,edge27⟩
#print axioms witness
end P3K35Fourteen85
