import Std
/-! Integer polynomial cube certificates for the positive IG-O2 rows.
    No approximate inverses, derivatives over intervals, or native_decide. -/
namespace EGUCube78
set_option maxRecDepth 100000
set_option maxHeartbeats 0
abbrev Poly := List (Nat × Int)
def vars : List Nat := (List.range 6).map (fun i => 2^(7*i))
def v (i : Nat) : Nat := vars.getD i 0
def one : Poly := [(0,1)]
def term (k : Nat) (a : Int) : Poly := if a == 0 then [] else [(k,a)]
def ins (k : Nat) (a : Int) : Poly → Poly
  | [] => term k a
  | (l,b)::xs => if a == 0 then (l,b)::xs else if k == l then term k (a+b) ++ xs
    else if k < l then (k,a)::(l,b)::xs else (l,b)::ins k a xs
def add (p q : Poly) : Poly := q.foldl (fun r (k,a) => ins k a r) p
def sc (a : Int) (p : Poly) : Poly := if a == 0 then [] else p.map (fun (k,b) => (k,a*b))
def mul (p q : Poly) : Poly := p.foldl (fun r (k,a) => q.foldl (fun s (l,b) => ins (k+l) (a*b) s) r) []
def psum (ps : List Poly) : Poly := ps.foldl add []
def prod (ps : List Poly) : Poly := ps.foldl mul one
def coeff (p : Poly) (k : Nat) : Int := (p.find? (fun x => x.1 == k)).map Prod.snd |>.getD 0
def norm (p : Poly) : Nat := (p.map (Int.natAbs ∘ Prod.snd)).sum

def vs : List Nat := List.range 6
def bits (s : Nat) : List Nat := vs.filter (s.testBit ·)
def edges : List (Nat × Nat) := vs.flatMap (fun i => (vs.filter (i < ·)).map (i,·))
def adjacent (m i j : Nat) : Bool := i != j && m.testBit (edges.idxOf (min i j,max i j))
def neighbors (m i : Nat) : Nat := ((vs.filter (fun j => i == j || adjacent m i j)).map (2^·)).sum
def mis (m : Nat) : List Nat := (List.range 64).filter (fun s => s != 0 &&
  (bits s).all (fun i => (s &&& neighbors m i) == 2^i) && vs.all (fun i => (s &&& neighbors m i) != 0))
def orders : Nat → List Nat → List (List Nat)
  | 0, _ => [[]]
  | n+1, xs => xs.flatMap (fun x => (orders n (xs.filter (· != x))).map (x::·))
def path (m a : Nat) : List Nat → List (Nat × Nat)
  | [] => []
  | i::xs => (if (bits a).length > 1 then [(i,a)] else []) ++ path m (a ^^^ (a &&& neighbors m i)) xs
def paths (m t : Nat) : List (List (Nat × Nat)) := (orders (bits t).length (bits t)).map (path m 63)
def lin (X : List Poly) (s : Nat) : Poly := psum ((bits s).map (fun i => X.getD i []))
def polys (m : Nat) (X : List Poly) : Poly × List Poly :=
  let pp := (mis m).map (paths m)
  let L := ((pp.flatten.flatten).map Prod.snd).eraseDups
  let D := prod (L.map (lin X))
  let numerator := fun P : List (List (Nat × Nat)) => psum (P.map (fun p =>
    mul (prod (p.map (fun t => X.getD t.1 []))) (prod ((L.filter (fun s => !(p.map Prod.snd).contains s)).map (lin X)))))
  (D,pp.map numerator)

def get (A : List (List Int)) (i j : Nat) : Int := (A.getD i []).getD j 0
def deleteAt (xs : List α) (i : Nat) : List α := (xs.take i) ++ (xs.drop (i+1))
def det : Nat → List (List Int) → Int
  | 0, _ => 1
  | k+1, A => ((List.range (k+1)).map (fun j => (if j%2==0 then 1 else -1)*get A 0 j*det k (A.tail.map (deleteAt · j)))).sum
def adj (k : Nat) (A : List (List Int)) : List (List Int) := (List.range k).map (fun i => (List.range k).map (fun j =>
  (if (i+j)%2==0 then 1 else -1)*det (k-1) ((deleteAt A j).map (deleteAt · i))))
def matmul (k : Nat) (A B : List (List Int)) : List (List Int) := (List.range k).map (fun i => (List.range k).map (fun j => ((List.range k).map (fun l => get A i l*get B l j)).sum))
def diag (k : Nat) (d : Int) : List (List Int) := (List.range k).map (fun i => (List.range k).map (fun j => if i==j then d else 0))
def sact (p : List Nat) (s : Nat) : Nat := ((bits s).map (fun i => 2^(p.getD i 6))).sum
def symOk (m : Nat) (vm p : List Nat) : Bool := p.length == 6 && vs.all (p.contains ·) &&
  edges.all (fun (i,j) => adjacent m i j == adjacent m (p.getD i 6) (p.getD j 6)) &&
  vs.all (fun i => vm.getD i 6 == vm.getD (p.getD i 6) 7)
def check (m : Nat) (vm piv : List Nat) (c : List Int) (reps : List Nat) (syms : List (List Nat)) : Bool := Id.run do
  let k := piv.length
  let T := mis m
  if !(k > 0 && k+1 == reps.length && piv.eraseDups.length == k && vm.length == 6 &&
       vm.all (· < c.length) && piv.all (· < c.length) && c.all (100 < ·) &&
       reps.all (T.contains ·) && syms.all (symOk m vm) &&
       T.all (fun t => reps.any (fun r => syms.any (fun p => sact p r == t)))) then return false
  let X := vs.map (fun i => let o := vm.getD i 6; add (term 0 (c.getD o 0)) (if piv.contains o then term (v (piv.idxOf o)) 100 else []))
  let (D,P) := polys m X
  if psum P != D then return false
  let F := (reps.take k).map (fun t => add (sc (Int.ofNat T.length) (P.getD (T.idxOf t) [])) (sc (-1) D))
  let J := F.map (fun p => (List.range k).map (fun j => coeff p (v j)))
  let d := det k J
  let A := adj k J
  if d == 0 || matmul k A J != diag k d then return false
  return (List.range k).all (fun i => norm (add (term (v i) d) (sc (-1) (psum (List.zipWith sc (A.getD i []) F)))) < d.natAbs)

theorem positive9 : check 5304 [0,1,1,2,3,4] [0,3] [90880296,101976150,100130243,94180858,100000000] [11,42,48] [[0,1,2,3,4,5],[0,2,1,3,4,5]] = true := by decide +kernel
#print axioms positive9
theorem positive12 : check 8302 [0,1,1,0,2,2] [0] [63599605,92922488,100000000] [28,50] [[0,1,2,3,4,5],[3,2,1,0,5,4]] = true := by decide +kernel
#print axioms positive12
theorem positive17 : check 4905 [0,1,0,2,2,3] [0,1] [90207293,168131450,81556788,100000000] [10,37,41] [[0,1,2,3,4,5],[2,1,0,4,3,5]] = true := by decide +kernel
#print axioms positive17
theorem positive21 : check 8814 [0,1,2,3,4,5] [0,2,3] [78398757,113246722,83165507,119025527,121447628,100000000] [24,35,50,52] [[0,1,2,3,4,5]] = true := by decide +kernel
#print axioms positive21
theorem positive23 : check 20353 [0,1,1,0,2,2] [0,1] [426586334,384390889,100000000] [5,6,25] [[0,1,2,3,4,5],[3,2,1,0,4,5],[0,1,2,3,5,4]] = true := by decide +kernel
#print axioms positive23
theorem positive25 : check 5033 [0,1,2,3,4,5] [1,3,4] [111365224,117832433,105747033,95285920,77525025,100000000] [10,37,41,52] [[0,1,2,3,4,5]] = true := by decide +kernel
#print axioms positive25
theorem positive26 : check 8847 [0,1,2,3,1,4] [0,3] [137405114,99396174,155259321,235362476,100000000] [10,33,38] [[0,1,2,3,4,5],[0,4,2,3,1,5]] = true := by decide +kernel
#print axioms positive26
theorem positive31 : check 4907 [0,1,0,2,2,3] [1] [54686394,184093920,145608689,100000000] [10,41] [[0,1,2,3,4,5],[2,1,0,4,3,5]] = true := by decide +kernel
#print axioms positive31
theorem positive37 : check 28711 [0,1,1,0,1,1] [0] [82842712,100000000] [10,18] [[0,1,2,3,4,5],[0,2,1,3,4,5],[3,4,5,0,1,2],[3,5,4,0,1,2],[0,1,2,3,5,4],[0,2,1,3,5,4]] = true := by decide +kernel
#print axioms positive37
theorem positive39 : check 8815 [0,1,1,0,2,2] [0] [123305038,85764281,100000000] [24,50] [[0,1,2,3,4,5],[3,1,2,0,5,4],[0,2,1,3,4,5]] = true := by decide +kernel
#print axioms positive39
theorem positive41 : check 5097 [0,1,0,2,2,3] [0,1] [100317537,149170047,73437534,100000000] [2,37,41] [[0,1,2,3,4,5],[2,1,0,4,3,5]] = true := by decide +kernel
#print axioms positive41
theorem positive42 : check 21225 [0,1,2,3,4,5] [1,3,4] [88286213,116040081,95096570,76640813,111522639,100000000] [20,34,37,41] [[0,1,2,3,4,5]] = true := by decide +kernel
#print axioms positive42
theorem positive46 : check 31394 [0,1,2,3,4,3] [2,3] [146044177,63082421,84370156,45225362,100000000] [11,17,20] [[0,1,2,3,4,5],[0,1,2,5,4,3]] = true := by decide +kernel
#print axioms positive46
theorem positive47 : check 17015 [0,1,1,1,2,3] [0,2] [76357004,125711904,106331230,100000000] [17,18,34] [[0,1,2,3,4,5],[0,2,1,3,4,5],[0,3,1,2,4,5]] = true := by decide +kernel
#print axioms positive47
theorem positive55 : check 18168 [0,1,1,2,3,0] [0,1] [204292799,120801026,133347938,100000000] [3,9,24] [[0,1,2,3,4,5],[0,2,1,3,4,5],[5,1,2,3,4,0],[5,2,1,3,4,0]] = true := by decide +kernel
#print axioms positive55
theorem positive56 : check 29481 [0,1,0,2,2,3] [1,2] [623883153,632654507,770670481,100000000] [9,10,37] [[0,1,2,3,4,5],[2,1,0,4,3,5]] = true := by decide +kernel
#print axioms positive56
theorem positive58 : check 6969 [0,1,0,2,2,1] [0,1] [85168527,89045167,100000000] [5,9,10] [[0,1,2,3,4,5],[2,1,0,4,3,5],[0,5,2,3,4,1],[2,5,0,4,3,1]] = true := by decide +kernel
#print axioms positive58
theorem positive61 : check 2927 [0,1,1,2,3,4] [0,1] [122558496,135370210,70162721,96357369,100000000] [18,33,56] [[0,1,2,3,4,5],[0,2,1,3,4,5]] = true := by decide +kernel
#print axioms positive61
theorem positive64 : check 19303 [0,1,1,0,2,3] [1,2] [120176335,79169145,123676089,100000000] [17,18,33] [[0,1,2,3,4,5],[3,1,2,0,4,5],[0,2,1,3,4,5]] = true := by decide +kernel
#print axioms positive64
theorem positive67 : check 20731 [0,0,1,1,0,1] [0] [137228132,100000000] [9,44] [[0,1,2,3,4,5],[4,0,5,2,1,3],[1,0,2,5,4,3]] = true := by decide +kernel
#print axioms positive67
theorem positive70 : check 13117 [0,1,2,3,4,5] [0,1,3] [157158815,207163665,55591887,89444297,113547933,100000000] [5,10,18,52] [[0,1,2,3,4,5]] = true := by decide +kernel
#print axioms positive70
theorem positive73 : check 6971 [0,1,0,2,2,1] [0] [77133789,125002500,100000000] [9,10] [[0,1,2,3,4,5],[2,1,0,4,3,5],[0,5,2,3,4,1],[2,5,0,4,3,1]] = true := by decide +kernel
#print axioms positive73
theorem positive75 : check 31289 [0,1,0,2,2,3] [0,1,2] [144138391,166711138,148490353,100000000] [5,9,10,34] [[0,1,2,3,4,5],[2,1,0,4,3,5]] = true := by decide +kernel
#print axioms positive75
theorem positive76 : check 6973 [0,1,2,3,4,1] [0,2,3] [47892932,51908047,47209937,80168055,100000000] [5,10,18,20] [[0,1,2,3,4,5],[0,5,2,3,4,1]] = true := by decide +kernel
#print axioms positive76
theorem positive81 : check 5885 [0,1,2,1,1,3] [0,1] [34636278,14363713,15879055,100000000] [5,34,36] [[0,1,2,3,4,5],[0,3,2,1,4,5],[0,4,2,1,3,5]] = true := by decide +kernel
#print axioms positive81
theorem positive83 : check 29673 [0,1,0,2,2,3] [1,2] [51464395,155143879,131251424,100000000] [2,9,37] [[0,1,2,3,4,5],[2,1,0,4,3,5]] = true := by decide +kernel
#print axioms positive83
theorem positive84 : check 22142 [0,1,0,0,0,1] [0] [61803399,100000000] [3,34] [[0,1,2,3,4,5],[4,1,2,3,0,5],[2,5,0,4,3,1],[3,5,0,4,2,1]] = true := by decide +kernel
#print axioms positive84
theorem positive86 : check 21497 [0,1,2,3,4,0] [0,1,3] [161201199,125358196,107113629,97274953,100000000] [2,5,9,20] [[0,1,2,3,4,5],[5,1,2,3,4,0]] = true := by decide +kernel
#print axioms positive86
theorem positive87 : check 15165 [0,1,1,0,2,3] [0,1] [79130850,140597032,126595547,100000000] [5,18,48] [[0,1,2,3,4,5],[3,2,1,0,4,5]] = true := by decide +kernel
#print axioms positive87
theorem positive88 : check 7099 [0,0,1,2,3,4] [0,1,3] [69459907,65298148,115278642,95374710,100000000] [9,20,40,48] [[0,1,2,3,4,5],[1,0,2,3,4,5]] = true := by decide +kernel
#print axioms positive88
theorem positive91 : check 22387 [0,1,1,0,2,2] [0,1] [107823300,71882200,100000000] [9,17,18] [[0,1,2,3,4,5],[3,2,1,0,5,4]] = true := by decide +kernel
#print axioms positive91
theorem positive96 : check 22269 [0,1,2,1,3,4] [0,1,3] [64029671,75514582,104984658,105010874,100000000] [5,16,34,36] [[0,1,2,3,4,5],[0,3,2,1,4,5]] = true := by decide +kernel
#print axioms positive96
theorem positive99 : check 24538 [0,1,2,1,3,2] [1,2] [66198155,117164924,49735998,100000000] [3,6,16] [[0,1,2,3,4,5],[0,3,5,1,4,2]] = true := by decide +kernel
#print axioms positive99
theorem positive105 : check 32667 [0,1,0,1,2,2] [0,1] [63397460,86602540,100000000] [6,10,16] [[0,1,2,3,4,5],[2,3,0,1,4,5],[0,1,2,3,5,4]] = true := by decide +kernel
#print axioms positive105
end EGUCube78
