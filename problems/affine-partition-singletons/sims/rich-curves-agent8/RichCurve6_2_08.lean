import RichCurveCover8
open RichPlane8 RichCurveCover8
namespace RichCurve6_2_08
set_option maxHeartbeats 0
set_option maxRecDepth 100000
set_option Elab.async false
def C : List Nat := [10,21,42,49,52,57,58,79,88,107,148,165,192,207,232,239,244,245,263,270,276,289,292,303]
def e : Nat := 1146334127392318234833845298893833596038823823497901501609903809146674024823515094310715392
def cm : Nat := 16305239752260029676999978727346166239811238211918630230325375894072011545836767153152328704
def packed : Nat := 656765208110460926349896979044730351694824626712509830771087279297302101215828639866390675951866795964636544772514372539607651607900333052419627741393582417857106254855262447563556096376613965109477187829644023739420103501303481088740790345734833418967466114321223621816633219597470172807541212239298295568036650510826929626774636098621636684197734642467551463898104898
def cert : Certificate := ⟨C,cm,e,packed,66,8⟩
theorem c_ok : CPoints 6 2 none = C := by decide +kernel
theorem c_len : C.length = (rationalE 6 2).length := by decide +kernel
theorem cm_ok : mask C = cm := by decide +kernel
theorem e_ok : outsideLines C = e := by decide +kernel
theorem n_ok : outsideCount e = 66 := by decide +kernel
theorem cap_ok : C.length < 23 ∨ (66 : Nat) > 8*8 := by decide +kernel
theorem w0 : (List.range' 0 32).all (weightCheck e packed) = true := by decide +kernel
theorem l0 : (List.range' 0 32).all (lineCheck cm e packed 66 8) = true := by decide +kernel
theorem w32 : (List.range' 32 32).all (weightCheck e packed) = true := by decide +kernel
theorem l32 : (List.range' 32 32).all (lineCheck cm e packed 66 8) = true := by decide +kernel
theorem w64 : (List.range' 64 32).all (weightCheck e packed) = true := by decide +kernel
theorem l64 : (List.range' 64 32).all (lineCheck cm e packed 66 8) = true := by decide +kernel
theorem w96 : (List.range' 96 32).all (weightCheck e packed) = true := by decide +kernel
theorem l96 : (List.range' 96 32).all (lineCheck cm e packed 66 8) = true := by decide +kernel
theorem w128 : (List.range' 128 32).all (weightCheck e packed) = true := by decide +kernel
theorem l128 : (List.range' 128 32).all (lineCheck cm e packed 66 8) = true := by decide +kernel
theorem w160 : (List.range' 160 32).all (weightCheck e packed) = true := by decide +kernel
theorem l160 : (List.range' 160 32).all (lineCheck cm e packed 66 8) = true := by decide +kernel
theorem w192 : (List.range' 192 32).all (weightCheck e packed) = true := by decide +kernel
theorem l192 : (List.range' 192 32).all (lineCheck cm e packed 66 8) = true := by decide +kernel
theorem w224 : (List.range' 224 32).all (weightCheck e packed) = true := by decide +kernel
theorem l224 : (List.range' 224 32).all (lineCheck cm e packed 66 8) = true := by decide +kernel
theorem w256 : (List.range' 256 32).all (weightCheck e packed) = true := by decide +kernel
theorem l256 : (List.range' 256 32).all (lineCheck cm e packed 66 8) = true := by decide +kernel
theorem w288 : (List.range' 288 19).all (weightCheck e packed) = true := by decide +kernel
theorem l288 : (List.range' 288 19).all (lineCheck cm e packed 66 8) = true := by decide +kernel
theorem m_ok : ids.all (fun p => weightAt packed p <= 8) = true := by decide +kernel
theorem w_ok : ids.all (weightCheck e packed) = true := by
  rw [ids_chunks]
  simp only [List.all_append,w0,w32,w64,w96,w128,w160,w192,w224,w256,w288,Bool.and_self]
theorem l_ok : ids.all (lineCheck cm e packed 66 8) = true := by
  rw [ids_chunks]
  simp only [List.all_append,l0,l32,l64,l96,l128,l160,l192,l224,l256,l288,Bool.and_self]
theorem verified : Valid 6 2 none cert := ⟨c_ok,c_len,cm_ok,e_ok,n_ok,cap_ok,m_ok,w_ok,l_ok⟩
#print axioms verified
end RichCurve6_2_08
