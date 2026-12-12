import Std

namespace AllAPorts10
abbrev C := Fin 4

def part (x : C) (b : Bool) : Nat := if b then x.val else 0

-- Balanced pair/triple groups are minimal nonempty zero-sum blocks.
-- Thus an F2 dependence of D rows must include every child incident
-- to any internal group it meets, or none of them.
theorem pair_propagation : forall (x : C) (a b : Bool),
    x.val != 0 -> ((part x a ^^^ part x b) = 0 <-> a = b) := by decide
theorem triple_propagation : forall (x y z : C) (a b c : Bool),
    x.val != 0 -> y.val != 0 -> z.val != 0 ->
    x != y -> x != z -> y != z ->
    (((part x a ^^^ part y b) ^^^ part z c) = 0 <-> a = b /\ b = c) := by decide

-- A swap on a selected two-color occurrence pair preserves a group
-- pair or triple. A swap on only one occurrence of an unselected
-- pair at a D port leaves its required inequality satisfied.
def sw (a b x : C) : C := if x = a then b else if x = b then a else x

theorem swap_pair : forall a b x : C,
    a.val != 0 -> b.val != 0 -> x.val != 0 ->
    ((sw a b x).val ^^^ (sw a b x).val) = 0 := by decide
theorem swap_triple : forall a b x y z : C,
    a.val != 0 -> b.val != 0 -> x.val != 0 -> y.val != 0 -> z.val != 0 ->
    x != y -> x != z -> y != z ->
    (((sw a b x).val ^^^ (sw a b y).val) ^^^ (sw a b z).val) = 0 := by decide
theorem swap_break : forall a b c : C,
    a.val != 0 -> b.val != 0 -> c.val != 0 -> a != b -> a != c -> b != c ->
    sw a b a = b /\ sw a b a != c /\ sw a b b = a /\ sw a b b != c := by decide

-- Each of the three two-color cycle systems has d port edges, and
-- every full cycle has at least two such edges. There are 2(d-1)
-- child breaks. For d>=5 two child breaks share some full cycle.
theorem cut_pigeonhole (d c1 c2 c3 : Nat) (hd : 5 <= d)
    (h1 : 2*c1 <= d) (h2 : 2*c2 <= d) (h3 : 2*c3 <= d) :
    c1+c2+c3 < 2*(d-1) := by omega

-- A list-tight tree component of ordinary triple blocks and
-- special 2-vertex fixed-color blocks has m+2 external missing slots.
-- With f fixed occurrences in distinct triples and f+u<=3, there
-- is no tight tree when f>=2; otherwise it is a singleton block.
theorem tight_slots (m s e u : Nat) (he : e+1=m+s)
    (hs : 3*m+2*s=2*e+u) : u=m+2 := by omega

theorem fixed_budget (f u m : Nat) (hf : 2 <= f) (hb : f+u<=3) :
    u < m+2 := by omega

end AllAPorts10
#print axioms AllAPorts10.pair_propagation
#print axioms AllAPorts10.triple_propagation
#print axioms AllAPorts10.swap_pair
#print axioms AllAPorts10.swap_triple
#print axioms AllAPorts10.swap_break
#print axioms AllAPorts10.cut_pigeonhole
#print axioms AllAPorts10.tight_slots
#print axioms AllAPorts10.fixed_budget
