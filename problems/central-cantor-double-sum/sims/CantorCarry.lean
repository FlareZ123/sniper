import Std
namespace CantorCarry
def Allowed (b d : Nat) : Prop := d = 0 ∨ (2 ≤ d ∧ d ≤ b) ∨ d = b+2
def Edge (b e c c' : Nat) : Prop :=
  c' ≤ b*c+e ∧ Allowed b (b*c+e-c')
theorem edge00 (b e : Nat) (hb : 5 ≤ b) (he : e < b) :
    Edge b e 0 0 ↔ e = 0 ∨ 2 ≤ e := by
  simp [Edge, Allowed]
  omega
theorem edge01 (b e : Nat) (hb : 5 ≤ b) (he : e < b) :
    Edge b e 0 1 ↔ e = 1 ∨ 3 ≤ e := by
  simp [Edge, Allowed]
  omega
theorem edge10 (b e : Nat) (hb : 5 ≤ b) (he : e < b) :
    Edge b e 1 0 ↔ e = 0 ∨ e = 2 := by
  simp [Edge, Allowed]
  omega
theorem edge11 (b e : Nat) (hb : 5 ≤ b) (he : e < b) :
    Edge b e 1 1 ↔ e = 0 ∨ e = 1 ∨ e = 3 := by
  simp [Edge, Allowed]
  omega
theorem word14 (b : Nat) (hb : 5 ≤ b) (c k t : Nat)
    (hc : c ≤ 1) (hk : k ≤ 1) (ht : t ≤ 1) :
    ¬ (Edge b 1 c k ∧ Edge b 4 k t) := by
  have h1 : 1 < b := by omega
  have h4 : 4 < b := by omega
  have hc' : c = 0 ∨ c = 1 := by omega
  have hk' : k = 0 ∨ k = 1 := by omega
  have ht' : t = 0 ∨ t = 1 := by omega
  rcases hc' with rfl | rfl <;> rcases hk' with rfl | rfl <;>
    rcases ht' with rfl | rfl <;>
    simp [edge00, edge01, edge10, edge11, hb, h1, h4]
def next (b e : Nat) (s : Bool × Bool) : Bool × Bool :=
  ( (s.1 && (e == 0 || 2 ≤ e)) || (s.2 && (e == 0 || e == 2)),
    (s.1 && (e == 1 || 3 ≤ e)) || (s.2 && (e == 0 || e == 1 || e == 3)) )
def A : Bool × Bool := (true,false)
def B : Bool × Bool := (false,true)
def C : Bool × Bool := (true,true)
def count (b : Nat) (s t : Bool × Bool) : Nat :=
  ((List.range b).filter (fun e => next b e s == t)).length
theorem matrix8 :
    [count 8 A A, count 8 A B, count 8 A C,
     count 8 B A, count 8 B B, count 8 B C,
     count 8 C A, count 8 C B, count 8 C C] =
    [2,1,5,1,2,1,1,1,6] := by decide
theorem charpoly8 (x : Int) :
    (x-2)*((x-2)*(x-6)-1) - (-1)*((-1)*(x-6)-(-1)*(-1)) +
      (-5)*((-1)*(-1)-(x-2)*(-1)) = (x-1)*(x*x-9*x+12) := by
  grind
#print axioms edge00
#print axioms edge01
#print axioms edge10
#print axioms edge11
#print axioms word14
#print axioms matrix8
#print axioms charpoly8
end CantorCarry
