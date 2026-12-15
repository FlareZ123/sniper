import DensePacked2
import PunctureCodes132
set_option maxHeartbeats 0
set_option maxRecDepth 100000

namespace DavenportDenseData2
open DavenportPunctureDual132 DavenportPunctureLinear132 DavenportPunctureAffine132 DavenportPunctureCenter132 DavenportPunctureCodes132 DavenportDensePacked2

def packDigits : List Nat → Nat
  | []=>0
  | a::as=>a+radix*packDigits as

def evalPack (a : Nat) : Nat :=
  let x:=a%5; let y:=a/5%5; let z:=a/25%5; let w:=a/125%5
  packDigits [1, x, y, z, w, x*x%5, x*y%5, x*z%5, x*w%5, y*y%5, y*z%5, y*w%5, z*z%5, z*w%5, w*w%5, x*x*x%5, x*x*y%5, x*x*z%5, x*x*w%5, x*y*y%5, x*y*z%5, x*y*w%5, x*z*z%5, x*z*w%5, x*w*w%5, y*y*y%5, y*y*z%5, y*y*w%5, y*z*z%5, y*z*w%5, y*w*w%5, z*z*z%5, z*z*w%5, z*w*w%5, w*w*w%5]

theorem evalPack_eq_fin (a : Fin 625) : evalPack a.val=pack 35 (fun i=>(basisEval (decodeV a.val) i).val) := by
  revert a
  decide

theorem evalPack_eq (a : Nat) (h : a<625) : evalPack a=pack 35 (fun i=>(basisEval (decodeV a) i).val) :=
  evalPack_eq_fin ⟨a,h⟩

def packedCodes (codes : List CodeRow) : List Nat := codes.map (fun r=>evalPack r.1)

theorem packedCodes_eq (codes : List CodeRow) (h : ∀ r∈codes,r.1<625) :
    packedCodes codes=(codeMatrix codes).map packRow := by
  unfold packedCodes codeMatrix
  rw [List.map_map]
  apply List.map_congr_left
  intro r hr
  rw [evalPack_eq r.1 (h r hr)]
  simp [packRow,ofRow,rowVec,evalRow,applyTerms,Fin.one_mul,Fin.add_zero]

structure DenseData where
  codes : List CodeRow
  rows : List (Nat × Nat × List Nat)
  free : List (Fin 4)
  offset : Nat
  dirs : List Nat
  Ucode : Nat
  allowed : List Nat
  residuals : List (List Entry)

def centerCert (d : DenseData) : AffineCert 4 d.free.length :=
  ⟨fun i=>d.free[i.val]!,decodeV d.offset,fun i=>decodeV d.dirs[i.val]!,fun _=>[]⟩

def rowCert (d : DenseData) (i : Fin 4) : DenseRowCert :=
  let c:=d.rows[i.val]!
  ⟨c.1,c.2.1,fun j=>c.2.2[j.val]!⟩

def vecCode {k : Nat} (v : Vec k) : Nat := ((List.finRange k).map (fun i=>(v i).val * 5^i.val)).sum

def residualDual (d : DenseData) (v : Vec d.free.length) : List Entry :=
  (d.residuals[vecCode v]?).getD []

def rhsCodes (cs : List CodeRow) : List Nat := cs.map (fun r=>r.2.val)

theorem rhsCodes_eq (cs : List CodeRow) : rhsCodes cs=rhsValues (codeMatrix cs) := by
  simp [rhsCodes,rhsValues,codeMatrix,ofRow,evalRow,List.map_map,Function.comp_def]

def checkData (d : DenseData) : Bool :=
  d.codes.all (fun r=>decide (r.1<625)) &&
  checkDenseDomain (codeMatrix d.codes) (packedCodes d.codes) (rhsCodes d.codes)
    (rowCert d) (centerCert d) (decodeV d.Ucode) (d.allowed.map decodeV) (residualDual d)

theorem checkData_sound (d : DenseData) (a : Coeff) (x : V)
    (h : checkData d=true) (hb : ∀ r∈codeMatrix d.codes,Satisfies r a) (hc : polyAt a x=0)
    (hr : ∀ v∈zero 4::curvProbes,polyAt a (add x v)+polyAt a (sub x v)=0) :
    labelOfCenter (decodeV d.Ucode) x∈d.allowed.map decodeV := by
  simp only [checkData,Bool.and_eq_true] at h
  exact checkDenseDomain_sound _ _ _ _ _ _ _ _ _ _
    (packedCodes_eq _ (fun r hr=>of_decide_eq_true (List.all_eq_true.mp h.1 r hr)))
    (rhsCodes_eq _) h.2 hb hc hr

#print axioms evalPack_eq
#print axioms packedCodes_eq
#print axioms checkData_sound
end DavenportDenseData2
