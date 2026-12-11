import MatchingCSPCore9
open MatchingCSPCore9

def parseCase (s : String) : IO (Nat × Bool × List Nat) := do
  let vals := (s.splitOn " ").map String.toNat?
  let some ns := vals.mapM id | throw (IO.userError ("bad case: " ++ s))
  match ns with
  | n :: c :: missing =>
    if c > 1 then throw (IO.userError "bad closure flag")
    else return (n,c == 1,missing)
  | _ => throw (IO.userError "short case")

def main (args : List String) : IO Unit := do
  let [path] := args | throw (IO.userError "supply case-list.txt")
  let lines ← IO.FS.lines path
  let P9 := mkContext 9
  let P10 := mkContext 10
  let mut count := 0
  for l in lines do
    if l.isEmpty then continue
    let (n,c,miss) ← parseCase l
    if n != 9 && n != 10 then throw (IO.userError "bad order")
    let P := if n == 9 then P9 else P10
    if run P miss c then throw (IO.userError ("NOT EXCLUDED: " ++ l))
    count := count+1
    if count % 100 == 0 then IO.println s!"checked {count}"
  if count != 1134 then throw (IO.userError s!"wrong case count {count}")
  IO.println s!"ALL EXCLUSIONS VERIFIED {count}"
