import Std
set_option warningAsError true
set_option maxHeartbeats 0

namespace CriticPortPairs

def x (a b : Bool) : Nat := if a = b then 0 else 1

def cut (a b c d u v p q : Bool) : Nat :=
  x u a + x u b + x v c + x v d + x p a + x p c +
  x q b + x q d + x u v + x p q

theorem internal_max (a b c d u v p q : Bool) :
    cut a b c d u v p q ≤ 8 := by
  cases a <;> cases b <;> cases c <;> cases d <;>
  cases u <;> cases v <;> cases p <;> cases q <;> decide

theorem ab : cut true true false false false true true false = 8 := by decide
theorem ac : cut true false true false true false false true = 8 := by decide
theorem bd : cut false true false true true false true false = 8 := by decide
theorem cd : cut false false true true true false true false = 8 := by decide
theorem uniform_ports : cut true true true true false false false false = 8 := by decide

theorem half_rank_budget (k : Nat) :
    12*k + 1 - 8*k = 4*k + 1 := by omega

theorem ring_excess (k : Nat) (h : 2 ≤ k) :
    4*k + k > 4*k + 1 := by omega

def exitDist (h a b c d : Nat) : Nat :=
  min (min (h+a) (h+b)) (min (h+c) (h+d))

theorem common_ports (h h' a b c d : Nat) (eq : h = h') :
    exitDist h a b c d = exitDist h' a b c d := by rw [eq]

#print axioms internal_max
#print axioms ab
#print axioms ac
#print axioms bd
#print axioms cd
#print axioms uniform_ports
#print axioms half_rank_budget
#print axioms ring_excess
#print axioms common_ports
end CriticPortPairs
