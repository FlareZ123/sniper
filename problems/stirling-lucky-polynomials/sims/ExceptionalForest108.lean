import Std

namespace ExceptionalForest108

/-- A root slot is empty or contains an exceptional endpoint.  Its two ordered
child slots correspond to the newly made sources j and j+1. -/
inductive Tree where
  | empty : Tree
  | node : Nat → Tree → Tree → Tree
  deriving DecidableEq, Repr

open Tree

def nodes : Tree → Nat
  | empty => 0
  | node _ l r => 1 + nodes l + nodes r

def bits : Tree → List Bool
  | empty => [false]
  | node _ l r => true :: (bits l ++ bits r)

def vals : Tree → List Nat
  | empty => []
  | node d l r => d :: (vals l ++ vals r)

/-- Decode a shape and its preorder numerical values, preserving unused input. -/
def parse : Nat → List Bool → List Nat → Option (Tree × List Bool × List Nat)
  | 0, _, _ => none
  | _+1, false :: bs, ds => some (empty, bs, ds)
  | k+1, true :: bs, d :: ds => do
      let (l, bs', ds') ← parse k bs ds
      let (r, bs'', ds'') ← parse k bs' ds'
      return (node d l r, bs'', ds'')
  | _+1, _, _ => none

@[simp] theorem bits_length (t : Tree) : (bits t).length = 2 * nodes t + 1 := by
  induction t with
  | empty => rfl
  | node d l r il ir => simp [bits, nodes, il, ir]; omega

@[simp] theorem vals_length (t : Tree) : (vals t).length = nodes t := by
  induction t with
  | empty => rfl
  | node d l r il ir => simp [vals, nodes, il, ir]; omega

def ones : List Bool → Nat
  | [] => 0
  | b::bs => (if b then 1 else 0) + ones bs

@[simp] theorem ones_append (a b : List Bool) : ones (a ++ b) = ones a + ones b := by
  induction a with
  | nil => simp [ones]
  | cons h t ih => simp [ones, ih]; omega

@[simp] theorem bits_ones (t : Tree) : ones (bits t) = nodes t := by
  induction t with
  | empty => rfl
  | node d l r il ir => simp [bits, nodes, ones, il, ir]; omega

theorem parse_bits_vals (t : Tree) (fuel : Nat) (bs : List Bool) (ds : List Nat)
    (hf : nodes t < fuel) :
    parse fuel (bits t ++ bs) (vals t ++ ds) = some (t, bs, ds) := by
  induction t generalizing fuel bs ds with
  | empty => cases fuel with
    | zero => simp [nodes] at hf
    | succ k => simp [parse, bits, vals]
  | node d l r il ir =>
    cases fuel with
    | zero => simp [nodes] at hf
    | succ k =>
      have hl : nodes l < k := by simp [nodes] at hf; omega
      have hr : nodes r < k := by simp [nodes] at hf; omega
      simp only [bits, vals, List.cons_append, List.append_assoc, parse]
      rw [il k (bits r ++ bs) (vals r ++ ds) hl]
      simp only [Bind.bind, Option.bind]
      rw [ir k bs ds hr]
      rfl

theorem tree_code_injective {t u : Tree} (hb : bits t = bits u) (hv : vals t = vals u) : t = u := by
  have hn : nodes t = nodes u := by simpa using congrArg List.length hv
  have ht := parse_bits_vals t (nodes t+1) [] [] (by omega)
  have hu := parse_bits_vals u (nodes t+1) [] [] (by omega)
  simp only [List.append_nil] at ht hu
  rw [hb, hv, hu] at ht
  exact (Option.some.inj ht).symm |> congrArg Prod.fst

def forestNodes : List Tree → Nat
  | [] => 0
  | t::ts => nodes t + forestNodes ts

def forestBits : List Tree → List Bool
  | [] => []
  | t::ts => bits t ++ forestBits ts

def forestVals : List Tree → List Nat
  | [] => []
  | t::ts => vals t ++ forestVals ts

def parseForest (fuel : Nat) : Nat → List Bool → List Nat → Option (List Tree × List Bool × List Nat)
  | 0, bs, ds => some ([],bs,ds)
  | k+1, bs, ds => do
    let (t,bs',ds') ← parse fuel bs ds
    let (ts,bs'',ds'') ← parseForest fuel k bs' ds'
    return (t::ts,bs'',ds'')

@[simp] theorem forestBits_length (ts : List Tree) :
    (forestBits ts).length = ts.length + 2 * forestNodes ts := by
  induction ts with
  | nil => rfl
  | cons t ts ih => simp [forestBits, forestNodes, ih]; omega

@[simp] theorem forestVals_length (ts : List Tree) :
    (forestVals ts).length = forestNodes ts := by
  induction ts with
  | nil => rfl
  | cons t ts ih => simp [forestVals, forestNodes, ih]

@[simp] theorem forestBits_ones (ts : List Tree) : ones (forestBits ts) = forestNodes ts := by
  induction ts with
  | nil => rfl
  | cons t ts ih => simp [forestBits, forestNodes, ih]

theorem parseForest_bits_vals (ts : List Tree) (fuel : Nat) (bs : List Bool) (ds : List Nat)
    (hf : forestNodes ts < fuel) :
    parseForest fuel ts.length (forestBits ts ++ bs) (forestVals ts ++ ds) = some (ts,bs,ds) := by
  induction ts generalizing bs ds with
  | nil => simp [parseForest, forestBits, forestVals]
  | cons t ts ih =>
    have ht : nodes t < fuel := by simp [forestNodes] at hf; omega
    have hs : forestNodes ts < fuel := by simp [forestNodes] at hf; omega
    simp only [List.length_cons, forestBits, forestVals, List.append_assoc, parseForest]
    rw [parse_bits_vals t fuel (forestBits ts ++ bs) (forestVals ts ++ ds) ht]
    simp only [Bind.bind, Option.bind]
    rw [ih bs ds hs]
    rfl

theorem forest_code_injective {ts us : List Tree} (hl : ts.length = us.length)
    (hb : forestBits ts = forestBits us) (hv : forestVals ts = forestVals us) : ts = us := by
  have hn : forestNodes ts = forestNodes us := by simpa using congrArg List.length hv
  have ht := parseForest_bits_vals ts (forestNodes ts+1) [] [] (by omega)
  have hu := parseForest_bits_vals us (forestNodes ts+1) [] [] (by omega)
  simp only [List.append_nil] at ht hu
  rw [hl, hb, hv, hu] at ht
  exact (Option.some.inj ht).symm |> congrArg Prod.fst

/-- The arithmetic reconstruction of an exceptional label from its source.
A left child uses source j, a right child uses source j+1. -/
def assignments (source : Nat) : Tree → List (Nat × Nat)
  | empty => []
  | node d l r =>
    let j := source-d
    (j,d) :: (assignments j l ++ assignments (j+1) r)

def forestAssignments : List Nat → List Tree → List (Nat × Nat)
  | s::ss,t::ts => assignments s t ++ forestAssignments ss ts
  | _,_ => []

/-- One complete code has a unique decorated forest and hence a unique decoded
label/value list, before any parking legality filter. -/
theorem code_determines_assignments (sources : List Nat) {ts us : List Tree}
    (ht : ts.length = sources.length) (hu : us.length = sources.length)
    (hb : forestBits ts = forestBits us) (hv : forestVals ts = forestVals us) :
    forestAssignments sources ts = forestAssignments sources us := by
  have he := forest_code_injective (ht.trans hu.symm) hb hv
  rw [he]

/-- D≥2 guarantees strict descent along either parent source slot. -/
theorem strict_child (parent d : Nat) (hd : 2 ≤ d) (hp : d ≤ parent+1) :
    parent + 1 - d < parent := by omega

#print axioms bits_length
#print axioms bits_ones
#print axioms parse_bits_vals
#print axioms tree_code_injective
#print axioms forestBits_length
#print axioms forestBits_ones
#print axioms parseForest_bits_vals
#print axioms forest_code_injective
#print axioms code_determines_assignments
#print axioms strict_child
end ExceptionalForest108
