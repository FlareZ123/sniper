import Std

/- Arithmetic/finite interfaces for the triangle-incidence-six normalization.
   The link graph classification, surface normalization, singular graph walks,
   and Mayer-Vietoris theorem are proved analytically in the manuscript. -/
namespace TriangleSix24

-- Three distinct paths in a simple theta link: positive lengths, at most
-- one of length one, sum at most six. These are precisely the profiles.
theorem theta_profiles (a b c : Nat)
    (ha : 1 ≤ a) (hab : a ≤ b) (hbc : b ≤ c)
    (hb : 2 ≤ b) (hs : a+b+c ≤ 6) :
    (a,b,c) = (1,2,2) ∨ (a,b,c) = (1,2,3) ∨ (a,b,c) = (2,2,2) := by
  have hc : c ≤ 3 := by omega
  have ha' : a = 1 ∨ a = 2 := by omega
  have hb' : b = 2 := by omega
  have hc' : c = 2 ∨ c = 3 := by omega
  rcases ha' with h|h <;> rcases hc' with j|j <;> subst a <;> subst b <;> subst c <;> simp_all

-- Curvature budget at each theta vertex; at most one zero path.
theorem theta_curvature (a b c : Nat)
    (ha : 1 ≤ a) (hab : a ≤ b) (hbc : b ≤ c)
    (hb : 2 ≤ b) (hs : a+b+c ≤ 6) :
    c ≤ 3 ∧ 3 ≤ (3-a)+(3-b)+(3-c) ∧ b ≤ 2 := by
  omega

theorem theta_zero_unique (a b c : Nat)
    (ha : 1 ≤ a) (hab : a ≤ b) (hbc : b ≤ c)
    (hb : 2 ≤ b) (hs : a+b+c ≤ 6) :
    (if a = 3 then 1 else 0) + (if b = 3 then 1 else 0) +
      (if c = 3 then 1 else 0) ≤ (1 : Nat) := by
  have hb' : b ≤ 2 := by omega
  by_cases h : c = 3 <;> simp [show a ≠ 3 by omega, show b ≠ 3 by omega, h]

-- A singular cycle has at least three vertices. A boundary that collects
-- all the curvature of its three sheets cannot bound a normalized disk.
theorem cycle_full_budget (m total : Nat) (hm : 3 ≤ m)
    (ht : 3*m ≤ total) : 6 < total := by omega

-- A projected K4-link boundary walk has length at most three. Length-three
-- disks spend their entire six-unit curvature budget on K4 visits.
theorem branch_walk_budget (visits other : Nat) (h : 2*visits+other ≤ 6) :
    visits ≤ 3 ∧ (visits = 3 → other = 0) := by omega

-- A complete support component of size three is the double triangle.
theorem double_triangle (x y z : Nat)
    (h1 : x+y = 4) (h2 : y+z = 4) (h3 : z+x = 4) :
    x = 2 ∧ y = 2 ∧ z = 2 := by omega

-- A two-vertex complete support has either four parallel edges or two
-- parallel edges and one loop at both ends.
theorem two_vertex_support (e l r : Nat) (he : 0 < e)
    (hl : e+2*l = 4) (hr : e+2*r = 4) :
    (e=4 ∧ l=0 ∧ r=0) ∨ (e=2 ∧ l=1 ∧ r=1) := by omega

-- Support adjacency is transitive after adding equality, from the turn
-- condition on distinct neighbors. This is the entire clique-component step.
theorem support_transitive {V : Type} (adj : V → V → Prop)
    (sym : ∀ a b, adj a b → adj b a)
    (turn : ∀ a b c, adj b a → adj b c → a ≠ c → adj a c) :
    ∀ a b c, (a = b ∨ adj a b) → (b = c ∨ adj b c) → (a = c ∨ adj a c) := by
  intro a b c hab hbc
  rcases hab with rfl | hab
  · exact hbc
  rcases hbc with rfl | hbc
  · exact Or.inr hab
  by_cases h : a = c
  · exact Or.inl h
  · exact Or.inr (turn a b c (sym a b hab) hbc h)

-- The actual local 2-sphere/three-sheet link constraints are not modeled
-- as an axiom here. The following finite theorem checks the literal
-- six-vertex projective-plane triangulation used for the cap-six witness.
def rpTriangles : List (List Nat) :=
  [[0,1,2],[0,1,3],[0,2,4],[0,3,5],[0,4,5],
   [1,2,5],[1,3,4],[1,4,5],[2,3,4],[2,3,5]]

def rpDualFacets : List (List Nat) :=
  (List.range 6).map fun v =>
    (List.range 10).filter fun i => (rpTriangles[i]!).contains v

def suspendedFacets : List (List Nat) :=
  rpDualFacets.flatMap fun f => [f ++ [10],f ++ [11]]

def edgeDegree (F : List (List Nat)) (u : Nat) : Nat :=
  (F.filter fun f => f.contains u).length

theorem rp_literal_degrees :
    rpDualFacets.length = 6 ∧
    (List.range 10).all (fun u => edgeDegree rpDualFacets u == 3) = true ∧
    rpDualFacets.all (fun f => f.length == 5) = true := by decide

theorem suspension_literal_degrees :
    suspendedFacets.length = 12 ∧
    suspendedFacets.all (fun f => f.length == 6) = true ∧
    (List.range 12).all (fun u => edgeDegree suspendedFacets u == 6) = true := by decide

-- Every one of the 15 edges occurs in exactly two triangles, and all 6
-- vertex links are cycles (degrees two and exactly five link edges, with
-- five vertices, forces a single cycle in a simple graph).
def rpEdgeDegree (u v : Nat) : Nat :=
  (rpTriangles.filter fun t => t.contains u && t.contains v).length

theorem rp_literal_edges :
    (List.range 6).all (fun u => (List.range 6).all (fun v =>
      if u < v then rpEdgeDegree u v == 2 else true)) = true := by decide

theorem rp_literal_vertices :
    (List.range 6).all (fun u => edgeDegree rpTriangles u == 5) = true := by decide

#print axioms theta_profiles
#print axioms theta_curvature
#print axioms theta_zero_unique
#print axioms cycle_full_budget
#print axioms branch_walk_budget
#print axioms double_triangle
#print axioms two_vertex_support
#print axioms support_transitive
#print axioms rp_literal_degrees
#print axioms suspension_literal_degrees
#print axioms rp_literal_edges
#print axioms rp_literal_vertices
end TriangleSix24
