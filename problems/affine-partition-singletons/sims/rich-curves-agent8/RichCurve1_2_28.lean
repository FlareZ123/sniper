import RichCurveCover8
open RichPlane8 RichCurveCover8
namespace RichCurve1_2_28
set_option maxHeartbeats 0
set_option maxRecDepth 100000
set_option Elab.async false
def C : List Nat := [0,4,13,40,42,44,87,95,99,116,142,154,182,194,203,208,212,217,222,228,233,257,289,301]
def e : Nat := 16040298479249173638376419740599714579685704468901532901534860729684834497602173140992
def cm : Nat := 4075066599142023330013918583163677755845182656396050992797324629434372447963928285897826321
def packed : Nat := 1791259669975530996411681430735242625736767615937253154671134045830299121605870993945761348141126197874883894652186512870063278666999805424845568014685404606379644972296341983285025461014907780858214711669431827654636653411143835275577225883817952582352623322466391942221487481846149423278735323911995207404792114231228979838238243527329902949008564114218859613583860816
def cert : Certificate := ⟨C,cm,e,packed,67,8⟩
theorem c_ok : CPoints 1 2 (some (0,11)) = C := by decide +kernel
theorem c_len : C.length = (rationalE 1 2).length := by decide +kernel
theorem cm_ok : mask C = cm := by decide +kernel
theorem e_ok : outsideLines C = e := by decide +kernel
theorem n_ok : outsideCount e = 67 := by decide +kernel
theorem cap_ok : C.length < 23 ∨ (67 : Nat) > 8*8 := by decide +kernel
theorem w0 : (List.range' 0 32).all (weightCheck e packed) = true := by decide +kernel
theorem l0 : (List.range' 0 32).all (lineCheck cm e packed 67 8) = true := by decide +kernel
theorem w32 : (List.range' 32 32).all (weightCheck e packed) = true := by decide +kernel
theorem l32 : (List.range' 32 32).all (lineCheck cm e packed 67 8) = true := by decide +kernel
theorem w64 : (List.range' 64 32).all (weightCheck e packed) = true := by decide +kernel
theorem l64 : (List.range' 64 32).all (lineCheck cm e packed 67 8) = true := by decide +kernel
theorem w96 : (List.range' 96 32).all (weightCheck e packed) = true := by decide +kernel
theorem l96 : (List.range' 96 32).all (lineCheck cm e packed 67 8) = true := by decide +kernel
theorem w128 : (List.range' 128 32).all (weightCheck e packed) = true := by decide +kernel
theorem l128 : (List.range' 128 32).all (lineCheck cm e packed 67 8) = true := by decide +kernel
theorem w160 : (List.range' 160 32).all (weightCheck e packed) = true := by decide +kernel
theorem l160 : (List.range' 160 32).all (lineCheck cm e packed 67 8) = true := by decide +kernel
theorem w192 : (List.range' 192 32).all (weightCheck e packed) = true := by decide +kernel
theorem l192 : (List.range' 192 32).all (lineCheck cm e packed 67 8) = true := by decide +kernel
theorem w224 : (List.range' 224 32).all (weightCheck e packed) = true := by decide +kernel
theorem l224 : (List.range' 224 32).all (lineCheck cm e packed 67 8) = true := by decide +kernel
theorem w256 : (List.range' 256 32).all (weightCheck e packed) = true := by decide +kernel
theorem l256 : (List.range' 256 32).all (lineCheck cm e packed 67 8) = true := by decide +kernel
theorem w288 : (List.range' 288 19).all (weightCheck e packed) = true := by decide +kernel
theorem l288 : (List.range' 288 19).all (lineCheck cm e packed 67 8) = true := by decide +kernel
theorem m_ok : ids.all (fun p => weightAt packed p <= 8) = true := by decide +kernel
theorem w_ok : ids.all (weightCheck e packed) = true := by
  rw [ids_chunks]
  simp only [List.all_append,w0,w32,w64,w96,w128,w160,w192,w224,w256,w288,Bool.and_self]
theorem l_ok : ids.all (lineCheck cm e packed 67 8) = true := by
  rw [ids_chunks]
  simp only [List.all_append,l0,l32,l64,l96,l128,l160,l192,l224,l256,l288,Bool.and_self]
theorem verified : Valid 1 2 (some (0,11)) cert := ⟨c_ok,c_len,cm_ok,e_ok,n_ok,cap_ok,m_ok,w_ok,l_ok⟩
#print axioms verified
end RichCurve1_2_28
