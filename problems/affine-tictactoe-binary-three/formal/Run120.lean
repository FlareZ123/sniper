import Certificate120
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

def parseRow (line : String) : Except String Node := do
  match (line.splitOn " ").filter (!·.isEmpty) with
  | k :: tag :: es =>
    let n ← hexNat k
    if n ≥ 2^64 then throw "out of range key"
    let t ← match tag with
      | "T" => pure 0
      | "M" => pure 1
      | "B" => pure 2
      | _ => throw "bad node tag"
    return ⟨(BitVec.ofNat 32 n,BitVec.ofNat 32 (n >>> 32)),t,← parseEdges es⟩
  | _ => throw "bad row"

def parseCert (text : String) : Except String (List Node) := do
  let lines := (text.splitOn "\n").map (fun s => s.trimAscii.toString)
  match lines with
  | "affine-mb-dag-v1" :: rows => (rows.filter (!·.isEmpty)).mapM parseRow
  | _ => throw "wrong certificate header"

def main (args : List String) : IO UInt32 := do
  let (path, start, stop) ← match args with
    | [path] => pure (path, 0, 124543)
    | [path,a,b] => match a.toNat?, b.toNat? with
      | some x, some y => pure (path,x,y)
      | _,_ => IO.eprintln "bad range"; return 2
    | _ => IO.eprintln "usage: Run120 CERTIFICATE [START STOP]"; return 2
  if start ≥ stop || stop > 124543 then
    IO.eprintln "bad range"; return 2
  let out ← IO.getStdout
  let input ← IO.FS.readFile path
  out.putStrLn "read input"; out.flush
  let rows ← match parseCert input with
    | .ok r => pure r
    | .error e => IO.eprintln e; return 2
  out.putStrLn s!"parsed {rows.length} rows"; out.flush
  let ks := keys rows
  out.putStrLn s!"indexed {ks.size} keys"; out.flush
  let fs := flatMasks
  IO.println s!"flats={fs.length}, nodes={rows.length}, distinct keys={ks.size}, edges={rows.foldl (fun n r => n+r.edges.length) 0}"
  out.flush
  if ks.size != rows.length || fs.length != 620 || rows.length != 124543 then
    IO.eprintln "unexpected certificate shape"; return 1
  if !ks.contains (0,0) then
    IO.eprintln "missing root"; return 1
  let mut i := start
  for row in (rows.drop start).take (stop-start) do
    if !nodeOK fs ks row then
      IO.eprintln s!"first invalid row: {repr row}"; return 1
    i := i+1
    if i % 10000 == 0 then
      out.putStrLn s!"checked {i} nodes"; out.flush
  IO.println s!"PASS: nodes [{start},{stop}), checked by Lean implementation with kernel-proved soundness"
  return 0
