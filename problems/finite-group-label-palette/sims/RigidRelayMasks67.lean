import Std

/-- A core edge is either the genuine edge, or a passive signed/color edge. -/
structure EdgeType where
  genuine : Bool
  sign : Bool
  color : Bool
  deriving DecidableEq, BEq, Repr

/-- A finite response mask is indexed by the exact metadata key and its
sixteen rows of sixteen possible boundary-pair bits. -/
structure RelayMask where
  key : Nat
  rows : List Nat
  deriving DecidableEq, BEq, Repr

def genuineEdge : EdgeType := ⟨true, false, true⟩
def passiveEdges : List EdgeType :=
  [⟨false, false, false⟩, ⟨false, false, true⟩,
   ⟨false, true, false⟩, ⟨false, true, true⟩]
def edgeTypes : List EdgeType := genuineEdge :: passiveEdges

/-- Ordered core-edge pairs with at least one genuine edge: 9 cases. -/
def edgePairs : List (EdgeType × EdgeType) :=
  edgeTypes.flatMap fun a =>
    edgeTypes.filterMap fun b =>
      if a.genuine || b.genuine then some (a, b) else none

def edgeSign (a : EdgeType) : Nat := if a.genuine then 0 else a.sign.toNat
def signXor (a b : EdgeType) : Nat := (edgeSign a + edgeSign b) % 2

/-- The source metadata word, including the repeated passive-sign field. -/
def relayKey (a b : EdgeType) : Nat :=
  3 + 4 * (if a.genuine then 0 else 1)
    + 8 * (if b.genuine then 0 else 1)
    + 16 * (if a.color == b.color then 0 else 1)
    + 64 * (a.genuine && b.genuine).toNat
    + 256 + 1536 * signXor a b

/-- Derive one response row directly from the compressed rigid-relay
equation: b0=b1=z, relay residue 1+2z+t+2n, and only genuine neighbors
are forbidden from matching that relay residue. -/
def rowMask (a b : EdgeType) (n A B : Nat) : Nat :=
  (List.range 2).foldl (fun acc z =>
    (List.range 2).foldl (fun acc t =>
      let rv := (1 + 2 * z + t + 2 * n) % 4
      let u := (z + edgeSign a) % 2
      let w := (z + edgeSign b) % 2
      if (a.genuine && A == rv) || (b.genuine && B == rv) then acc
      else Nat.or acc (2 ^ (4 * u + w))
    ) acc
  ) 0

def responseRows (a b : EdgeType) (n : Nat) : List Nat :=
  (List.range 16).map fun i => rowMask a b n (i / 4) (i % 4)

def responseMask (a b : EdgeType) (n : Nat) : RelayMask :=
  ⟨relayKey a b, responseRows a b n⟩

/-- The 18 physical cases: 9 ordered types times 2 loop placements. -/
def physicalCases : List RelayMask :=
  edgePairs.flatMap fun p => [responseMask p.1 p.2 0, responseMask p.1 p.2 1]

def oneGenuinePairs : List (EdgeType × EdgeType) :=
  edgePairs.filter fun p => p.1.genuine != p.2.genuine

theorem ordered_edge_pair_count : edgePairs.length = 9 := by decide

theorem one_genuine_pair_count : oneGenuinePairs.length = 8 := by decide

theorem physical_cases_count : physicalCases.length = 18 := by decide

/-- Exact finite certificate: the 18 physical cases have precisely 10
distinct metadata/mask pairs. -/
theorem distinct_mask_count : physicalCases.eraseDups.length = 10 := by decide

/-- With exactly one genuine edge, complementary loop placements give
identical response masks. -/
theorem one_genuine_loop_quotient :
    oneGenuinePairs.all
      (fun p => responseMask p.1 p.2 0 == responseMask p.1 p.2 1) = true := by decide

#print axioms ordered_edge_pair_count
#print axioms one_genuine_pair_count
#print axioms physical_cases_count
#print axioms distinct_mask_count
#print axioms one_genuine_loop_quotient

example : LawfulBEq EdgeType := inferInstance
example : LawfulBEq RelayMask := inferInstance
