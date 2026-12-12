import Std

/- Agent 2: exact eight-colour proper C4 one-colour opposite-strip witness.
   Table indexing: i = player, 8*l+r = ordered neighbour colours.
   Mask bit c records whether colour c is guessed. -/
namespace C4OppositeStrip
set_option maxRecDepth 100000
set_option maxHeartbeats 0

def tables : Array (Array Nat) := #[
  #[6, 12, 10, 6, 6, 6, 6, 6, 12, 36, 24, 20, 9, 5, 5, 5, 10, 136, 192, 18, 129, 65, 129, 65, 6, 132, 192, 66, 130, 66, 130, 66, 6, 160, 192, 96, 130, 66, 160, 96, 6, 132, 10, 6, 6, 6, 6, 6, 6, 36, 24, 6, 9, 3, 3, 3, 6, 36, 24, 6, 9, 3, 3, 3],
  #[6, 12, 10, 6, 12, 10, 18, 12, 20, 5, 9, 5, 5, 5, 5, 5, 48, 9, 3, 3, 3, 3, 3, 3, 34, 5, 3, 3, 3, 3, 3, 3, 34, 5, 3, 3, 3, 3, 3, 3, 20, 5, 3, 3, 3, 3, 3, 3, 18, 5, 3, 3, 3, 3, 3, 3, 40, 5, 3, 3, 3, 3, 3, 3],
  #[6, 12, 10, 6, 6, 6, 6, 6, 12, 144, 24, 132, 132, 12, 144, 20, 10, 96, 96, 66, 10, 3, 34, 96, 6, 65, 65, 66, 6, 3, 3, 65, 6, 12, 10, 130, 132, 3, 6, 6, 6, 12, 10, 192, 132, 3, 6, 6, 6, 5, 10, 130, 132, 3, 3, 3, 6, 5, 10, 66, 6, 3, 3, 3],
  #[24, 20, 24, 20, 12, 12, 130, 66, 24, 5, 9, 5, 5, 5, 5, 5, 40, 9, 3, 3, 3, 3, 3, 3, 48, 5, 3, 3, 3, 3, 3, 3, 40, 5, 3, 3, 3, 3, 3, 3, 24, 5, 3, 3, 3, 3, 3, 3, 48, 5, 3, 3, 3, 3, 3, 3, 36, 5, 3, 3, 3, 3, 3, 3]]

def palette := List.range 8

def guess (i l r c : Nat) : Bool := ((tables[i]![8*l+r]! / 2^c) % 2 == 1)

def legal : Bool := (List.range 4).all fun i => palette.all fun l => palette.all fun r =>
  ((palette.filter fun c => guess i l r c).length == 2) && !guess i l r l && !guess i l r r

def proper (a b c d : Nat) : Bool := a != b && b != c && c != d && d != a

def covered (a b c d : Nat) : Bool := guess 0 d b a || guess 1 a c b || guess 2 b d c || guess 3 c a d

def stripCheck : Bool := palette.all fun a => palette.all fun b => palette.all fun c => palette.all fun d =>
  !(proper a b c d && (a == 0 || c == 0)) || covered a b c d

def cost (i : Nat) : Nat := (palette.flatMap fun l => palette.filter fun r => guess i l r 0).length

theorem legal_two : legal = true := by decide

theorem covers_opposite_strip : stripCheck = true := by decide

theorem cost_exact : cost 0 = 16 ∧ cost 2 = 16 := by decide

theorem disjoint_repeated_odd : (palette.filter fun c => guess 1 0 0 c && guess 3 0 0 c).isEmpty = true := by decide

#print axioms legal_two
#print axioms covers_opposite_strip
#print axioms cost_exact
#print axioms disjoint_repeated_odd
end C4OppositeStrip
