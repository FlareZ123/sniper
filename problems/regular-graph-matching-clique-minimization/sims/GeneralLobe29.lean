import Std
namespace GeneralLobe29
-- q^floor(j/2) Z_{K_j}(p/q), using parity-aware vertex deletion.
def cliquePair (p q : Int) : Nat → Int × Int
  | 0 => (1, 1)
  | n+1 => let (a,b) := cliquePair p q n
           (b, (if (n+2)%2 == 0 then q else 1)*b + Int.ofNat (n+1)*p*a)
def clique (p q : Int) (n : Nat) : Int := (cliquePair p q n).1
-- Pascal-free exact binomial product, denominator divides numerator.
def choose (n k : Nat) : Nat :=
  if k > n then 0 else
    ((List.range k).foldl (fun x i => x*(n-i)) 1) /
    ((List.range k).foldl (fun x i => x*(i+1)) 1)
def avoiding (p q : Int) (n t : Nat) : Int :=
  (List.range (t+1)).foldl (fun acc i =>
    acc + (-p)^i * Int.ofNat (choose t i) * clique p q (n-2*i)) 0
-- n=d+1 is even; root has two nonneighbors and d-1 neighbors.
def lobe (p q : Int) (d : Nat) : Int × Int :=
  let n := d+1
  let t := (d-1)/2
  let b := avoiding p q n t
  let a := b + Int.ofNat (d-1)*p*avoiding p q d (t-1)
  (a,b)
-- Threshold and pressure comparisons after clearing all denominators.
def threshold (p q : Int) (d : Nat) : Int :=
  q*clique p q d * clique p q (d-2) - (clique p q (d-1))^2
def gap (p q : Int) (d : Nat) : Int :=
  let (a,b) := lobe p q d
  (clique p q (d+1))^(2*(d+2)) - (q*a^2+p*b^2)^(d+1)
def witness (d : Nat) (p : Int) : Bool :=
  decide (0 < p) && decide (0 < threshold p 20 d) && decide (0 < gap p 20 d)
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem test5 : witness 5 26 = true := by decide +kernel
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem test201 : witness 201 293 = true := by decide +kernel
def cases : List (Nat × Int) := [(5, 26), (7, 31), (9, 36), (11, 41), (13, 46), (15, 50), (17, 54), (19, 58), (21, 62), (23, 65), (25, 69), (27, 72), (29, 76), (31, 79), (33, 83), (35, 86), (37, 89), (39, 93), (41, 96), (43, 99), (45, 102), (47, 105), (49, 108), (51, 111), (53, 114), (55, 117), (57, 120), (59, 123), (61, 125), (63, 128), (65, 131), (67, 134), (69, 137), (71, 139), (73, 142), (75, 145), (77, 147), (79, 150), (81, 153), (83, 155), (85, 158), (87, 161), (89, 163), (91, 166), (93, 168), (95, 171), (97, 173), (99, 176), (101, 179), (103, 181), (105, 184), (107, 186), (109, 188), (111, 191), (113, 193), (115, 196), (117, 198), (119, 201), (121, 203), (123, 205), (125, 208), (127, 210), (129, 213), (131, 215), (133, 217), (135, 220), (137, 222), (139, 224), (141, 227), (143, 229), (145, 231), (147, 234), (149, 236), (151, 238), (153, 240), (155, 243), (157, 245), (159, 247), (161, 250), (163, 252), (165, 254), (167, 256), (169, 259), (171, 261), (173, 263), (175, 265), (177, 267), (179, 270), (181, 272), (183, 274), (185, 276), (187, 278), (189, 281), (191, 283), (193, 285), (195, 287), (197, 289), (199, 291), (201, 293)]
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem allCases : cases.all (fun c => witness c.1 c.2) = true := by decide +kernel
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem allDegrees : cases.map Prod.fst = (List.range 99).map (fun i => 5+2*i) := by decide +kernel
#print axioms allCases
#print axioms allDegrees
#print axioms test5
#print axioms test201
end GeneralLobe29
