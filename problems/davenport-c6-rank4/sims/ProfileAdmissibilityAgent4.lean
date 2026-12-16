import Std

def choose : Nat -> List Nat -> List (List Nat)
  | 0, _ => [[]]
  | _ + 1, [] => []
  | n + 1, x :: xs => (choose n xs).map (fun p => x :: p) ++ choose (n + 1) xs

def hit (w g : Nat) : Bool :=
  let bits := (List.range 4).foldl (fun s i =>
    if Nat.testBit w i && Nat.testBit g i then s + 1 else s) 0
  bits % 2 == 1

def gap (c1 c2 : Nat) (p : List Nat) (w : Nat) : Int :=
  (List.range 12).foldl (fun s i =>
    let g := i + 4
    if hit w g then
      let d : Int := if g == c1 || g == c2 then -1 else if p.contains g then 1 else 0
      s + 1 - 2*d
    else s) 0

def profiles (c1 c2 : Nat) : List (List Nat) :=
  choose 5 ((List.range 12).map (fun i => i + 4) |>.filter (fun g => g != c1 && g != c2))

def admissible (c1 c2 : Nat) (p : List Nat) : Bool :=
  (List.range 16).all (fun w => decide (gap c1 c2 p w >= 0))

def goodProfiles (c1 c2 : Nat) : List (List Nat) :=
  (profiles c1 c2).filter (admissible c1 c2)

theorem caseA_count : (goodProfiles 5 8).length = 75 := by native_decide
theorem caseA_forced : (goodProfiles 5 8).all (fun p => p.contains 13) = true := by native_decide
theorem caseB_count : (goodProfiles 5 12).length = 75 := by native_decide
theorem caseB_forced : (goodProfiles 5 12).all (fun p => p.contains 9) = true := by native_decide
