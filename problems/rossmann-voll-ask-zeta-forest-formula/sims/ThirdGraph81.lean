import Std
namespace ThirdGraph81
abbrev V := Fin 15
abbrev E := V × V

def base : List E := [(0,3),(1,4),(2,5),(3,4),(4,5),(3,5),(0,6),(1,6),
 (7,10),(8,11),(9,12),(10,11),(11,12),(10,12),(7,13),(8,13),(6,10),(3,13)]
def vertices : List V := [0,1,2,3,4,5,6,7,8,9,10,11,12,13]
def edges : List E := base ++ vertices.map (fun v => (v,14))
def adj (u v : V) : Bool := edges.contains (u,v) || edges.contains (v,u)

-- Orient and order the actual three certificates away from root 14.
-- An accepted grow list attaches a previously absent vertex at each step;
-- therefore its undirected edges are a spanning tree when all vertices occur.
def t1 : List E := [(14,0),(0,3),(3,4),(4,1),(1,6),(3,5),(5,2),
 (14,7),(7,10),(10,11),(11,8),(8,13),(10,12),(12,9)]
def t2 : List E := [(14,2),(2,5),(5,4),(4,1),(1,6),(6,0),(0,3),
 (6,10),(10,7),(7,13),(13,8),(8,11),(11,12),(12,9)]
def t3 : List E := [(14,2),(2,5),(5,4),(4,1),(1,6),(6,0),(0,3),
 (3,13),(13,7),(7,10),(13,8),(8,11),(11,12),(12,9)]

def grow : List V → List E → Bool
 | seen, [] => (List.finRange 15).all seen.contains
 | seen, (u,v)::es => seen.contains u && !seen.contains v && adj u v && grow (v::seen) es

theorem graph_simple : base.Nodup ∧ base.length = 18 ∧
  (∀ e ∈ base, e.1 < e.2 ∧ e.2 < 14) := by decide

theorem t1_tree : grow [14] t1 = true := by decide
theorem t2_tree : grow [14] t2 = true := by decide
theorem t3_tree : grow [14] t3 = true := by decide

def w (b : V → Int) (es : List E) : Int := (es.map (fun e => b e.1 + b e.2)).sum
def s (b : V → Int) : Int := (vertices.map b).sum

-- Exact identity on the actual lists, for arbitrary valuation profile.
theorem tree_sum (b : V → Int) (hroot : b 14 = 0) :
  6*s b - (w b t1 + w b t2 + w b t3) = b 2 + 3*b 9 := by
  simp [s,w,vertices,t1,t2,t3,hroot]
  omega

theorem actual_upper (b : V → Int) (k M : Int) (hroot : b 14 = 0)
    (h2 : b 2 ≤ k) (h9 : b 9 ≤ k)
    (hT1 : w b t1 ≤ M) (hT2 : w b t2 ≤ M) (hT3 : w b t3 ≤ M) :
    3*(2*s b-M) ≤ 4*k := by
  have := tree_sum b hroot
  omega

def profile : V → Int := fun v => if v=14 then 0 else
  if v.val % 7 < 3 then 3 else if v.val % 7 < 6 then 2 else 1

def ew (e : E) : Int := profile e.1 + profile e.2

theorem profile_certificate : s profile = 32 ∧ w profile t1 = 60 ∧
 (∀ v, 0 ≤ profile v ∧ profile v ≤ 3) ∧
 (edges.filter (fun e => ew e = 5)).length = 6 ∧
 (∀ e ∈ edges, ew e ≤ 5) ∧
 (∀ e ∈ edges, 3 < ew e → e.1.val / 7 = e.2.val / 7 ∧ e.2 < 14) := by decide

theorem lower_from_layers (M a b c : Int) (hM : M ≤ 5*a+4*b+3*c)
    (ha : a ≤ 6) (hab : a+b ≤ 12) (ht : a+b+c = 14) (hw : 60 ≤ M) :
    M = 60 := by omega

theorem no_half_integer : ¬ ∃ x : Int, 3*x = 2*58 := by omega
#print axioms graph_simple
#print axioms t1_tree
#print axioms t2_tree
#print axioms t3_tree
#print axioms tree_sum
#print axioms actual_upper
#print axioms profile_certificate
#print axioms lower_from_layers
#print axioms no_half_integer
end ThirdGraph81
