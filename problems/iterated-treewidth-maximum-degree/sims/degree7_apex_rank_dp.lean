import Std

abbrev Memo := Std.HashMap Nat Bool

def n : Nat := 13
def allMask : Nat := 8191
def bit (i : Nat) : Nat := 2 ^ i
def hasBit (m i : Nat) : Bool := Nat.land m (bit i) != 0
def clearBit (m i : Nat) : Nat := if hasBit m i then m - bit i else m
def maskNot (m : Nat) : Nat := allMask - Nat.land allMask m

-- Adjacency masks for vertices 0 through 12 in the fixed graph H.
def adj : Array Nat := #[3094,4905,1249,1730,3841,5894,6796,6476,6322,122,4157,465,1506]
def adjMask (v : Nat) : Nat := adj[v]!

def complete (u : Nat) : Bool :=
  (List.range n).all fun v =>
    if hasBit u v then
      (List.range n).all fun w =>
        if w != v && hasBit u w then hasBit (adjMask v) w else true
    else true

def firstBit (m : Nat) : Nat :=
  ((List.range n).find? (fun i => hasBit m i)).getD n

-- Reachability through already-eliminated vertices, with at most n steps.
def flood : Nat → Nat → Nat → Nat → Nat → Nat → Nat
  | 0, _, _, _, reached, _ => reached
  | fuel + 1, u, gone, seen, reached, todo =>
      if todo == 0 then reached else
        let v := firstBit todo
        let todo' := clearBit todo v
        if hasBit seen v then
          flood fuel u gone seen reached todo'
        else
          let seen' := Nat.lor seen (bit v)
          let reached' := Nat.lor reached (Nat.land (adjMask v) u)
          let todo'' := Nat.lor todo' (Nat.land (Nat.land reached' gone) (maskNot seen'))
          flood fuel u gone seen' reached' todo''

def filledBag (u r v : Nat) : Nat :=
  let gone := Nat.land u (maskNot r)
  let reached := Nat.land (adjMask v) u
  let closure := flood n u gone 0 reached (Nat.land reached gone)
  Nat.lor (Nat.land closure r) (bit v)

-- Ternary encoding of (U,R), with a separate rank coordinate.
def encode (k u r : Nat) : Nat :=
  let rec loop (i code mult : Nat) : Nat :=
    if i == n then code else
      let digit := if hasBit r i then 2 else if hasBit u i then 1 else 0
      loop (i+1) (code + digit*mult) (mult*3)
  loop 0 (k * (3^n)) 1

-- Fuel-bounded, memoized exact implementation of the elimination recurrence.
-- The fuel is only a termination guard; 2000 exceeds the maximum recursion
-- depth for n=13 and k<=4. A memo entry is stored only after all branches
-- have been examined or a successful branch has been found.
mutual
  def canM (fuel k u r : Nat) (memo : Memo) : Bool × Memo :=
    match fuel with
    | 0 => (false, memo)
    | fuel + 1 =>
      if k == 0 then (complete u, memo)
      else if r == 0 then (true, memo)
      else
        let key := encode k u r
        match memo.get? key with
        | some b => (b, memo)
        | none =>
          let (b, memo') := tryVertices fuel k u r (List.range n) memo
          (b, memo'.insert key b)

  def tryVertices (fuel k u r : Nat) (vs : List Nat) (memo : Memo) : Bool × Memo :=
    match fuel with
    | 0 => (false, memo)
    | fuel + 1 =>
      match vs with
      | [] => (false, memo)
      | v :: rest =>
        if !hasBit r v then tryVertices fuel k u r rest memo else
          let b := filledBag u r v
          let (bagOK, memo1) := canM fuel (k-1) b b memo
          if bagOK then
            let (restOK, memo2) := canM fuel k u (clearBit r v) memo1
            if restOK then (true, memo2) else tryVertices fuel k u r rest memo2
          else tryVertices fuel k u r rest memo1
end

def rankLe3 : Bool := (canM 2000 3 allMask allMask {}).1
def rankLe4 : Bool := (canM 2000 4 allMask allMask {}).1

theorem rankLe3_false : rankLe3 = false := by decide
theorem rankLe4_true : rankLe4 = true := by decide
