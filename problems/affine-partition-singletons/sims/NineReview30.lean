import Std
/-! Independent literal F9 certificate for A83's 54-hole partition.
The encoding a+3*b represents a+b*i in F3[i], i^2=-1. -/
namespace NineReview30
set_option maxRecDepth 30000
set_option maxHeartbeats 0

def add (a b : Nat) : Nat := ((a%3+b%3)%3)+3*((a/3+b/3)%3)
def mul (a b : Nat) : Nat :=
  ((a%3*(b%3)+2*(a/3)*(b/3))%3)+3*((a%3*(b/3)+(a/3)*(b%3))%3)
def neg (a : Nat) : Nat := mul 2 a
def sub (a b : Nat) : Nat := add a (neg b)
def pack (x y t : Nat) : Nat := x+9*y+81*t

def d (x : Nat) : Nat := 2*(x%3)%3
def hole (x y t : Nat) : Bool :=
  if t=0 then d x+d y≥3 else if t=1 then d (neg x)+d (neg y)≥3 else false

def xs := List.range 9
def points := xs.flatMap (fun t => xs.flatMap (fun y => xs.map (fun x => (x,y,t))))
def holes := (points.filter (fun (x,y,t) => hole x y t)).map (fun (x,y,t) => pack x y t)

def endpoints : List (Nat × Nat × Nat × Nat) :=
  [(0,1,5,0),(0,2,1,4),(0,4,4,6),(0,5,7,1),
   (0,6,0,0),(0,7,2,6),(0,8,8,6),(1,6,0,7),
   (2,2,1,3),(2,5,7,0),(2,6,0,8),(2,8,4,1)]
def vx (t : Nat) := mul 3 (sub 1 t)
def vy (t : Nat) := mul 3 t

def transverse : List (List Nat) := endpoints.flatMap (fun (x0,y0,x1,y1) =>
  (List.range 3).map (fun k => xs.map (fun t =>
    pack (add (add (mul (sub 1 t) x0) (mul t x1)) (mul k (vx t)))
         (add (add (mul (sub 1 t) y0) (mul t y1)) (mul k (vy t))) t)))

def constants : List (List Nat) :=
  [[0,2],[1,2],[0,3,4,5,6],[0,1,2,6,8],[0,3,5,7,8],
   [0,1,2,4,5],[0,3,5,7,8],[0,1,6,7,8],[0,1,2,4,8]]
def horizontal : List (List Nat) := xs.flatMap (fun t =>
  (constants[t]!).map (fun c =>
    (points.filter (fun (x,y,s) => s=t && sub (mul (vx t) y) (mul (vy t) x) = c)).map
      (fun (x,y,s) => pack x y s)))
def blocks := transverse ++ horizontal

-- All required local field axioms; the quotient-field interpretation is analytic.
theorem field_check : ∀ a b c : Fin 9,
  add (add a.val b.val) c.val = add a.val (add b.val c.val) ∧
  mul (mul a.val b.val) c.val = mul a.val (mul b.val c.val) ∧
  mul a.val (add b.val c.val) = add (mul a.val b.val) (mul a.val c.val) := by decide

theorem field_inverse : ∀ a : Fin 9, a.val ≠ 0 → ∃ b : Fin 9, mul a.val b.val = 1 := by decide

theorem exact_counts : blocks.length=75 ∧ transverse.length=36 ∧ horizontal.length=39 ∧
  holes.length=54 ∧ blocks.all (fun l => l.length=9) = true := by decide

-- Direct per-slice multiset using the very same endpoint and line equations.
-- An independent kernel-reducible insertion sort checks every slice.
def sliceCover (t : Nat) : List Nat :=
  (endpoints.flatMap (fun (x0,y0,x1,y1) => (List.range 3).map (fun k =>
    let x := add (add (mul (sub 1 t) x0) (mul t x1)) (mul k (vx t))
    let y := add (add (mul (sub 1 t) y0) (mul t y1)) (mul k (vy t))
    x+9*y))) ++
  ((constants[t]!).flatMap (fun c =>
    xs.flatMap (fun y => (xs.filter (fun x => sub (mul (vx t) y) (mul (vy t) x) = c)).map (fun x => x+9*y)))) ++
  (xs.flatMap (fun y => (xs.filter (fun x => hole x y t)).map (fun x => x+9*y)))

def insertSorted (a : Nat) : List Nat → List Nat
  | [] => [a]
  | b::bs => if a≤b then a::b::bs else b::insertSorted a bs

def sort : List Nat → List Nat
  | [] => []
  | a::as => insertSorted a (sort as)

theorem insert_perm (a : Nat) (l : List Nat) : (insertSorted a l).Perm (a::l) := by
  induction l with
  | nil => exact List.Perm.refl _
  | cons b bs ih =>
    simp only [insertSorted]
    split
    · exact List.Perm.refl _
    · exact (List.Perm.cons b ih).trans (List.Perm.swap a b bs)

theorem sort_perm (l : List Nat) : (sort l).Perm l := by
  induction l with
  | nil => exact List.Perm.nil
  | cons a as ih =>
    exact (insert_perm a (sort as)).trans (List.Perm.cons a ih)

theorem exact_sorted_slices : ∀ t : Fin 9, sort (sliceCover t.val) = List.range 81 := by decide

theorem exact_cover (t : Fin 9) : (sliceCover t.val).Perm (List.range 81) := by
  have p := (sort_perm (sliceCover t.val)).symm
  rw [exact_sorted_slices t] at p
  exact p

-- Every horizontal line in an exceptional slice has a nonhole point.
-- Nonvertical slopes y=m*x+c and vertical lines x=c exhaust the directions.
def horizontalLines (t : Nat) : List (List (Nat × Nat × Nat)) :=
  (xs.flatMap (fun m => xs.map (fun c => xs.map (fun x => (x,add (mul m x) c,t))))) ++
  (xs.map (fun c => xs.map (fun y => (c,y,t))))

theorem no_horizontal_hole_line :
  ([0,1].flatMap horizontalLines).all (fun l => l.any (fun (x,y,t) => !(hole x y t))) = true := by decide

-- The horizontal directions in the first two slices are independent, and
-- every transverse line has nonzero t-direction. This is the geometry bridge
-- for excluding a closed proper plane, not a proof of all affine geometry.
theorem direction_check : vx 0=3 ∧ vy 0=0 ∧ vx 1=0 ∧ vy 1=3 ∧
  xs.all (fun t => vx t≠0 || vy t≠0) = true := by decide

#print axioms field_check
#print axioms field_inverse
#print axioms exact_counts
#print axioms exact_sorted_slices
#print axioms exact_cover
#print axioms no_horizontal_hole_line
#print axioms direction_check
end NineReview30
