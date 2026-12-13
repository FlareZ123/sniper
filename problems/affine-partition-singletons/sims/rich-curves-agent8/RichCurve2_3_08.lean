import RichCurveCover8
open RichPlane8 RichCurveCover8
namespace RichCurve2_3_08
set_option maxHeartbeats 0
set_option maxRecDepth 100000
set_option Elab.async false
def C : List Nat := [16,21,40,61,83,87,94,96,110,133,143,160,184,195,206,213,215,236,248,261,276,289]
def e : Nat := 81491987869924053445908107948143083558662151050706747803664742030911994377928038450997493760
def cm : Nat := 994767893331136671248405954331052608157147133483123570012708262317574984028919101980672
def packed : Nat := 93969460271272223411598805338886897544956993430850129309342131593059661436974015876265273537436872086133260065546323701938829061818764671046919004938248935592136283791620253503926942167017884751627239632340727112480787704503275103123160081588058989698603812499513615266050051837427134945984859870985777416167682995279240622830665487736185911511294257554741547088749636
def cert : Certificate := ⟨C,cm,e,packed,72,8⟩
theorem c_ok : CPoints 2 3 none = C := by decide +kernel
theorem c_len : C.length = (rationalE 2 3).length := by decide +kernel
theorem cm_ok : mask C = cm := by decide +kernel
theorem e_ok : outsideLines C = e := by decide +kernel
theorem n_ok : outsideCount e = 72 := by decide +kernel
theorem cap_ok : C.length < 23 ∨ (72 : Nat) > 8*8 := by decide +kernel
theorem w0 : (List.range' 0 32).all (weightCheck e packed) = true := by decide +kernel
theorem l0 : (List.range' 0 32).all (lineCheck cm e packed 72 8) = true := by decide +kernel
theorem w32 : (List.range' 32 32).all (weightCheck e packed) = true := by decide +kernel
theorem l32 : (List.range' 32 32).all (lineCheck cm e packed 72 8) = true := by decide +kernel
theorem w64 : (List.range' 64 32).all (weightCheck e packed) = true := by decide +kernel
theorem l64 : (List.range' 64 32).all (lineCheck cm e packed 72 8) = true := by decide +kernel
theorem w96 : (List.range' 96 32).all (weightCheck e packed) = true := by decide +kernel
theorem l96 : (List.range' 96 32).all (lineCheck cm e packed 72 8) = true := by decide +kernel
theorem w128 : (List.range' 128 32).all (weightCheck e packed) = true := by decide +kernel
theorem l128 : (List.range' 128 32).all (lineCheck cm e packed 72 8) = true := by decide +kernel
theorem w160 : (List.range' 160 32).all (weightCheck e packed) = true := by decide +kernel
theorem l160 : (List.range' 160 32).all (lineCheck cm e packed 72 8) = true := by decide +kernel
theorem w192 : (List.range' 192 32).all (weightCheck e packed) = true := by decide +kernel
theorem l192 : (List.range' 192 32).all (lineCheck cm e packed 72 8) = true := by decide +kernel
theorem w224 : (List.range' 224 32).all (weightCheck e packed) = true := by decide +kernel
theorem l224 : (List.range' 224 32).all (lineCheck cm e packed 72 8) = true := by decide +kernel
theorem w256 : (List.range' 256 32).all (weightCheck e packed) = true := by decide +kernel
theorem l256 : (List.range' 256 32).all (lineCheck cm e packed 72 8) = true := by decide +kernel
theorem w288 : (List.range' 288 19).all (weightCheck e packed) = true := by decide +kernel
theorem l288 : (List.range' 288 19).all (lineCheck cm e packed 72 8) = true := by decide +kernel
theorem m_ok : ids.all (fun p => weightAt packed p <= 8) = true := by decide +kernel
theorem w_ok : ids.all (weightCheck e packed) = true := by
  rw [ids_chunks]
  simp only [List.all_append,w0,w32,w64,w96,w128,w160,w192,w224,w256,w288,Bool.and_self]
theorem l_ok : ids.all (lineCheck cm e packed 72 8) = true := by
  rw [ids_chunks]
  simp only [List.all_append,l0,l32,l64,l96,l128,l160,l192,l224,l256,l288,Bool.and_self]
theorem verified : Valid 2 3 none cert := ⟨c_ok,c_len,cm_ok,e_ok,n_ok,cap_ok,m_ok,w_ok,l_ok⟩
#print axioms verified
end RichCurve2_3_08
