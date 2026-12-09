import Std

namespace NeutralTypes71

abbrev Pos := Fin 7

def plus (x : Pos) (n : Nat) : Pos := Fin.ofNat 7 (x.val + n)
def Adj (x y : Pos) : Prop := y = plus x 1 \/ y = plus x 6
def Dist3 (x y : Pos) : Prop := y = plus x 3 \/ y = plus x 4
def Sel (h x : Pos) : Prop := x = plus h 2 \/ x = plus h 5
def Triple (i x : Pos) : Prop := x = i \/ Sel i x

instance (x y : Pos) : Decidable (Adj x y) := inferInstanceAs (Decidable (_ \/ _))
instance (x y : Pos) : Decidable (Dist3 x y) := inferInstanceAs (Decidable (_ \/ _))
instance (h x : Pos) : Decidable (Sel h x) := inferInstanceAs (Decidable (_ \/ _))
instance (i x : Pos) : Decidable (Triple i x) := inferInstanceAs (Decidable (_ \/ _))

theorem pair_selects_both : forall x y : Pos, Dist3 x y ->
    Exists fun h : Pos => Sel h x /\ Sel h y := by decide

theorem marked_leaf_rotation : forall x y : Pos, Dist3 x y ->
    Exists fun h : Pos => Exists fun a : Pos => Sel h y /\ Sel h a /\ a != y /\
      Not (Sel h x) /\ Adj x h /\ Adj x a := by decide

theorem triple_type_endpoints : forall i x y : Pos,
    Triple i x -> Triple i y -> Dist3 x y ->
    ((x = plus i 2 /\ y = plus i 5) \/ (x = plus i 5 /\ y = plus i 2)) := by decide

theorem other_boundary_not_selected_at_hole : forall x y : Pos,
    Dist3 x y -> Not (Sel x y) /\ x != y := by decide

theorem distant_boundary_pair : forall j x y : Pos,
    Dist3 x y -> x != j -> y != j -> Not (Adj j x) -> Not (Adj j y) ->
    ((x = plus j 2 /\ y = plus j 5) \/ (x = plus j 5 /\ y = plus j 2)) := by decide

theorem type_pair_unique : forall i j : Pos,
    ((plus i 2 = plus j 2 /\ plus i 5 = plus j 5) \/
     (plus i 2 = plus j 5 /\ plus i 5 = plus j 2)) -> i = j := by decide

#print axioms pair_selects_both
#print axioms marked_leaf_rotation
#print axioms triple_type_endpoints
#print axioms other_boundary_not_selected_at_hole
#print axioms distant_boundary_pair
#print axioms type_pair_unique

end NeutralTypes71
