from pathlib import Path
import re
import sys

certificate = Path(sys.argv[1])
out = Path(sys.argv[2]) if len(sys.argv) > 2 else Path("W6FullCatalogueGluingAgent24.lean")
text = certificate.read_text()
chunks = len(re.findall(r"^def certChunk\d+ :", text, flags=re.M))
assert chunks > 0

s = """import W6CatalogueCertificateAgent24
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

"""
for i in range(chunks):
    s += f"theorem certChunk{i}_gluing : certChunk{i}.all checkRow = true := by native_decide\n\n"
s += "end W6FullCatalogueGluingAgent24\n"
out.write_text(s)
print(f"wrote {out} with {chunks} chunks ({out.stat().st_size} bytes)")
