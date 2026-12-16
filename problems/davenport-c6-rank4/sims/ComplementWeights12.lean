import Std

namespace ComplementWeights12

abbrev Row := List Nat × List Int × List Nat × List Nat

def rows : List Row := [
  ([4,5,6,8], [-1,0,0,-1], [7,11,12,13,14], [0,1,2]),
  ([4,5,6,8], [0,-1,0,-1], [7,10,12,13,14], [0,2,7]),
  ([4,5,6,8], [0,0,-1,-1], [7,9,12,13,14], [0,1,7]),
  ([4,5,8,10], [-1,0,-1,0], [7,11,12,13,14], [0,1,2]),
  ([4,5,8,10], [-1,0,0,-1], [7,9,12,14,15], [0,1,10]),
  ([4,5,8,10], [0,-1,-1,0], [6,11,12,13,15], [0,2,5]),
  ([4,5,8,10], [0,-1,0,-1], [6,9,13,14,15], [0,5,10]),
  ([4,5,8,12], [-1,-1,0,1], [6,10,11,13], [0,2,8,10]),
  ([4,5,8,12], [0,-1,-1,1], [6,11,13,15], [0,2,5]),
  ([4,5,8,12], [0,-1,1,-1], [6,9,11,15], [0,2,13])]

def hit (w t : Nat) : Bool :=
  ((List.range 4).countP (fun j => w.testBit j && t.testBit j)) % 2 == 1

def shift (E : List Nat) (d : List Int) (Q : List Nat) (t : Nat) : Int :=
  if E.contains t then d[E.idxOf t]! else if Q.contains t then 1 else 0

def gap (E : List Nat) (d : List Int) (Q : List Nat) (w : Nat) : Int :=
  ((List.range 12).map (fun i =>
    if hit w (i+4) then 1-2*shift E d Q (i+4) else 0)).sum

def flipSum (E : List Nat) (d : List Int) (w : Nat) : Int :=
  ((E.zip d).map (fun (t,k) => if hit w t then 1-k else k)).sum

def valid (r : Row) : Bool :=
  let (E,d,Q,Z) := r
  d.sum + Int.ofNat Q.length == 3 &&
  (List.range 16).all (fun w => gap E d Q w >= 0) &&
  (List.range 16).filter (fun w => gap E d Q w == 0) == Z &&
  Z.all (fun w => flipSum E d w <= -1) &&
  d.count (-1) == 2 && d.all (fun x => x == -1 || x == 0 || x == 1)

theorem ten_profiles : rows.all valid = true := by decide

theorem marked_cap (p m d s : Int) (hm : m = p+1)
    (hd : d >= 2) (hs : s <= -1) : m+s-d < p-1 := by omega

#print axioms ten_profiles
#print axioms marked_cap

end ComplementWeights12
