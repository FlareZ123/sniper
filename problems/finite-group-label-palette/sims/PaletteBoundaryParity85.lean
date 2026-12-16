import Std

namespace PaletteBoundaryParity85

-- Number of subsets of n distinct slots with weight r modulo four.
def count4 : Nat → Fin 4 → Nat
  | 0, r => if r.val = 0 then 1 else 0
  | n+1, r => count4 n r + count4 n (r - 1)

theorem threeOdd : ∀ r : Fin 4, count4 3 r % 2 = 1 := by decide
theorem fourEven : ∀ r : Fin 4, count4 4 r % 2 = 0 := by decide

theorem allLargeEven (n : Nat) : ∀ r : Fin 4, count4 (n+4) r % 2 = 0 := by
  induction n with
  | zero => exact fourEven
  | succ n ih =>
    intro r
    have he : n+1+4 = n+4+1 := by omega
    rw [he, count4, Nat.add_mod, ih r, ih (r-1)]

-- Rooted column assignment count for the 3-row, 7-column seed.
-- Columns 5 and 6 are forced into rows B and C respectively.
-- The extra slot for B can be 1,2,3; for C it can be 1,2,4.
def rootedAssignments : List (Nat × Nat) :=
  ([1,2,3].flatMap fun b => [1,2,4].filterMap fun c =>
    if b = c then none else some (b,c))

theorem seedOdd : rootedAssignments.length % 2 = 1 := by decide
theorem seedExact : rootedAssignments.length = 7 := by decide

-- Literal column-parity enumeration using all 32 distinct slot masks per row.
def pop5 (m : Nat) : Nat :=
  (List.range 5).foldl (fun s i => s + if m.testBit i then 1 else 0) 0

def columnMask (cols : List Nat) (m : Nat) : Nat :=
  (cols.zipIdx).foldl (fun s (c,i) => if m.testBit i then s ^^^ (1 <<< c) else s) 0

def opts (cols : List Nat) (r : Fin 4) : List Nat :=
  ((List.range 32).filter (fun m => pop5 m % 4 == r.val)).map (columnMask cols)

def xorConvolve (a b : List Nat) : List Nat :=
  a.flatMap fun x => b.map fun y => x ^^^ y

def countsOdd (a : List Nat) (q : Nat) : Bool :=
  (a.foldl (fun acc x => acc != (x == q)) false)

def seedMasks (r s t : Fin 4) : List Nat :=
  xorConvolve (xorConvolve (opts [0,1,2,3,4] r) (opts [0,1,2,3,5] s))
    (opts [0,1,2,4,6] t)

def pop7 (m : Nat) : Nat :=
  (List.range 7).foldl (fun s i => s + if m.testBit i then 1 else 0) 0

-- Instead of expensive literal 4096 counts in the kernel, compress the odd
-- coefficients as a 128-bit natural, toggling each enumerated solution.
def oddMask (a : List Nat) : Nat :=
  a.foldl (fun acc q => acc ^^^ (1 <<< q)) 0

def parityMask (p : Nat) : Nat :=
  (List.range 128).foldl (fun acc q => if pop7 q % 2 == p then acc ||| (1 <<< q) else acc) 0

set_option maxRecDepth 10000 in
set_option maxHeartbeats 5000000 in
theorem allSeedResidues : ∀ r s t : Fin 4,
    oddMask (seedMasks r s t) = parityMask ((r.val+s.val+t.val) % 2) := by decide


-- Interior two-row weight profile: t is the number of odd columns.  a is
-- the first row's red count there, b its red count in even columns.
theorem pairInterior (d t r s : Nat) (hd : 5 ≤ d) (ht : 0 < t)
    (htu : t < d) (hr : r < 4) (hs : s < 4)
    (hp : (r+s)%2 = t%2) :
    ∃ a b : Nat, a ≤ t ∧ b ≤ d-t ∧ (a+b)%4 = r ∧ ((t-a)+b)%4 = s := by
  let p := ((t+r+4-s)/2)%2
  have p_lt : p < 2 := by dsimp [p]; omega
  have p_relation : (2*p+s)%4 = (t+r)%4 := by dsimp [p]; omega
  by_cases h : 3 ≤ d-t
  · refine ⟨p,(r+4-p)%4,?_,?_,?_,?_⟩ <;> omega
  · let b := (r+2-p)%2
    let a := (r+4-b)%4
    have hb : b < 2 := by dsimp [b]; omega
    have ha : a < 4 := by dsimp [a]; omega
    have hab : (a+b)%4 = r := by dsimp [a]; omega
    have hap : a%2 = p := by dsimp [a,b]; omega
    exact ⟨a,b,by omega,by omega,hab,by omega⟩

-- A proper four-column subset cannot contain both complementary bad masks;
-- every requested residue has at least two distinct slot options.
def opts4 (r : Fin 4) : List Nat :=
  (List.range 16).filter (fun m =>
    (List.range 4).foldl (fun s i => s + if m.testBit i then 1 else 0) 0 % 4 == r.val)

theorem atLeastTwo4 : ∀ r : Fin 4, 2 ≤ (opts4 r).length := by decide

-- Lifting parity assignments at the row-module incidence graph to residues.
theorem liftResidueExact (n r : Nat) (hr : r < 4) (hp : n%2 = r%2) :
    ∃ a : Nat, (a=0 ∨ a=2) ∧ (n+a)%4 = r := by
  by_cases h : n%4 = r
  · exact ⟨0,Or.inl rfl,by omega⟩
  · exact ⟨2,Or.inr rfl,by omega⟩

#print axioms threeOdd
#print axioms fourEven
#print axioms allLargeEven
#print axioms seedOdd
#print axioms seedExact
#print axioms allSeedResidues
#print axioms pairInterior
#print axioms atLeastTwo4
#print axioms liftResidueExact

end PaletteBoundaryParity85
