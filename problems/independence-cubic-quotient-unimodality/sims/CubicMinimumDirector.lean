import Std

/-! Finite scalar certificate for the M=1 cubic quotient minimum theorem.
The graph-to-FFK, Turan and Brouwer implications are in the accompanying proof;
this file computes the exact colored canonical expansion bounds, not a graph census. -/
namespace CubicMinimumDirector

set_option maxRecDepth 20000
set_option maxHeartbeats 0

def coeff : List Nat -> Nat -> Nat
  | [], 0 => 1
  | [], _+1 => 0
  | _::_, 0 => 1
  | a::as, k+1 => coeff as (k+1) + a * coeff as k

def turan (r n k : Nat) : Nat :=
  coeff ((List.range r).map fun i => n / r + if i < n % r then 1 else 0) k

def largest (m k r : Nat) : Nat :=
  if k == 1 then m else
    (List.range 40).foldl (fun best n => if turan r n k <= m then n else best) 0

def upper (m : Nat) : (k : Nat) -> Nat -> Nat
  | 0, _ => 0
  | k+1, r =>
    if m == 0 then 0 else
      let n := largest m (k+1) r
      turan r n (k+2) + upper (m - turan r n (k+1)) k (r-1)

-- All queried k>=2 canonical expansions have n<40. At k=1, n=m.
theorem cutoff : turan 4 40 2 > 296 /\ turan 4 40 3 > 296 /\
    turan 3 40 2 > 296 := by decide

theorem low_edges : (List.range 96).all (fun e => upper e 2 4 < 256) = true := by decide

theorem ninety_six : upper 96 2 4 = 256 /\ upper 256 3 4 = 256 := by decide

theorem low_triangles : (List.range 255).all (fun i => upper (i+1) 3 4 < i+1) = true := by decide

theorem strict_edges : (List.range 106).all (fun e => upper e 2 4 <= 287) = true := by decide

theorem strict_triangles : (List.range 288).all (fun t => upper t 3 4 <= t) = true := by decide

theorem small_neighborhood : (List.range 28).all (fun e => upper e 2 3 <= e) = true := by decide

theorem eleven_neighborhood : (List.range 41).all (fun e => upper e 2 3 <= e+8) = true := by decide

theorem triangle_tail : (List.range 5).all (fun i => upper (248+i) 3 4 + 8 <= 248+i) = true := by decide

theorem degree_bound_96 : (List.range 11).all (fun i =>
    let d := i+1
    upper (96-d) 2 4 + d*d/3 < 256) = true := by decide

theorem residual_bound : (List.range 4).all (fun i =>
    (List.range 3).all (fun j =>
      let e := 94+i
      let d := 9+j
      upper (e-d) 2 4 + d*d/3 <= 249)) = true := by decide

theorem residual_95 : upper 95 2 4 < 253 := by decide

theorem turan_sizes : turan 4 15 2 = 84 /\ turan 4 16 2 = 96 /\
    turan 4 17 2 = 108 := by decide

def sizes17 := (List.range 18).flatMap fun a => (List.range 18).flatMap fun b =>
  (List.range 18).flatMap fun c =>
    let d := 17-a-b-c
    if 0 < a && a <= b && b <= c && c <= d && a+b+c+d == 17 &&
      coeff [a,b,c,d] 2 >= 106 then [[a,b,c,d]] else []

theorem dense_parts : sizes17 = [[3,4,4,6],[3,4,5,5],[4,4,4,5]] := by decide

theorem part_counts : (sizes17.map fun p => (coeff p 2, coeff p 3, coeff p 4)) =
    [(106,288,288),(107,295,300),(108,304,320)] := by decide

theorem witness : turan 4 16 2 + 10 = 106 /\
    turan 4 16 3 + coeff [4,3,3] 2 = 289 /\
    turan 4 16 4 + coeff [4,3,3] 3 = 292 /\
    106 + (292-289) + 1 = 110 := by decide

theorem witness_root : (1: Int)-110+106-289+292 = 0 /\
    (1: Int)-109-3-292 != 0 /\
    (1: Int)-97+96-256+256 = 0 /\ (1: Int)-96-256 != 0 := by decide

#print axioms cutoff
#print axioms low_edges
#print axioms ninety_six
#print axioms low_triangles
#print axioms strict_edges
#print axioms strict_triangles
#print axioms small_neighborhood
#print axioms eleven_neighborhood
#print axioms triangle_tail
#print axioms degree_bound_96
#print axioms residual_bound
#print axioms residual_95
#print axioms turan_sizes
#print axioms dense_parts
#print axioms part_counts
#print axioms witness
#print axioms witness_root
end CubicMinimumDirector
