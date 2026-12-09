import PrimitiveIncidence85
namespace PrimitiveIncidence85
set_option maxRecDepth 100000
set_option maxHeartbeats 0

-- Kronecker encoding of the exact indexed subset polynomial. A base digit
-- encodes a pair (cardinality, ordinary integer sum), with no digit carry.
def regularLabels (c d : Nat) : List Nat :=
  0 :: (List.range d).flatMap (fun x => List.replicate c x)

def bits (c d : Nat) : Nat := c*d+2

def stride (c d : Nat) : Nat := (regularLabels c d).sum + 1

def packed (b L : Nat) (xs : List Nat) : Nat :=
  xs.foldl (fun a x => a + (a <<< (b*(L+x)))) 1

def scanDigits (b d x : Nat) (v : List Int) : Nat → Nat → Nat → Int → Int
  | 0, _, _, acc => acc
  | n+1, j, a, acc =>
    scanDigits b d x v n (j+1) (a >>> b)
      (acc + (a &&& ((1 <<< b)-1) : Nat) * v.getD ((j+x)%d) 0)

def rowEntry (c d x : Nat) (v : List Int) : Int :=
  let b := bits c d
  let L := stride c d
  let r := (c*d+1)/2
  let P := packed b L ((regularLabels c d).erase x)
  let layer := (P >>> (b*L*(r-1))) &&& ((1 <<< (b*L))-1)
  scanDigits b d x v L 0 layer 0

def indicator (s : List Nat) (i : Nat) : Int := if s.contains i then 1 else 0
def diff (s t : List Nat) (i : Nat) : Int := indicator s i-indicator t i

def rowCheck (c d : Nat) (gamma : Int) (s t : List Nat) (v : List Int) : Bool :=
  ((v.length == d) && (sumN d (fun y => v.getD y 0) == 0) &&
   ((sumN d (fun y => v.getD y 0 * (y:Int))) % (d:Int) == 0) &&
   ((List.range d).all (fun x => rowEntry c d x v == gamma*diff s t x)))

def S0 : List Nat := [1,2,3,4,5,6,7,8,9,10]
def S1 : List Nat := [1,2,3,4,5,15,14,13,9,10]
def S2 : List Nat := [1,2,3,4,16,6,14,8,12,10]
def V1 : List Int := [-1,0,0,0,-1,0,0,1,0,0,0,0,0,0,0,0,0,0,1,0,0]
def V2 : List Int := [-1,0,0,0,0,0,1,1,0,0,0,0,0,-1,0,0,0,0,0,0,0]

-- The two rows certify two scaled equalities, not a floating numerical rank.
theorem c21_row1 : rowCheck 3 21 2 S1 S0 V1 = true := by decide +kernel
theorem c21_row2 : rowCheck 3 21 2 S2 S0 V2 = true := by decide +kernel

def R0 : List Nat := [1,2,14,4,5,6,7,8]
def R1 : List Nat := [16,15,3,4,5,6,7,8]
def RV : List Int := [1,-1,0,0,0,0,0,0,0,-1,1,0,0,0,0,0,0]
theorem c17_row : rowCheck 1 17 1 R1 R0 RV = true := by decide +kernel

-- All three C21 choices take one whole nonzero fibre per antipodal pair and
-- the same two indexed occurrences in the four-element fibre at zero.
def paddedChoice (c d : Nat) (s : List Nat) : List Nat :=
  let labels := regularLabels c d
  (List.range labels.length).filter (fun j => (j < (c+1)/2) || s.contains (labels.getD j 0))

def goodSelection (c d : Nat) (s : List Nat) : Bool :=
  (s.length == (d-1)/2) && s.Nodup &&
  s.all (fun x => x>0 && x<d && !(s.contains (d-x))) &&
  ((paddedChoice c d s).length == (c*d+1)/2)

theorem c21_choices : (goodSelection 3 21 S0 && goodSelection 3 21 S1 && goodSelection 3 21 S2 &&
    paddedChoice 3 21 S0 != paddedChoice 3 21 S1 &&
    paddedChoice 3 21 S0 != paddedChoice 3 21 S2 &&
    paddedChoice 3 21 S1 != paddedChoice 3 21 S2) = true := by decide +kernel
theorem c17_choices : (goodSelection 1 17 R0 && goodSelection 1 17 R1 &&
    paddedChoice 1 17 R0 != paddedChoice 1 17 R1) = true := by decide +kernel

#print axioms c21_row1
#print axioms c21_row2
#print axioms c17_row
#print axioms c21_choices
#print axioms c17_choices
end PrimitiveIncidence85
