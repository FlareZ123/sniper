import Lean

/- Finite certificate for the white-order kernel, no Mathlib. -/
namespace SerialFive

def pairs (n : Nat) : List (Nat × Nat) :=
  (List.range n).flatMap fun i => ((List.range n).filter (i < ·)).map fun j => (i,j)

def selectedEdges (es : List (Nat × Nat)) (m : Nat) : List (Nat × Nat) :=
  ((es.zipIdx).filter fun p => m.testBit p.2).map Prod.fst

def adjacent (es : List (Nat × Nat)) (i j : Nat) : Bool :=
  es.any fun (u,v) => (u == i && v == j) || (u == j && v == i)

def rows (n : Nat) (es : List (Nat × Nat)) : List Nat :=
  (List.range n).map fun i =>
    ((List.range n).filter fun j => adjacent es i j).foldl (fun s j => s ||| (2^j)) 0

def label (a : Nat) : Nat := if a == 0 then 0 else a.log2 + 1

def valid (a : Nat) : Bool :=
  a != 0 && (a == 1 || a.testBit (a.log2 - 1))

def missing (w : Nat) (rs : List Nat) : List Nat :=
  ((List.range w).map (·+1)).filter fun j => !(rs.any fun a => label a == j)

def types (w j : Nat) : List Nat :=
  (List.range (2^w)).filter fun a => valid a && label a == j

def products (xs : List (List Nat)) : List (List Nat) :=
  match xs with
  | [] => [[]]
  | ys :: zs => ys.flatMap fun y => (products zs).map (y :: ·)

def crossEdges (w : Nat) (bs : List Nat) : List (Nat × Nat) :=
  (bs.zipIdx).flatMap fun (s,i) =>
    ((List.range w).filter s.testBit).map fun u => (u,w+i)

def blueEdges (w k m : Nat) : List (Nat × Nat) :=
  (selectedEdges (pairs k) m).map fun (u,v) => (w+u,w+v)

def kernels (w m : Nat) : List (Nat × List Nat) :=
  let es := selectedEdges (pairs w) m
  let rs := rows w es
  if rs.all valid then
    let js := missing w rs
    let k := js.length
    (products (js.map (types w))).flatMap fun bs =>
      (List.range (2^((pairs k).length))).map fun b =>
        (w+k, rows (w+k) (es ++ crossEdges w bs ++ blueEdges w k b))
  else []

def targets (rs : List Nat) (s : Nat) : Nat :=
  rs.foldl (fun t r => let a := r &&& s
                       if a != 0 && (a &&& (a-1)) == 0 then t ||| a else t) 0

def peel (rs : List Nat) : Nat → Nat → Bool
  | 0, s => s == 0
  | f+1, s => if s == 0 then true else
      let t := targets rs s
      t != 0 && peel rs f (s ^^^ t)

def pop (n s : Nat) : Nat := ((List.range n).filter s.testBit).length

def larger (w n : Nat) (rs : List Nat) : Bool :=
  (List.range (2^n)).any fun s => pop n s == w+1 && peel rs n s

def check (w : Nat) : Bool :=
  (List.range (2^((pairs w).length))).all fun m =>
    (kernels w m).all fun (n,rs) => larger w n rs

def count (w : Nat) : Nat :=
  (List.range (2^((pairs w).length))).foldl (fun s m => s + (kernels w m).length) 0

set_option maxRecDepth 100000
set_option maxHeartbeats 0

def validMasks (w : Nat) : List Nat :=
  (List.range (2^((pairs w).length))).filter fun m =>
    (rows w (selectedEdges (pairs w) m)).all valid

def checkOne (m : Nat) : Bool := (kernels 5 m).all fun (n,rs) => larger 5 n rs

theorem validMasks_eq : validMasks 5 = [15, 62, 63, 110, 111, 126, 127, 483, 486, 487, 492, 493, 494, 495, 499, 502, 503, 508, 509, 510, 511] := by decide

theorem c15 : checkOne 15 = true := by decide
theorem c62 : checkOne 62 = true := by decide
theorem c63 : checkOne 63 = true := by decide
theorem c110 : checkOne 110 = true := by decide
theorem c111 : checkOne 111 = true := by decide
theorem c126 : checkOne 126 = true := by decide
theorem c127 : checkOne 127 = true := by decide
theorem c483 : checkOne 483 = true := by decide
theorem c486 : checkOne 486 = true := by decide
theorem c487 : checkOne 487 = true := by decide
theorem c492 : checkOne 492 = true := by decide
theorem c493 : checkOne 493 = true := by decide
theorem c494 : checkOne 494 = true := by decide
theorem c495 : checkOne 495 = true := by decide
theorem c499 : checkOne 499 = true := by decide
theorem c502 : checkOne 502 = true := by decide
theorem c503 : checkOne 503 = true := by decide
theorem c508 : checkOne 508 = true := by decide
theorem c509 : checkOne 509 = true := by decide
theorem c510 : checkOne 510 = true := by decide
theorem c511 : checkOne 511 = true := by decide

theorem allValid : (validMasks 5).all checkOne = true := by
  rw [validMasks_eq]
  simp only [List.all_cons, List.all_nil, c15, c62, c63, c110, c111, c126, c127, c483, c486, c487, c492, c493, c494, c495, c499, c502, c503, c508, c509, c510, c511, Bool.true_and]

theorem allFive : check 5 = true := by
  unfold check
  apply List.all_eq_true.mpr
  intro m hm
  change checkOne m = true
  by_cases h : (rows 5 (selectedEdges (pairs 5) m)).all valid = true
  · apply (List.all_eq_true.mp allValid) m
    exact List.mem_filter.mpr ⟨hm,h⟩
  · simp [checkOne, kernels, h]

#eval count 5
#print axioms allFive
end SerialFive
