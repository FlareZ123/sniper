import Std

namespace ThreePortFractional

def pairs : List (Nat × Nat) := [(0,1),(0,2),(1,2)]
def triples : List (List Nat) :=
  (List.range 6).flatMap fun i => (List.range 6).flatMap fun j =>
    ((List.range 6).filter fun k => i < j && j < k).map fun k => [i,j,k]
def outs (I : List Nat) : List Nat := (List.range 6).filter fun v => !I.contains v
def adj (a b : Nat) : Bool := (a+1)%6 == b || (b+1)%6 == a
def ends (J : List Nat) (p : Nat) : Nat × Nat :=
  let (i,j) := pairs[p]!
  (J[i]!, J[j]!)
def neighbor (I : List Nat) (bits p i : Nat) : Nat :=
  let v := I[i]!
  let first := (List.range 3).find? fun r =>
    let (a,b) := pairs[r]!
    a == i || b == i
  if (first == some p) == (bits / (2^i) % 2 == 0) then (v+5)%6 else (v+1)%6
-- none: invalid local assignment; some 3: closure; some q (q < 3): transport.
def transport (I : List Nat) (bits p : Nat) : Option Nat :=
  let (i,j) := pairs[p]!
  let x := neighbor I bits p i
  let y := neighbor I bits p j
  if adj I[i]! I[j]! then
    if x == I[j]! && y == I[i]! then some 3 else none
  else
    (List.range 3).find? fun q =>
      let (a,b) := ends (outs I) q
      (x == a && y == b) || (x == b && y == a)
def valid (I : List Nat) (bits : Nat) : Bool :=
  (List.range 3).all (fun p => (transport I bits p).isSome) &&
  (List.range 3).all (fun q =>
    let count := ((List.range 3).filter fun p => transport I bits p == some q).length
    let (a,b) := ends (outs I) q
    if adj a b then count == 0 else count == 1)
def possible (I : List Nat) (p q : Nat) : Bool :=
  let (a,b) := ends I p
  if q == 3 then adj a b else
    let (x,y) := ends (outs I) q
    !adj a b && !adj x y && ((adj a x && adj b y) || (adj a y && adj b x))
def verified (I : List Nat) : Bool :=
  (List.range 3).all fun p => (List.range 4).all fun q =>
    !possible I p q || (List.range 8).any fun bits =>
      valid I bits && transport I bits p == some q

theorem triple_count : triples.length = 20 := by decide

theorem fractional_support_lifts : triples.all verified = true := by decide

theorem nonempty_integral_maps : triples.all (fun I => (List.range 8).any (valid I)) = true := by decide

-- The unique solution of the pair-mass equations after clearing denominators.
theorem pair_mass_unique (a b c d : Int)
    (h1 : a+b=2*d) (h2 : a+c=2*d) (h3 : b+c=2*d) :
    a=d ∧ b=d ∧ c=d := by omega

theorem selected_vertex (a b c d : Int)
    (h1 : a+b=d) (h2 : a+c=d) (h3 : b+c=2*d) :
    a=0 ∧ b=d ∧ c=d := by omega

#print axioms fractional_support_lifts
#print axioms nonempty_integral_maps
#print axioms pair_mass_unique
#print axioms selected_vertex
end ThreePortFractional
