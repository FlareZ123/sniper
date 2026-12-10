import Std

/-! Finite signed-row arithmetic for the large parallel-class mass-204 proof.
The Python program performs the exhaustive polynomial census. This file
checks the sixteen exceptional rows, high-moment orbit separation, and the
last empty-plane obstruction with kernel reduction. -/
namespace LargeParallel31
set_option maxRecDepth 100000
set_option maxHeartbeats 0

abbrev Row := List Nat × List Nat × List (Nat × Nat)
abbrev Point := Nat × Nat × Nat -- (s,z,signed coefficient mod 17)

def rows : List Row := [
  ([0, 0, 13, 4, 15, 2, 7, 9, 1], [4, 4, 4], [(8,13), (2,2), (8,13)]),
  ([0, 0, 13, 5, 1, 1, 2, 2, 0, 1], [0, 10, 3], [(3,14), (3,15), (9,10)]),
  ([0, 0, 9, 9, 16, 3, 9, 11, 1, 1], [4, 14, 7], [(5,16), (0,5), (1,5)]),
  ([0, 0, 5, 13, 14, 5, 16, 3, 2, 1], [8, 1, 11], [(12,13), (2,7), (1,9)]),
  ([0, 0, 1, 0, 12, 7, 6, 12, 3, 1], [12, 5, 15], [(4,8), (4,9), (0,14)]),
  ([0, 0, 14, 4, 10, 9, 13, 4, 4, 1], [16, 9, 2], [(4,12), (6,11), (8,10)]),
  ([0, 0, 6, 12, 6, 13, 10, 5, 6, 1], [7, 0, 10], [(11,13), (10,15), (2,7)]),
  ([0, 0, 2, 16, 4, 15, 0, 14, 7, 1], [11, 4, 14], [(2,9), (0,12), (15,15)]),
  ([0, 0, 15, 3, 2, 0, 7, 6, 8, 1], [15, 8, 1], [(5,10), (2,14), (6,11)]),
  ([0, 0, 11, 7, 0, 2, 14, 15, 9, 1], [2, 12, 5], [(1,1), (4,16), (7,14)]),
  ([0, 0, 7, 11, 15, 4, 4, 7, 10, 1], [6, 16, 9], [(9,14), (1,6), (3,5)]),
  ([0, 0, 16, 2, 11, 8, 1, 8, 12, 1], [14, 7, 0], [(6,8), (5,10), (4,12)]),
  ([0, 0, 12, 6, 9, 10, 8, 0, 13, 1], [1, 11, 4], [(2,16), (7,12), (8,12)]),
  ([0, 0, 8, 10, 7, 12, 15, 9, 14, 1], [5, 15, 8], [(7,15), (9,14), (3,4)]),
  ([0, 0, 4, 14, 5, 14, 5, 1, 15, 1], [9, 2, 12], [(11,15), (11,16), (0,11)]),
  ([0, 0, 0, 1, 3, 16, 12, 10, 16, 1], [13, 6, 16], [(6,7), (1,13), (2,13)])]

def ev (p : List Nat) (s : Nat) : Nat :=
  p.foldr (fun a z => (a+s*z)%17) 0

def signedRow (r : Row) : List Point :=
  let (p,H,AB) := r
  let shift := fun s z => (z+17*32-H[0]!-((H[1]!+17-H[0]!)%17)*s)%17
  let clean := (List.range 14).map (fun i => (i+2,shift (i+3) (ev p (i+3)),1))
  let exceptional := (List.range 3).flatMap (fun i =>
    let (a,b) := AB[i]!
    [((i+16)%17,shift i a,1),((i+16)%17,shift i b,1),((i+16)%17,shift i H[i]!,16)])
  clean ++ exceptional

def mom (pts : List Point) (j k : Nat) : Nat :=
  pts.foldl (fun acc (s,z,c) => (acc+c*(z^j%17)*(s^k%17))%17) 0

def rowOK (r : Row) : Bool :=
  let (_,H,AB) := r
  (H[0]!+H[2]!)%17 == 2*H[1]!%17 &&
  (List.range 3).all (fun i => let (a,b):=AB[i]!; H[i]! != a && H[i]! != b) &&
  (List.range 8).all (fun j => (List.range (8-j)).all (fun k => mom (signedRow r) j k == 0))

def high (r : Row) (offset : Nat) : List Nat :=
  (List.range 7).map (fun i => (17-mom (signedRow r) (i+1) (7-i+offset))%17)

def choose : Nat → Nat → Nat
  | _, 0 => 1
  | 0, _+1 => 0
  | n+1, k+1 => choose n k + choose n (k+1)

def center (q : List Nat) : List Nat :=
  let a := (17-(9*q[1]!)%17)%17
  (List.range 7).map (fun i =>
    ((List.range (i+1)).foldl (fun v j => (v+choose (i+1) (j+1)*a^(i-j)*q[j]!)%17) 0))

def scale (q : List Nat) (k : Nat) : List Nat :=
  (List.range 7).map (fun i => q[i]!*k^i%17)

def sameOrbit (q r : List Nat) : Bool :=
  (List.range 16).any (fun k => scale q (k+1) == r)

def qOrd : List Nat := [1,0,1,0,1,0,1]

def high9 : List (Nat × List Nat) :=
  (rows.filter (fun r => r.1.length == 10)).map (fun r => (r.1[8]!,center (high r 0)))

def absShift (t : Nat) : Nat := min ((t+9)%17) ((25-t)%17)
-- t and 16-t are the paired high-vector profiles, t=8 is fixed.

def orbitOK : Bool :=
  high9.all (fun (t,q) => q[2]! != 0 && sameOrbit q qOrd == (t==8) &&
    high9.all (fun (u,r) => sameOrbit q r == (t==u || t+u==16) &&
      (!(t==u || t+u==16) || q[2]! == r[2]!)))

theorem signed_rows : rows.all rowOK = true := by decide

theorem high_eight : high rows[0]! 0 = [0,15,0,13,0,9,0] := by decide

theorem high_orbit_partition : orbitOK = true := by decide

theorem symmetric_high : high rows[8]! 0 = [1,16,1,16,1,16,1] ∧
  center (high rows[8]! 0) = [1,0,13,0,16,0,4] ∧ high rows[8]! 1 = [0,0,0,0,0,0,0] := by decide

def mixed : List (Nat × Nat) :=
  (List.range 5).flatMap (fun n =>
    let N := n+5; let m := 9-N
    ((List.range (m+1)).filter (fun pos => (N+8*(2*pos+17-m))%17 == 0)).map (fun pos => (N,pos)))

theorem mixed_pattern : mixed = [(8,0)] := by decide
theorem odd_signs : ∀ i : Fin 10, (9+34-2*i.val)%17 != 0 := by decide

theorem empty_plane :
  ((signedRow rows[8]!).filter (fun p => p.2.2 == 1)).all (fun (s,z,_) => (s+z)%17 != 3) = true ∧
  (List.range 17).all (fun s => (s+17*32-(9*s)%17-(8*(s^9%17))%17)%17 != 3) = true := by decide

#print axioms signed_rows
#print axioms high_eight
#print axioms high_orbit_partition
#print axioms symmetric_high
#print axioms mixed_pattern
#print axioms odd_signs
#print axioms empty_plane
end LargeParallel31
