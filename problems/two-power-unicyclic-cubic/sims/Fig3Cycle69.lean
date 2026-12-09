/-!
Finite certificate for the graph K in Figure 3 of Pirzada--Shah--Baskoro
(2022), "On 2-power unicyclic cubic graphs".

Vertex labels:
  0=A (top), 1=U (inner left), 2=D (bottom right), 3=R (outer right),
  4=B (centre), 5=L (outer left), 6=C (bottom left), 7=V (inner right).
The two degree-2 vertices are C=6 and D=2. Edges are recorded once,
with the smaller endpoint first.
-/

def fig3Edges : List (Prod Nat Nat) :=
  [(0, 1), (0, 4), (0, 7), (1, 2), (1, 7), (2, 3),
   (3, 4), (3, 5), (4, 5), (5, 6), (6, 7)]

def adjacent (a b : Nat) : Bool :=
  fig3Edges.contains (a, b) || fig3Edges.contains (b, a)

def vertices : List Nat := [0, 1, 2, 3, 4, 5, 6, 7]
def degree (v : Nat) : Nat :=
  (vertices.filter (fun w => adjacent v w)).length

theorem fig3_degrees :
  [degree 0, degree 1, degree 2, degree 3, degree 4, degree 5, degree 6, degree 7]
    = [3, 3, 2, 3, 3, 3, 2, 3] := by decide

def cycle : List Nat := [0, 1, 2, 3, 4, 5, 6, 7]
theorem cycle_vertices_distinct : cycle.Nodup := by decide
theorem cycle_length : cycle.length = 8 := by decide

def cycleEdgesPresent : Bool :=
  adjacent 0 1 && adjacent 1 2 && adjacent 2 3 && adjacent 3 4 &&
  adjacent 4 5 && adjacent 5 6 && adjacent 6 7 && adjacent 7 0

theorem cycle_edges_present : cycleEdgesPresent = true := by decide

#print axioms fig3_degrees
#print axioms cycle_vertices_distinct
#print axioms cycle_length
#print axioms cycle_edges_present