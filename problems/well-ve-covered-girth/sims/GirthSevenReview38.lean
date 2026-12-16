import Std

namespace GirthSevenReview38

abbrev Edge := Nat × Nat

def pos : List Nat := [0,1,2,3,4,5,6]
def leaf : List Nat := [1,2,4,6]
def old : List Nat := [0,3]
def direct : List Edge := leaf.flatMap fun i => leaf.map fun j => (i,j)
def connector : List Edge := old.flatMap fun i => old.map fun j => (i,j)
def masks : List (List Edge) := connector.foldr (fun e acc => acc ++ acc.map (e :: ·)) [[]]
def delta (i j : Nat) : Nat := min ((i+7-j)%7) ((j+7-i)%7)
def dist (e f : Edge) : Nat := delta e.1 f.1 + delta e.2 f.2
def selected (h : Nat) : List Nat := [(h+5)%7,(h+2)%7]
def witness (es ws : List Edge) (h k : Nat) : Bool :=
  let a := selected h
  let b := selected k
  es.all (fun e => !(a.contains e.1 && b.contains e.2)) &&
  ws.all (fun e => a.contains e.1 || b.contains e.2) &&
  es.any (fun e => (e.1 == h && b.contains e.2) || (a.contains e.1 && e.2 == k))
def compatible (es ws : List Edge) : Bool :=
  es.all (fun e => ws.all (fun w => dist e w >= 4))
def existsWitness (es ws : List Edge) : Bool := pos.any fun h => pos.any fun k => witness es ws h k

def residual : List (Edge × List Edge) :=
  direct.flatMap fun e => (masks.filter fun w => compatible [e] w && !existsWitness [e] w).map fun w => (e,w)

def req (e : Edge) : List Edge :=
  let a := if e.1 == 4 then 3 else 0
  let b := if e.2 == 4 then 3 else 0
  [(a,3-b),(3-a,b)]
def optional (e : Edge) : Edge :=
  (if e.1 == 4 then 0 else 3, if e.2 == 4 then 0 else 3)

theorem no_three : direct.all (fun e => direct.all fun f => direct.all fun g =>
    !(dist e f >= 5 && dist e g >= 5 && dist f g >= 5)) = true := by decide

theorem double_has_gain : direct.all (fun e => direct.all fun f =>
    if dist e f >= 5 then masks.all (fun w => !compatible [e,f] w || existsWitness [e,f] w) else true) = true := by decide

theorem single_shape : residual.length = 8 ∧ residual.all (fun (e,w) =>
    [4,6].contains e.1 && [4,6].contains e.2 &&
    (req e).all w.contains && w.all (fun x => (req e).contains x || x == optional e)) = true := by decide

-- Literal 35-vertex core: c_i=i, k_i=7+i, t_i=14+i,
-- b_i^- =21+i, b_i^+=28+i.
def coreEdges : List Edge := pos.flatMap fun i =>
  [(i,(i+1)%7),(14+i,14+(i+2)%7),(7+i,14+i),
   (7+i,21+i),(7+i,28+i),(21+i,(i+5)%7),(28+i,(i+2)%7)]
def adj (es : List Edge) (u v : Nat) : Bool := es.contains (u,v) || es.contains (v,u)
def indep (es : List Edge) (s : List Nat) : Bool := es.all fun e => !(s.contains e.1 && s.contains e.2)
def covered (es : List Edge) (s : List Nat) (v : Nat) : Bool := s.contains v || s.any (adj es v)
def uncovered (n : Nat) (es : List Edge) (s : List Nat) : List Nat := (List.range n).filter fun v => !covered es s v
def coreSet : List Nat := [5,7,11,15,23,24,26,27]

theorem core_certificate : coreSet.length = 8 ∧ coreSet.Nodup ∧
  indep coreEdges coreSet = true ∧
  indep coreEdges (uncovered 35 coreEdges coreSet) = true ∧
  uncovered 35 coreEdges coreSet = [2,16,19,22,29,30,33,34] := by decide

-- Recheck the six-insertion and four rotations on both direct-edge masks.
def twoCycleEdges (extra : Bool) : List Edge :=
  pos.flatMap (fun i => [(i,(i+1)%7),(7+i,7+(i+1)%7)]) ++
  [(4,11),(0,14),(10,14),(3,15),(7,15)] ++
  (if extra then [(0,16),(7,16)] else [])
def insertSix : List Nat := [0,2,5,7,9,12]
def rotations : List (List Nat × List Nat × Nat) :=
  [([0,2,7,11],[5,9],12),([0,3,9,12],[5,7],2),
   ([0,4,7,9],[2,12],5),([2,5,7,10],[0,12],9)]
def localN (extra : Bool) : Nat := if extra then 17 else 16
def essential (es : List Edge) (n : Nat) (s : List Nat) : Bool :=
  s.all fun u => !(indep es (uncovered n es (s.filter (· != u))))

theorem two_mask_certificate : [false,true].all (fun extra =>
  let es := twoCycleEdges extra
  let n := localN extra
  indep es insertSix && (uncovered n es insertSix).isEmpty && essential es n insertSix &&
  rotations.all (fun (s,h,d) => indep es s && uncovered n es s == h && indep es h &&
    insertSix.filter (fun u => !(s.contains u || h.contains u)) == [d])) = true := by decide

#print axioms no_three
#print axioms double_has_gain
#print axioms single_shape
#print axioms core_certificate
#print axioms two_mask_certificate

end GirthSevenReview38
