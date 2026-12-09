import Std

namespace SmallCentralCertificatesAgent19

-- A certificate uses all indexed labels of a cyclic direct factor of size d.
-- w records two disjoint unions of entire occupied fibres.  lam is an
-- integer row combination, modulo the order K of the complementary factor.
structure Cert where
  r : Nat
  n : List Nat
  w : List Int
  lam : List Int

def row (d : Nat) (f : Nat → Nat) : List Nat := (List.range d).map f

def update (r d x : Nat) (F : List (List Nat)) : List (List Nat) :=
  (List.range (r+1)).map fun k =>
    if k==0 then F[0]!
    else row d fun y => F[k]![y]! + F[k-1]![(y+d-x)%d]!

def full (r : Nat) (n : List Nat) : List (List Nat) :=
  let d := n.length
  let init := (List.range (r+1)).map fun k => row d fun y => if k==0 && y==0 then 1 else 0
  let roots := n.zipIdx.flatMap fun (c,x) => List.replicate c x
  roots.foldl (fun F x => update r d x F) init

-- Deletion divides the indexed generating product by (1+z X^x).
def through (r d x : Nat) (F : List (List Nat)) : List Nat :=
  let E := (List.range (r-1)).foldl (fun E j => row d fun y => F[j+1]![y]! - E[(y+d-x)%d]!) F[0]!
  row d fun y => E[(y+d-x)%d]!

def choose (n k : Nat) : Nat := (List.range k).foldl (fun a i => a*(n-i)/(i+1)) 1

def check (c : Cert) : Bool :=
  let r := c.r
  let n := c.n
  let w := c.w
  let d := n.length
  let N := choose (c.n.sum) r
  let K := N/d
  let F := full r c.n
  let pos := (List.range d).foldl (fun a i => a + if w[i]! == (1:Int) then n[i]! else 0) 0
  let neg := (List.range d).foldl (fun a i => a + if w[i]! == (-1:Int) then n[i]! else 0) 0
  let weighted := (List.range d).foldl (fun a i => a + w[i]! * Int.ofNat (n[i]!*i)) (0:Int)
  c.n.sum==2*r && N%d==0 && K>0 && w.length==d && c.lam.length==d-1 &&
  (List.range d).all (fun i => (w[i]! == (0:Int) || w[i]! == (1:Int) || w[i]! == (-1:Int)) && (n[i]!>0 || w[i]! == (0:Int))) &&
  pos>0 && pos==neg && pos<=r && weighted % Int.ofNat d==0 &&
  (List.range d).all (fun y => F[r]![y]! == K) &&
  (List.range d).all (fun x =>
    if n[x]! == 0 then true else
      let D := through r d x F
      let s := (List.range (d-1)).foldl (fun a j => a + c.lam[j]! * (Int.ofNat D[j+1]! - Int.ofNat D[0]!)) (0:Int)
      (s-w[x]!) % Int.ofNat K == 0)

def cert0 : Cert := { r := 4, n := [1, 1, 1, 1, 1, 1, 2], w := [-1, -1, 1, -1, 1, 1, 0], lam := [9, 9, 1, 0, 0, 0] }
def cert1 : Cert := { r := 5, n := [0, 0, 0, 0, 1, 0, 1, 1, 1, 0, 1, 0, 0, 0, 1, 0, 1, 0, 0, 0, 0, 2, 0, 0, 0, 0, 1, 0], w := [0, 0, 0, 0, 1, 0, -1, 0, -1, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0], lam := [6, 7, 1, 3, 8, 1, 3, 0, 0, 4, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0] }
def cert2 : Cert := { r := 5, n := [0, 0, 0, 0, 1, 0, 1, 2, 1, 0, 1, 0, 0, 0, 1, 0, 1, 0, 0, 0, 0, 1, 0, 0, 0, 0, 1, 0], w := [0, 0, 0, 0, 0, 0, 1, -1, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0], lam := [5, 0, 3, 6, 0, 0, 0, 7, 7, 0, 2, 0, 2, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0] }
def cert3 : Cert := { r := 5, n := [0, 0, 1, 0, 0, 0, 0, 1, 0, 0, 0, 0, 1, 0, 1, 0, 0, 0, 1, 0, 1, 2, 1, 0, 1, 0, 0, 0], w := [0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 0, -1, 0, 0, 0, -1, 0, 1, 0, 0, 0, 0, 0, 0, 0], lam := [4, 1, 8, 7, 2, 8, 4, 0, 0, 3, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0] }
def cert4 : Cert := { r := 5, n := [0, 0, 1, 0, 0, 0, 0, 1, 1, 0, 0, 0, 1, 0, 1, 0, 1, 1, 0, 0, 1, 0, 0, 0, 0, 1, 1, 0], w := [0, 0, 1, 0, 0, 0, 0, -1, 0, 0, 0, 0, -1, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0], lam := [3, 4, 5, 3, 0, 0, 0, 4, 0, 5, 5, 5, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0] }
def cert5 : Cert := { r := 5, n := [0, 0, 1, 0, 0, 0, 0, 2, 0, 0, 0, 0, 1, 0, 1, 0, 0, 0, 1, 0, 1, 1, 1, 0, 1, 0, 0, 0], w := [0, 0, 1, 0, 0, 0, 0, -1, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0], lam := [5, 4, 7, 2, 0, 0, 0, 0, 1, 7, 6, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0] }
def cert6 : Cert := { r := 5, n := [0, 0, 1, 0, 1, 1, 1, 0, 1, 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 1, 0, 0, 0, 0, 1, 1, 1, 0], w := [0, 0, 1, 0, -1, 0, -1, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0], lam := [8, 7, 4, 4, 5, 2, 0, 8, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0] }
def cert7 : Cert := { r := 5, n := [0, 0, 1, 0, 1, 1, 1, 0, 1, 0, 0, 0, 1, 0, 1, 0, 0, 0, 0, 1, 0, 0, 0, 0, 1, 1, 0, 0], w := [0, 0, 1, 0, -1, 0, -1, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0], lam := [4, 6, 7, 2, 0, 0, 0, 2, 6, 5, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0] }
def cert8 : Cert := { r := 5, n := [0, 0, 1, 0, 1, 1, 1, 0, 1, 0, 0, 1, 0, 0, 1, 0, 0, 0, 0, 1, 0, 0, 0, 0, 1, 0, 1, 0], w := [0, 0, 1, 0, -1, 0, -1, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0], lam := [3, 4, 6, 5, 0, 0, 0, 3, 8, 2, 1, 2, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0] }
def cert9 : Cert := { r := 5, n := [0, 0, 1, 0, 1, 1, 1, 0, 1, 0, 0, 1, 1, 0, 1, 0, 0, 0, 0, 1, 0, 0, 0, 0, 1, 0, 0, 0], w := [0, 0, 1, 0, -1, 0, -1, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0], lam := [7, 6, 7, 7, 8, 3, 5, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0] }
def cert10 : Cert := { r := 5, n := [0, 0, 1, 1, 0, 0, 0, 0, 1, 0, 0, 1, 1, 0, 1, 0, 1, 0, 0, 0, 1, 1, 0, 0, 0, 0, 1, 0], w := [0, 0, 1, -1, 0, 0, 0, 0, 0, 0, 0, -1, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0], lam := [8, 4, 1, 8, 5, 3, 8, 8, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0] }
def cert11 : Cert := { r := 5, n := [1, 0, 0, 0, 0, 1, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 1, 0, 1, 1, 1, 0, 1, 0, 0, 1, 1, 0], w := [-1, 0, 0, 0, 0, 1, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, -1, 0, -1, 1, 0, 0, 0, 0, 0, 0, 0, 0], lam := [5, 7, 6, 6, 3, 3, 5, 1, 8, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0] }
def cert12 : Cert := { r := 5, n := [1, 0, 0, 0, 0, 1, 0, 0, 0, 0, 1, 0, 1, 0, 0, 0, 1, 0, 1, 1, 1, 0, 1, 0, 0, 1, 0, 0], w := [0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 0, -1, 0, 0, 0, -1, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0], lam := [0, 8, 5, 1, 0, 0, 0, 6, 7, 0, 6, 8, 0, 4, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0] }
def cert13 : Cert := { r := 5, n := [1, 0, 0, 0, 0, 1, 0, 0, 0, 0, 1, 1, 0, 0, 0, 0, 1, 0, 1, 1, 1, 0, 1, 0, 0, 0, 1, 0], w := [1, 0, 0, 0, 0, -1, 0, 0, 0, 0, 0, -1, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0], lam := [5, 4, 3, 5, 0, 0, 0, 0, 3, 5, 8, 5, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0] }
def cert14 : Cert := { r := 5, n := [1, 0, 0, 0, 0, 1, 0, 0, 0, 0, 1, 1, 1, 0, 0, 0, 1, 0, 1, 1, 1, 0, 1, 0, 0, 0, 0, 0], w := [1, 0, 0, 0, 0, -1, 0, 0, 0, 0, 0, -1, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0], lam := [0, 8, 5, 7, 6, 3, 0, 2, 5, 0, 3, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0] }
def cert15 : Cert := { r := 5, n := [1, 0, 0, 0, 1, 0, 1, 1, 1, 0, 1, 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 2, 0, 0, 0, 0, 1, 0], w := [1, 0, 0, 0, -1, 0, -1, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0], lam := [6, 3, 1, 5, 0, 0, 0, 7, 6, 0, 5, 7, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0] }
def cert16 : Cert := { r := 5, n := [1, 0, 0, 0, 1, 0, 1, 2, 1, 0, 1, 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 1, 0, 0, 0, 0, 1, 0], w := [0, 0, 0, 0, 0, 0, 1, -1, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0], lam := [2, 1, 6, 8, 1, 3, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0] }
def cert17 : Cert := { r := 5, n := [1, 0, 1, 0, 0, 0, 0, 1, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 1, 0, 1, 2, 1, 0, 1, 0, 0, 0], w := [-1, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0], lam := [1, 1, 0, 1, 0, 0, 0, 3, 8, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0] }
def cert18 : Cert := { r := 5, n := [1, 0, 1, 0, 0, 0, 0, 2, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 1, 0, 1, 1, 1, 0, 1, 0, 0, 0], w := [0, 0, 1, 0, 0, 0, 0, -1, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0], lam := [8, 1, 3, 6, 8, 7, 8, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0] }
def cert19 : Cert := { r := 5, n := [1, 0, 1, 0, 0, 0, 1, 1, 0, 0, 0, 0, 1, 0, 0, 0, 1, 1, 0, 0, 0, 0, 1, 0, 0, 1, 1, 0], w := [0, 0, 1, 0, 0, 0, -1, 0, 0, 0, 0, 0, -1, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0], lam := [3, 4, 4, 0, 4, 7, 5, 6, 2, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0] }
def cert20 : Cert := { r := 5, n := [1, 0, 1, 1, 0, 0, 1, 0, 0, 0, 0, 1, 1, 0, 0, 0, 1, 0, 0, 0, 0, 1, 1, 0, 0, 0, 1, 0], w := [0, 0, 1, -1, 0, 0, 0, 0, 0, 0, 0, -1, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0], lam := [3, 2, 8, 0, 0, 0, 0, 4, 6, 3, 5, 5, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0] }
def cert21 : Cert := { r := 8, n := [1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 4], w := [0, 0, -1, 1, 1, -1, 1, -1, -1, 1, 0, 0, 0], lam := [343, 876, 685, 952, 952, 0, 0, 0, 0, 0, 914, 0] }
def cert22 : Cert := { r := 8, n := [1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 2, 3], w := [0, 1, -1, 1, -1, 0, -1, 1, -1, 1, 0, 0, 0], lam := [457, 609, 761, 210, 286, 0, 0, 0, 0, 838, 495, 0] }
def cert23 : Cert := { r := 8, n := [1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 2, 2, 2], w := [0, -1, -1, 0, -1, 1, 0, 1, 1, 0, 0, 0, 0], lam := [247, 248, 743, 742, 0, 0, 0, 495, 495, 0, 0, 0] }
def cert24 : Cert := { r := 8, n := [1, 1, 1, 1, 1, 1, 1, 1, 1, 2, 1, 2, 2], w := [1, 0, -1, 0, 0, -1, 0, 1, 0, 0, 0, 0, 0], lam := [762, 381, 456, 0, 0, 0, 457, 76, 686, 0, 0, 0] }
def cert25 : Cert := { r := 8, n := [1, 1, 1, 1, 1, 1, 1, 1, 2, 1, 1, 2, 2], w := [1, 0, -1, 0, 0, -1, 0, 1, 0, 0, 0, 0, 0], lam := [305, 933, 172, 0, 0, 609, 76, 533, 495, 0, 0, 0] }
def cert26 : Cert := { r := 9, n := [1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 2], w := [0, 0, 0, 0, -1, 1, 1, -1, 1, -1, -1, 1, 0, 0, 0, 0, 0], lam := [0, 2859, 1, 1, 2859, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0] }
def cert27 : Cert := { r := 11, n := [1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 4], w := [0, -1, 0, 0, -1, -1, -1, -1, 1, -1, 1, 1, 1, 1, 0, 0, 1, 0, 0], lam := [20162, 32943, 14616, 30407, 541, 23357, 12556, 10682, 0, 0, 0, 0, 0, 0, 0, 0, 35504, 0] }
def cert28 : Cert := { r := 11, n := [1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 2, 2, 2], w := [0, 0, 0, 0, -1, 1, 1, -1, 1, -1, -1, 1, 0, 0, 0, 0, 0, 0, 0], lam := [20110, 12375, 21660, 30940, 23204, 17791, 22432, 0, 0, 0, 0, 0, 0, 35580, 27846, 0, 0, 0] }
set_option maxHeartbeats 10000000 in
set_option maxRecDepth 100000 in
theorem checked0 : check cert0 = true := by decide
set_option maxHeartbeats 10000000 in
set_option maxRecDepth 100000 in
theorem checked1 : check cert1 = true := by decide
set_option maxHeartbeats 10000000 in
set_option maxRecDepth 100000 in
theorem checked2 : check cert2 = true := by decide
set_option maxHeartbeats 10000000 in
set_option maxRecDepth 100000 in
theorem checked3 : check cert3 = true := by decide
set_option maxHeartbeats 10000000 in
set_option maxRecDepth 100000 in
theorem checked4 : check cert4 = true := by decide
set_option maxHeartbeats 10000000 in
set_option maxRecDepth 100000 in
theorem checked5 : check cert5 = true := by decide
set_option maxHeartbeats 10000000 in
set_option maxRecDepth 100000 in
theorem checked6 : check cert6 = true := by decide
set_option maxHeartbeats 10000000 in
set_option maxRecDepth 100000 in
theorem checked7 : check cert7 = true := by decide
set_option maxHeartbeats 10000000 in
set_option maxRecDepth 100000 in
theorem checked8 : check cert8 = true := by decide
set_option maxHeartbeats 10000000 in
set_option maxRecDepth 100000 in
theorem checked9 : check cert9 = true := by decide
set_option maxHeartbeats 10000000 in
set_option maxRecDepth 100000 in
theorem checked10 : check cert10 = true := by decide
set_option maxHeartbeats 10000000 in
set_option maxRecDepth 100000 in
theorem checked11 : check cert11 = true := by decide
set_option maxHeartbeats 10000000 in
set_option maxRecDepth 100000 in
theorem checked12 : check cert12 = true := by decide
set_option maxHeartbeats 10000000 in
set_option maxRecDepth 100000 in
theorem checked13 : check cert13 = true := by decide
set_option maxHeartbeats 10000000 in
set_option maxRecDepth 100000 in
theorem checked14 : check cert14 = true := by decide
set_option maxHeartbeats 10000000 in
set_option maxRecDepth 100000 in
theorem checked15 : check cert15 = true := by decide
set_option maxHeartbeats 10000000 in
set_option maxRecDepth 100000 in
theorem checked16 : check cert16 = true := by decide
set_option maxHeartbeats 10000000 in
set_option maxRecDepth 100000 in
theorem checked17 : check cert17 = true := by decide
set_option maxHeartbeats 10000000 in
set_option maxRecDepth 100000 in
theorem checked18 : check cert18 = true := by decide
set_option maxHeartbeats 10000000 in
set_option maxRecDepth 100000 in
theorem checked19 : check cert19 = true := by decide
set_option maxHeartbeats 10000000 in
set_option maxRecDepth 100000 in
theorem checked20 : check cert20 = true := by decide
set_option maxHeartbeats 10000000 in
set_option maxRecDepth 100000 in
theorem checked21 : check cert21 = true := by decide
set_option maxHeartbeats 10000000 in
set_option maxRecDepth 100000 in
theorem checked22 : check cert22 = true := by decide
set_option maxHeartbeats 10000000 in
set_option maxRecDepth 100000 in
theorem checked23 : check cert23 = true := by decide
set_option maxHeartbeats 10000000 in
set_option maxRecDepth 100000 in
theorem checked24 : check cert24 = true := by decide
set_option maxHeartbeats 10000000 in
set_option maxRecDepth 100000 in
theorem checked25 : check cert25 = true := by decide
set_option maxHeartbeats 10000000 in
set_option maxRecDepth 100000 in
theorem checked26 : check cert26 = true := by decide
set_option maxHeartbeats 10000000 in
set_option maxRecDepth 100000 in
theorem checked27 : check cert27 = true := by decide
set_option maxHeartbeats 10000000 in
set_option maxRecDepth 100000 in
theorem checked28 : check cert28 = true := by decide

#print axioms checked0
#print axioms checked28
end SmallCentralCertificatesAgent19
