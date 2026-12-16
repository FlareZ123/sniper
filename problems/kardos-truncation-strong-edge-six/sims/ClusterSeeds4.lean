import Std
namespace ClusterSeeds4
abbrev Sig := Nat × Nat × Nat
abbrev State := List Nat
abbrev Triangle := State × State × State
def colors : List Nat := List.range 6
def mkSig (c p q : Nat) : Sig := (c,min p q,max p q)
def sigs : List Sig := colors.flatMap fun c =>
  colors.flatMap fun p => (colors.filter fun q => p < q && p != c && q != c).map fun q => (c,p,q)
def validState (s : State) : Bool := s.length == 6 && colors.all (fun c => s.contains c)
def port (s : State) (i : Nat) : Sig :=
  mkSig (s[i]!) (s[3+(i+1)%3]!) (s[3+(i+2)%3]!)
def direct (x y : Sig) : Bool :=
  x.1 == y.1 && x.2.1 != y.2.1 && x.2.1 != y.2.2 &&
    x.2.2 != y.2.1 && x.2.2 != y.2.2
def sigColors (x : Sig) : List Nat := [x.1,x.2.1,x.2.2]
def block (x y : Sig) : Bool := x.1 != y.1 &&
  ((sigColors x ++ sigColors y).eraseDups.length <= 4)
def validTriangle (t : Triangle) : Bool :=
  validState t.1 && validState t.2.1 && validState t.2.2 &&
  direct (port t.1 1) (port t.2.1 2) &&
  direct (port t.2.1 1) (port t.2.2 2) &&
  direct (port t.2.2 1) (port t.1 2)
def word (s : String) : State := s.toList.map (fun c => c.toNat - 48)
def tri (a b c : String) : Triangle := (word a,word b,word c)
def seeds : List Triangle := [
  tri "034512" "053412" "045312",
  tri "034512" "053412" "145302",
  tri "034512" "053412" "145032",
  tri "034512" "053412" "345012",
  tri "043521" "054231" "235401",
  tri "043521" "054231" "235041",
  tri "034512" "153402" "245310",
  tri "034521" "153402" "245103",
  tri "034521" "153420" "345120",
  tri "043521" "154203" "235104",
  tri "043521" "154203" "235014",
  tri "045321" "104523" "350124",
  tri "054321" "125043" "342150"]
theorem sig_count : sigs.length = 60 := by decide
theorem seed_valid : seeds.all validTriangle = true := by decide
theorem surrogate : sigs.all (fun x => sigs.any (fun y =>
  sigs.all (fun z => !direct y z || block x z))) = true := by decide
theorem direct_degree : sigs.all (fun x => (sigs.filter (direct x)).length == 3) = true := by decide
theorem block_degree : sigs.all (fun x => (sigs.filter (block x)).length == 23) = true := by decide
-- Pigeonhole in a universe of 60 signatures (arithmetic fragment).
theorem cardinal_overlap (a b union inter : Nat) (h : a+b=union+inter)
    (hu : union≤60) (hs : 60<a+b) : 0<inter := by omega
#print axioms sig_count
#print axioms seed_valid
#print axioms surrogate
#print axioms direct_degree
#print axioms block_degree
#print axioms cardinal_overlap
end ClusterSeeds4
