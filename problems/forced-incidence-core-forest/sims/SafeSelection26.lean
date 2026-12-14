import Std

namespace SafeSelection26

-- The complement relation between the hereditary deletion and double-Hall
-- inequalities is exact, with d = right count minus left count.
theorem complement_deficit (n m u t low high : Nat)
    (hRT : u + t = n) (hLT : low + high = m) (hmn : m ≤ n) :
    low ≤ u ↔ t ≤ high + (n - m) := by omega

theorem pad_universal (n m t high : Nat) (hmn : m < n) :
    t ≤ high + (n - m) ↔ t ≤ (high + (n - m - 1)) + 1 := by omega

theorem augment_double_hall (n m d t high : Nat)
    (h : m + d = n) :
    t ≤ high + (n - m) ↔ t ≤ high + d := by omega

-- Counting selected arcs in a path forest on n right vertices.
theorem path_count (n m k : Nat) (h : m + k = n) : k = n - m := by omega

theorem tight_single_path (n m k : Nat) (h : m + k = n) (tight : n = m + 1) : k = 1 := by omega

-- Directed sink-SCC bound: after deleting w vertices, pick one representative
-- per disjoint sink block; at least x-f matched rows have all their other
-- neighbors in the retained union of size x+w-k.
theorem sink_block_bound (x f w k low u : Nat)
    (h : low + f ≥ x) (hu : u + k = x + w) (hall : low ≤ u) : k ≤ w + f := by omega

-- A row is critical for removing a vertex v exactly if some tight set not
-- containing v contains at least two of that row's neighbors.
theorem remove_critical_row (t h : Nat) (tight : t = h + 1) (pos : 0 < h) :
    ¬ t ≤ (h - 1) + 1 := by omega

theorem remove_noncritical_row (t h : Nat) (slack : t ≤ h) (pos : 0 < h) :
    t ≤ (h - 1) + 1 := by omega

-- Explicit 7-vertex obstruction to a single safe row/column contraction.
-- Row i is the set of its set bits.  No row can be removed along with any
-- one of its incident vertices without destroying the double-Hall deficit 1.
def rows : List Nat := [22, 100, 35, 61, 73, 90]
def vertices : List Nat := List.range 7
def subsets : List Nat := List.range 128

def contains (s v : Nat) : Bool := s.testBit v

def size (s : Nat) : Nat := (vertices.filter (contains s)).length

def hit (e t : Nat) : Bool := decide (2 ≤ (vertices.filter (fun v => contains e v && contains t v)).length)

def high (t : Nat) : Nat := (rows.filter (fun e => hit e t)).length

def good : Bool := subsets.all (fun t => decide (size t ≤ high t + 1))

def tightWitness (e v t : Nat) : Bool :=
    (!contains t v) && hit e t && decide (size t = high t + 1)

def noContraction : Bool := rows.all (fun e => vertices.all (fun v =>
    (!contains e v) || subsets.any (tightWitness e v)))

theorem witness_satisfies_P : good = true := by decide

theorem witness_has_no_safe_contraction : noContraction = true := by decide

-- Independently check an actual Berge Hamilton path for the same witness.
-- The list of rows used between consecutive right vertices is checked against
-- both endpoints.  These are distinct row indices (all 6 used) and all 7
-- right vertices occur exactly once.
def goodAfter (i v : Nat) : Bool :=
    subsets.all (fun t => contains t v || decide (size t ≤
      ((List.range rows.length).filter (fun j => j != i && hit (rows[j]?.getD 0) t)).length + 1))
def directNoContraction : Bool := (List.range rows.length).all (fun i =>
    vertices.all (fun v => !contains (rows[i]?.getD 0) v || !goodAfter i v))
theorem witness_direct_contraction_failure : directNoContraction = true := by decide

def pathCheck (vs rs : List Nat) : Bool :=
  vs.length == 7 && decide vs.Nodup && vs.all (fun v => decide (v < 7)) &&
  rs.length == 6 && decide rs.Nodup && rs.all (fun i => decide (i < 6)) &&
  (List.zip (List.zip vs (vs.drop 1)) rs).all
    (fun ((u,v),i) => match rows[i]? with
      | some e => contains e u && contains e v
      | none => false)

def paths : List (List Nat × List Nat) := [
  ([0,1,2,4,3,6,5],[2,0,3,5,4,1]),
  ([1,0,2,4,3,6,5],[2,3,0,5,4,1]),
  ([2,0,1,4,3,6,5],[3,2,0,5,4,1]),
  ([3,0,6,1,5,2,4],[3,4,5,2,1,0]),
  ([4,0,3,6,2,1,5],[3,4,5,1,0,2]),
  ([5,0,2,6,3,1,4],[2,3,1,4,5,0]),
  ([6,0,1,2,5,3,4],[4,2,0,1,3,5])]

def allRootsCheck : Bool := vertices.all (fun r => paths.any (fun (vs,rs) =>
    vs.head? == some r && pathCheck vs rs))
theorem witness_all_roots_have_paths : allRootsCheck = true := by decide

def fixedM : List Nat := [4,0,1,3,5,2]
def fixedPath : List Nat := [0,3,2,5,1,4,6]
def fixedRows : List Nat := [4,3,1,2,0,5]
def fixedCheck : Bool := pathCheck fixedPath fixedRows &&
    (List.zip (fixedPath.take 6) fixedRows).all (fun (v,i) => fixedM[v]? == some i)
theorem witness_fixed_matching_path : fixedCheck = true := by decide

-- Stronger obstruction: fix a matching of all rows to six distinct
-- right vertices; 4 is free. Contracting an allowed arc u -> v deletes
-- row M(u) and column v, and, if v is matched, replaces v by u in M(v).
-- Even with this extra incidence, every contraction violates P.
def directedRows : List Nat := [22, 11, 85, 99, 56, 108]
def matching : List Nat := [2,0,5,1,6,4,3] -- 6 means unmatched

def rowAt (u : Nat) : Nat := matching[u]?.getD 6

def rowBits (i : Nat) : Nat := directedRows[i]?.getD 0

def allowedArc (u v : Nat) : Bool :=
    u != v && decide (rowAt u < 6) && contains (rowBits (rowAt u)) v

def matchingCheck : Bool :=
  matching.length == 7 && decide matching.Nodup &&
  vertices.all (fun u => if rowAt u == 6 then u == 4 else
    decide (rowAt u < 6) && contains (rowBits (rowAt u)) u)

def directedGood : Bool := subsets.all (fun t => decide (size t ≤
  (directedRows.filter (fun e => hit e t)).length + 1))

def contractedGood (u v : Nat) : Bool := subsets.all (fun t =>
  contains t v || decide (size t ≤ ((List.range 6).filter (fun i =>
    i != rowAt u && hit (if i == rowAt v then (rowBits i) ||| (1 <<< u) else rowBits i) t)).length + 1))

def noDirectedContraction : Bool := vertices.all (fun u => vertices.all (fun v =>
  !allowedArc u v || !contractedGood u v))

def directedPath : List Nat := [0,2,6,5,3,1,4]

def directedPathCheck : Bool := directedPath.length == 7 &&
    decide directedPath.Nodup && directedPath.all (fun u => decide (u < 7)) &&
    directedPath.getLast? == some 4 &&
    (List.zip directedPath (directedPath.drop 1)).all (fun (u,v) => allowedArc u v)

theorem directed_witness_satisfies_P : directedGood = true := by decide

theorem directed_witness_matching : matchingCheck = true := by decide

theorem directed_witness_no_contraction : noDirectedContraction = true := by decide

theorem directed_witness_has_path : directedPathCheck = true := by decide

#print axioms complement_deficit
#print axioms pad_universal
#print axioms augment_double_hall
#print axioms path_count
#print axioms tight_single_path
#print axioms sink_block_bound
#print axioms remove_critical_row
#print axioms remove_noncritical_row
#print axioms witness_satisfies_P
#print axioms witness_has_no_safe_contraction
#print axioms witness_direct_contraction_failure
#print axioms witness_all_roots_have_paths
#print axioms witness_fixed_matching_path
#print axioms directed_witness_satisfies_P
#print axioms directed_witness_matching
#print axioms directed_witness_no_contraction
#print axioms directed_witness_has_path
end SafeSelection26
