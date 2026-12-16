import Lean

namespace OuterplanarCertificate

def absent : Int := -99

def decode (c : Char) : Int :=
  if c == '.' then absent else (Int.ofNat c.toNat) - (Int.ofNat 'c'.toNat)

def parse (s : String) : List Int := s.toList.map decode

def getVal (p : List Int) (i : Nat) : Int := p.getD i absent

def validDomState (a b : Nat) : Bool :=
  a != 0 && b != 0 && a <= 3 && b <= 3

def validPackState (a b : Nat) : Bool :=
  a <= 3 && b <= 3 && a <= b + 1 && b <= a + 1 &&
  (a != 0 || b == 1) && (b != 0 || a == 1)

def validIndex (i : Nat) : Bool :=
  if i < 16 then validDomState (i / 4) (i % 4)
  else validPackState ((i - 16) / 4) ((i - 16) % 4)

def profileValid (p : List Int) : Bool :=
  (List.range 32).all (fun i => getVal p i == absent || validIndex i)

def maxInt (xs : List Int) : Int := xs.foldl (fun a b => if a < b then b else a) (-100000)
def minInt (xs : List Int) : Int := xs.foldl (fun a b => if b < a then b else a) 100000

def rootDom (p : List Int) : Int :=
  maxInt ((List.range 16).filterMap (fun i =>
    let a := i / 4
    let b := i % 4
    let v := getVal p i
    if v != absent && a != 2 && b != 2 then
      some (v - (if a == 1 then 1 else 0) - (if b == 1 then 1 else 0))
    else none))

def rootPack (p : List Int) : Int :=
  maxInt ((List.range 16).filterMap (fun k =>
    let a := k / 4
    let b := k % 4
    let v := getVal p (16 + k)
    if v != absent then
      some (v + (if a == 0 then 2 else 0) + (if b == 0 then 2 else 0))
    else none))

def margin (p : List Int) : Int := rootDom p + rootPack p

def obs (a other : Nat) : Nat :=
  if a == 1 then 1 else if a == 3 || other == 1 then 3 else 2

def weakDomStates (a b : Nat) : List (Nat × Nat) :=
  let aa := if a == 3 then [2, 3] else [a]
  let bb := if b == 3 then [2, 3] else [b]
  aa.flatMap (fun x => bb.map (fun y => (x, y)))

def downValues (a : Nat) : List Nat :=
  if a == 0 then [0] else (List.range a).map (fun i => i + 1)

def weakPackStates (a b : Nat) : List (Nat × Nat) :=
  (downValues a).flatMap (fun x =>
    (downValues b).filterMap (fun y =>
      if validPackState x y then some (x, y) else none))

def mergeDomPair (li rj : Int) (i j : Nat) : List (Nat × Int) :=
  let a := i / 4
  let b := i % 4
  let c := j / 4
  let d := j % 4
  if (b == 1) != (c == 1) || (b == 2 && c == 2) then []
  else
    let x := obs a d
    let y := obs d a
    let value := li + rj - (if b == 1 then 1 else 0)
    (weakDomStates x y).map (fun (u, v) => (4 * u + v, value))

def mergePackPair (li rj : Int) (i j : Nat) : List (Nat × Int) :=
  let a := i / 4
  let b := i % 4
  let c := j / 4
  let d := j % 4
  if (b == 0) != (c == 0) then []
  else if b != 0 && min (min (b + c) (a + 1 + d)) (min (a + 1 + c) (b + 1 + d)) < 3 then []
  else
    let x := min (min a (1 + c)) (1 + d)
    let y := min (min d (1 + a)) (1 + b)
    let value := li + rj + (if b == 0 then 2 else 0)
    (weakPackStates x y).map (fun (u, v) => (4 * u + v + 16, value))

def domCandidates (L R : List Int) : List (Nat × Int) :=
  (List.range 16).flatMap (fun i =>
    (List.range 16).flatMap (fun j =>
      let li := getVal L i
      let rj := getVal R j
      if li == absent || rj == absent then [] else mergeDomPair li rj i j))

def packCandidates (L R : List Int) : List (Nat × Int) :=
  (List.range 16).flatMap (fun i =>
    (List.range 16).flatMap (fun j =>
      let li := getVal L (16 + i)
      let rj := getVal R (16 + j)
      if li == absent || rj == absent then [] else mergePackPair li rj i j))

def merge (L R : List Int) : List Int :=
  let candidates := domCandidates L R ++ packCandidates L R
  (List.range 32).map (fun k =>
    let vals := candidates.filterMap (fun (j, v) => if j == k then some v else none)
    match vals with
    | [] => absent
    | _ => maxInt vals)

def implies (target raw : List Int) : Bool :=
  let missing := (List.range 32).any (fun i => getVal target i != absent && getVal raw i == absent)
  if missing then false else
    let lo := maxInt ((List.range 16).filterMap (fun i =>
      let t := getVal target i
      if t == absent then none else some (t - getVal raw i)))
    let hi := minInt ((List.range 16).filterMap (fun i =>
      let t := getVal target (16 + i)
      if t == absent then none else some (getVal raw (16 + i) - t)))
    lo <= hi


def largeStrings : List String := [
  ".....ddd.dcc.dcc.c..acc..cca..ca",
  ".....ccc.ccc.ccc.b..bdd..ddb..bb",
  ".....ddd.dcc.dcc.a..aec..cca..aa",
  ".....dcc.ccc.ccc.a..aee..eca..aa",
  ".....ddd.dcc.dcc.a..ccc..ccc..aa",
  ".....ddd.ccc.ccc.c..ccc..ccc..cc",
  ".....dcc.dcc.dcc.c..aec..cca..ca",
  ".....dcc.ccc.ccc.b..bed..ddb..b.",
  ".....dcc.ccc.ccc....bee..edb....",
  ".....dcc.ccc.ccc.b...ee..ed...b.",
  ".....ccc.ccc.ccc.....ee..ee.....",
  ".....ddd.ccc.ccc.a..cec..ccc..aa",
  ".....dcc.dcc.dcc.c..ccc..ccc..cc",
  ".....ddd.ccb.ccb.c..cec..ccc..cc",
  ".....ccc.ccc.ccc.c..cec..ccc..cc",
  ".....dcc.dcc.dcc.b...dd..dd...b.",
  ".....edd.dcc.dcc.....dd..dd.....",
  ".....ddd.ccc.ccc....bdd..ddb....",
  ".....dcc.dcc.dbb.c..cec..ccc..cc",
  ".....dcc.dcc.dbb.d...dd..dd...d.",
  ".....ddd.ccb.ccb....ddd..ddd....",
  ".....dcc.dbb.dbb.d...ed..dd...d.",
  ".....ddd.cbb.cbb....ded..ddd....",
  ".....d...d...d.......ee..ee.....",
  ".....d...d...d...b..bdb..dbb..bb",
  ".....ddd.........b..bdd..bbb..bb",
  ".....d...d...d...a..aec..eca..aa",
  ".....d...d...d......bed..edb....",
  ".....e...d...d......bdb..dbb....",
  ".....e...........a..aec..caa..aa",
  ".....d...d...d...b...ed..ed...b.",
  ".....ddd.............ee..ee.....",
  ".....ddd.........a..aee..cca..aa",
  ".....edd.........b...dd..bb...b.",
  ".....ddd.........b...ee..dd...b.",
  ".....e...............ed..db.....",
  ".....ddd............bee..ddb....",
  ".....e...d...d......aec..eca....",
  ".....edd.........a...ee..cc...a."
]

def largeProfiles : List (List Int) := largeStrings.map parse

def smallSpecs : List (Nat × String) := [
  (2, ".....ccc.cc..c...c..ccc..ccc..cc"),
  (3, ".....ccc.cbb.cbb.c..cec..ccc..cc"),
  (4, ".....ccc.bbb.bbb.c..cee..ccc..cc"),
  (4, ".....cbb.cbb.cbb.c..cec..ecc..cc"),
  (5, ".....cbb.bbb.bbb.c..cee..ecc..cc"),
  (5, ".....bbb.bbb.bbb.c..cee..eec..cc"),
  (5, ".....cbb.cbb.caa.c..cec..ecc..cc"),
  (5, ".....ccc.bba.bba.c..cee..ccc..cc"),
  (6, ".....bbb.bbb.baa.e..cee..eec..ec"),
  (6, ".....bbb.bbb.baa.c..cee..eec..cc"),
  (6, ".....bbb.bbb.bbb.c..cee..eec..cc"),
  (6, ".....cbb.baa.baa.c..cge..ecc..cc"),
  (6, ".....bbb.bba.bba.c..cee..eec..cc"),
  (6, ".....cbb.caa.caa.c..cec..ecc..cc"),
  (6, ".....ccc.baa.baa.c..cee..ccc..cc"),
  (6, ".....bbb.bba.bba.c..eee..eee..cc")
]

def smallProfiles : List (Nat × List Int) := smallSpecs.map (fun (n, s) => (n, parse s))

def hasTarget (raw : List Int) : Bool := largeProfiles.any (fun p => implies p raw)

def smallSmallChecks : List Bool :=
  smallProfiles.flatMap (fun (n, p) =>
    smallProfiles.filterMap (fun (m, q) =>
      if n + m - 1 >= 7 then some (hasTarget (merge p q)) else none))

def smallLargeChecks : List Bool :=
  smallProfiles.flatMap (fun (_, p) =>
    largeProfiles.map (fun q => hasTarget (merge p q)))

def largeSmallChecks : List Bool :=
  largeProfiles.flatMap (fun p =>
    smallProfiles.map (fun (_, q) => hasTarget (merge p q)))

def largeLargeChecks : List Bool :=
  largeProfiles.flatMap (fun p =>
    largeProfiles.map (fun q => hasTarget (merge p q)))

def allChecks : Bool :=
  (smallSmallChecks ++ smallLargeChecks ++ largeSmallChecks ++ largeLargeChecks).all id

def marginOneCount : Nat := (largeProfiles.filter (fun p => margin p == 1)).length
def marginTwoCount : Nat := (largeProfiles.filter (fun p => margin p == 2)).length
def marginThreeCount : Nat := (largeProfiles.filter (fun p => margin p == 3)).length

theorem largeProfileCount : largeProfiles.length = 39 := by decide
theorem smallProfileCount : smallProfiles.length = 16 := by decide
theorem profileDataValid : largeProfiles.all profileValid = true := by decide
theorem marginOne : marginOneCount = 8 := by decide
theorem marginTwo : marginTwoCount = 27 := by decide
theorem marginThree : marginThreeCount = 4 := by decide

theorem finiteClosureVerified : allChecks = true := by native_decide

end OuterplanarCertificate

#print axioms OuterplanarCertificate.profileDataValid
#print axioms OuterplanarCertificate.marginOne
#print axioms OuterplanarCertificate.finiteClosureVerified
