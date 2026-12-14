import Std

/- Exact finite algebra for the retained-normal matching-cut proof.
   No graph-theoretic hypothesis is encoded here: see the accompanying proof. -/
namespace MatchingRetained37
set_option maxRecDepth 100000
set_option maxHeartbeats 0

def bits : List Nat := List.range 8
def rows : List Nat := List.range 3
def bit (x i : Nat) : Nat := (x / 2^i) % 2
def par (x : Nat) : Nat := (bit x 0 + bit x 1 + bit x 2) % 2
def xor (x y : Nat) : Nat := Nat.xor x y
def digit (r i : Nat) : Nat := (r / 4^i)%4
def mass (r : Nat) : Nat := digit r 0 + digit r 1 + digit r 2
def add3 (a b : Nat) : Nat := rows.foldl (fun r i => r + 4^i*((digit a i+digit b i)%4)) 0
def vals : List Nat := List.range 64
def group (n p : Nat) : List Nat := vals.filter fun r =>
  rows.all (fun i => digit r i <= digit n i) && mass r %2 == p

def families : List (List Nat) :=
  [[20,17,5], [20,22], [17,25], [5,37], [21,21], [42],
   [34,10], [40,10], [40,34]]

def upper (ns : List Nat) (ps i : Nat) : Nat :=
  let indexed := ns.zipIdx
  let rich := indexed.foldl (fun a (n,_) => if mass n >= 3 then a + digit n i else a) 0
  let pair := (rows.filter fun j => j != i && indexed.any fun (n,k) =>
    mass n == 2 && digit n i == 1 && digit n j == 1 && bit ps k == 0).length
  rich + pair

def groupsSupport (ns : List Nat) (ps : Nat) : List Nat :=
  (ns.zipIdx.foldl (fun s (n,k) => (s.flatMap fun a => (group n (bit ps k)).map (add3 a)).eraseDups) [0])

def groupProfiles : List (List Nat × Nat) := families.flatMap fun ns =>
  ((List.range (2^ns.length)).filter fun ps => rows.all fun i => upper ns ps i >= 2).map fun ps => (ns,ps)

theorem profile_count : groupProfiles.length = 25 := by decide

def starHigh (x i y : Nat) : Nat := (bit x i + y)/2 % 2
def starWorks (pc p hc h : Nat) : Bool := bits.any fun x =>
  par x == 1-pc &&
  let H := ((bit x 0 + bit x 1 + bit x 2)/2 + hc)%2
  rows.all fun i =>
    (List.range 3).any fun y => (bit x i+y)%2 == bit p i && (starHigh x i y + bit h i)%2 == H

def starCheck : Bool := (List.range 2).all fun pc => bits.all fun p => (List.range 2).all fun hc => bits.all fun h =>
  starWorks pc p hc h || (rows.filter fun i => bit p i == pc).length == 1

theorem star_parity : starCheck = true := by decide

#print axioms profile_count
#print axioms star_parity
end MatchingRetained37
