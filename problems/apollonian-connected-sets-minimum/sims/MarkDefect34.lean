import Std

namespace MarkDefect34

-- The degree bookkeeping in the deletion/contraction cone argument.
theorem deletion_contraction_degrees (n r : Nat) (hr : 0 < r) (hn : r < n) :
    (n-1)-r+1 = n-r ∧ (n-1)-(r-1) = n-r := by omega

theorem nullity_mono (s m rs rm : Nat) (hs : s ≤ m) (hr : rs ≤ s)
    (ha : rm ≤ rs + (m-s)) : s-rs ≤ m-rm := by omega

theorem refined_budget (m r p b t d : Nat) (_hr : r ≤ m)
    (hp : p ≤ m-r) (hb : b ≤ t) (h : m-r+t ≤ d) : p+b ≤ d := by omega

theorem first_excess_vanish (m t d p b : Nat) (hm : 1 ≤ m) (_ht : 1 ≤ t)
    (h : m+t=d+2) (hp : p≤m-1) (hb : b≤t)
    (hs : p<m-1 ∨ b<t) : p+b≤d := by omega

theorem defect_lower_cutoff (N d D omitted a b E : Nat)
    (h : E+d+omitted+a+b=N) (hD : D<omitted+a+b) :
    E < N-d-D := by omega

-- An independent binary linear algebra diagnostic: each vector is a bitmask.
def reduce2 (v : Nat) (bs : List Nat) : Nat :=
  bs.foldl (fun w b => if w.testBit (Nat.log2 b) then w ^^^ b else w) v

def basis2 (vs : List Nat) : List Nat :=
  vs.foldl (fun bs v => let w := reduce2 v bs; if w=0 then bs else bs++[w]) []

def pc (m mask : Nat) : Nat :=
  ((List.range m).filter (fun h => mask.testBit h)).length

def masks (m r : Nat) : List Nat := (List.range (2^m)).filter (fun I => pc m I == r)

def compBasis (vs : List Nat) (I : Nat) : List Nat :=
  basis2 ((vs.zipIdx.filter (fun x => !(I.testBit x.2))).map Prod.fst)

def chainDim (vs : List Nat) (r : Nat) : Nat :=
  ((masks vs.length r).map (fun I => (compBasis vs I).length)).sum

def boundaryCols (vs : List Nat) (dim r : Nat) : List Nat :=
  if r=0 then [] else
    (masks vs.length r).flatMap (fun I => (compBasis vs I).map (fun v =>
      ((List.range vs.length).map (fun h =>
        if I.testBit h then v <<< (dim*(I-2^h)) else 0)).sum))

def brank (vs : List Nat) (dim r : Nat) : Nat := (basis2 (boundaryCols vs dim r)).length

def beta (vs : List Nat) : Int :=
  ((-1 : Int)^((basis2 vs).length)) *
  ((List.range (2^vs.length)).map (fun I =>
     (-1 : Int)^(vs.length-pc vs.length I) * Int.ofNat (compBasis vs I).length)).sum

def checkConcentration (vs : List Nat) (dim : Nat) : Bool :=
  let r := (basis2 vs).length
  (List.range (vs.length+1)).all (fun i =>
    (Int.ofNat (chainDim vs i)) ==
      Int.ofNat (brank vs dim i + brank vs dim (i+1)) +
        if i=vs.length-r then beta vs else 0)

-- All data below uses exact kernel reduction, not native_decide.
theorem binary_parallel : checkConcentration [1,1,1,1] 3 = true ∧ beta [1,1,1,1]=1 := by decide

theorem binary_circuit : checkConcentration [1,2,4,7] 3 = true ∧ beta [1,2,4,7]=1 := by decide

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem binary_fano : checkConcentration [1,2,3,4,5,6,7] 3 = true ∧ beta [1,2,3,4,5,6,7]=3 := by decide

theorem binary_loop : checkConcentration [0,1,2,3] 3 = true ∧ beta [0,1,2,3]=0 := by decide

theorem binary_coloop : checkConcentration [1,1,2] 3 = true ∧ beta [1,1,2]=0 := by decide

-- Literal path-power marked rank mass for a U_{m-1,m} line circuit, with
-- zero-based vertex labels and active source positions 0,...,m-1.
def selected (n S : Nat) : List Nat := (List.range n).filter (fun i => S.testBit i)

def longCount (k m : Nat) (xs : List Nat) : Nat :=
  (((xs.zip xs.tail).take m).filter (fun ab => ab.2-ab.1 > k)).length

def circuitRank (n k m S : Nat) : Nat := min (m-1) (longCount k m (selected n S))

def pathMass (n j k m : Nat) : Nat :=
  ((masks n j).map (circuitRank n k m)).sum

def hits (S : Nat) (marks : List Nat) : Bool := marks.all (fun A => S &&& A != 0)

def markedMass (n j k m : Nat) (marks : List Nat) : Nat :=
  (((masks n j).filter (fun S => hits S marks)).map (circuitRank n k m)).sum

def unionMask (marks : List Nat) (T : Nat) : Nat :=
  ((marks.zipIdx.filter (fun x => T.testBit x.2)).map Prod.fst).foldl (fun a b => a ||| b) 0

def alternatingMass (n j k m : Nat) (marks : List Nat) : Int :=
  ((List.range (2^marks.length)).map (fun T => (-1 : Int)^(pc marks.length T) *
      Int.ofNat (pathMass (n-pc n (unionMask marks T)) j k m))).sum

-- n=8, j=4, k=1, m=3; marks {0,1},{0,3},{2},{4},{6}.
-- Unique marked set {0,2,4,6}; its circuit rank is 2, while IE gives 1.
theorem circuit_graph_counterexample :
    ((masks 8 4).filter (fun S => hits S [3,9,4,16,64])) = [85] ∧
    markedMass 8 4 1 3 [3,9,4,16,64] = 2 ∧
    alternatingMass 8 4 1 3 [3,9,4,16,64] = 1 := by decide

#print axioms deletion_contraction_degrees
#print axioms nullity_mono
#print axioms refined_budget
#print axioms first_excess_vanish
#print axioms defect_lower_cutoff
#print axioms binary_parallel
#print axioms binary_circuit
#print axioms binary_fano
#print axioms binary_loop
#print axioms binary_coloop
#print axioms circuit_graph_counterexample

end MarkDefect34
