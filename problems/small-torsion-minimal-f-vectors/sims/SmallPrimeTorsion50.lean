import Std

namespace SmallPrimeTorsion50

/-- For a connected, rationally independent family of triangles, the graph
    cycle-rank bound and degree-excess identity imply this lower bound. -/
theorem excess_rank (v e t delta : Nat)
    (hrank : t+v ≤ e+1) (hex : 3*t=2*e+delta) : 3*v+delta ≤ e+3 := by omega

theorem small_vertex_cases (v e t delta : Nat)
    (hv : 3 ≤ v) (hv7 : v ≤ 7) (he : e ≤ v*(v-1)/2)
    (hrank : t+v ≤ e+1) (hex : 3*t=2*e+delta) (hd : 3 ≤ delta) :
    v=7 ∧ e=21 ∧ t=15 ∧ delta=3 := by
  have hcase : v=3 ∨ v=4 ∨ v=5 ∨ v=6 ∨ v=7 := by omega
  rcases hcase with h|h|h|h|h <;> subst v <;> simp at he <;> omega

theorem three_torsion_bounds (v e t delta : Nat)
    (hv : 8 ≤ v) (hrank : t+v ≤ e+1) (hex : 3*t=2*e+delta)
    (hd : 3 ≤ delta) : 24 ≤ e ∧ 17 ≤ t := by omega

/-- All potential 4-torsion supports with <=25 edges, after the excess>=3 lemma. -/
theorem four_small_edge_cases (v e t delta : Nat)
    (hv : 3 ≤ v) (he : e ≤ v*(v-1)/2) (he25 : e ≤ 25)
    (hrank : t+v ≤ e+1) (hex : 3*t=2*e+delta) (hd : 3 ≤ delta) :
    (v=7 ∧ e=21 ∧ t=15 ∧ delta=3) ∨
    (v=8 ∧ e=24 ∧ t=17 ∧ delta=3) ∨
    (v=8 ∧ e=25 ∧ t=18 ∧ delta=4) := by
  have hcase : v=3 ∨ v=4 ∨ v=5 ∨ v=6 ∨ v=7 ∨ v=8 := by omega
  rcases hcase with h|h|h|h|h|h <;> subst v <;> simp at he <;> omega

theorem four_torsion_bounds (v e t delta : Nat)
    (he : 26 ≤ e) (hcomplete : e ≤ v*(v-1)/2) (hex : 3*t=2*e+delta)
    (hd : 3 ≤ delta) : 8 ≤ v ∧ 19 ≤ t := by
  have ht : 19 ≤ t := by omega
  refine ⟨?_,ht⟩
  apply Classical.byContradiction
  intro h
  have hcase : v=0 ∨ v=1 ∨ v=2 ∨ v=3 ∨ v=4 ∨ v=5 ∨ v=6 ∨ v=7 := by omega
  rcases hcase with h|h|h|h|h|h|h|h <;> subst v <;> simp at hcomplete <;> omega

/-- Counts of edges with odd positive excess, and of all singular edges. -/
def odds (xs : List Nat) : Nat := (xs.filter fun x => x % 2 == 1).length
def singular (xs : List Nat) : Nat := (xs.filter fun x => x != 0).length

theorem excess_parity (xs : List Nat) : xs.sum % 2 = (odds xs) % 2 := by
  induction xs with
  | nil => decide
  | cons a xs ih =>
    by_cases h : a%2=1
    · simp [odds, h] at ih ⊢
      omega
    · have h0 : a%2=0 := by omega
      simp [odds, h0] at ih ⊢
      omega

theorem excess_singular_bound (xs : List Nat) : 2*singular xs ≤ xs.sum + odds xs := by
  induction xs with
  | nil => decide
  | cons a xs ih =>
    by_cases h : a=0
    · simp [h, singular, odds] at ih ⊢
      omega
    · by_cases h' : a%2=1
      · simp [h, h', singular, odds] at ih ⊢
        omega
      · have h0 : a%2=0 := by omega
        simp [h, h0, singular, odds] at ih ⊢
        omega

theorem excess_odd_bound (xs : List Nat) : odds xs ≤ xs.sum := by
  induction xs with
  | nil => decide
  | cons a xs ih =>
    by_cases h : a%2=1
    · simp [odds, h] at ih ⊢
      omega
    · have h0 : a%2=0 := by omega
      simp [odds, h0] at ih ⊢
      omega

theorem excess_eq_odd_all_one (xs : List Nat) (h : xs.sum=odds xs) :
    ∀ x ∈ xs, x≤1 := by
  induction xs with
  | nil => simp
  | cons a xs ih =>
    have hb := excess_odd_bound xs
    by_cases ha : a%2=1
    · have he : a+xs.sum=1+odds xs := by simpa [odds,ha,Nat.add_comm] using h
      have h1 : a=1 := by omega
      have h2 : xs.sum=odds xs := by omega
      intro x hx
      simp only [List.mem_cons] at hx
      rcases hx with rfl|hx
      · omega
      · exact ih h2 x hx
    · have h0 : a%2=0 := by omega
      have he : a+xs.sum=odds xs := by simpa [odds,h0] using h
      have h1 : a=0 := by omega
      have h2 : xs.sum=odds xs := by omega
      intro x hx
      simp only [List.mem_cons] at hx
      rcases hx with rfl|hx
      · omega
      · exact ih h2 x hx

/-- The nonzero odd-excess edges form a graph cycle mod 2, so their number
    is either zero or at least three. In small excess only forests or
    three/four-edge simple cycles can occur. The topology is proved in text. -/
theorem excess_pattern (xs : List Nat) (hs : xs.sum≤4)
    (hgraph : odds xs=0 ∨ 3≤odds xs) :
    (singular xs≤2) ∨ (xs.sum=odds xs ∧ (xs.sum=3 ∨ xs.sum=4) ∧
      ∀ x ∈ xs, x≤1) := by
  have hp := excess_parity xs
  have hb := excess_odd_bound xs
  have hc := excess_singular_bound xs
  rcases hgraph with h|h
  · left; omega
  · right
    have he : xs.sum=odds xs := by omega
    exact ⟨he,by omega,excess_eq_odd_all_one xs he⟩

/-- Degree-three edge cancellation modulo four forces two odd coefficients
    and one coefficient congruent to two, including arbitrary orientation signs
    (replace each signed coefficient by its nonzero residue). -/
theorem mod4_degree3 (a b c : Fin 4) :
    a.val≠0 → b.val≠0 → c.val≠0 → (a.val+b.val+c.val)%4=0 →
    a.val%2+b.val%2+c.val%2=2 := by decide +revert

theorem mod4_degree2 (a b : Fin 4) :
    (a.val+b.val)%4=0 → a.val%2=b.val%2 := by decide +revert

/-- In the normalized odd disk/even Moebius band case with singular cycle k,
    d,m count interior labels; a,b count available non-cycle edges between
    boundary labels allocated to the two components. These inequalities are
    impossible at <=8 original vertices. -/
theorem disk_mobius_small_impossible (k d m a b : Nat)
    (hk : k=3 ∨ k=4) (hv : k+d+m≤8)
    (ha : a+b+k ≤ k*(k-1)/2)
    (hd : 3*d+2*k-3 ≤ k*d+d*(d-1)/2+a)
    (hm : 3*m+k ≤ k*m+m*(m-1)/2+b) : False := by
  rcases hk with h|h <;> subst k <;> simp at ha hd hm
  · have hdc : d=0 ∨ d=1 ∨ d=2 ∨ d=3 ∨ d=4 ∨ d=5 := by omega
    have hmc : m=0 ∨ m=1 ∨ m=2 ∨ m=3 ∨ m=4 ∨ m=5 := by omega
    rcases hdc with h|h|h|h|h|h <;> subst d <;> simp at hd hv <;>
      rcases hmc with h|h|h|h|h|h <;> subst m <;> simp at hm hv <;> omega
  · have hdc : d=0 ∨ d=1 ∨ d=2 ∨ d=3 ∨ d=4 := by omega
    have hmc : m=0 ∨ m=1 ∨ m=2 ∨ m=3 ∨ m=4 := by omega
    rcases hdc with h|h|h|h|h <;> subst d <;> simp at hd hv <;>
      rcases hmc with h|h|h|h|h <;> subst m <;> simp at hm hv <;> omega

#print axioms excess_rank
#print axioms small_vertex_cases
#print axioms three_torsion_bounds
#print axioms four_small_edge_cases
#print axioms four_torsion_bounds
#print axioms excess_pattern
#print axioms mod4_degree3
#print axioms mod4_degree2
#print axioms disk_mobius_small_impossible

end SmallPrimeTorsion50

namespace SmallPrimeWitness50

set_option maxRecDepth 100000
set_option maxHeartbeats 0

abbrev Edge := Nat × Nat
abbrev Triangle := Nat × Nat × Nat

def tris3 : List Triangle := [
 (1,2,5),(1,2,7),(1,3,5),(1,3,6),(1,4,6),(1,4,8),(1,7,8),
 (2,4,7),(2,4,8),(2,5,8),(3,4,5),(3,4,8),(3,6,8),(4,5,6),
 (4,5,7),(5,6,8),(5,7,8)]
def tris4 : List Triangle := [
 (1,2,3),(1,2,5),(1,3,7),(1,4,5),(1,4,8),(1,7,8),
 (2,3,8),(2,5,6),(2,6,7),(2,7,8),(3,4,5),(3,4,8),
 (3,5,6),(3,6,7),(4,5,7),(4,6,7),(4,6,8),(5,6,8),(5,7,8)]

def tEdges : Triangle → List Edge
  | (a,b,c) => [(a,b),(a,c),(b,c)]
def edges (ts : List Triangle) : List Edge := (ts.flatMap tEdges).eraseDups

def verts (ts : List Triangle) : List Nat :=
  (ts.flatMap fun (a,b,c) => [a,b,c]).eraseDups

def tGood : Triangle → Bool
  | (a,b,c) => decide (1≤a ∧ a<b ∧ b<c ∧ c≤8)

def tree3 : List Edge := [(1,2),(1,3),(1,4),(1,5),(1,6),(1,7),(1,8)]
def tree4 : List Edge := [(1,2),(1,3),(1,4),(1,5),(2,6),(1,7),(1,8)]
def treeGood (ts : List Triangle) (tree : List Edge) : Bool :=
  tree.length == 7 && tree.all (fun e => (edges ts).contains e && decide (1≤e.1 ∧ e.1<e.2 ∧ e.2≤8)) &&
  (List.range' 2 7).all (fun v => (tree.filter fun e => e.2==v).length==1)

def witnessGood (ts : List Triangle) (tree : List Edge) : Bool :=
  ts.all tGood && decide ts.Nodup && (verts ts).length == 8 && treeGood ts tree

def coeff (e : Edge) : Triangle → Int
  | (a,b,c) => if e==(a,b) || e==(b,c) then 1 else if e==(a,c) then -1 else 0

def presentation (ts : List Triangle) (tree : List Edge) : List (List Int) :=
  ((edges ts).filter fun e => !tree.contains e).map fun e => ts.map (coeff e)

def unitPivot (A : List (List Int)) : Option (Nat × Nat) :=
  ((List.range A.length).flatMap fun i => (List.range (A[i]?.getD []).length).map fun j => (i,j)).find? fun (i,j) =>
    let x := (A[i]?.getD [])[j]?.getD 0
    x==1 || x == -1

def entry (A : List (List Int)) (i j : Nat) : Int := (A[i]?.getD [])[j]?.getD 0

def eliminate (A : List (List Int)) (i j : Nat) : List (List Int) :=
  ((List.range A.length).filter (· != i)).map fun r =>
    ((List.range (A[r]?.getD []).length).filter (· != j)).map fun c =>
      entry A r c - entry A r j * entry A i j * entry A i c

def reduce (fuel : Nat) (A : List (List Int)) : Nat × List (List Int) :=
  match fuel with
  | 0 => (0,A)
  | fuel+1 =>
    match unitPivot A with
    | none => (0,A)
    | some (i,j) => let (n,B) := reduce fuel (eliminate A i j); (n+1,B)

theorem witness3 : witnessGood tris3 tree3 = true ∧
  (verts tris3).length=8 ∧ (edges tris3).length=24 ∧ tris3.length=17 ∧
  (reduce 17 (presentation tris3 tree3) = (16,[[3]]) ∨
    reduce 17 (presentation tris3 tree3) = (16,[[-3]])) := by decide

theorem witness4 : witnessGood tris4 tree4 = true ∧
  (verts tris4).length=8 ∧ (edges tris4).length=26 ∧ tris4.length=19 ∧
  (reduce 19 (presentation tris4 tree4) = (18,[[4]]) ∨
    reduce 19 (presentation tris4 tree4) = (18,[[-4]])) := by decide

#print axioms witness3
#print axioms witness4

end SmallPrimeWitness50
