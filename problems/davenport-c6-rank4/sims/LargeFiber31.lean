import Lean

-- In the large-fiber proof, a, b count fourfold and threefold labels;
-- c, d count twofold and single labels.
def capBound (r : Nat) : Nat :=
  match r with
  | 0 => 0
  | 1 => 1
  | 2 => 2
  | 3 => 6
  | _ => 32

def quadCase (a b c d : Nat) : Bool :=
  !(1 <= a && a + b <= 4 && b+c+d <= capBound (4-a) &&
    c <= capBound (4-a-b)) || 4*a+3*b+2*c+d <= 16

def smallSupportTripleCase (b c d : Nat) : Bool :=
  !(1 <= b && b <= 4 && b+c+d <= 8 && c <= capBound (4-b)) ||
    3*b+2*c+d <= 16

theorem quadCaseChecked :
  (List.range 5).all (fun a => (List.range 5).all (fun b =>
    (List.range 7).all (fun c => (List.range 7).all (fun d =>
      quadCase a b c d)))) = true := by decide

theorem smallSupportTripleChecked :
  (List.range 5).all (fun b => (List.range 9).all (fun c =>
    (List.range 9).all (fun d => smallSupportTripleCase b c d))) = true := by decide

theorem sixCapConcurrency : 45 > 2 * (25 - 6) := by decide

theorem threeDisjointSecants (w1 w2 w3 : Nat)
    (h1 : 1 <= w1) (h2 : 1 <= w2) (h3 : 1 <= w3)
    (h : 2 <= w1 ∧ 2 <= w2 ∨ 2 <= w1 ∧ 2 <= w3 ∨ 2 <= w2 ∧ 2 <= w3) :
    5 <= w1+w2+w3 := by omega

theorem largeFiberSlots (m : Nat) (hm : 9 <= m) (hn : m <= 13) :
    m + (13-m) = 13 ∧ 13 > 12 := by omega

#print axioms quadCaseChecked
#print axioms smallSupportTripleChecked
#print axioms sixCapConcurrency
#print axioms threeDisjointSecants
#print axioms largeFiberSlots
