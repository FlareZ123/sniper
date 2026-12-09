import Std

set_option maxRecDepth 8192
set_option maxHeartbeats 0

namespace TwoTerminalFortAgent41

def H : Array Nat := #[46,1749,1475,193,1250,1809,1822,1822,228,226,246]
def n : Nat := 11
def r1 : Nat := 1821
def r2 : Nat := 4

def vertices : List Nat := List.range n
def masks : List Nat := List.range (2^n)
def subsets (s : Nat) : List Nat :=
  vertices.foldl (fun acc i => if s.testBit i then acc ++ acc.map (fun x => x + 2^i) else acc) [0]
def single (x : Nat) : Bool := x != 0 && (x &&& (x-1)) == 0
def admissible (zero one s : Nat) : Bool :=
  vertices.all (fun v => s.testBit v ||
    let x := H.getD v 0 &&& s
    if zero.testBit v then !single x else if one.testBit v then x != 0 else true)
def fort (s : Nat) : Bool := s != 0 && admissible 2047 0 s
def minimal (zero one s : Nat) : Bool :=
  admissible zero one s && (subsets s).all (fun t => t == s || !admissible zero one t)
def clean (s : Nat) : Bool := (subsets s).all (fun t => !fort t)
def localMinima (zero one : Nat) : List Nat := masks.filter (minimal zero one)
def cleanMinima (zero one : Nat) : List Nat := (localMinima zero one).filter clean

def signature (s : Nat) : Nat × Nat :=
  let x := s &&& r1
  (if x == 0 then 0 else if single x then 1 else 2, if (s &&& r2) == 0 then 0 else 1)
def sigs (s : Nat) : List (Nat × Nat) := ((subsets s).filter fort).map signature
def classify (s : Nat) : Nat :=
  let a := sigs s
  if a.isEmpty then 0
  else if a.any (fun x => x.1 != 1 && x.2 == 0) then 3
  else if a.all (fun x => x == (1,0)) then 1
  else if a.all (fun x => x == (1,1)) then 2
  else 4

def both : List Nat := localMinima 226 1817

theorem both_total : both.length = 162 := by native_decide
theorem both_clean : (both.filter (fun s => classify s == 0)).length = 147 := by native_decide
theorem both_A : (both.filter (fun s => classify s == 1)).length = 4 := by native_decide
theorem both_B : (both.filter (fun s => classify s == 2)).length = 1 := by native_decide
theorem both_forbidden : (both.filter (fun s => classify s == 3)).length = 10 := by native_decide
theorem one_clean : (cleanMinima 226 1821).length = 146 := by native_decide
theorem two_clean : (cleanMinima 2043 4).length = 8 := by native_decide
#print axioms both_total
#print axioms both_clean
#print axioms one_clean
#print axioms two_clean
end TwoTerminalFortAgent41
