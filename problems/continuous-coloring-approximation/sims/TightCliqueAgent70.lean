import Std

namespace TightClique

/-- Integer-scaled unit edge: length 48, radius 24. Coordinates on K6. -/
def L : Nat := 48
def R : Nat := 24

inductive Point where
  | vertex (v : Nat)
  | arc (tail head off : Nat)
  deriving DecidableEq, Repr

structure Ball where
  color : Nat
  p : Point
  deriving DecidableEq, Repr

def balls : List Ball := [
  ⟨0,.vertex 0⟩, ⟨1,.vertex 1⟩, ⟨2,.vertex 2⟩,
  ⟨0,.arc 5 1 6⟩, ⟨0,.arc 3 1 1⟩,
  ⟨0,.arc 2 5 5⟩, ⟨0,.arc 4 5 5⟩,
  ⟨1,.arc 3 0 6⟩, ⟨1,.arc 2 3 5⟩,
  ⟨1,.arc 5 3 5⟩, ⟨1,.arc 4 2 1⟩,
  ⟨2,.arc 4 0 6⟩, ⟨2,.arc 5 0 1⟩,
  ⟨2,.arc 1 4 5⟩, ⟨2,.arc 3 4 5⟩]

/-- Exact vertex distances in the complete graph, not in a support tree. -/
def vd (v w : Nat) : Nat := if v=w then 0 else L

def valid : Point → Bool
  | .vertex v => v<6
  | .arc v w t => v<6 && w<6 && v != w && 0<t && t<R

def toVertex (p : Point) (v : Nat) : Nat := match p with
  | .vertex w => vd w v
  | .arc x y t => min (vd x v+t) (vd y v+L-t)

/-- Actual shortest path distances: endpoints suffice for distinct interior
    edges; the direct interval is additionally included for a shared edge. -/
def distance (p q : Point) : Nat := match p,q with
  | .vertex v, _ => toVertex q v
  | _, .vertex v => toVertex p v
  | .arc x y t, .arc u v s =>
    let through := min (toVertex p u+s) (toVertex p v+L-s)
    if x=u && y=v then min through ((t-s)+(s-t))
    else if x=v && y=u then min through (((L-t)-s)+(s-(L-t)))
    else through

/-- Prefix length directly covered from endpoint u along uv. All off-edge
    contributions are via an endpoint. The direct support ball extends the
    prefix by its own offset, and the reverse test gives the suffix. -/
def coveredPrefix (u v : Nat) (p : Point) : Nat :=
  match p with
  | .arc x y t =>
    if x=u && y=v then min L (R+t)
    else if x=v && y=u then R-toVertex p u
    else R-toVertex p u
  | .vertex _ => R-toVertex p u

def longest (u v : Nat) : Nat :=
  balls.foldl (fun m b => max m (coveredPrefix u v b.p)) 0

def vertices : List Nat := List.range 6

def check : Bool :=
  balls.all (fun b => b.color<3 && valid b.p) &&
  balls.Nodup &&
  balls.all (fun b => balls.all (fun a =>
    a=b || a.color != b.color || L<distance a.p b.p)) &&
  vertices.all (fun u => vertices.all (fun v =>
    u=v || L≤longest u v+longest v u)) &&
  vertices.all (fun u => balls.any (fun b => toVertex b.p u≤R)) &&
  balls.all (fun b => b.p=.vertex 0 ||
    (R<toVertex b.p 0 && (b.color != 0 || L<toVertex b.p 0)))

/-- Exact finite proof of coverage, same-color separation, and terminal boundary. -/
theorem terminal_certificate : check = true := by decide

/-- In a K6 three-color cover, k is the number of vertices with vertex balls,
    l the number of colors represented by vertex balls, and e their total
    interior-support count. At most 5 support edges per color, or 4 if its
    color has a vertex ball. At least 15 - choose(k,2) support centers.
    Equality is forced: k=0 or k=3 and l=k. -/
theorem tight_K6 {k l e : Nat} (hk : k≤l) (hl : l≤3)
    (hlo : 30≤2*e+k*(k-1)) (hhi : e+l≤15) :
    (k=0 ∨ k=3) ∧ l=k ∧ e+l=15 ∧ 30=2*e+k*(k-1) := by
  have hcases : k=0 ∨ k=1 ∨ k=2 ∨ k=3 := by omega
  rcases hcases with h|h|h|h <;> subst k <;> simp at hlo ⊢ <;> omega

/-- Exact interval-gap obstruction. With a nearest outside center at distance d
    from the terminal, a same-color supporting center x units from the terminal
    can cover only from x-R onwards, strictly after the outside prefix R-d.
    The other endpoint covers at most the last R units. -/
theorem external_gap {radius d x : Nat} (hd : 0<d ∧ d≤radius)
    (hx : x≤2*radius) (hsep : 2*radius<d+x) :
    radius-d < x-radius ∧ x-radius≤radius := by omega

#print axioms terminal_certificate
#print axioms tight_K6
#print axioms external_gap
end TightClique
