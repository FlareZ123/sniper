import Std.Tactic

set_option warningAsError true

theorem seven_world_contradiction (p t : Nat) (hp : p = 49)
    (ht : 147 <= t) (hcap : 2*t <= 3*p + 7*18 + 20) : False := by omega

theorem seven_world_integer_cap (p t : Nat) (hp : p = 49)
    (hcap : 2*t <= 3*p + 7*18 + 20) : t <= 146 := by omega

theorem low_target_caps (p t : Nat) (hp : p <= 3)
    (h0 : p <= 1 -> t <= 7) (h1 : 2 <= p -> t <= 12) :
    2*t <= 3*p + 18 := by omega

theorem six_high_cap (p t : Nat) (hp : 14 <= p) (ht : t <= 30) :
    2*t <= 3*p + 18 := by omega

theorem seven_high_cap (p t : Nat) (hp : 17 <= p) (ht : t <= 35) :
    2*t <= 3*p + 20 := by omega

#print axioms seven_world_contradiction
#print axioms seven_world_integer_cap
#print axioms low_target_caps
#print axioms six_high_cap
#print axioms seven_high_cap
