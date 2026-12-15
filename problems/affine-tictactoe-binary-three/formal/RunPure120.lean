import PurePair120
open Defense120

def hexDigit (c : Char) : Option Nat :=
  if '0' ≤ c && c ≤ '9' then some (c.toNat - '0'.toNat)
  else if 'a' ≤ c && c ≤ 'f' then some (10 + c.toNat - 'a'.toNat)
  else if 'A' ≤ c && c ≤ 'F' then some (10 + c.toNat - 'A'.toNat)
  else none

def hexNat (s : String) : Except String Nat := do
  if s.isEmpty then throw "empty hex field"
  s.toList.foldlM (fun n c => match hexDigit c with
    | some d => pure (16*n+d)
    | none => throw ("invalid hexadecimal: " ++ s)) 0

def parseEdges : List String → Except String (List Edge)
  | [] => pure []
  | p :: t :: rest => do
    let n ← hexNat p
    let tr ← hexNat t
    if n ≥ 32 || tr ≥ 2^30 then throw "out of range edge"
    let es ← parseEdges rest
    return ⟨BitVec.ofNat 5 n,tr⟩ :: es
  | _ => throw "odd number of edge fields"


def parsePoint (s : String) : Except String Point := do
  let n ← hexNat s
  if n ≥ 32 then throw "point out of range"
  return BitVec.ofNat 5 n

def parsePairs : List String → Except String (List (Point × Point))
  | [] => pure []
  | p :: q :: rest => do
    let a ← parsePoint p
    let b ← parsePoint q
    let ps ← parsePairs rest
    return (a,b) :: ps
  | _ => throw "odd pair field count"

def parsePairRow (line : String) : Except String PairRow := do
  match (line.splitOn " ").filter (!·.isEmpty) with
  | k :: tag :: es =>
    let n ← hexNat k
    if n ≥ 2^64 then throw "out of range key"
    let key : Key := (BitVec.ofNat 32 n,BitVec.ofNat 32 (n >>> 32))
    match tag with
    | "T" => return ⟨⟨key,0,← parseEdges es⟩,[],0⟩
    | "M" => return ⟨⟨key,1,← parseEdges es⟩,[],0⟩
    | "B" => return ⟨⟨key,2,← parseEdges es⟩,[],0⟩
    | "P" => return ⟨⟨key,3,[]⟩,← parsePairs es,0⟩
    | "Q" => match es with
      | p :: rest => return ⟨⟨key,4,[]⟩,← parsePairs rest,← parsePoint p⟩
      | _ => throw "missing initial blocker"
    | _ => throw "bad node tag"
  | _ => throw "bad row"

def parsePairCert (text : String) : Except String (List PairRow) := do
  let lines := (text.splitOn "\n").map (fun s => s.trimAscii.toString)
  match lines with
  | "affine-mb-pair-dag-v1" :: rows => (rows.filter (!·.isEmpty)).mapM parsePairRow
  | _ => throw "wrong certificate header"

def main (args : List String) : IO UInt32 := do
  let (path,start,stop) ← match args with
    | [path,a,b] => match a.toNat?, b.toNat? with
      | some x,some y => pure (path,x,y)
      | _,_ => IO.eprintln "bad range"; return 2
    | _ => IO.eprintln "usage: RunPure120 CERTIFICATE START STOP"; return 2
  if start ≥ stop || stop > 50628 then IO.eprintln "bad range"; return 2
  let fs := flatMasks
  let out ← IO.getStdout
  let input ← IO.FS.readFile path
  let rows ← match parsePairCert input with
    | .ok r => pure r
    | .error e => IO.eprintln e; return 2
  let ks := pkeys rows
  IO.println s!"pure upper: flats={fs.length}, nodes={rows.length}, distinct={ks.size}, edges={rows.foldl (fun n r => n+r.node.edges.length) 0}, Q={rows.countP (fun r => r.node.tag == 4)}"
  if fs.length != 620 || rows.length != 50628 || ks.size != 50628 || !ks.contains (0,0) then
    IO.eprintln "bad certificate shape"; return 1
  let mut i := start
  for row in (rows.drop start).take (stop-start) do
    if !pureUpperNodeOK fs ks row || !pairNodeOK fs ks row then
      IO.eprintln s!"first invalid pure upper row {i}: {repr row}"; return 1
    i := i+1
    if i % 5000 == 0 then out.putStrLn s!"checked {i} pure upper nodes"; out.flush
  IO.println s!"PASS: pure upper nodes [{start},{stop}), kernel-proved checker soundness"
  return 0
