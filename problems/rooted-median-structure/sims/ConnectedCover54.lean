import Std

set_option maxRecDepth 10000
set_option maxHeartbeats 10000000

namespace ConnectedCover54

-- A finite walk in an arbitrary edge relation.
inductive Walk {V : Type} (R : V → V → Prop) : V → V → Prop where
  | nil (x : V) : Walk R x x
  | cons {x y z : V} : R x y → Walk R y z → Walk R x z

-- Every edge except e preserves a cut label, so no alternate walk
-- can join the endpoints of e. Applied to each spanning-tree edge
-- of one axis square: other axes preserve its coordinate, and the
-- other edges in that axis tree preserve the corresponding tree cut.
theorem walk_preserves_cut {V : Type} {R : V → V → Prop}
    (cut : V → Bool) (h : ∀ x y, R x y → cut x = cut y)
    {x y : V} (w : Walk R x y) : cut x = cut y := by
  induction w with
  | nil _ => rfl
  | cons hxy _ ih => exact (h _ _ hxy).trans ih

def OtherEdge {V E : Type} (u v : E → V) (e : E) (x y : V) : Prop :=
  ∃ f, f ≠ e ∧ ((x = u f ∧ y = v f) ∨ (x = v f ∧ y = u f))

theorem axis_tree_edge_bridge {V E J A : Type}
    (u v : E → V) (axis : E → J) (coord : V → J → A)
    (e : E) (cut : A → Bool)
    (other : ∀ f j, j ≠ axis f → coord (u f) j = coord (v f) j)
    (same : ∀ f, f ≠ e → axis f = axis e →
      cut (coord (u f) (axis e)) = cut (coord (v f) (axis e)))
    (cross : cut (coord (u e) (axis e)) ≠ cut (coord (v e) (axis e))) :
    ¬ Walk (OtherEdge u v e) (u e) (v e) := by
  let c : V → Bool := fun x => cut (coord x (axis e))
  have h : ∀ x y, OtherEdge u v e x y → c x = c y := by
    intro x y he
    obtain ⟨f, hf, hp⟩ := he
    have heq : c (u f) = c (v f) := by
      by_cases haxis : axis f = axis e
      · exact same f hf haxis
      · exact congrArg cut (other f (axis e) (Ne.symm haxis))
    rcases hp with ⟨rfl,rfl⟩ | ⟨rfl,rfl⟩
    · exact heq
    · exact heq.symm
  intro w
  exact cross (walk_preserves_cut c h w)

-- If m distinct noncanonical axis squares contribute a union forest
-- with 3m edges and c components, at most m union vertices lie in the
-- mandatory inflation. At most two demanded incidences per axis are bad.
theorem bad_square_strict_charge (m c total inBase extra bad : Nat)
    (hTotal : total = 3*m+c) (hPart : total = inBase+extra)
    (hBase : inBase ≤ m) (hBad : bad ≤ 2*m) (hc : 0<c) : bad < extra := by
  omega

-- Good selected edges have c components in the projected tree. Each
-- connector direction is unselected; two steps are needed per connector.
theorem connector_charge (k r c n : Nat)
    (hConn : c ≤ r+1) (hSize : 1+2*(k+r) ≤ n) : 2*k+c ≤ n := by
  omega

theorem connector_strict_charge (k r c n : Nat)
    (hConn : c ≤ r+1) (hSize : 1+2*(k+r) ≤ n) (hc : 2≤c) : 2*k+c < n := by
  omega

theorem global_cover_charge (B extra N g good bad tau : Nat)
    (hExtra : bad ≤ extra) (hN : 4*g+good ≤ N)
    (hCover : tau ≤ good+bad) : B+4*g+tau ≤ B+extra+N := by omega

theorem global_cover_strict (B extra N g good bad tau : Nat)
    (hExtra : bad < extra) (hN : 4*g+good ≤ N)
    (hCover : tau ≤ good+bad) : B+4*g+tau < B+extra+N := by omega

-- A concrete K4-free seven-internal-vertex gadget. Vertices 1..7
-- are edges 03,04,12,13,14,23,24 of K5 minus 01,02,34.
-- Vertex 0 is the external port. Five star triangles give one
-- incidence at the port and exactly two at every internal vertex.
def gadget : List (List (Fin 8)) :=
  [[0,1,2],[3,4,5],[3,6,7],[1,4,6],[2,5,7]]

def adj (a b : Fin 8) : Bool :=
  (a != b) && gadget.any (fun T => T.contains a && T.contains b)

def appearances (a : Fin 8) : Nat :=
  (gadget.filter (fun T => T.contains a)).length

theorem gadget_triangle_sizes : ∀ T ∈ gadget, T.length = 3 ∧ T.Nodup := by decide

theorem gadget_multiplicities : ∀ a : Fin 8,
    appearances a = if a = 0 then 1 else 2 := by decide

theorem gadget_k4_free : ∀ a b c d : Fin 8,
    ¬ (adj a b = true ∧ adj a c = true ∧ adj a d = true ∧
       adj b c = true ∧ adj b d = true ∧ adj c d = true) := by decide

def allVertices : List (Fin 8) := [0,1,2,3,4,5,6,7]

def degree (a : Fin 8) : Nat := (allVertices.filter (adj a)).length

theorem gadget_degrees : ∀ a : Fin 8,
    degree a = if a = 0 then 2 else 4 := by decide

-- All internal vertices are covered twice, any triangle has three
-- incidences and the only external vertex of the gadget is the port.
theorem forced_single_port (k t : Nat) (hk : k≤2)
    (ht : 14+k=3*t) : k=1 := by omega

theorem at_least_seven_cliques (deg tri : Nat) (hd : 4≤deg) (ht : 2≤tri) :
    7 ≤ 1+deg+tri := by omega

theorem thin_switch_strict (old new c : Nat)
    (h : new+c ≤ old+6) (hc : 6<c) : new<old := by omega

theorem triangle_count_exact (n groups incidence : Nat)
    (hI : incidence=2*n) (hCap : incidence≤3*groups)
    (hThreshold : 3*groups≤2*n) : incidence=3*groups := by omega

#print axioms walk_preserves_cut
#print axioms axis_tree_edge_bridge
#print axioms bad_square_strict_charge
#print axioms connector_charge
#print axioms connector_strict_charge
#print axioms global_cover_charge
#print axioms global_cover_strict
#print axioms gadget_triangle_sizes
#print axioms gadget_multiplicities
#print axioms gadget_k4_free
#print axioms gadget_degrees
#print axioms forced_single_port
#print axioms at_least_seven_cliques
#print axioms thin_switch_strict
#print axioms triangle_count_exact

end ConnectedCover54
