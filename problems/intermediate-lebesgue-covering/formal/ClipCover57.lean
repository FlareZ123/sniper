import Std
namespace ClipCover57
-- Unreduced rational syntax; positive denominators for these closed expressions.
structure Q where
  num : Int
  den : Int
instance (n : Nat) : OfNat Q n := ⟨⟨Int.ofNat n, 1⟩⟩
instance : Add Q := ⟨fun a b => ⟨a.num*b.den+b.num*a.den, a.den*b.den⟩⟩
instance : Neg Q := ⟨fun a => ⟨-a.num, a.den⟩⟩
instance : Sub Q := ⟨fun a b => a + (-b)⟩
instance : Mul Q := ⟨fun a b => ⟨a.num*b.num, a.den*b.den⟩⟩
instance : Div Q := ⟨fun a b => ⟨a.num*b.den, a.den*b.num⟩⟩
instance : Pow Q Nat := ⟨fun a n => ⟨a.num^n, a.den^n⟩⟩
instance : LT Q := ⟨fun a b => a.num*b.den < b.num*a.den⟩
instance (a b : Q) : Decidable (a < b) := inferInstanceAs (Decidable (a.num*b.den < b.num*a.den))
set_option maxRecDepth 10000
set_option maxHeartbeats 0

theorem near_radius : (529/1000 : Q)^2 < 9/32-1/1000 ∧
    (53/100 : Q)^2 < 9/32 ∧ (531/1000 : Q)^2 > 9/32 := by decide

theorem weight_margins : (328/1000 : Q)^2 < (1/32-1/1000)/(9/32-1/1000) ∧
    (8/9 : Q) / ((7/25)*(1/3+328/1000)) < 49/10 ∧
    (3 : Q)*(49/10)/(4*(1+328/1000)) < 3 ∧
    (1/4 : Q)-3/1000 > 24/100 ∧
    (1/4 : Q)+9/1000 < 26/100 := by decide

theorem pair_and_boundary : (1/32-1/1000 : Q)*2/(26/100) > 23/100 ∧
    (8/9 : Q)/1000 < (3/100)^2 ∧
    (23/100 : Q)-(1/8)^2 > (46/100)^2 ∧
    (1/32 : Q)+(4/100)^2 < (19/100)^2 ∧
    (19/100 : Q)+1/8 < 529/1000 := by decide

theorem face_and_tilt : (173/1000 : Q)^2 < 1/32-1/1000 ∧
    (499/1000 : Q)^2 < 1/4-(8/9)/1000 ∧
    (39/1000 : Q)+16*(531/1000)/1000+9/100 < 138/1000 ∧
    ((499-138)/1000 : Q)/2 > 18/100 ∧
    (99/100 : Q)^2 < 63/64 ∧
    (18/100 : Q)*(99/100) > 7/40 ∧
    (1/4 : Q)-(1/4-(8/9)/1000)*(63/64) < 48/10000 ∧
    (48/10000 : Q)/(2*(7/40)) < 14/1000 ∧
    (173/1000 : Q)/8 > 14/1000 := by decide

theorem pole_sign : (8/1000 : Q)/(9/32-1/1000) < (17/100)^2 ∧
    (985/1000 : Q)^2 < 1-(17/100)^2 ∧
    (992/1000 : Q)^2 < 63/64 ∧
    (529/1000 : Q)*((985/1000)*(992/1000)-(17/100)*(1/8)) > 1/2 := by decide

theorem replacement_margins : (1/4 : Q)*(1-1/5)+(1/5)*(9/32)/(1-1/5) < 9/32-1/1000 ∧
    (9/32 : Q)/(1-1/5)^2-1/4 > 1/6 ∧
    (173/1000 : Q)*(1-268/1000)/(268/1000)*(99/100)-(531/1000)/8 > 4/10 ∧
    (173/1000 : Q)*(1-((1-(244/1000)/(1/4))/(244/1000))) > 155/1000 ∧
    (177/1000 : Q)*(1+((268/1000)/(247/1000)-1)/(244/1000)) < 239/1000 ∧
    (155/1000 : Q)*(99/100)-(531/1000)/8 > 87/1000 ∧
    (239/1000 : Q)+(531/1000)/8 < 306/1000 := by decide

theorem cap_margins : (2 : Q)*(531/1000)*(9/10000) < 1/1000 ∧
    (2 : Q)*(531/1000)*(9/10000) < (31/1000)^2 ∧
    -(2/3 : Q)*(531/1000)-31/1000 > -4/10 ∧
    (31/1000 : Q) < 87/1000 ∧
    (2/3 : Q)*(53/100)-31/1000 > 306/1000 ∧
    (1/16 : Q)+(9/10)^2 < 8/9 ∧ (5/81 : Q) < 1/16 := by decide

def sqlo : Q := 1414213562/1000000000
theorem exact_volume_comparison : sqlo^2 < 2 ∧
    (13 : Q)*(355/113)/(96*sqlo) + (4*582476637864 : Q)/(20000^3)
     - (2*(314159/100000)/3+14/45)*(9/10000)*(3*sqlo/8-9/10000)^2 < 5915/10000 := by decide

#print axioms near_radius
#print axioms weight_margins
#print axioms pair_and_boundary
#print axioms face_and_tilt
#print axioms pole_sign
#print axioms replacement_margins
#print axioms cap_margins
#print axioms exact_volume_comparison
end ClipCover57
