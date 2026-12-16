import Std

/- Independent certificate for Roldan Q10.1, A113's 32-piece recipe.
   Coordinates are axial in a 60-degree unit basis. Integer metric is
   dx^2 + dx*dy + dy^2. No native_decide or custom axioms. -/
namespace PerfectHexReview27

abbrev Pt := Int × Int
abbrev Poly := List Pt

def N : Int := 151900766617600
def area : Int := 4326345543565234227118080000

def rect (a b c d : Int) : Poly := [(a,c),(b,c),(b,d),(a,d)]
def corner : Int := N/4

-- Scaled integer implementation. The exact divisions are separately checked.
structure Residual where
  x : Int
  y : Int
  w : Int
  h : Int
  polys : List Poly
  exact : Bool
  deriving Inhabited

def cut (s : Residual) (left : Bool) : Residual :=
  if left then
    let a := area / (2*s.h)
    { x := s.x+a, y := s.y, w := s.w-a, h := s.h,
      polys := s.polys ++ [rect s.x (s.x+a) s.y (s.y+s.h)],
      exact := s.exact && decide (area % (2*s.h) = 0 ∧ 0 < a) }
  else
    let a := area / (2*s.w)
    { x := s.x, y := s.y+a, w := s.w, h := s.h-a,
      polys := s.polys ++ [rect s.x (s.x+s.w) s.y (s.y+a)],
      exact := s.exact && decide (area % (2*s.w) = 0 ∧ 0 < a) }

def steps (left : Bool) : List Residual :=
  (List.range 12).foldl (fun ls i =>
    let s := ls.getLast!
    ls ++ [cut s (if i % 2 = 0 then left else !left)])
    [{x:=0,y:=0,w:=N,h:=5*N/4,polys:=[],exact:=true}]

def finish (s : Residual) : Poly :=
  [(s.x,s.y),(s.x+s.w,s.y),(s.x+s.w,s.y+s.h-corner),
   (s.x+s.w-corner,s.y+s.h),(s.x,s.y+s.h)]

def clipped (left : Bool) : List Poly :=
  let s := (steps left).getLast!
  s.polys ++ [finish s]

def rh : List Poly := [
  rect 0 (N/8) 0 (3*N/4),
  rect (N/8) (3*N/4) 0 (3*N/20),
  [(3*N/4,3*N/20),(3*N/4,N/4),(N/2,N/2),(11*N/28,N/2),(11*N/28,3*N/20)],
  rect (N/8) (11*N/28) (3*N/20) (N/2),
  rect (N/8) (N/2) (N/2) (3*N/4),
  [(3*N/4,N/4),(3*N/4,3*N/4),(N/2,3*N/4),(N/2,N/2)]]

def map0 (p : Pt) : Pt := (p.1+p.2-3*N/4,N-p.2)
def map1 (p : Pt) : Pt := (-p.1,p.1+p.2-N)
def map2 (p : Pt) : Pt := (p.1,p.2-N)
def rawPolys : List Poly := (rh.map (List.map map0)) ++
  ((clipped true).map (List.map map1)) ++ ((clipped false).map (List.map map2))

def edges (p : Poly) : List (Pt × Pt) := p.zip (p.drop 1 ++ p.take 1)
def det (p q : Pt) : Int := p.1*q.2-p.2*q.1
def signedArea (p : Poly) : Int := (edges p).foldl (fun a e => a+det e.1 e.2) 0
def orient (p : Poly) : Poly := if signedArea p < 0 then p.reverse else p
def polys : List Poly := rawPolys.map orient

def sub (p q : Pt) : Pt := (p.1-q.1,p.2-q.2)
def metric (v : Pt) : Int := v.1*v.1+v.1*v.2+v.2*v.2

def aligned (v : Pt) : Bool := decide (v.1 = 0 ∨ v.2 = 0 ∨ v.1+v.2=0)
def edgeOk (e : Pt × Pt) : Bool :=
  let v := sub e.2 e.1
  aligned v && decide (0 < metric v)

-- Check the global supporting-half-plane condition, not only local turns.
def support (p : Poly) : Bool := (edges p).all (fun e => p.all (fun v =>
  if v=e.1 ∨ v=e.2 then true
  else decide (0 < det (sub e.2 e.1) (sub v e.1))))

def inside (p : Pt) : Bool := decide (-N ≤ p.1 ∧ p.1 ≤ N ∧
  -N ≤ p.2 ∧ p.2 ≤ N ∧ -N ≤ p.1+p.2 ∧ p.1+p.2 ≤ N)
def axis (i : Nat) (p : Pt) : Int := if i=0 then p.1 else if i=1 then p.2 else p.1+p.2
def before (i : Nat) (p q : Poly) : Bool := p.all (fun a => q.all (fun b => decide (axis i a ≤ axis i b)))
def separate (p q : Poly) : Bool := (List.range 3).any (fun i => before i p q || before i q p)
def sig (p : Poly) : Nat × Int := (p.length, (edges p).foldl (fun m e => max m (metric (sub e.2 e.1))) 0)

def valid (p : Poly) : Bool := decide (3 ≤ p.length ∧ p.Nodup) && support p &&
  (edges p).all edgeOk && p.all inside && decide (signedArea p = area)

set_option maxHeartbeats 0 in
 theorem exact_peels : ((steps true ++ steps false).all
   (fun s => s.exact && decide (corner < s.w ∧ corner < s.h))) = true := by decide

set_option maxHeartbeats 0 in
 theorem exact_denominators : N % 8 = 0 ∧ N % 20 = 0 ∧ N % 28 = 0 ∧ N > 0 := by decide

set_option maxHeartbeats 0 in
 theorem exact_piece_count : polys.length = 32 := by decide

set_option maxHeartbeats 0 in
 theorem exact_support_area : polys.all valid = true := by decide

set_option maxHeartbeats 0 in
 theorem exact_separation : polys.Pairwise (fun p q => separate p q = true) := by decide

set_option maxHeartbeats 0 in
 theorem exact_noncongruence : (polys.map sig).Nodup := by decide

set_option maxHeartbeats 0 in
 theorem exact_total_area : (polys.map signedArea).foldl (· + ·) 0 = 6*N*N := by decide

set_option maxHeartbeats 0 in
 theorem exact_area_value : area > 0 ∧ 16*area = 3*N*N := by decide

-- Each coordinate of either open unit triangle belongs strictly between
-- consecutive integer levels for x, y, and x+y. This is the arithmetic
-- step excluding a lattice-direction boundary from an open unit cell.
-- We model a rational point with positive common denominator d. The same
-- inequalities over real barycentric coordinates are proved in prose.
theorem lower_cell (d i j x y : Int) (_hd : 0 < d)
    (hx : d*i < x) (hy : d*j < y) (hs : x+y < d*(i+j+1)) :
    x < d*(i+1) ∧ y < d*(j+1) ∧ d*(i+j) < x+y := by
  have h1 : d*(i+j+1) = d*i+d*j+d := by
    simp [Int.mul_add, Int.add_assoc]
  have h2 : d*(i+1) = d*i+d := by simp [Int.mul_add]
  have h3 : d*(j+1) = d*j+d := by simp [Int.mul_add]
  have h4 : d*(i+j) = d*i+d*j := Int.mul_add ..
  omega

theorem upper_cell (d i j x y : Int) (_hd : 0 < d)
    (hx : x < d*(i+1)) (hy : y < d*(j+1)) (hs : d*(i+j+1) < x+y) :
    d*i < x ∧ d*j < y ∧ x+y < d*(i+j+2) := by
  have h1 : d*(i+j+1) = d*i+d*j+d := by simp [Int.mul_add, Int.add_assoc]
  have h2 : d*(i+1) = d*i+d := by simp [Int.mul_add]
  have h3 : d*(j+1) = d*j+d := by simp [Int.mul_add]
  have h4 : d*(i+j+2) = d*i+d*j+2*d := by simp [Int.mul_add, Int.add_assoc]; omega
  omega

-- A rational point strictly inside one coordinate band cannot lie on
-- any integer grid line in that coordinate.
theorem no_integer_line (d i x k : Int) (hd : 0 < d)
    (hlo : d*i < x) (hhi : x < d*(i+1)) : x ≠ d*k := by
  intro h
  have hk : k ≤ i ∨ i+1 ≤ k := by omega
  rcases hk with hle|hge
  · have := Int.mul_le_mul_of_nonneg_left hle (Int.le_of_lt hd)
    omega
  · have := Int.mul_le_mul_of_nonneg_left hge (Int.le_of_lt hd)
    omega

#print axioms exact_peels
#print axioms exact_denominators
#print axioms exact_piece_count
#print axioms exact_support_area
#print axioms exact_separation
#print axioms exact_noncongruence
#print axioms exact_total_area
#print axioms exact_area_value
#print axioms lower_cell
#print axioms upper_cell
#print axioms no_integer_line
end PerfectHexReview27
