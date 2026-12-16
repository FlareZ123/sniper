import RichCurveCover8
open RichPlane8 RichCurveCover8
namespace RichCurve2_1_28
set_option maxHeartbeats 0
set_option maxRecDepth 100000
set_option Elab.async false
def C : List Nat := [0,5,12,18,22,29,37,41,43,62,66,111,117,118,129,169,181,223,239,241,248,261,289,290]
def e : Nat := 372997896402289339671437402041864755280823305055226890552234632180333232111901697507328
def cm : Nat := 2983939422164523438506136928117972228921396078160397110472272490840519836395293846540321
def packed : Nat := 1794364556782705485983927073386630830901219245092161846510682082380495573011382815724440395518652277472419469960617538835369692152224816373071499119718453521254988077868289685544508775456971561764330783374379331475731483862670652155977068264085501273059998665720965556268450652816163930060954331006592456866058439782405478741227694617891876850259767110327055807666209856
def cert : Certificate := ⟨C,cm,e,packed,67,7⟩
theorem c_ok : CPoints 2 1 (some (0,16)) = C := by decide +kernel
theorem c_len : C.length = (rationalE 2 1).length := by decide +kernel
theorem cm_ok : mask C = cm := by decide +kernel
theorem e_ok : outsideLines C = e := by decide +kernel
theorem n_ok : outsideCount e = 67 := by decide +kernel
theorem cap_ok : C.length < 23 ∨ (67 : Nat) > 8*7 := by decide +kernel
theorem w0 : (List.range' 0 32).all (weightCheck e packed) = true := by decide +kernel
theorem l0 : (List.range' 0 32).all (lineCheck cm e packed 67 7) = true := by decide +kernel
theorem w32 : (List.range' 32 32).all (weightCheck e packed) = true := by decide +kernel
theorem l32 : (List.range' 32 32).all (lineCheck cm e packed 67 7) = true := by decide +kernel
theorem w64 : (List.range' 64 32).all (weightCheck e packed) = true := by decide +kernel
theorem l64 : (List.range' 64 32).all (lineCheck cm e packed 67 7) = true := by decide +kernel
theorem w96 : (List.range' 96 32).all (weightCheck e packed) = true := by decide +kernel
theorem l96 : (List.range' 96 32).all (lineCheck cm e packed 67 7) = true := by decide +kernel
theorem w128 : (List.range' 128 32).all (weightCheck e packed) = true := by decide +kernel
theorem l128 : (List.range' 128 32).all (lineCheck cm e packed 67 7) = true := by decide +kernel
theorem w160 : (List.range' 160 32).all (weightCheck e packed) = true := by decide +kernel
theorem l160 : (List.range' 160 32).all (lineCheck cm e packed 67 7) = true := by decide +kernel
theorem w192 : (List.range' 192 32).all (weightCheck e packed) = true := by decide +kernel
theorem l192 : (List.range' 192 32).all (lineCheck cm e packed 67 7) = true := by decide +kernel
theorem w224 : (List.range' 224 32).all (weightCheck e packed) = true := by decide +kernel
theorem l224 : (List.range' 224 32).all (lineCheck cm e packed 67 7) = true := by decide +kernel
theorem w256 : (List.range' 256 32).all (weightCheck e packed) = true := by decide +kernel
theorem l256 : (List.range' 256 32).all (lineCheck cm e packed 67 7) = true := by decide +kernel
theorem w288 : (List.range' 288 19).all (weightCheck e packed) = true := by decide +kernel
theorem l288 : (List.range' 288 19).all (lineCheck cm e packed 67 7) = true := by decide +kernel
theorem m_ok : ids.all (fun p => weightAt packed p <= 7) = true := by decide +kernel
theorem w_ok : ids.all (weightCheck e packed) = true := by
  rw [ids_chunks]
  simp only [List.all_append,w0,w32,w64,w96,w128,w160,w192,w224,w256,w288,Bool.and_self]
theorem l_ok : ids.all (lineCheck cm e packed 67 7) = true := by
  rw [ids_chunks]
  simp only [List.all_append,l0,l32,l64,l96,l128,l160,l192,l224,l256,l288,Bool.and_self]
theorem verified : Valid 2 1 (some (0,16)) cert := ⟨c_ok,c_len,cm_ok,e_ok,n_ok,cap_ok,m_ok,w_ok,l_ok⟩
#print axioms verified
end RichCurve2_1_28
