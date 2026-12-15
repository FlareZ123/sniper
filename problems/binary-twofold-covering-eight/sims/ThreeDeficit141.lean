import Std.Tactic

namespace ThreeDeficit141

-- A zero row costs two units of deficit; it is not an odd row.
theorem layer_interval (m L d u T : Nat) (hd : d ≤ 4) (hu : u ≤ d)
    (hm : m ≤ 30) (hs : 7*m+2*(30-m)+d = 128+L)
    (hT : T ≤ 3*L+u) (hw : m ≤ T) : 14 ≤ m := by omega

theorem fourteen_support (L d u z r T : Nat)
    (hd : d ≤ 4) (hz : z ≤ 1) (hdu : d=u+2*z)
    (hL : 70+d=68+L) (hr : r ≤ L)
    (hT : T ≤ 2*r+L+u) (hw : 14 ≤ T)
    (hp : 14%4=(7*(r+u))%4) : r+u=6 ∨ r+u=10 := by omega

theorem fifteen_support (L d u z r T : Nat)
    (hd : d ≤ 3) (hz : z ≤ 1) (hdu : d=u+2*z)
    (hL : 75+d=68+L) (hr : r ≤ L)
    (hT : T ≤ 2*r+L+u) (hw : 15 ≤ T)
    (hp : 15%4=(7*(r+u))%4) : r+u=5 ∨ r+u=9 ∨ r+u=13 := by omega

theorem saturated_thirteen (L d u z r : Nat)
    (hd : d ≤ 3) (hdu : d=u+2*z) (hL : 75+d=68+L)
    (hr : r ≤ L) (ho : r+u=13) :
    d=3 ∧ u=3 ∧ z=0 ∧ L=10 ∧ r=10 := by omega

-- Exact folded nine-cube geometry, represented by 8-bit vectors.
abbrev V := BitVec 8
def G : List V := [1,2,4,8,16,32,64,128,255]
def H : List V := [4,8,16,32,64,128,255]
def pairs : List (V × V) := H.flatMap (fun a => (H.filter (· != a)).map (fun b => (a,b)))
def edgeDiff (p : V × V) : V := 3 ^^^ p.1 ^^^ p.2
def edges : List V := (pairs.map edgeDiff).eraseDups

theorem edge_mem (a b : V) (ha : a ∈ H) (hb : b ∈ H) (hn : a ≠ b) : 3 ^^^ a ^^^ b ∈ edges := by
  apply List.mem_eraseDups.mpr
  apply List.mem_map.mpr
  refine ⟨(a,b), ?_, rfl⟩
  apply List.mem_flatMap.mpr
  refine ⟨a,ha,?_⟩
  apply List.mem_map.mpr
  exact ⟨b,List.mem_filter.mpr ⟨hb,by simp [Ne.symm hn]⟩,rfl⟩

theorem edge_count : edges.length = 21 := by decide

def countPairs (x : V) : Nat := (pairs.filter (fun p => edgeDiff p == x)).length

theorem pair_check : edges.all (fun x => countPairs x == 2) = true := by decide

theorem no_triangle_check : edges.all (fun x => edges.all (fun y => !edges.contains (x ^^^ y))) = true := by decide

theorem no_triangle (x y : V) (hx : x ∈ edges) (hy : y ∈ edges) : x ^^^ y ∉ edges := by
  have h := List.all_eq_true.mp no_triangle_check x hx
  have h' := List.all_eq_true.mp h y hy
  simpa using h'

-- The two canonical triples: common-index and disjoint-index edge pairs.
-- The repair capacity of an orbit is the smaller number of singleton hits
-- at its two vertices, capped at two.
def hitCount (S : List V) (v : V) : Nat := (S.filter (fun s => G.contains (s ^^^ v))).length
def repairCap (S : List V) (v : V) : Nat := min 2 (min (hitCount S v) (hitCount S (v ^^^ 3)))
def capAt (S : List V) (b h : Nat) : Nat := repairCap S (BitVec.ofNat 8 (4*h+b))
def repairable (S : List V) (b : Nat) : List Nat := (List.range 64).filter (fun h => capAt S b h > 0)
def noDouble (S : List V) (b : Nat) : Bool := (List.range 64).all (fun h => capAt S b h ≤ 1)

theorem intersect_geometry : repairable [0,15,23] 0=[1,2,4] ∧
    repairable [0,15,23] 1=[0,3,5] ∧ noDouble [0,15,23] 0=true ∧ noDouble [0,15,23] 1=true := by decide

theorem disjoint_geometry : repairable [0,15,51] 0=[1,2,4,8] ∧
    repairable [0,15,51] 1=[0,3,12] ∧ noDouble [0,15,51] 0=true ∧ noDouble [0,15,51] 1=true := by decide

#print axioms layer_interval
#print axioms fourteen_support
#print axioms fifteen_support
#print axioms saturated_thirteen
#print axioms edge_mem
#print axioms edge_count
#print axioms pair_check
#print axioms no_triangle
#print axioms intersect_geometry
#print axioms disjoint_geometry
end ThreeDeficit141
