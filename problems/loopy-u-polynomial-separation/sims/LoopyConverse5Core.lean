import Std
namespace LoopyConverse5
set_option maxRecDepth 20000
set_option maxHeartbeats 0

abbrev E := Nat × Nat

def norm (e : E) : E := (min e.1 e.2, max e.1 e.2)
def duads : List E := [(0,1),(0,2),(0,3),(1,2),(1,3),(2,3)]
def duad (i : Nat) : E := duads[i]!
def pts (i : Nat) : List Nat := [(duad i).1,(duad i).2]
def mt (i : Nat) : Nat := min i (5-i)
def inv : List Nat → Nat
  | [] => 0
  | a::r => (r.filter (· < a)).length + inv r

def parity (l : List Nat) : Nat := inv l % 2

def pSign (i j : Nat) : Option Nat :=
  let d := pts i
  let e := pts j
  let common := d.filter (fun v => e.contains v)
  if common.length = 1 then
    some (parity (common ++ d.filter (fun v => !e.contains v) ++
      e.filter (fun v => !d.contains v) ++ (List.range 4).filter (fun v => !(d++e).contains v)))
  else none

def partner (m x : Nat) : Nat :=
  if m = 0 then ([1,0,3,2] : List Nat)[x]!
  else if m = 1 then ([2,3,0,1] : List Nat)[x]!
  else 3-x

def mSign (m d : Nat) : Option Nat :=
  if mt d = m then none
  else some (parity (pts d ++ (pts d).map (partner m)))

def rootsDuads (off : Nat) : List E :=
  (List.range 6).flatMap (fun i => (pts i).map (fun r => (r,off+i)))
def complements (off : Nat) : List E :=
  (List.range 3).map (fun i => (off+i,off+5-i))

def smallBase (s : Nat) : List E :=
  rootsDuads 4 ++ rootsDuads 10 ++ complements 4 ++
    (List.range 6).flatMap (fun i => ((List.range 6).filter (fun j => pSign i j = some s)).map (fun j => (4+i,10+j)))

def largeBase (s : Nat) : List E :=
  rootsDuads 7 ++ rootsDuads 13 ++ complements 7 ++
    (List.range 6).map (fun i => (4+mt i,7+i)) ++
    (List.range 3).flatMap (fun m => ((List.range 6).filter (fun j => mSign m j = some s)).map (fun j => (4+m,13+j)))

def decorate (offset : Nat) : List E :=
  [(1,offset),(offset,offset+1),(2,offset+2),(2,offset+3),(offset+2,offset+3),
    (3,offset+4),(3,offset+5),(3,offset+6)]

def small (s : Nat) : List E := smallBase s ++ decorate 16
def large (s : Nat) : List E := largeBase s ++ decorate 19

def simple (n : Nat) (es : List E) : Bool :=
  es.all (fun e => e.1 < n && e.2 < n && e.1 != e.2) &&
    (es.map norm).eraseDups.length == es.length

def reachable (n : Nat) (es : List E) : List Nat :=
  (List.range n).foldl (fun seen _ =>
    (seen ++ es.flatMap (fun e => (if seen.contains e.1 then [e.2] else []) ++
      (if seen.contains e.2 then [e.1] else []))).eraseDups) [0]

def connected (n : Nat) (es : List E) : Bool :=
  (List.range n).all (reachable n es |>.contains ·)

def perms : List (List Nat) :=
  (List.range 4).flatMap (fun a => (List.range 4).flatMap (fun b =>
    (List.range 4).flatMap (fun c => ((List.range 4).filter (fun d => [a,b,c,d].eraseDups.length = 4)).map
      (fun d => [a,b,c,d]))))

def permD (p : List Nat) (i : Nat) : Nat :=
  duads.idxOf (norm (p[(duad i).1]!,p[(duad i).2]!))
def smallAction (p : List Nat) (v : Nat) : Nat :=
  if v < 4 then p[v]! else if v < 10 then 4+permD p (v-4) else 10+permD p (v-10)
def largeAction (p : List Nat) (v : Nat) : Nat :=
  if v < 4 then p[v]! else if v < 7 then 4+mt (permD p (v-4))
  else if v < 13 then 7+permD p (v-7) else 13+permD p (v-13)

def transport (n : Nat) (base : Nat → List E) (action : List Nat → Nat → Nat) (s : Nat) (p : List Nat) : Bool :=
  let f := action p
  let mapped := (base s).map (fun e => norm (f e.1,f e.2))
  let target := (base ((s + parity p)%2)).map norm
  ((List.range n).map f).eraseDups.length == n &&
    ((List.range n).map f).all (· < n) &&
    mapped.length == target.length && mapped.all target.contains && target.all mapped.contains

-- Graph-level component evaluation, after fixing four root colors 0,1,2,3.
-- Remaining vertex v in comp receives the base-four digit of assignment index k.
def col (comp : List Nat) (k v : Nat) : Nat :=
  if v < 4 then v else k / 4^(comp.idxOf v) % 4

def componentValue (es : List E) (comp : List Nat) : Nat :=
  let ce := es.filter (fun e => comp.contains e.1 || comp.contains e.2)
  (List.range (4^comp.length)).foldl (fun total k =>
    let vertexWeight := comp.foldl (fun p v => p*(col comp k v+1)) 1
    let mono := (ce.filter (fun e => col comp k e.1 = col comp k e.2)).length
    total + vertexWeight*2^mono) 0

def smallComps (s : Nat) : List (List Nat) :=
  (List.range 3).map (fun i =>
    let j := if s=0 then (i+1)%3 else (i+2)%3
    [4+i,4+5-i,10+j,10+5-j])
def largeComps (s : Nat) : List (List Nat) :=
  (List.range 3).map (fun i =>
    let j := if s=0 then (i+2)%3 else (i+1)%3
    [4+i,7+i,7+5-i,13+j,13+5-j])

def compCheck (n : Nat) (es : List E) (cs : List (List Nat)) : Bool :=
  let vs := cs.flatten
  vs.length == n-4 && vs.eraseDups.length == vs.length && vs.all (fun v => 4 ≤ v && v < n) &&
    es.all (fun e => (e.1 < 4 && e.2 < 4) || cs.any (fun comp =>
      (e.1 < 4 || comp.contains e.1) && (e.2 < 4 || comp.contains e.2)))

-- Independently eliminate the central matching-vertex color and then the
-- P pair and the two independent T leaves of an original 26-vertex component.
def valueFixed (es : List E) (free : List Nat) (fixed : Nat → Nat) : Nat :=
  let ce := es.filter (fun e => free.contains e.1 || free.contains e.2)
  (List.range (4^free.length)).foldl (fun total k =>
    let color := fun v => if free.contains v then k / 4^(free.idxOf v) % 4 else fixed v
    let vertexWeight := free.foldl (fun p v => p*(color v+1)) 1
    let mono := (ce.filter (fun e => color e.1 = color e.2)).length
    total + vertexWeight*2^mono) 0

def largeSubparts (comp : List Nat) : List (List Nat) := [[comp[1]!,comp[2]!],[comp[3]!],[comp[4]!]]
def largeFactorCheck (s : Nat) : Bool :=
  (largeComps s).all (fun comp =>
    let h := comp.head!
    let parts := largeSubparts comp
    let fix := fun v => v < 4 || v = h
    (largeBase s).all (fun e =>
      if comp.contains e.1 || comp.contains e.2 then
        !(fix e.1 && fix e.2) && parts.any (fun free => (fix e.1 || free.contains e.1) && (fix e.2 || free.contains e.2))
      else true))

def largeFactorValue (s : Nat) (comp : List Nat) : Nat :=
  let h := comp.head!
  (List.range 4).foldl (fun total k => total + (k+1)*
    (largeSubparts comp).foldl (fun p free => p*valueFixed (largeBase s) free (fun v => if v=h then k else v)) 1) 0

-- The universal rooted-gadget relation, specialized c=b.
def f1 (S V c : Rat) : Rat := S*S+V+S*c+c*c
def f2 (S V c b : Rat) : Rat := S*S+V+2*S*c+(b+2)*c*c
def f3 (S c : Rat) : Rat := (S+c)^3

theorem specialRelation (S V b : Rat) :
    f2 S V b b - f3 S b - (2-3*S)*f1 S V b = (3*S-1)*(S*S+V)-S^3 := by
  unfold f1 f2 f3
  grind

def det3 (a b c d e f g h i : Rat) : Rat := a*(e*i-f*h)-b*(d*i-f*g)+c*(d*h-e*g)
def det4 (a b c d e f g h i j k l m n o p : Rat) : Rat :=
  a*det3 f g h j k l n o p - b*det3 e g h i k l m o p +
  c*det3 e f h i j l m n p - d*det3 e f g i j k m n o

theorem dependentDet (a b c d x y z w A B : Rat) :
    det4 1 a (x+A*a+B) x 1 b (y+A*b+B) y 1 c (z+A*c+B) z 1 d (w+A*d+B) w = 0 := by
  unfold det4 det3
  grind

theorem ordinaryDet : det4 1 141 154 1331 1 154 186 1728 1 169 226 2197 1 186 274 2744 = 240 := by
  unfold det4 det3
  grind

theorem differences : (24: Int)*240*(7460404954707456-7460417736769536) = -73624677580800 ∧
    (24: Int)*240*(7046574119816400000-7046567130834360000) = 40256536550400000 := by decide


-- Rooted gadgets on a root 0 and private vertices 1..n.
def rootEdges (j : Nat) : List E :=
  if j=0 then [] else if j=1 then [(0,1),(1,2)]
  else if j=2 then [(0,1),(0,2),(1,2)] else [(0,1),(0,2),(0,3)]
def privates (j : Nat) : Nat := if j=0 then 0 else if j=3 then 3 else 2
def rootValue (j c : Nat) : Nat :=
  let n := privates j
  let es := rootEdges j
  (List.range (4^n)).foldl (fun total k =>
    let color := fun v => if v=0 then c else k/4^(v-1)%4
    let vertexWeight := (List.range n).foldl (fun p v => p*(color (v+1)+1)) 1
    let mono := (es.filter (fun e => color e.1 = color e.2)).length
    total + vertexWeight*2^mono) 0

theorem rootedLiteral : (List.range 4).map (fun c => (List.range 4).map (fun j => rootValue j c)) =
    [[1,141,154,1331],[1,154,186,1728],[1,169,226,2197],[1,186,274,2744]] := by decide

theorem specialMerge (d b : Rat) (h : d*(b-1)=b) : d*d*(b-1)=d*b := by grind

theorem specialColumn (S V b : Rat) : f2 S V b b = f3 S b + (2-3*S)*f1 S V b + ((3*S-1)*(S*S+V)-S^3) := by
  have h := specialRelation S V b
  grind

theorem specializedDet (S V a b c d : Rat) :
  det4 1 (f1 S V a) (f2 S V a a) (f3 S a)
       1 (f1 S V b) (f2 S V b b) (f3 S b)
       1 (f1 S V c) (f2 S V c c) (f3 S c)
       1 (f1 S V d) (f2 S V d d) (f3 S d) = 0 := by
  rw [specialColumn S V a, specialColumn S V b, specialColumn S V c, specialColumn S V d]
  exact dependentDet _ _ _ _ _ _ _ _ _ _

#print axioms specialRelation
#print axioms dependentDet
#print axioms ordinaryDet
#print axioms differences
#print axioms rootedLiteral
#print axioms specialMerge
#print axioms specializedDet
end LoopyConverse5
