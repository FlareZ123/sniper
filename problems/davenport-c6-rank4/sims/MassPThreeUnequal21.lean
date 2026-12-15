import Std
namespace Agent21ThreeUnequal

def parity (x : Nat) : Nat := (List.range 4).foldl (fun r i => r + ((x / 2^i) % 2)) 0 % 2

def dot (a b : Nat) : Nat := parity (a &&& b)

def gap (E Q : List Nat) (w : Nat) : Int :=
  ((List.range 12).map (fun i => i + 4)).foldl
    (fun s t => if E.contains t then s else
      s + (Int.ofNat (dot w t)) * (if Q.contains t then -1 else 1)) 0

def hitMask (E : List Nat) (w : Nat) : Nat :=
  E.zipIdx.foldl (fun r p => r + dot w p.1 * 2^p.2) 0

def valid (E Q : List Nat) (w0 mask : Nat) : Bool :=
  hitMask E w0 == mask &&
  (List.range 16).all (fun w =>
    let G := gap E Q w
    G >= 0 && ((G == 0) == (w == 0 || w == w0)))

theorem skew_a : valid [4,5,8,10] [6,12] 11 6 = true := by decide
theorem skew_b : valid [4,5,8,10] [6,14] 3 10 = true := by decide
theorem skew_c : valid [4,5,8,10] [7,13] 15 5 = true := by decide
theorem good_a : valid [4,5,8,12] [6,7] 10 12 = true := by decide
theorem good_b : valid [4,5,8,12] [6,10] 13 5 = true := by decide
theorem good_c : valid [4,5,8,12] [6,14] 5 9 = true := by decide

end Agent21ThreeUnequal
