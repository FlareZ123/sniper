import MatchingCSPCore9
open MatchingCSPCore9

def k8 : List Nat := [12,10,6,6,6,6,18,24,48,40,68,132,40,144,136,65,130,24,96,65,129,33,65,129,33,5,5,3]
def k9 : List Nat := [6,288,192,144,272,96,5,288,192,144,272,96,3,288,192,144,272,96,288,192,144,272,96,9,9,264,40,136,72,72,24,24,24]

def check (n : Nat) (missing images : List Nat) (closed : Bool) : Bool :=
  let E := literalEdges n
  let H := ((List.range E.length).filter (fun i => !missing.contains i)).map (fun i => E[i]!)
  let pairs := H.zip images
  H.length == images.length &&
  pairs.all (fun (e,f) => E.contains f && e &&& f == 0 && (!closed || H.contains f)) &&
  pairs.all (fun (e,f) => pairs.all (fun (g,h) => e &&& g != 0 || f &&& g != 0 || h &&& e != 0))

theorem k8_witness : check 8 [] k8 true = true := by decide

theorem k9_witness : check 9 [0,1,8] k9 false = true := by decide

#print axioms k8_witness
#print axioms k9_witness
