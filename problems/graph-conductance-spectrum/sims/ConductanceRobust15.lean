import Std

namespace ConductanceRobust15

/-- Edge-count form of the robust cut invariant. -/
def Good (a b c : Int) : Prop :=
  0 < a ∧ 0 < b ∧
  ((c+2 ≤ 4*a ∧ c+2 ≤ 4*b) ∨
   (c+1 ≤ 4*a ∧ c+1 ≤ 4*b ∧ a ≠ b) ∨
   (c ≤ 4*a ∧ c ≤ 4*b ∧ (a+2 ≤ b ∨ b+2 ≤ a)))

theorem good_implies_cut (a b c : Int) (h : Good a b c) :
    c ≤ 4*a ∧ c ≤ 4*b := by
  unfold Good at h
  omega

/-- Adding a vertex with k and l neighbors in the two old sides, k+l<=4. -/
theorem extend_degree_four (a b c k l : Int) (h : Good a b c)
    (hk : 0 ≤ k) (hl : 0 ≤ l) (hd : k+l ≤ 4) :
    Good (a+k) b (c+l) ∨ Good a (b+l) (c+k) := by
  unfold Good at *
  omega

/-- Margins for the asymmetric Stiebitz demands a=ceil(d/3), b=d-a-1. -/
theorem high_degree_demands (d : Int) (hd : 5 ≤ d) :
    let a := (d+2)/3
    let b := d-a-1
    2 ≤ a ∧ a ≤ b ∧ 0 ≤ 3*a-d ∧ 1 ≤ 3*b-d ∧
    (b=2 → d=5) ∧ (3*b-d=1 → d=5) := by
  dsimp
  omega

theorem margin_difference (a b c : Int) :
    (4*b-c)-(4*a-c) = 4*(b-a) := by omega

theorem only_high_degree_exception (a b c : Int) (ha : 0<a) (hb : 0<b)
    (hA : 0 ≤ 4*a-c) (hB : 3 ≤ 4*b-c) (hbad : ¬ Good a b c) :
    4*a=c ∧ b=a+1 := by
  unfold Good at hbad
  omega

abbrev Edge := Nat × Nat
structure Graph where
  n : Nat
  edges : List Edge
  deriving Repr, Inhabited

def complete (n : Nat) : Graph :=
  ⟨n,(List.range n).flatMap (fun i => (List.range n).filterMap (fun j => if i<j then some (i,j) else none))⟩

def missing (n : Nat) : Graph :=
  ⟨n,(complete n).edges.filter (· != (0,1))⟩

def book : Graph := ⟨5,[(0,1),(0,2),(0,3),(0,4),(1,2),(1,3),(1,4)]⟩

def exceptions : List Graph := [complete 3, missing 4, complete 4, book, missing 5, complete 5]

def inside (mask i : Nat) : Bool := mask.testBit i

def counts (g : Graph) (mask : Nat) : Nat × Nat × Nat :=
  g.edges.foldl (fun (a,b,c) (u,v) =>
    if inside mask u then
      if inside mask v then (a+1,b,c) else (a,b,c+1)
    else if inside mask v then (a,b,c+1) else (a,b+1,c)) (0,0,0)

def goodB (a b c : Nat) : Bool :=
  (0 < a && 0 < b) &&
  ((c+2 ≤ 4*a && c+2 ≤ 4*b) ||
   (c+1 ≤ 4*a && c+1 ≤ 4*b && a != b) ||
   (c ≤ 4*a && c ≤ 4*b && (a+2 ≤ b || b+2 ≤ a)))

def robust (g : Graph) : Bool :=
  (List.range (2^(g.n-1))).any (fun mask =>
    let (a,b,c) := counts g mask
    goodB a b c)

def neigh (n mask : Nat) : List Nat := (List.range n).filter (inside mask)

def extend (g : Graph) (mask s : Nat) : Graph :=
  ⟨g.n+1+s, g.edges ++ (neigh g.n mask).map (fun i => (i,g.n)) ++
    (List.range s).map (fun j => (g.n,g.n+1+j))⟩

-- Index of exceptional base, mask of neighbors in that base, number of extra leaves.
def allExtensions : List (Nat × Nat × Nat) :=
  (List.range exceptions.length).flatMap (fun i =>
    let g := exceptions[i]!
    (List.range (2^g.n)).flatMap (fun mask =>
      let k := (neigh g.n mask).length
      if 0 < k ∧ k ≤ 4 then
        (List.range (5-k)).map (fun s => (i,mask,s))
      else []))

def badExtensions : List (Nat × Nat × Nat) :=
  allExtensions.filter (fun (i,mask,s) => !(robust (extend exceptions[i]! mask s)))

set_option maxRecDepth 10000 in
set_option maxHeartbeats 0 in
theorem finite_extension_count : allExtensions.length = 334 := by decide

set_option maxRecDepth 10000 in
set_option maxHeartbeats 0 in
theorem finite_extension_exceptions : badExtensions =
    [(0,3,0),(0,5,0),(0,6,0),(0,7,0),
     (1,12,0),(1,15,0),
     (2,7,0),(2,11,0),(2,13,0),(2,14,0),(2,15,0)] := by decide

/-- Every cut with both sides nonempty can be represented by a mask not using the last vertex.
    Here the exact integer test uses c/(c+2*min a b). -/
def meetsBound (g : Graph) (p q : Nat) : Bool :=
  ((List.range (2^(g.n-1))).filter (· != 0)).all (fun mask =>
    let (a,b,c) := counts g mask
    p*(c+2*min a b) ≤ q*c) &&
  ((List.range (2^(g.n-1))).filter (· != 0)).any (fun mask =>
    let (a,b,c) := counts g mask
    p*(c+2*min a b) == q*c)

theorem exact_small_conductances :
    meetsBound (complete 3) 1 1 = true ∧
    meetsBound (missing 4) 3 5 = true ∧
    meetsBound (complete 4) 2 3 = true ∧
    meetsBound book 2 3 = true ∧
    meetsBound (missing 5) 5 7 = true ∧
    meetsBound (complete 5) 3 4 = true := by decide

#print axioms good_implies_cut
#print axioms extend_degree_four
#print axioms high_degree_demands
#print axioms margin_difference
#print axioms only_high_degree_exception
#print axioms finite_extension_count
#print axioms finite_extension_exceptions
#print axioms exact_small_conductances
end ConductanceRobust15
