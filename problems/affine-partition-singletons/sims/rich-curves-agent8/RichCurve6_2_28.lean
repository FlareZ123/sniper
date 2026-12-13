import RichCurveCover8
open RichPlane8 RichCurveCover8
namespace RichCurve6_2_28
set_option maxHeartbeats 0
set_option maxRecDepth 100000
set_option Elab.async false
def C : List Nat := [0,38,74,108,110,117,124,137,143,144,165,174,207,214,215,239,250,253,266,275,277,279,289,291]
def e : Nat := 629554808414261201098101301867480341465558610880431930647846618413807281958294309044224
def cm : Nat := 4974507359145773081241006661161675552631849957652570126725175503067914482136458297606145
def packed : Nat := 1557323121457022453064893685653788217546504767281309395319484445607512369046788843552805352190041877677714583620107961456094234460154897510121772275710502942196586536587861070629094589024859304517653103298538759686002273841858376851312352227649228215605267371790651064589345327778384707130641138733979662126404552460899329247411792369384010994848651636567608557210784576
def cert : Certificate := ⟨C,cm,e,packed,67,7⟩
theorem c_ok : CPoints 6 2 (some (0,11)) = C := by decide +kernel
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
theorem verified : Valid 6 2 (some (0,11)) cert := ⟨c_ok,c_len,cm_ok,e_ok,n_ok,cap_ok,m_ok,w_ok,l_ok⟩
#print axioms verified
end RichCurve6_2_28
