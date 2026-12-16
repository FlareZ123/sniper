import Std

namespace Agent21WeightedParity

def parity (x : Nat) : Nat := (List.range 4).foldl (fun r i => r + ((x / 2^i) % 2)) 0 % 2

def dot (a b : Nat) : Nat := parity (a &&& b)

def gap (E Q : List Nat) (w : Nat) : Int :=
  ((List.range 12).map (fun i => i + 4)).foldl
    (fun s t => if E.contains t then s else
      s + (Int.ofNat (dot w t)) * (if Q.contains t then -1 else 1)) 0

def dist (E : List Nat) (s w : Nat) : Nat :=
  (E.zipIdx).foldl (fun r p => r + if (s / 2^p.2) % 2 == dot w p.1 then 0 else 1) 0

def valid (E Q : List Nat) (s g : Nat) : Bool :=
  (1 + parity s) % 2 == g % 2 &&
  (List.range 16).all (fun w =>
    let G := gap E Q w
    G >= 0 && (Int.ofNat (dist E s w)) + 3*G >= (6 : Int)-Int.ofNat g)

theorem three_one : valid [4,5,6,8] [7,15] 15 3 = true := by decide
theorem skew : valid [4,5,8,10] [11,15] 13 4 = true := by decide
theorem good_cross : valid [4,5,8,12] [13,15] 14 4 = true := by decide
theorem bad_cross : valid [4,5,8,14] [6,7] 15 3 = true := by decide

end Agent21WeightedParity
