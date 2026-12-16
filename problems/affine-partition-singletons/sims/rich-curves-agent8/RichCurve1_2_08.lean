import RichCurveCover8
open RichPlane8 RichCurveCover8
namespace RichCurve1_2_08
set_option maxHeartbeats 0
set_option maxRecDepth 100000
set_option Elab.async false
def C : List Nat := [16,27,35,46,65,92,104,123,127,132,142,159,174,178,183,189,211,252,256,267,282,289,292,303]
def e : Nat := 8164157325086966387312778417300738537848562430935484621186756654385230988659051734497230848
def cm : Nat := 16305247399844098980475484285565416191025709689225835417015657335887053632638160032030064640
def packed : Nat := 638714766020807603379698649292770904964373209902224667768801031117377595190889514871449255476526582514254845814758639162509166730719679503652887611661754934941111402195662959263994115882331407026628527088476617681041217231598357164492448581377541146157209551752800055337049869145504700287299068804587002713467942204228640889194310381543076756012077464328144216926848098
def cert : Certificate := ⟨C,cm,e,packed,66,8⟩
theorem c_ok : CPoints 1 2 none = C := by decide +kernel
theorem c_len : C.length = (rationalE 1 2).length := by decide +kernel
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
theorem verified : Valid 1 2 none cert := ⟨c_ok,c_len,cm_ok,e_ok,n_ok,cap_ok,m_ok,w_ok,l_ok⟩
#print axioms verified
end RichCurve1_2_08
