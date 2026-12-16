import RichCurveCover8
open RichPlane8 RichCurveCover8
namespace RichCurve6_2_18
set_option maxHeartbeats 0
set_option maxRecDepth 100000
set_option Elab.async false
def C : List Nat := [0,20,22,24,45,52,63,66,88,95,96,123,148,154,160,161,175,193,195,202,227,259,289,304]
def e : Nat := 268210377347706588144076103272539825033275526273459975123359878159362033879081218605056
def cm : Nat := 32593570267825523290293555988189560514744406771599649265437564174646981097843535899874295809
def packed : Nat := 1516907080939759262344505658247048259270553811981971267169490904940242713586475471405094793680375191717177585276664209784357192975208707222323125456054338948889415249631440427271303065727654415971782654277353320829626583545952077850304645424018801494258118841757926050311445252139757282731850504546246132842868981345584286023115433920780545131838363717711592255388996416
def cert : Certificate := ⟨C,cm,e,packed,67,7⟩
theorem c_ok : CPoints 6 2 (some (0,6)) = C := by decide +kernel
theorem c_len : C.length = (rationalE 6 2).length := by decide +kernel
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
theorem verified : Valid 6 2 (some (0,6)) cert := ⟨c_ok,c_len,cm_ok,e_ok,n_ok,cap_ok,m_ok,w_ok,l_ok⟩
#print axioms verified
end RichCurve6_2_18
