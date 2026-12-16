import Std

/-! Independent finite check of the integer subhistogram packing weights.
The mathematical disjointness argument is in the accompanying note. -/

def compositions : Nat → Nat → List (List Nat)
  | n, 0 => if n == 0 then [[]] else []
  | n, k+1 => (List.range (n+1)).flatMap fun x =>
      (compositions (n-x) k).map (fun h => x :: h)

def shape (h : List Nat) : List Nat := h.mergeSort (· ≤ ·)
def dominated (u h : List Nat) : Bool :=
  (u.zip h).all (fun (x,y) => x ≤ y)

def weight (ws : List (List Nat × Nat)) (u : List Nat) : Nat :=
  (ws.find? fun p => p.1 == shape u).map Prod.snd |>.getD 0

def verify (n D expected : Nat) (ws : List (List Nat × Nat)) : Bool :=
  let sub := compositions (n/2+1) 5
  let weighted := (sub.map fun u => (u,weight ws u)).filter (fun p => p.2 > 0)
  let hs := (compositions n 5).filter (fun h => h == shape h)
  let total := (weighted.map Prod.snd).sum
  total == expected && total < n*D && hs.all (fun h =>
    D ≤ ((weighted.filter (fun p => dominated p.1 h)).map Prod.snd).sum)

def weights17 : List (List Nat × Nat) :=
  [([0,0,0,0,9], 50),
   ([0,0,0,1,8], 3),
   ([0,0,0,2,7], 3),
   ([0,0,0,3,6], 5),
   ([0,0,0,4,5], 10),
   ([0,0,1,1,7], 1),
   ([0,0,3,3,3], 2),
   ([0,1,2,2,4], 1),
   ([0,2,2,2,3], 1),
   ([1,1,1,2,4], 1),
   ([1,1,1,3,3], 1)]

example : verify 17 50 830 weights17 = true := by native_decide

def weights19 : List (List Nat × Nat) :=
  [([0,0,0,0,10], 20),
   ([0,0,0,1,9], 1),
   ([0,0,0,2,8], 2),
   ([0,0,0,3,7], 2),
   ([0,0,0,4,6], 2),
   ([0,0,0,5,5], 4),
   ([0,1,1,4,4], 1),
   ([0,2,2,3,3], 1),
   ([1,1,1,1,6], 2)]

example : verify 19 20 350 weights19 = true := by native_decide

def weights21 : List (List Nat × Nat) :=
  [([0,0,0,0,11], 20),
   ([0,0,0,1,10], 1),
   ([0,0,0,2,9], 1),
   ([0,0,0,3,8], 2),
   ([0,0,0,4,7], 2),
   ([0,0,0,5,6], 3),
   ([0,0,1,5,5], 1),
   ([0,2,2,2,5], 1),
   ([0,2,3,3,3], 1),
   ([1,1,1,4,4], 1)]

example : verify 21 20 360 weights21 = true := by native_decide

def weights23 : List (List Nat × Nat) :=
  [([0,0,0,0,12], 20),
   ([0,0,0,1,11], 1),
   ([0,0,0,2,10], 1),
   ([0,0,0,3,9], 1),
   ([0,0,0,4,8], 2),
   ([0,0,0,5,7], 3),
   ([0,0,0,6,6], 4),
   ([0,0,4,4,4], 1),
   ([0,2,2,2,6], 1),
   ([0,3,3,3,3], 2),
   ([1,1,1,4,5], 1)]

example : verify 23 20 360 weights23 = true := by native_decide

def weights25 : List (List Nat × Nat) :=
  [([0,0,0,0,13], 20),
   ([0,0,0,1,12], 1),
   ([0,0,0,2,11], 1),
   ([0,0,0,3,10], 1),
   ([0,0,0,4,9], 1),
   ([0,0,0,5,8], 3),
   ([0,0,0,6,7], 2),
   ([0,0,1,6,6], 1),
   ([0,2,2,2,7], 1),
   ([0,3,3,3,4], 1),
   ([1,1,1,5,5], 1),
   ([1,3,3,3,3], 2)]

example : verify 25 20 370 weights25 = true := by native_decide

