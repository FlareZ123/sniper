import Lean

/-! Supporting finite logic and arithmetic for the aggregate motif proof.
These are not a formalization of the analytic or stochastic theorem. -/
namespace AggregateMotif32

theorem earlier_private {V : Type} (A B : V -> Prop) (x y : V)
    (hx : A x) (hy : A y) (hne : Not (x = y))
    (hinter : forall u v, A u -> B u -> A v -> B v -> u = v) :
    Exists (fun w => A w /\ Not (B w)) := by
  by_cases hb : B x
  · have hn : Not (B y) := fun h => hne (hinter x y hx hb hy h)
    exact ⟨y, hy, hn⟩
  · exact ⟨x, hx, hb⟩

theorem dissipative_absorption (L Q err : Int)
    (hL : 4*L >= Q) (hErr : 8*err <= Q) : 2*err <= L := by omega

theorem root_role_count (self single double : Nat) :
    3*self + single + 2*double =
      self+self+self + single + double+double := by omega

theorem young_identity (a b : Int) :
    a*a*a + 2*b*b*b - 3*a*b*b = (a-b)*(a-b)*(a+2*b) := by
  grind

#print axioms earlier_private
#print axioms dissipative_absorption
#print axioms root_role_count
#print axioms young_identity
end AggregateMotif32
