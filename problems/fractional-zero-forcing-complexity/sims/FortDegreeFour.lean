import Std

def bit (b : Bool) : Nat := if b then 1 else 0

def ok3 (a b c : Bool) : Prop := bit a + bit b + bit c != 1

theorem gate_project (s a b x y : Bool) :
    ok3 a a x -> ok3 b b y -> ok3 s x y ->
    bit s + 2 * bit a + 2 * bit b != 1 := by
  cases s <;> cases a <;> cases b <;> cases x <;> cases y <;> simp [ok3, bit]

theorem gate_lift (s a b : Bool) :
    bit s + 2 * bit a + 2 * bit b != 1 ->
    ok3 a a (s && a) /\ ok3 b b (s && b) /\ ok3 s (s && a) (s && b) := by
  cases s <;> cases a <;> cases b <;> simp [ok3, bit]

theorem gate_domination (a x : Bool) : ok3 a a x -> bit x <= bit a := by
  cases a <;> cases x <;> simp [ok3, bit]

theorem ordinary_leaf (checker hit leaf : Bool) :
    (checker = true -> leaf = true) ->
    (checker = false -> hit = true -> leaf = true) ->
    hit = true -> leaf = true := by
  cases checker <;> cases hit <;> cases leaf <;> decide

#print axioms gate_project
#print axioms gate_lift
#print axioms gate_domination
#print axioms ordinary_leaf
