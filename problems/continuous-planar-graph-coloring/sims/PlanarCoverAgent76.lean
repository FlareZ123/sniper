import Std

/- All distances in the finite certificates are scaled by eight; the radius
   is four. A point (u,v,t) is t units from u on uv; u=v,t=0 denotes a
   vertex. Graph distances are obtained by Floyd-Warshall, with a sentinel
   larger than any finite distance needed in these graphs. -/
namespace Agent76
abbrev Edge := Nat × Nat
abbrev Pt := Nat × Nat × Nat
abbrev Ball := Nat × Pt

def ed (es : List Edge) (u v : Nat) : Bool :=
  es.contains (u,v) || es.contains (v,u)

def graphDist (n : Nat) (es : List Edge) (u v : Nat) : Nat :=
  let init : Nat → Nat → Nat := fun i j =>
    if i = j then 0 else if ed es i j then 8 else 8*(n+1)
  let d := (List.range n).foldl (fun (d : Nat → Nat → Nat) k =>
    fun i j => min (d i j) (d i k + d k j)) init
  d u v

def ends (p : Pt) : List (Nat × Nat) :=
  if p.1 = p.2.1 then [(p.1,0)]
  else [(p.1,p.2.2),(p.2.1,8-p.2.2)]

def absDiff (a b : Nat) := (a-b)+(b-a)

def dist (n : Nat) (es : List Edge) (p q : Pt) : Nat :=
  let direct := if p.1 = q.1 && p.2.1 = q.2.1 then absDiff p.2.2 q.2.2
    else if p.1 = q.2.1 && p.2.1 = q.1 then absDiff p.2.2 (8-q.2.2)
    else 8*(n+1)
  (ends p).foldl (fun d (u,a) =>
    (ends q).foldl (fun d (v,b) => min d (a+graphDist n es u v+b)) d) direct

def points (n : Nat) (es : List Edge) : List Pt :=
  (List.range n).map (fun v => (v,v,0)) ++
  es.flatMap (fun (u,v) => (List.range 9).map (fun t => (u,v,t)))

def valid (n c : Nat) (es : List Edge) (bs : List Ball) : Bool :=
  bs.all (fun (i,p) => i < c && p.1 < n && p.2.1 < n &&
    (if p.1 = p.2.1 then p.2.2 = 0 else ed es p.1 p.2.1 && 0 < p.2.2 && p.2.2 < 8)) &&
  ((bs.zipIdx).all (fun (b,i) => (bs.drop (i+1)).all (fun q =>
    b.1 != q.1 || 8 < dist n es b.2 q.2))) &&
  (points n es).all (fun p => bs.any (fun b => dist n es p b.2 <= 4))

def bipyramid : List Edge := [(0,1),(0,2),(1,2),(0,3),(1,3),(2,3),(0,4),(1,4),(2,4)]
def bipyramidBalls : List Ball := [(0,(0,0,0)),(1,(1,1,0)),(2,(2,2,0)),
  (1,(3,0,2)),(2,(3,1,2)),(0,(3,2,2)),
  (1,(4,0,2)),(2,(4,1,2)),(0,(4,2,2))]

def tri : List Edge := [(0,1),(0,2),(1,2)]
def triBalls : List Ball := [(0,(0,1,4)),(1,(0,2,2)),(1,(1,2,2)),(0,(2,2,0))]
def diamond : List Edge := [(0,1),(0,2),(1,2),(0,3),(1,3)]
def diamondBalls : List Ball := [(0,(0,2,4)),(0,(1,2,2)),(0,(3,0,2)),
  (1,(1,3,4)),(1,(0,1,2)),(1,(2,1,2))]
def k4 : List Edge := diamond ++ [(2,3)]
def k4Balls : List Ball := [(0,(0,2,4)),(1,(1,3,4)),
  (1,(0,1,2)),(0,(1,2,2)),(1,(2,3,2)),(0,(3,0,2))]

set_option maxRecDepth 10000 in
set_option maxHeartbeats 0 in
theorem bipyramid_certificate : valid 5 3 bipyramid bipyramidBalls = true := by decide
set_option maxHeartbeats 0 in
theorem triangle_certificate : valid 3 2 tri triBalls = true := by decide
set_option maxHeartbeats 0 in
theorem isolate_certificate : valid 4 2 tri (triBalls ++ [(0,(3,3,0))]) = true := by decide
set_option maxHeartbeats 0 in
theorem pendant_certificate : valid 4 2 (tri ++ [(2,3)]) (triBalls ++ [(1,(3,3,0))]) = true := by decide
set_option maxHeartbeats 0 in
theorem diamond_certificate : valid 4 2 diamond diamondBalls = true := by decide
set_option maxHeartbeats 0 in
theorem k4_certificate : valid 4 2 k4 k4Balls = true := by decide

/- The counting obstruction, from the independently established forest
   and Euler inequalities. Int avoids truncated subtraction. -/
theorem planar_count_obstruction (n a e : Int)
    (hn : 5 ≤ n) (ha : 0 ≤ a) (hlt : a < n)
    (hc : 3*n-6-e ≤ 2*(n-1)-a)
    (he : if 3 ≤ a then e ≤ 2*a-4 else e ≤ a) : False := by
  split at he <;> omega

/- The all-order metric inequalities in the ordered construction. -/
def R (n : Nat) : Nat := 2*(n+1)
def off (n v : Nat) (marked : Bool) : Nat := if marked then 1 else n+1-v

theorem offset_bounds (n v : Nat) (hv : v < n) (b : Bool) :
    1 ≤ off n v b ∧ off n v b < R n := by
  cases b <;> simp [off,R] <;> omega

theorem offset_increase (n u v : Nat) (h : u < v) (hv : v < n) (b : Bool) :
    off n v b < off n u false := by
  cases b <;> simp [off] <;> omega

theorem same_far_separation (n t s : Nat) (ht : t < R n) (hs : s < R n) :
    2*R n < (2*R n-t)+(2*R n-s) := by omega

theorem consecutive_separation (n t s : Nat) (ht : t < R n) (h : t < s) :
    2*R n < 2*R n-t+s := by omega

theorem distinct_endpoint_separation (n t s : Nat) (ht : 0 < t) (hs : 0 < s) :
    2*R n < t+2*R n+s := by omega

theorem whole_edge (n t d x : Nat) (ht : 1 ≤ t) (hd : d ≤ 1) (hx : x ≤ 2*R n) :
    x ≤ R n+t ∨ 2*R n-x+d ≤ R n := by
  have hr : 1 ≤ R n := by simp [R]; omega
  omega

#print axioms bipyramid_certificate
#print axioms triangle_certificate
#print axioms isolate_certificate
#print axioms pendant_certificate
#print axioms diamond_certificate
#print axioms k4_certificate
#print axioms planar_count_obstruction
#print axioms offset_bounds
#print axioms offset_increase
#print axioms same_far_separation
#print axioms consecutive_separation
#print axioms distinct_endpoint_separation
#print axioms whole_edge
end Agent76
