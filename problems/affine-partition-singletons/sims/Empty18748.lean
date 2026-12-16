import Std
set_option maxHeartbeats 0
set_option maxRecDepth 10000
namespace Empty18748
-- A coincident-copy pair is counted in 18 rather than one direction.
theorem lightNoCollisions : forall a b c : Fin 19,
    b.val <= 2 -> c.val <= 6 -> a.val + b.val <= 18 ->
    8*a.val + 36*b.val = 136 + 17*c.val -> c.val = 0 := by decide

theorem lightTypes : forall a b : Fin 19,
    b.val <= 2 -> a.val + b.val <= 18 ->
    8*a.val+36*b.val = 136 ->
    (a.val,b.val) = (17,0) ∨ (a.val,b.val) = (8,2) := by decide

-- Unweighted radial-row elementary-symmetric obstruction parameters.
theorem lineCapParameters (a rho : Nat) (ha : 12 <= a) (ha' : a <= 16)
    (hr : 17+rho <= 10+a) :
    rho < 17+rho-a ∧ 17+rho-a <= 10 ∧ 17+rho-a < 6+rho := by omega

-- In a constant-residue class, if a>=7, any rich class uses at least seven collisions.
theorem richClassCost : forall a r : Fin 12,
    7 <= a.val -> r.val < a.val -> 7 <= (a.val-r.val)*(r.val+1) := by decide

-- Heavy 34-slice A-only (abs coefficient 1): exact pair budget.
theorem heavyPairObstruction : forall (n : Fin 3) (r : Fin 5) (u : Fin 16) (c : Fin 7),
    n.val <= 2 -> c.val <= 6 ->
    (u.val = 0 ∨ u.val = 8 ∨ u.val = 15) ->
    r.val + n.val <= c.val ->
    (u.val = 8 -> 2 <= c.val) ->
    (n.val > 0 -> r.val <= 2*n.val) ->
    (n.val = 0 -> r.val = 0) ->
    7+c.val = 7*n.val+r.val+u.val -> False := by decide

-- Split heavy centre count modulo 17: at most two rich rows in all directions.
theorem splitCentreOne : forall n : Fin 3,
    (52-n.val) % 17 = 34%17 -> n.val = 1 := by decide
theorem splitCentreTwo : forall n : Fin 3,
    (36-n.val) % 17 = 34%17 -> n.val = 2 := by decide
theorem splitPairObstruction (c : Nat) (h : c <= 6) :
    561+17*c < 578+2*119 := by omega

#print axioms lightNoCollisions
#print axioms lightTypes
#print axioms lineCapParameters
#print axioms richClassCost
#print axioms heavyPairObstruction
#print axioms splitCentreOne
#print axioms splitCentreTwo
#print axioms splitPairObstruction
end Empty18748
