import Std

namespace GreedyTriangleFree32

-- Algebra after clearing positive edge-law denominators.
theorem internal_edges_force_equal (a b s t : Rat)
    (ha : 0 < a) (hb : 0 < b)
    (hs : s = 2*a*a) (ht : t = 2*b*b)
    (hcross : a*b*(s+t) = s*t) : a = b := by
  have hfactor : (2*a*b)*((a-b)*(a-b)) = 0 := by grind
  have hab : 0 < 2*a*b := by
    have h2a : 0 < 2*a := Rat.mul_pos (by decide) ha
    exact Rat.mul_pos h2a hb
  have hsq : (a-b)*(a-b)=0 := (Rat.mul_eq_zero.mp hfactor).resolve_left (Rat.ne_of_gt hab)
  have hz : a-b=0 := (Rat.mul_eq_zero.mp hsq).elim id id
  grind

-- Graph atlas 445: shared edge of an odd cycle and square.
theorem shared_edge_square_impossible (a b d : Rat)
    (ha : 0 < a) (hb : 0 < b) (hd : 0 < d)
    (h1 : a+b+d = 2*a*a)
    (h2 : a+d = 2*d*d)
    (h3 : a*d*((a+b+d)+(a+d)) = (a+b+d)*(a+d)) : False := by
  have he := internal_edges_force_equal a d (a+b+d) (a+d) ha hd h1 h2 h3
  grind

-- Graph atlas 573: two candidate flat opposite pairs in a square.
theorem square_flat (A B C : Rat)
    (h : (2*A)*(B+C) = (A+B)*(A+C)) : A = B ∨ A = C := by
  have hf : (A-B)*(A-C) = 0 := by grind
  grind

theorem second_seven_vertex_impossible (a b c d : Rat)
    (ha : 0 < a) (hb : 0 < b) (hc : 0 < c) (_hd : 0 < d)
    (hrect : (2*(a+b+c))*((a+c)+(a+b+d)) = ((a+b+c)+(a+c))*((a+b+c)+(a+b+d)))
    (hab : a*b*((a+b+c)+(a+c)) = (a+b+c)*(a+c))
    (hbc : b*c*((a+c)+(a+b+d)) = (a+c)*(a+b+d))
    (haa : a+b+c = 2*a*a)
    (hcd : c*d*((a+b+d)+2*c) = (a+b+d)*(2*c)) : False := by
  have hflat := square_flat (a+b+c) (a+c) (a+b+d) hrect
  have hd_eq : d = c := by grind
  have hpos : 0 < b*((a+c)+(a+b+d)) := by
    apply Rat.mul_pos hb
    grind
  have hac : a = c := by
    have hfac : (a-c)*(b*((a+c)+(a+b+d))) = 0 := by grind
    grind
  have hfinal : 2*a*a = 2*a := by
    have hfac : (a*a)*(2*a*a-2*a) = 0 := by grind
    have haa_pos : 0 < a*a := Rat.mul_pos ha ha
    grind
  grind

-- Exact finite certificate computation for the positive atlas types.
abbrev Edge := Nat × Nat

def canon (u v : Nat) : Edge := if u ≤ v then (u,v) else (v,u)
def hasEdge (es : List Edge) (u v : Nat) : Bool := es.contains (canon u v)
def col (cs : List Nat) (v : Nat) : Nat := cs[v]?.getD 0

def cellCount (n : Nat) (es : List Edge) (cs : List Nat) (v k : Nat) : Nat :=
  ((List.range n).filter (fun w => hasEdge es v w && col cs w == k)).length

def equitable (n k : Nat) (es : List Edge) (cs : List Nat) : Bool :=
  cs.length == n && cs.all (fun c => c < k) &&
  (List.range k).all (fun c => cs.contains c) &&
  (List.range n).all (fun u => (List.range n).all (fun v =>
    if col cs u == col cs v then
      (List.range k).all (fun c => cellCount n es cs u c == cellCount n es cs v c)
    else true))

def edgeType (cs : List Nat) (e : Edge) : Edge := canon (col cs e.1) (col cs e.2)
def edgeTypes (es : List Edge) (cs : List Nat) : List Edge := (es.map (edgeType cs)).eraseDups

def entry (es : List Edge) (cs : List Nat) (v : Nat) (t : Edge) : Int :=
  Int.ofNat ((es.filter (fun e => (e.1 == v || e.2 == v) && edgeType cs e == t)).length)

def incidence (n k : Nat) (es : List Edge) (cs : List Nat) : List (List Int) :=
  let ts := edgeTypes es cs
  (List.range k).map (fun c =>
    let v := ((List.range n).find? (fun v => col cs v == c)).getD 0
    ts.map (entry es cs v))

def det : Nat → List (List Int) → Int
  | 0, _ => 1
  | n+1, M =>
    (List.range (n+1)).foldl (fun s j =>
      let a := ((M.headD [])[j]?).getD 0
      let minor := (M.drop 1).map (fun row => row.take j ++ row.drop (j+1))
      s + (if j % 2 == 0 then 1 else -1) * a * det n minor) 0

def checkPositive (n k : Nat) (es : List Edge) (cs : List Nat) : Bool :=
  equitable n k es cs && (edgeTypes es cs).length == k && det k (incidence n k es cs) != 0

theorem atlas_38 : checkPositive 5 1 [(0,1),(0,4),(1,2),(2,3),(3,4)] [0, 0, 0, 0, 0] = true := by decide
theorem atlas_104 : checkPositive 6 4 [(0,1),(0,4),(1,2),(1,5),(2,3),(3,4)] [1, 3, 1, 2, 2, 0] = true := by decide
theorem atlas_129 : checkPositive 6 3 [(0,1),(0,4),(0,5),(1,2),(2,3),(3,4),(3,5)] [2, 1, 1, 2, 0, 0] = true := by decide
theorem atlas_334 : checkPositive 7 4 [(0,1),(0,2),(0,4),(0,5),(2,3),(3,6),(5,6)] [3, 0, 1, 2, 0, 1, 2] = true := by decide
theorem atlas_340 : checkPositive 7 4 [(0,1),(0,4),(1,2),(2,3),(2,5),(4,5),(5,6)] [2, 1, 3, 0, 1, 3, 0] = true := by decide
theorem atlas_342 : checkPositive 7 4 [(0,2),(0,5),(1,2),(2,3),(3,6),(4,5),(5,6)] [1, 0, 3, 2, 0, 3, 2] = true := by decide
theorem atlas_351 : checkPositive 7 5 [(0,2),(0,4),(0,5),(1,4),(2,3),(3,6),(5,6)] [4, 0, 1, 2, 3, 1, 2] = true := by decide
theorem atlas_353 : checkPositive 7 1 [(0,1),(0,6),(1,2),(2,3),(3,4),(4,5),(5,6)] [0, 0, 0, 0, 0, 0, 0] = true := by decide
theorem atlas_428 : checkPositive 7 6 [(0,1),(1,2),(1,5),(1,6),(2,3),(3,4),(4,5),(4,6)] [0, 5, 2, 3, 4, 1, 1] = true := by decide
theorem atlas_440 : checkPositive 7 5 [(0,4),(1,2),(1,5),(2,3),(2,4),(3,6),(4,5),(5,6)] [0, 1, 3, 2, 4, 3, 2] = true := by decide
theorem atlas_441 : checkPositive 7 6 [(0,3),(0,5),(0,6),(1,2),(1,5),(2,3),(2,4),(4,5)] [5, 2, 4, 1, 2, 3, 0] = true := by decide
theorem atlas_449 : checkPositive 7 3 [(0,1),(0,5),(0,6),(1,2),(2,3),(3,4),(3,6),(4,5)] [2, 1, 1, 2, 1, 1, 0] = true := by decide
theorem atlas_558 : checkPositive 7 3 [(0,2),(0,5),(1,2),(1,5),(2,3),(2,4),(3,6),(4,5),(5,6)] [0, 0, 2, 1, 0, 2, 1] = true := by decide
theorem atlas_571 : checkPositive 7 3 [(0,1),(0,2),(0,5),(0,6),(1,4),(2,3),(3,4),(3,6),(4,5)] [2, 0, 0, 1, 1, 0, 0] = true := by decide
theorem atlas_578 : checkPositive 7 4 [(0,1),(0,3),(0,4),(1,2),(2,3),(2,4),(3,6),(4,5),(5,6)] [3, 0, 3, 2, 2, 1, 1] = true := by decide
theorem atlas_730 : checkPositive 7 3 [(0,1),(0,5),(0,6),(1,2),(1,4),(2,3),(2,5),(3,4),(3,6),(4,5)] [2, 1, 1, 2, 1, 1, 0] = true := by decide

#print axioms atlas_38
#print axioms atlas_104
#print axioms atlas_129
#print axioms atlas_334
#print axioms atlas_340
#print axioms atlas_342
#print axioms atlas_351
#print axioms atlas_353
#print axioms atlas_428
#print axioms atlas_440
#print axioms atlas_441
#print axioms atlas_449
#print axioms atlas_558
#print axioms atlas_571
#print axioms atlas_578
#print axioms atlas_730
#print axioms internal_edges_force_equal
#print axioms shared_edge_square_impossible
#print axioms square_flat
#print axioms second_seven_vertex_impossible
end GreedyTriangleFree32
