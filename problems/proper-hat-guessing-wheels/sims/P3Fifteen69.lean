import Std
namespace P3Fifteen69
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

def T : Rules := ⟨#[12579920,14675970,12049443,12013956,14615129,8914139,86747,1204817],
  #[10384593,12021522,12019809,12018681,12001273,9495761,8910033,3282129,4793554,11817347,12782085,12804418,11796870,7079298,4268227,610499,10383961,12581891,13787693,14671916,12553270,9462299,8646683,1200667,10383953,9568263,1179649,2093124,2064385,9437265,8646673,37140,2397401,14090242,14090753,14090306,14090241,2360538,1242,34010,10285649,12586759,13632001,14446660,14417921,9437761,8392697,6436,6599249,10735619,10506753,10735682,10715137,6292050,6533138,86617,2761433,1465731,1465398,745836,1507329,812050,111633,676059],
  #[12055792,14641411,9597465,9588818,4391641,14442499,10743809,1332306]⟩
theorem endpoint : EndpointLegal T := by decide
theorem middle : MiddleLegal T := by decide
theorem sep_05 : Sep T 0 5 := by decide
theorem sep_06 : Sep T 0 6 := by decide
theorem sep_07 : Sep T 0 7 := by decide
theorem sep_14 : Sep T 1 4 := by decide
theorem sep_15 : Sep T 1 5 := by decide
theorem sep_16 : Sep T 1 6 := by decide
theorem sep_17 : Sep T 1 7 := by decide
theorem sep_24 : Sep T 2 4 := by decide
theorem sep_25 : Sep T 2 5 := by decide
theorem sep_26 : Sep T 2 6 := by decide
theorem sep_27 : Sep T 2 7 := by decide
theorem sep_34 : Sep T 3 4 := by decide
theorem sep_35 : Sep T 3 5 := by decide
theorem sep_36 : Sep T 3 6 := by decide
theorem sep_37 : Sep T 3 7 := by decide
theorem witness : EndpointLegal T ∧ MiddleLegal T ∧
  Sep T 0 5 ∧
  Sep T 0 6 ∧
  Sep T 0 7 ∧
  Sep T 1 4 ∧
  Sep T 1 5 ∧
  Sep T 1 6 ∧
  Sep T 1 7 ∧
  Sep T 2 4 ∧
  Sep T 2 5 ∧
  Sep T 2 6 ∧
  Sep T 2 7 ∧
  Sep T 3 4 ∧
  Sep T 3 5 ∧
  Sep T 3 6 ∧
  Sep T 3 7 :=
  ⟨endpoint,middle,sep_05,sep_06,sep_07,sep_14,sep_15,sep_16,sep_17,sep_24,sep_25,sep_26,sep_27,sep_34,sep_35,sep_36,sep_37⟩
#print axioms witness
end P3Fifteen69
