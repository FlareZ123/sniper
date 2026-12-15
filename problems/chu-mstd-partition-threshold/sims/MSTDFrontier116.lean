import Std

def sums (a : List Int) : List Int := (a.flatMap (fun x => a.map (x + ·))).eraseDups
def diffs (a : List Int) : List Int := (a.flatMap (fun x => a.map (x - ·))).eraseDups
def excess (a : List Int) : Int := (sums a).length - (diffs a).length

def P38 : List (List Int) := [
  [9,11,13,17,18,19,24,26,28],
  [0,4,6,8,14,22,30,32,36],
  [1,5,7,15,23,29,31,33,37],
  [2,3,10,12,16,20,21,25,27,34,35]]

def P47 : List (List Int) := [
  [0,2,3,4,7,11,12,14],
  [13,15,16,17,20,24,25,27],
  [19,21,22,26,29,30,31,33],
  [32,34,35,36,39,43,44,46],
  [1,5,6,8,9,10,18,23,28,37,38,40,41,42,45]]

def interval (n : Nat) : List Int := (List.range n).map Int.ofNat

theorem witness38 : P38.length = 4 ∧ P38.flatten.length = 38 ∧ (interval 38).all (fun x => P38.flatten.contains x) = true ∧ P38.map excess = [1,1,1,1] := by decide

theorem witness47 : P47.length = 5 ∧ P47.flatten.length = 47 ∧ (interval 47).all (fun x => P47.flatten.contains x) = true ∧ P47.map excess = [1,1,1,1,1] := by decide

-- The exact nonlargest class size cap used by the search for four classes.
theorem cap4 (n a b c d : Nat) (hn : n ≤ 39) (ha : 8 ≤ a) (hab : a ≤ b) (_hbc : b ≤ c) (hcd : c ≤ d) (hs : a+b+c+d=n) : c ≤ 11 := by omega

theorem cap5 (n a b c d e : Nat) (hn : n ≤ 47) (ha : 8 ≤ a) (hab : a ≤ b) (hbc : b ≤ c) (_hcd : c ≤ d) (hde : d ≤ e) (hs : a+b+c+d+e=n) : d ≤ 11 := by omega

theorem fourLower (a b c d : Nat) (ha : 8 ≤ a) (hb : 8 ≤ b) (hc : 8 ≤ c) (hd : 8 ≤ d) : 32 ≤ a+b+c+d := by omega

theorem fiveLower (a b c d e : Nat) (ha : 8 ≤ a) (hb : 8 ≤ b) (hc : 8 ≤ c) (hd : 8 ≤ d) (he : 8 ≤ e) : 40 ≤ a+b+c+d+e := by omega

#print axioms witness38
#print axioms witness47
#print axioms cap4
#print axioms cap5
#print axioms fourLower
#print axioms fiveLower
