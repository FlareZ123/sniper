import Lean

-- Finite seed in coordinates u=16-a, v=b+16, z=u-v.
abbrev Pair := Int × Int
abbrev Row := Int × Int × Int

def motifs58 : List Pair := [(14,16),(15,13),(13,12),(10,14),(11,11),
  (16,5),(5,15),(12,7),(9,9),(7,10),(4,4),(3,3),(1,1)]
def rowPair58 (p : Pair) : List Row :=
  [(p.1+p.2,p.2,p.1),(p.1,p.1+p.2,-p.2)]
def coarse58 : List Row := motifs58.flatMap rowPair58 ++
  [(0,0,0),(23,31,-8),(26,32,-6),(27,29,-2),(29,27,2),(31,23,8),(32,26,6)]

def coords58 (r : Row) : List Int := [r.1,r.2.1,r.2.2]
def interval58 (n : Nat) (a : Int) : List Int := (List.range n).map (fun (i : Nat) => a + Int.ofNat i)

def insert58 (a : Int) : List Int → List Int
  | [] => [a]
  | b::bs => if a ≤ b then a::b::bs else b::insert58 a bs

def sort58 : List Int → List Int
  | [] => []
  | a::as => insert58 a (sort58 as)

theorem inflation_coarse_coordinates :
  sort58 (coarse58.map Prod.fst) = interval58 33 0 ∧
  sort58 (coarse58.map (fun r => r.2.1)) = interval58 33 0 ∧
  sort58 (coarse58.map (fun r => r.2.2)) = interval58 33 (-16) := by decide

theorem inflation_coarse_sums : coarse58.all (fun r => r.1-r.2.1==r.2.2) = true := by decide

theorem inflation_motif_count : motifs58.length = 13 := by decide

-- Each coordinate (k,c,s) denotes k*L+c+s*t, 0 <= t < L.
abbrev Aff := Int × Int × Int
abbrev AffRow := Aff × Aff × Aff

def fine58 : List AffRow := [
  ((0,1,1),(0,1,1),(0,-2,-2)),
  ((1,1,1),(7,1,1),(-8,-2,-2)),
  ((2,1,1),(-16,0,1),(14,-1,-2)),
  ((3,1,1),(-8,-2,-2),(5,1,1)),
  ((4,1,1),(-14,0,1),(10,-1,-2)),
  ((5,1,1),(10,-1,-2),(-15,0,1)),
  ((6,1,1),(4,1,1),(-10,-2,-2)),
  ((7,1,1),(-10,-2,-2),(3,1,1)),
  ((10,1,1),(2,1,1),(-12,-2,-2)),
  ((13,1,1),(-13,0,1),(0,-1,-2)),
  ((14,1,1),(-4,0,1),(-10,-1,-2)),
  ((15,1,1),(-10,-1,-2),(-5,0,1)),
  ((8,1,2),(7,0,-1),(-15,-1,-1)),
  ((8,2,2),(-1,-1,-1),(-7,-1,-1)),
  ((11,1,2),(-14,-1,-1),(3,0,-1)),
  ((11,2,2),(-5,-1,-1),(-6,-1,-1))]

def affAdd58 (a b : Aff) : Aff := (a.1+b.1,a.2.1+b.2.1,a.2.2+b.2.2)
def affNeg58 (a : Aff) : Aff := (-a.1,-a.2.1,-a.2.2)
def affReverse58 (a : Aff) : Aff := (a.1+a.2.2,a.2.1-a.2.2,-a.2.2)
def normalize58 (a : Aff) : Aff :=
  let b := if 2*a.1+a.2.1 < 0 then affNeg58 a else a
  if b.2.2 < 0 then affReverse58 b else b

def affCells58 (a : Aff) : List Int :=
  let b := normalize58 a
  if b.1 < 0 then [] else
  if b.2.1 == 1 && b.2.2 == 1 then [2*b.1,2*b.1+1]
  else if (b.2.1 == 1 || b.2.1 == 2) && b.2.2 == 2 then
    [2*b.1+(b.2.1%2),2*b.1+2+(b.2.1%2)]
  else []

theorem inflation_fine_sums : fine58.all (fun r => affAdd58 (affAdd58 r.1 r.2.1) r.2.2 == (0,0,0)) = true := by decide

theorem inflation_fine_cells :
  sort58 (fine58.flatMap (fun r => affCells58 r.1)) = interval58 32 0 ∧
  sort58 (fine58.flatMap (fun r => affCells58 r.2.1)) = interval58 32 0 ∧
  sort58 (fine58.flatMap (fun r => affCells58 r.2.2)) = interval58 32 0 := by decide

theorem inflation_fine_cell_lengths : fine58.all (fun r =>
  (affCells58 r.1).length == 2 && (affCells58 r.2.1).length == 2 &&
  (affCells58 r.2.2).length == 2) = true := by decide

theorem inflation_fine_diag : fine58.head? = some ((0,1,1),(0,1,1),(0,-2,-2)) := by decide

def rot58 (a : Row) : Row := (a.2.2,a.1,a.2.1)
def add58 (a b : Row) : Row := (a.1+b.1,a.2.1+b.2.1,a.2.2+b.2.2)
def neg58 (a : Row) : Row := (-a.1,-a.2.1,-a.2.2)

theorem inflation_rotation (x y z : Int) (h : x+y+z=0) :
  add58 (x,y,z) (rot58 (x,y,z)) = neg58 (rot58 (rot58 (x,y,z))) := by
  simp [add58, rot58, neg58]; omega

theorem inflation_coefficient (T R t D : Int)
    (hT : T=2*R+1) (hD : D ≤ 32*T+4*R-13*(T-2*t)) :
    D ≤ 21*T+26*t-2 := by omega

#print axioms inflation_coarse_coordinates
#print axioms inflation_coarse_sums
#print axioms inflation_motif_count
#print axioms inflation_fine_sums
#print axioms inflation_fine_cells
#print axioms inflation_fine_cell_lengths
#print axioms inflation_fine_diag
#print axioms inflation_rotation
#print axioms inflation_coefficient
