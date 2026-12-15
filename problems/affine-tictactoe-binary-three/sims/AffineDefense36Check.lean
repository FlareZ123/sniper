import Lean
import Std

/- Independent executable checker. The certificate is untrusted input.
   The proof of the game-theoretic implication lives in AffineDefense36.lean.
   This executable does not assert a kernel theorem about its input. -/
namespace AffineDefense36Check

def bit (i : Nat) : UInt32 := (1 : UInt32) <<< UInt32.ofNat i

def pop (x : UInt32) : Nat := Id.run do
  let mut y := x
  let mut n := 0
  while y != 0 do
    y := y &&& (y-1)
    n := n+1
  return n

def translate (s : UInt32) (d : Nat) : UInt32 := Id.run do
  let mut out : UInt32 := 0
  for i in [:32] do
    if s &&& bit i != 0 then out := out ||| bit (i ^^^ d)
  return out

/- Start from the zero subspace. At each step extend by one coset of an
   outside vector; deduplicate masks. Every binary d-space admits such a
   chain, and each extension doubles the dimension's cardinality. -/
def winningFlats : Array UInt32 := Id.run do
  let mut spaces : Std.HashSet UInt32 := ({} : Std.HashSet UInt32).insert 1
  for _ in [:3] do
    let mut next : Std.HashSet UInt32 := {}
    for s in spaces.toArray do
      for d in [:32] do
        if s &&& bit d == 0 then
          next := next.insert (s ||| translate s d)
    spaces := next
  let mut flats : Std.HashSet UInt32 := {}
  for s in spaces.toArray do
    for d in [:32] do flats := flats.insert (translate s d)
  return flats.toArray

def require (p : Bool) (message : String) : IO Unit :=
  unless p do throw (IO.userError message)

def hexNat (s : String) (limit : Nat) : IO Nat := do
  require (!s.isEmpty) "empty hexadecimal token"
  let mut n := 0
  for c in s.toList do
    let k := c.toNat
    let d ← if '0'.toNat ≤ k && k ≤ '9'.toNat then pure (k-'0'.toNat)
      else if 'a'.toNat ≤ k && k ≤ 'f'.toNat then pure (k-'a'.toNat+10)
      else throw (IO.userError "non-hexadecimal token")
    n := 16*n+d
    require (n < limit) "out-of-range hexadecimal token"
  return n

structure Edge where
  p : Nat
  affine : UInt32

structure Node where
  a : UInt32
  b : UInt32
  kind : String
  edges : Array Edge

def key (a b : UInt32) : UInt64 := a.toUInt64 ||| (b.toUInt64 <<< 32)

def parseEdges : List String → Array Edge → IO (Array Edge)
  | [], es => pure es
  | p :: f :: rest, es => do
      let point ← hexNat p 32
      let map ← hexNat f (2^30)
      parseEdges rest (es.push ⟨point,UInt32.ofNat map⟩)
  | _, _ => throw (IO.userError "odd edge token count")

def parse (path : String) : IO (Std.HashMap UInt64 Node) := do
  let h ← IO.FS.Handle.mk path IO.FS.Mode.read
  require ((← h.getLine).trimAscii.toString == "affine-mb-dag-v1") "bad header"
  let mut nodes : Std.HashMap UInt64 Node := {}
  repeat
    let line ← h.getLine
    if line.isEmpty then break
    match line.trimAscii.toString.splitOn " " with
    | k :: kind :: rest =>
      let id ← hexNat k (2^64)
      let q := UInt64.ofNat id
      require (!nodes.contains q) "duplicate key"
      let a := q.toUInt32
      let b := (q >>> 32).toUInt32
      let es ← parseEdges rest #[]
      nodes := nodes.insert q ⟨a,b,kind,es⟩
    | _ => throw (IO.userError "malformed row")
  return nodes

/- Decode column data by expanding an affine basis, as distinct from
   independently summing columns for each point. Return preimage masks. -/
def transport (a b : UInt32) (f : UInt32) : IO (UInt32 × UInt32) := do
  let mut images : Array Nat := #[(f &&& 31).toNat]
  for i in [:5] do
    let col := ((f >>> UInt32.ofNat (5*(i+1))) &&& 31).toNat
    let count := images.size
    for j in [:count] do images := images.push (images[j]! ^^^ col)
  let mut seen : UInt32 := 0
  let mut aa : UInt32 := 0
  let mut bb : UInt32 := 0
  for i in [:32] do
    let p := images[i]!
    let t := bit p
    require (seen &&& t == 0) "singular affine edge"
    seen := seen ||| t
    if a &&& t != 0 then aa := aa ||| bit i
    if b &&& t != 0 then bb := bb ||| bit i
  require (seen == 0xffffffff) "incomplete affine image"
  return (aa,bb)

def check (nodes : Std.HashMap UInt64 Node) : IO Unit := do
  let flats := winningFlats
  require (flats.size == 620) "flat count"
  for f in flats do require (pop f == 8) "flat size"
  for i in [:32] do
    require ((flats.foldl (fun c f => if f &&& bit i != 0 then c+1 else c) 0) == 155) "point incidence"
  require (nodes.contains 0) "missing empty root"
  let mut reached : Std.HashSet UInt64 := ({} : Std.HashSet UInt64).insert 0
  let mut todo : Array UInt64 := #[0]
  let mut cursor := 0
  let mut eCount := 0
  let mut tCount := 0
  let mut mCount := 0
  let mut bCount := 0
  while cursor < todo.size do
    let q := todo[cursor]!
    cursor := cursor+1
    let some n := nodes.get? q | throw (IO.userError "unregistered reachable state")
    let a := n.a
    let b := n.b
    require (a &&& b == 0) "overlapping ownership"
    let na := pop a
    let nb := pop b
    require (na ≤ 16 && nb ≤ 16 && (na == nb || na == nb+1)) "illegal turn or count"
    let maker := na == nb
    let free := ~~~(a ||| b)
    let mut dead := true
    for f in flats do
      if a &&& f == f then throw (IO.userError "Maker flat already completed")
      if b &&& f == 0 && 8 - pop (a &&& f) ≤ 16-na then dead := false
    if n.kind == "T" then
      require (n.edges.isEmpty && dead) "false or nonterminal T"
      tCount := tCount+1
    else
      if maker then
        require (n.kind == "M") "wrong universal turn"
        mCount := mCount+1
      else
        require (n.kind == "B" && n.edges.size == 1) "wrong existential turn"
        bCount := bCount+1
      let mut covered : UInt32 := 0
      for e in n.edges do
        let p := bit e.p
        require (free &&& p != 0 && covered &&& p == 0) "illegal or repeated move"
        covered := covered ||| p
        let ra := if maker then a ||| p else a
        let rb := if maker then b else b ||| p
        let (aa,bb) ← transport ra rb e.affine
        require (pop aa == pop ra && pop bb == pop rb) "transport changed ownership count"
        let child := key aa bb
        require (nodes.contains child) "missing child"
        if !reached.contains child then
          reached := reached.insert child
          todo := todo.push child
        eCount := eCount+1
      if maker then require (covered == free && free != 0) "omitted Maker move"
  require (reached.size == nodes.size) "unreachable extra rows"
  IO.println s!"PASS: nodes={reached.size} edges={eCount} terminals={tCount} Maker={mCount} Breaker={bCount} flats={flats.size}"

end AffineDefense36Check

def main (args : List String) : IO Unit := do
  match args with
  | [path] => AffineDefense36Check.check (← AffineDefense36Check.parse path)
  | _ => throw (IO.userError "usage: affine-defense-check CERTIFICATE")
