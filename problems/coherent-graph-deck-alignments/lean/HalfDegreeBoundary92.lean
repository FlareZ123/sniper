import Std
namespace Boundary92
set_option maxRecDepth 10000
set_option maxHeartbeats 0
abbrev E := List (Nat × Nat)
def edge (es : E) (u v : Fin 8) : Bool := es.contains (min u.val v.val, max u.val v.val)
def hEdge (miss : E) (u v : Fin 8) : Bool := u.val < 7 && v.val < 7 && u != v && !edge miss u v
def phi (maps : List (List Nat)) (i u : Fin 8) : Fin 8 := ⟨maps[i.val]![u.val]! % 8, Nat.mod_lt _ (by decide)⟩
def miss1 : E := [(0,1),(2,3),(3,4),(4,5),(5,6)]
def miss2 : E := [(0,1),(1,2),(3,4),(4,5),(5,6)]
def g1 : E := [(0,4),(0,5),(0,6),(0,7),(1,2),(1,3),(1,4),(1,6),(2,4),(2,5),(2,6),(3,5),(3,6),(3,7),(4,7),(5,7)]
def g2 : E := [(0,3),(0,5),(0,6),(0,7),(1,3),(1,4),(1,6),(1,7),(2,3),(2,4),(2,5),(2,6),(3,5),(4,6),(4,7),(5,7)]
def f1 : List E := [[(0,2),(0,3),(1,5),(4,6)],[(0,2),(0,3),(1,5),(4,6)],[(0,4),(1,6),(2,6),(3,5)],[(0,5),(1,6),(2,4),(3,6)],[(0,5),(1,2),(2,4),(3,6)],[(0,6),(1,3),(1,4),(2,5)],[(0,4),(1,3),(2,5),(2,6)],[(0,6),(1,2),(1,4),(3,5)]]
def f2 : List E := [[(0,2),(0,4),(1,5),(3,6)],[(0,2),(0,5),(1,4),(3,6)],[(0,3),(1,4),(2,6),(3,5)],[(0,6),(1,5),(2,3),(4,6)],[(0,3),(1,6),(2,4),(2,5)],[(0,6),(1,3),(2,4),(2,5)],[(0,4),(1,6),(2,6),(3,5)],[(0,5),(1,3),(2,3),(4,6)]]
def maps1 : List (List Nat) := [[2,7,0,3,4,6,5,1],[0,1,2,3,4,5,6,7],[3,2,1,5,4,6,7,0],[2,0,4,5,6,7,1,3],[0,3,4,6,5,1,7,2],[4,3,1,0,2,7,6,5],[6,5,0,1,7,2,3,4],[5,1,7,2,0,3,4,6]]
def maps2 : List (List Nat) := [[3,6,7,0,4,5,1,2],[0,1,2,6,5,4,3,7],[4,5,1,3,6,7,2,0],[5,4,0,2,7,3,6,1],[6,5,1,7,2,0,4,3],[3,4,0,5,1,2,7,6],[5,1,0,3,6,7,2,4],[4,0,1,2,7,3,6,5]]
def perms (maps : List (List Nat)) : Prop := (∀ i u v : Fin 8, phi maps i u = phi maps i v → u=v) ∧ (∀ i j : Fin 8, phi maps i 7 = phi maps j 7 → i=j)
def cards (miss g : E) (fs : List E) (maps : List (List Nat)) : Prop := ∀ i u v : Fin 8, (hEdge miss u v && !edge fs[i.val]! u v) = (edge g (phi maps i u) (phi maps i v) && phi maps i u != phi maps i 7 && phi maps i v != phi maps i 7)
def double (miss : E) (fs : List E) : Prop := ∀ u v : Fin 8, fs.countP (fun f => edge f u v) = (if hEdge miss u v then 2 else 0)
def regular (g : E) : Prop := ∀ u : Fin 8, (List.finRange 8).countP (edge g u) = 4

theorem first_perm : perms maps1 := by unfold perms; decide
theorem second_perm : perms maps2 := by unfold perms; decide
theorem first_cards : cards miss1 g1 f1 maps1 := by unfold cards; decide
theorem second_cards : cards miss2 g2 f2 maps2 := by unfold cards; decide
theorem first_double : double miss1 f1 := by unfold double; decide
theorem second_double : double miss2 f2 := by unfold double; decide
theorem first_regular : regular g1 := by unfold regular; decide
theorem second_regular : regular g2 := by unfold regular; decide
#print axioms first_perm
#print axioms second_perm
#print axioms first_cards
#print axioms second_cards
#print axioms first_double
#print axioms second_double
#print axioms first_regular
#print axioms second_regular
end Boundary92
