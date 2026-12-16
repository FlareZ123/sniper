import Std
namespace C4RepeatedWitness
set_option maxRecDepth 100000
set_option maxHeartbeats 0
abbrev Table := Array (Array Nat)
def colours := List.range 8
def hit (T : Table) (i l r c : Nat) : Bool := ((T[i]![8*l+r]! / 2^c) % 2 == 1)
def legal (T : Table) : Bool := (List.range 4).all fun i => colours.all fun l => colours.all fun r =>
  ((colours.filter fun c => hit T i l r c).length == 2) && !hit T i l r l && !hit T i l r r
def covers (T : Table) (required : Nat → Nat → Nat → Nat → Bool) : Bool := colours.all fun a => colours.all fun b => colours.all fun c => colours.all fun d =>
  !(a != b && b != c && c != d && d != a && required a b c d) ||
    hit T 0 d b a || hit T 1 a c b || hit T 2 b d c || hit T 3 c a d
def costAt (T : Table) (i c : Nat) : Nat := (colours.flatMap fun l => colours.filter fun r => hit T i l r c).length
def selectedRepeated (a b c d : Nat) : Bool := a == 0 || c == 0 || a == c || b == d
def radiusThree (a b c d : Nat) : Bool := a == 0 || b == 1 || c == 0 || d == 1
def marginal (T : Table) (i a b : Nat) : Nat := (colours.filter fun d => hit T i d b a).length + (colours.filter fun d => hit T i b d a).length
def radius3 : Table := #[
  #[6, 12, 10, 6, 6, 6, 6, 6, 12, 5, 80, 20, 68, 5, 5, 65, 10, 9, 3, 3, 3, 3, 3, 3, 6, 129, 3, 3, 3, 3, 3, 3, 6, 33, 3, 3, 3, 3, 3, 3, 6, 12, 3, 3, 3, 3, 3, 3, 6, 12, 3, 3, 3, 3, 3, 3, 6, 12, 3, 3, 3, 3, 3, 3],
  #[20, 12, 24, 144, 12, 12, 20, 24, 12, 5, 9, 5, 5, 5, 5, 5, 136, 9, 3, 3, 3, 3, 3, 3, 192, 5, 3, 3, 3, 3, 3, 3, 12, 5, 3, 3, 3, 3, 3, 3, 12, 5, 3, 3, 3, 3, 3, 3, 34, 5, 3, 3, 3, 3, 3, 3, 12, 5, 3, 3, 3, 3, 3, 3],
  #[6, 12, 10, 6, 6, 6, 6, 6, 12, 12, 9, 20, 12, 5, 17, 9, 10, 136, 3, 3, 3, 3, 3, 3, 6, 65, 3, 3, 3, 3, 3, 3, 6, 96, 3, 3, 3, 3, 3, 3, 6, 72, 3, 3, 3, 3, 3, 3, 6, 12, 3, 3, 3, 3, 3, 3, 6, 68, 3, 3, 3, 3, 3, 3],
  #[12, 12, 24, 18, 10, 10, 12, 18, 12, 5, 9, 5, 5, 5, 5, 5, 192, 9, 3, 3, 3, 3, 3, 3, 96, 5, 3, 3, 3, 3, 3, 3, 160, 5, 3, 3, 3, 3, 3, 3, 192, 5, 3, 3, 3, 3, 3, 3, 160, 5, 3, 3, 3, 3, 3, 3, 96, 5, 3, 3, 3, 3, 3, 3]
]
def repeat33 : Table := #[
  #[18, 192, 160, 192, 160, 192, 160, 48, 192, 17, 40, 33, 65, 65, 136, 96, 192, 17, 40, 33, 65, 65, 136, 96, 192, 192, 160, 132, 66, 66, 160, 68, 192, 129, 136, 3, 3, 3, 132, 36, 192, 68, 192, 68, 68, 68, 144, 68, 144, 136, 136, 160, 136, 136, 136, 36, 96, 17, 40, 96, 65, 65, 40, 96],
  #[68, 72, 192, 132, 96, 136, 132, 68, 68, 72, 144, 132, 192, 9, 160, 12, 66, 17, 9, 33, 66, 66, 24, 80, 130, 17, 130, 144, 130, 3, 144, 65, 68, 65, 136, 132, 96, 192, 12, 68, 66, 9, 17, 20, 3, 3, 20, 10, 6, 20, 136, 20, 40, 10, 12, 24, 6, 20, 17, 17, 96, 3, 36, 48],
  #[192, 24, 24, 130, 10, 18, 10, 72, 20, 72, 72, 5, 12, 144, 20, 72, 18, 48, 48, 130, 34, 18, 18, 34, 48, 17, 17, 5, 160, 144, 20, 65, 6, 33, 33, 5, 36, 130, 6, 33, 6, 9, 9, 5, 12, 130, 6, 9, 132, 40, 40, 132, 40, 132, 12, 40, 6, 17, 17, 3, 3, 18, 18, 3],
  #[96, 96, 80, 48, 96, 80, 20, 48, 12, 132, 80, 144, 12, 80, 9, 33, 160, 96, 130, 33, 160, 10, 3, 34, 96, 36, 144, 33, 36, 129, 129, 36, 136, 40, 129, 33, 136, 72, 3, 3, 72, 192, 129, 144, 9, 72, 5, 10, 40, 12, 129, 160, 160, 12, 17, 17, 72, 68, 34, 18, 72, 80, 6, 6]
]
theorem repeated33 : legal repeat33 = true ∧ covers repeat33 selectedRepeated = true ∧ costAt repeat33 0 0 + costAt repeat33 2 0 = 33 := by decide
theorem local18 : legal radius3 = true ∧ covers radius3 radiusThree = true ∧ hit radius3 0 1 1 0 = true ∧ hit radius3 1 0 0 1 = false ∧ hit radius3 2 1 1 0 = false ∧ hit radius3 3 0 0 1 = false ∧ marginal radius3 0 0 1 + marginal radius3 1 1 0 + marginal radius3 2 0 1 + marginal radius3 3 1 0 = 18 := by decide
#print axioms repeated33
#print axioms local18
end C4RepeatedWitness
