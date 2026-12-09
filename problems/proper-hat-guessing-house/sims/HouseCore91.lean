import Std
import Std.Tactic

namespace House91
abbrev Color (q : Nat) := Fin q

structure Rule (q : Nat) where
  U : Color q → Color q → Color q → Color q
  T : Color q → Color q → Color q → Color q
  R : Color q → Color q → Color q
  F : Color q → Color q → Color q
  G : Color q → Color q → Color q

def Proper {q : Nat} (u v w a b : Color q) : Prop :=
  u ≠ v ∧ u ≠ w ∧ v ≠ w ∧ u ≠ a ∧ a ≠ b ∧ b ≠ v

def Wins {q : Nat} (r : Rule q) : Prop :=
  ∀ u v w a b, Proper u v w a b →
  r.U v w a = u ∨ r.T u w b = v ∨ r.R u v = w ∨ r.F u b = a ∨ r.G v a = b

def t1 (x y : Fin 5) : Fin 5 :=
  let d := y - x
  x + (#[0,3,3,1,1] : Array (Fin 5))[d.val]!
def t2 (x y : Fin 5) : Fin 5 :=
  let d := y - x
  x + (#[0,2,1,4,1] : Array (Fin 5))[d.val]!

theorem triangle5 : ∀ u v w : Fin 5, u ≠ v → u ≠ w → v ≠ w →
    t1 v w = u ∨ t1 u w = v ∨ t2 u v = w := by decide

def fiveRule : Rule 5 := ⟨fun v w _ => t1 v w, fun u w _ => t1 u w, t2, fun _ _ => 0, fun _ _ => 0⟩

theorem fiveWins : Wins fiveRule := by
  intro u v w a b h
  rcases triangle5 u v w h.1 h.2.1 h.2.2.1 with h | h | h
  · exact Or.inl h
  · exact Or.inr (Or.inl h)
  · exact Or.inr (Or.inr (Or.inl h))

-- If the rectangle has m,n <= 5, and each row/column can cover
-- at most one non-diagonal pair, then its complement cover has >= 4 slots.
theorem fourSlots (m n k : Nat) (hm : m ≤ 5) (hn : n ≤ 5)
    (hk1 : k ≤ m) (hk2 : k ≤ n) (h : m*n ≤ m+n+k) : m+n ≤ 6 := by
  have hm' : m=0 ∨ m=1 ∨ m=2 ∨ m=3 ∨ m=4 ∨ m=5 := by omega
  have hn' : n=0 ∨ n=1 ∨ n=2 ∨ n=3 ∨ n=4 ∨ n=5 := by omega
  rcases hm' with rfl|rfl|rfl|rfl|rfl|rfl <;>
    rcases hn' with rfl|rfl|rfl|rfl|rfl|rfl <;> omega

-- With both special positions still present, the intersection misses one
-- distinct element on each side. Equality forces a 1-by-5 rectangle.
theorem zeroExtreme (m n k : Nat) (hm : m ≤ 5) (hn : n ≤ 5)
    (hs : m+n = 6) (hk1 : k+1 ≤ m) (hk2 : k+1 ≤ n)
    (h : m*n ≤ m+n+k) : (m=1 ∧ n=5) ∨ (m=5 ∧ n=1) := by
  have hm' : m=0 ∨ m=1 ∨ m=2 ∨ m=3 ∨ m=4 ∨ m=5 := by omega
  have hn' : n=0 ∨ n=1 ∨ n=2 ∨ n=3 ∨ n=4 ∨ n=5 := by omega
  rcases hm' with rfl|rfl|rfl|rfl|rfl|rfl <;>
    rcases hn' with rfl|rfl|rfl|rfl|rfl|rfl <;> omega

#print axioms triangle5
#print axioms fiveWins
#print axioms fourSlots
#print axioms zeroExtreme
end House91
