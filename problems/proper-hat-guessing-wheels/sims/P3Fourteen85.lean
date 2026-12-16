import Std
namespace P3Fourteen85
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

def adj : Rules := ⟨#[14639696,14675971,12049444,14639169,12026962,9467099,2098386,676569],
  #[9589968,14678272,14678560,14676328,14650216,9467088,10736848,1463504,9589952,11758020,12020228,12018114,11996615,9463234,10736834,1463490,12046872,9695235,2421277,12013625,12025857,7107097,10735643,1347627,9592912,9592839,14639140,13328386,14090311,9461842,4268039,131154,2393304,14614531,14615065,14614529,14614593,2360539,1243,34003,7090776,14442499,14443033,14442497,14417985,7103065,6303747,790531,8540752,8523719,10547748,10539514,10716241,8417874,10738514,152146,1160400,1269763,1272349,1531906,1507398,1074386,110594,1410258],
  #[12047632,14641351,9593369,9588858,14615771,8785,10743809,1400835]⟩
theorem adj_endpoint : EndpointLegal adj := by decide
theorem adj_middle : MiddleLegal adj := by decide
theorem adj_05 : Sep adj 0 5 := by decide
theorem adj_06 : Sep adj 0 6 := by decide
theorem adj_07 : Sep adj 0 7 := by decide
theorem adj_14 : Sep adj 1 4 := by decide
theorem adj_15 : Sep adj 1 5 := by decide
theorem adj_16 : Sep adj 1 6 := by decide
theorem adj_17 : Sep adj 1 7 := by decide
theorem adj_25 : Sep adj 2 5 := by decide
theorem adj_26 : Sep adj 2 6 := by decide
theorem adj_27 : Sep adj 2 7 := by decide
theorem adj_34 : Sep adj 3 4 := by decide
theorem adj_35 : Sep adj 3 5 := by decide
theorem adj_36 : Sep adj 3 6 := by decide
theorem adj_37 : Sep adj 3 7 := by decide
theorem adj_witness : EndpointLegal adj ∧ MiddleLegal adj ∧
  Sep adj 0 5 ∧
  Sep adj 0 6 ∧
  Sep adj 0 7 ∧
  Sep adj 1 4 ∧
  Sep adj 1 5 ∧
  Sep adj 1 6 ∧
  Sep adj 1 7 ∧
  Sep adj 2 5 ∧
  Sep adj 2 6 ∧
  Sep adj 2 7 ∧
  Sep adj 3 4 ∧
  Sep adj 3 5 ∧
  Sep adj 3 6 ∧
  Sep adj 3 7 :=
  ⟨adj_endpoint,adj_middle,adj_05,adj_06,adj_07,adj_14,adj_15,adj_16,adj_17,adj_25,adj_26,adj_27,adj_34,adj_35,adj_36,adj_37⟩
#print axioms adj_witness

def dis : Rules := ⟨#[14678936,11883715,9593391,12046417,14614535,3146834,8548354,90843],
  #[12055256,12055744,12055064,14639184,12026456,4747856,6419664,865360,9591744,14111175,9853959,13852674,14093255,9461762,8548354,1204226,9592376,14643203,10386481,13852673,14615091,9461761,8548355,1204227,9589096,12013958,11948084,13852690,11862454,9461778,8540178,1204242,12550872,12550339,12550681,2392065,12550747,593,6389763,819202,9469944,14448006,10255412,13656066,14418962,9462786,8418306,1074178,10736344,10736835,10736153,4268097,10715739,4194881,4280515,77889,1463000,1529027,1528345,729169,1507931,533081,152787,930897],
  #[9573456,14642692,9588737,12046642,6914641,14449883,10719234,1528539]⟩
theorem dis_endpoint : EndpointLegal dis := by decide
theorem dis_middle : MiddleLegal dis := by decide
theorem dis_05 : Sep dis 0 5 := by decide
theorem dis_06 : Sep dis 0 6 := by decide
theorem dis_07 : Sep dis 0 7 := by decide
theorem dis_14 : Sep dis 1 4 := by decide
theorem dis_15 : Sep dis 1 5 := by decide
theorem dis_16 : Sep dis 1 6 := by decide
theorem dis_17 : Sep dis 1 7 := by decide
theorem dis_24 : Sep dis 2 4 := by decide
theorem dis_25 : Sep dis 2 5 := by decide
theorem dis_26 : Sep dis 2 6 := by decide
theorem dis_27 : Sep dis 2 7 := by decide
theorem dis_34 : Sep dis 3 4 := by decide
theorem dis_36 : Sep dis 3 6 := by decide
theorem dis_37 : Sep dis 3 7 := by decide
theorem dis_witness : EndpointLegal dis ∧ MiddleLegal dis ∧
  Sep dis 0 5 ∧
  Sep dis 0 6 ∧
  Sep dis 0 7 ∧
  Sep dis 1 4 ∧
  Sep dis 1 5 ∧
  Sep dis 1 6 ∧
  Sep dis 1 7 ∧
  Sep dis 2 4 ∧
  Sep dis 2 5 ∧
  Sep dis 2 6 ∧
  Sep dis 2 7 ∧
  Sep dis 3 4 ∧
  Sep dis 3 6 ∧
  Sep dis 3 7 :=
  ⟨dis_endpoint,dis_middle,dis_05,dis_06,dis_07,dis_14,dis_15,dis_16,dis_17,dis_24,dis_25,dis_26,dis_27,dis_34,dis_36,dis_37⟩
#print axioms dis_witness
end P3Fourteen85
