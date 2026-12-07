import Packed39Agent58
import R32IndexedAgent49
open R32Agent49 Packed39Agent58
namespace RationalPacking39Agent58
set_option maxRecDepth 100000
set_option maxHeartbeats 0

def n : List Nat := [2,1,2,2,2,1,2,1,2,2,2,1,2,2,2,1,3,1,2,2,2,1,3,2,2,1,2,1,3,2,2,1,2,2,2,1,2,2,2,1,2,1,2,2]
def triples : List (List Nat) := [[1,25,41],[7,25,35],[11,21,35],[11,25,31],[15,21,31]]
def ws : List (List Int) := [[-12,8,-104,-10,-120,336,296,0,0,0,0,0,-1,-103,8,-141,-59,-59,-141,8,-103,-1,12,-8,104,10,120,-40,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0],[21,1,-49,10,-78,159,127,0,0,0,0,0,28,-59,10,-66,-40,-40,-66,10,-59,28,-21,-1,49,-10,78,-32,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0],[3,-20,-19,16,-42,78,34,0,0,0,0,0,25,-17,-2,-21,-19,-19,-21,-2,-17,25,-3,20,19,-16,42,-44,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0],[6,-25,37,20,42,-42,-34,0,0,0,0,0,56,26,-16,12,-44,-44,12,-16,26,56,-6,25,-37,-20,-42,8,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0]]
def labels : List Nat := ((List.range 44).zip n).flatMap (fun (x,c) => List.replicate c x)
def column (i : Nat) : List Nat := packedColumn 44 38 i labels
def v (j i : Nat) : Int := (if (triples.getD (j+1) []).contains i then 1 else 0) - (if (triples.getD 0 []).contains i then 1 else 0)
def dot (a : List Int) (b : List Nat) : Int := sumN 44 (fun y => a.getD y 0 * Int.ofNat (b.getD y 0))
def checkCol (i : Nat) : Bool := let c:=column i; (List.range 4).all (fun j => dot (ws.getD j []) c == 396*v j i)

def checkRange (a k : Nat) : Bool := (List.range k).all (fun i => checkCol (a+i))
theorem block0 : checkRange 0 4 = true := by decide +kernel
theorem block1 : checkRange 4 4 = true := by decide +kernel
theorem block2 : checkRange 8 4 = true := by decide +kernel
theorem block3 : checkRange 12 4 = true := by decide +kernel
theorem block4 : checkRange 16 4 = true := by decide +kernel
theorem block5 : checkRange 20 4 = true := by decide +kernel
theorem block6 : checkRange 24 4 = true := by decide +kernel
theorem block7 : checkRange 28 4 = true := by decide +kernel
theorem block8 : checkRange 32 4 = true := by decide +kernel
theorem block9 : checkRange 36 4 = true := by decide +kernel
theorem block10 : checkRange 40 4 = true := by decide +kernel

theorem profileShape : labels.length = 78 ∧ n.length = 44 ∧ (List.range 44).all (fun i => n.getD i 0 > 0) = true := by decide +kernel

theorem allRows : ∀ i j : Nat, i<44 → j<4 → dot (ws.getD j []) (column i) = 396*v j i := by
  intro i j hi hj
  have h : checkCol i = true := by
    have hb (a k : Nat) (h : checkRange a k = true) (hi' : a ≤ i ∧ i < a+k) : checkCol i = true := by
      have hm : i-a ∈ List.range k := List.mem_range.mpr (by omega)
      have ht := List.all_eq_true.mp h (i-a) hm
      have he : a+(i-a)=i := by omega
      simpa [he] using ht
    if h0 : i<4 then exact hb 0 4 block0 (by omega)
    else if h1 : i<8 then exact hb 4 4 block1 (by omega)
    else if h2 : i<12 then exact hb 8 4 block2 (by omega)
    else if h3 : i<16 then exact hb 12 4 block3 (by omega)
    else if h4 : i<20 then exact hb 16 4 block4 (by omega)
    else if h5 : i<24 then exact hb 20 4 block5 (by omega)
    else if h6 : i<28 then exact hb 24 4 block6 (by omega)
    else if h7 : i<32 then exact hb 28 4 block7 (by omega)
    else if h8 : i<36 then exact hb 32 4 block8 (by omega)
    else if h9 : i<40 then exact hb 36 4 block9 (by omega)
    else exact hb 40 4 block10 (by omega)
  exact of_decide_eq_true (List.all_eq_true.mp h j (List.mem_range.mpr hj))

#print axioms allRows
end RationalPacking39Agent58
