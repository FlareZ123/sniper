from pathlib import Path
import math
import sys

src = Path(sys.argv[1])
out = Path(sys.argv[2]) if len(sys.argv) > 2 else Path("W6CatalogueCertificateAgent24.lean")
rows = []
for line in src.read_text().splitlines():
    if not line.strip():
        continue
    nums = [int(x) for x in line.split()]
    assert len(nums) == 22, (len(nums), line[:100])
    rows.append(nums)

chunks = [rows[i:i + 1000] for i in range(0, len(rows), 1000)]
parts = [
    "import Std\n\nnamespace W6CatalogueCertificateAgent24\n",
    r'''
def hasBit (mask label : Nat) : Bool := (mask / (2 ^ label)) % 2 == 1

def lastValue : List Nat -> Nat
  | [] => 0
  | [x] => x
  | _ :: xs => lastValue xs

def alternatingFrom (previous : Nat) : List Nat -> Bool
  | [] => true
  | x :: xs => (x != previous) && alternatingFrom x xs

def oddAlternating (bits : List Nat) : Bool :=
  match bits with
  | [] => false
  | first :: rest =>
      bits.length % 2 == 1 && lastValue bits == first && alternatingFrom first rest

def oddGapMask (order : List Nat) (mask : Nat) : Bool :=
  oddAlternating ((order.zipIdx).filterMap fun p =>
    if hasBit mask p.1 then some (p.2 % 2) else none)

def validPermutation17 (order : List Nat) : Bool :=
  order.length == 17 && order.all (fun x => x < 17) && order.eraseDups.length == 17

def tripleMask (u : List Nat) : Nat :=
  u.foldl (fun acc x => acc + 2 ^ x) 0

def nonzeroMask (mask : Nat) : Bool :=
  (List.range 17).any (hasBit mask)

def disjointMasks (x y : Nat) : Bool :=
  (List.range 17).all (fun i => !(hasBit x i && hasBit y i))

def coversComplement (u x y : Nat) : Bool :=
  (List.range 17).all (fun i =>
    (hasBit x i || hasBit y i) == !(hasBit u i))

def validCertificateRow (row : List Nat) : Bool :=
  if row.length != 22 then false else
    let blue := row.take 17
    let u := (row.drop 17).take 3
    let x := row.getD 20 0
    let y := row.getD 21 0
    let um := tripleMask u
    validPermutation17 blue &&
    u.length == 3 && u.all (fun v => v < 17) && u.eraseDups.length == 3 &&
    nonzeroMask x && nonzeroMask y && disjointMasks x y && coversComplement um x y &&
    oddGapMask (List.range 17) x && oddGapMask blue x &&
    oddGapMask (List.range 17) y && oddGapMask blue y
''',
    "\n"
]
for ci, chunk in enumerate(chunks):
    rows_literal = ",\n".join("  [" + ", ".join(map(str, row)) + "]" for row in chunk)
    parts.append(f"def certChunk{ci} : List (List Nat) := [\n{rows_literal}\n]\n")
    parts.append(f"theorem certChunk{ci}_valid : certChunk{ci}.all validCertificateRow = true := by native_decide\n\n")
parts.append("end W6CatalogueCertificateAgent24\n")
out.write_text("".join(parts))
print(f"wrote {out} with {len(rows)} rows in {len(chunks)} chunks ({out.stat().st_size} bytes)")
