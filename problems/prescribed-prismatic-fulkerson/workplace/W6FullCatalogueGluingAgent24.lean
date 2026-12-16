import W6CatalogueCertificateAgent24
import W6TypeTableAgent24

namespace W6FullCatalogueGluingAgent24

open W6CatalogueCertificateAgent24
open W6TypeTableAgent24

def goodTable : Array Bool :=
  (List.range (2 * 36 * 36 * 36)).toArray.map fun i =>
    let z := i / (36 * 36 * 36)
    let x := (i / (36 * 36)) % 36
    let y := (i / 36) % 36
    let q := i % 36
    localExtension (Fin.ofNat 2 z) (Fin.ofNat 36 x) (Fin.ofNat 36 y) (Fin.ofNat 36 q)

def goodAt (z x y q : Nat) : Bool :=
  goodTable.getD (z * 36 * 36 * 36 + x * 36 * 36 + y * 36 + q) false

def typeIndex (rb bb rp bp : Nat) : Nat :=
  ((rb * 3 + bb) * 2 + rp) * 2 + bp

def singletonType (positions : Array Nat) (u : Nat)
    (redComp blueComp : Nat × Nat × Nat) : Nat :=
  let rb := if u < redComp.1 then 0 else if u < redComp.1 + redComp.2.1 then 1 else 2
  let pos := positions.getD u 0
  let bb := if pos < blueComp.1 then 0 else if pos < blueComp.1 + blueComp.2.1 then 1 else 2
  typeIndex rb bb (u % 2) (pos % 2)

def checkOne (row : List Nat) (positions : Array Nat) (z : Nat)
    (redComp blueComp : Nat × Nat × Nat) : Bool :=
  let u := row.drop 17 |>.take 3
  match u with
  | [u1, u2, u3] =>
      goodAt z
        (singletonType positions u1 redComp blueComp)
        (singletonType positions u2 redComp blueComp)
        (singletonType positions u3 redComp blueComp)
  | _ => false

def checkRow (row : List Nat) : Bool :=
  let blue := row.take 17
  let positions := (List.range 17).toArray.map fun u => blue.idxOf u
  eeoCompositions.all fun redComp =>
    eeoCompositions.all fun blueComp =>
      (List.range 2).all fun z => checkOne row positions z redComp blueComp

theorem certChunk0_gluing : certChunk0.all checkRow = true := by native_decide

theorem certChunk1_gluing : certChunk1.all checkRow = true := by native_decide

theorem certChunk2_gluing : certChunk2.all checkRow = true := by native_decide

theorem certChunk3_gluing : certChunk3.all checkRow = true := by native_decide

theorem certChunk4_gluing : certChunk4.all checkRow = true := by native_decide

theorem certChunk5_gluing : certChunk5.all checkRow = true := by native_decide

theorem certChunk6_gluing : certChunk6.all checkRow = true := by native_decide

theorem certChunk7_gluing : certChunk7.all checkRow = true := by native_decide

theorem certChunk8_gluing : certChunk8.all checkRow = true := by native_decide

theorem certChunk9_gluing : certChunk9.all checkRow = true := by native_decide

theorem certChunk10_gluing : certChunk10.all checkRow = true := by native_decide

theorem certChunk11_gluing : certChunk11.all checkRow = true := by native_decide

theorem certChunk12_gluing : certChunk12.all checkRow = true := by native_decide

theorem certChunk13_gluing : certChunk13.all checkRow = true := by native_decide

theorem certChunk14_gluing : certChunk14.all checkRow = true := by native_decide

theorem certChunk15_gluing : certChunk15.all checkRow = true := by native_decide

theorem certChunk16_gluing : certChunk16.all checkRow = true := by native_decide

theorem certChunk17_gluing : certChunk17.all checkRow = true := by native_decide

theorem certChunk18_gluing : certChunk18.all checkRow = true := by native_decide

theorem certChunk19_gluing : certChunk19.all checkRow = true := by native_decide

theorem certChunk20_gluing : certChunk20.all checkRow = true := by native_decide

theorem certChunk21_gluing : certChunk21.all checkRow = true := by native_decide

theorem certChunk22_gluing : certChunk22.all checkRow = true := by native_decide

theorem certChunk23_gluing : certChunk23.all checkRow = true := by native_decide

theorem certChunk24_gluing : certChunk24.all checkRow = true := by native_decide

theorem certChunk25_gluing : certChunk25.all checkRow = true := by native_decide

theorem certChunk26_gluing : certChunk26.all checkRow = true := by native_decide

theorem certChunk27_gluing : certChunk27.all checkRow = true := by native_decide

theorem certChunk28_gluing : certChunk28.all checkRow = true := by native_decide

theorem certChunk29_gluing : certChunk29.all checkRow = true := by native_decide

theorem certChunk30_gluing : certChunk30.all checkRow = true := by native_decide

theorem certChunk31_gluing : certChunk31.all checkRow = true := by native_decide

theorem certChunk32_gluing : certChunk32.all checkRow = true := by native_decide

theorem certChunk33_gluing : certChunk33.all checkRow = true := by native_decide

theorem certChunk34_gluing : certChunk34.all checkRow = true := by native_decide

theorem certChunk35_gluing : certChunk35.all checkRow = true := by native_decide

theorem certChunk36_gluing : certChunk36.all checkRow = true := by native_decide

theorem certChunk37_gluing : certChunk37.all checkRow = true := by native_decide

theorem certChunk38_gluing : certChunk38.all checkRow = true := by native_decide

theorem certChunk39_gluing : certChunk39.all checkRow = true := by native_decide

theorem certChunk40_gluing : certChunk40.all checkRow = true := by native_decide

theorem certChunk41_gluing : certChunk41.all checkRow = true := by native_decide

theorem certChunk42_gluing : certChunk42.all checkRow = true := by native_decide

theorem certChunk43_gluing : certChunk43.all checkRow = true := by native_decide

theorem certChunk44_gluing : certChunk44.all checkRow = true := by native_decide

theorem certChunk45_gluing : certChunk45.all checkRow = true := by native_decide

theorem certChunk46_gluing : certChunk46.all checkRow = true := by native_decide

theorem certChunk47_gluing : certChunk47.all checkRow = true := by native_decide

theorem certChunk48_gluing : certChunk48.all checkRow = true := by native_decide

theorem certChunk49_gluing : certChunk49.all checkRow = true := by native_decide

theorem certChunk50_gluing : certChunk50.all checkRow = true := by native_decide

theorem certChunk51_gluing : certChunk51.all checkRow = true := by native_decide

theorem certChunk52_gluing : certChunk52.all checkRow = true := by native_decide

theorem certChunk53_gluing : certChunk53.all checkRow = true := by native_decide

theorem certChunk54_gluing : certChunk54.all checkRow = true := by native_decide

theorem certChunk55_gluing : certChunk55.all checkRow = true := by native_decide

theorem certChunk56_gluing : certChunk56.all checkRow = true := by native_decide

theorem certChunk57_gluing : certChunk57.all checkRow = true := by native_decide

theorem certChunk58_gluing : certChunk58.all checkRow = true := by native_decide

theorem certChunk59_gluing : certChunk59.all checkRow = true := by native_decide

theorem certChunk60_gluing : certChunk60.all checkRow = true := by native_decide

theorem certChunk61_gluing : certChunk61.all checkRow = true := by native_decide

theorem certChunk62_gluing : certChunk62.all checkRow = true := by native_decide

theorem certChunk63_gluing : certChunk63.all checkRow = true := by native_decide

theorem certChunk64_gluing : certChunk64.all checkRow = true := by native_decide

theorem certChunk65_gluing : certChunk65.all checkRow = true := by native_decide

theorem certChunk66_gluing : certChunk66.all checkRow = true := by native_decide

theorem certChunk67_gluing : certChunk67.all checkRow = true := by native_decide

end W6FullCatalogueGluingAgent24
