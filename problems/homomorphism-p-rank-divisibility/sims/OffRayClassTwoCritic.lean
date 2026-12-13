import Lean

namespace OffRayClassTwoCritic

def V2 := Bool × Bool
def V3 := Bool × Bool × Bool

def q2 (v : V2) : Bool := v.1 && v.2
def q3 (v : V3) : Bool := (v.1 && v.2.1) ^^ v.2.2
def b2 (v w : V2) : Bool := (v.1 && w.2) ^^ (v.2 && w.1)
def b3 (v w : V3) : Bool := b2 (v.1, v.2.1) (w.1, w.2.1)
def add2 (v w : V2) : V2 := (v.1 ^^ w.1, v.2 ^^ w.2)
def add3 (v w : V3) : V3 := (v.1 ^^ w.1, v.2.1 ^^ w.2.1, v.2.2 ^^ w.2.2)

theorem polar2 (a b c d : Bool) :
    q2 (add2 (a,b) (c,d)) = (q2 (a,b) ^^ q2 (c,d) ^^ b2 (a,b) (c,d)) := by
  cases a <;> cases b <;> cases c <;> cases d <;> decide

theorem polar3 (a b c d e f : Bool) :
    q3 (add3 (a,b,c) (d,e,f)) = (q3 (a,b,c) ^^ q3 (d,e,f) ^^ b3 (a,b,c) (d,e,f)) := by
  cases a <;> cases b <;> cases c <;> cases d <;> cases e <;> cases f <;> decide

theorem incompatible2 (a b c d : Bool)
    (ha : q2 (a,b) = false) (hb : q2 (c,d) = false)
    (hne1 : (a,b) ≠ (false,false)) (hne2 : (c,d) ≠ (false,false))
    (hne : (a,b) ≠ (c,d)) : b2 (a,b) (c,d) = true := by
  cases a <;> cases b <;> cases c <;> cases d <;> simp_all [q2,b2]

theorem incompatible3 (a b c d e f : Bool)
    (ha : q3 (a,b,c) = false) (hb : q3 (d,e,f) = false)
    (hne1 : (a,b,c) ≠ (false,false,false)) (hne2 : (d,e,f) ≠ (false,false,false))
    (hne : (a,b,c) ≠ (d,e,f)) : b3 (a,b,c) (d,e,f) = true := by
  cases a <;> cases b <;> cases c <;> cases d <;> cases e <;> cases f <;> simp_all [q3,b3,b2]

theorem mod_two_line (k : Nat) (hk : k ≥ 1) : (2*(4*k)-1) % 2 = 1 := by omega

theorem mod_three_line (k : Nat) (hk : k ≥ 1) : (3*(4*k)-2) % 4 = 2 := by omega

theorem two_power_mod_four (d : Nat) : 2^(d+2) = 4*2^d := by
  rw [Nat.pow_succ, Nat.pow_succ]
  omega

#print axioms polar2
#print axioms polar3
#print axioms incompatible2
#print axioms incompatible3
#print axioms mod_two_line
#print axioms mod_three_line
#print axioms two_power_mod_four

end OffRayClassTwoCritic
