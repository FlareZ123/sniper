import Std

set_option maxRecDepth 100000
set_option maxHeartbeats 0

namespace Agent140

-- Every available residue is distinct from the chosen residues and
-- has nonzero triple sum with any two of them.
def scan (p : Nat) : Nat -> List Nat -> Nat -> List Nat -> Nat -> List Nat
  | 0, _, need, _, mask => if need == 0 then [mask] else []
  | fuel+1, avail, need, chosen, mask =>
    if need == 0 then [mask]
    else if need > avail.length then []
    else match avail with
      | [] => []
      | x::tail =>
        scan p fuel tail need chosen mask ++
        scan p fuel (tail.filter (fun y => chosen.all (fun z => (x+y+z)%p != 0)))
          (need-1) (x::chosen) (mask ||| (1 <<< x))

def solutions (p m : Nat) : List Nat := scan p p (List.range p) m [] 0

def maskOf (xs : List Nat) : Nat := xs.foldl (fun b x => b ||| (1 <<< x)) 0

def orbit (p : Nat) (xs : List Nat) : List Nat :=
  (List.range (p-1)).map (fun d => maskOf (xs.map (fun x => ((d+1)*x)%p)))

def sameMasks (xs ys : List Nat) : Bool := xs.all (fun x => ys.contains x) && ys.all (fun y => xs.contains y)

def ap11 : List Nat := [1,2,4,7,9,10]
def ex11 : List Nat := [0,1,3,4,5,9]
def ap17 : List Nat := [1,2,4,7,10,13,15,16]
def ex17 : List Nat := [1,2,4,8,9,13,15,16]
def ap23 : List Nat := [1,2,4,7,10,13,16,19,21,22]

 theorem p11_complete : sameMasks (solutions 11 6) (orbit 11 ap11 ++ orbit 11 ex11) = true := by decide +kernel
 theorem p17_complete : sameMasks (solutions 17 8) (orbit 17 ap17 ++ orbit 17 ex17) = true := by decide +kernel
 theorem p23_complete : sameMasks (solutions 23 10) (orbit 23 ap23) = true := by decide +kernel
 theorem counts : (solutions 11 6).length = 7 ∧ (solutions 17 8).length = 10 ∧ (solutions 23 10).length = 11 := by decide +kernel

#print axioms p11_complete
#print axioms p17_complete
#print axioms p23_complete
#print axioms counts
end Agent140
