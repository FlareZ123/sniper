import Std.Tactic

def bitDot (g w : Nat) : Bool := ((List.range 4).countP (fun i => (g.testBit i && w.testBit i))) % 2 == 1

def gapsOn (marked extras : List Nat) : List Int :=
  (List.range 16).map (fun w =>
    ((List.range' 4 12).filter (fun g => !marked.contains g && bitDot g w)).foldl
      (fun s g => s + (if extras.contains g then -1 else 1)) 0)

-- Pair deletion: same row and cross row representatives.
theorem pairProfiles :
  ([([4,5],[13,14,15]),([4,8],[13,14,15])] : List (List Nat × List Nat)).all
    (fun x => (gapsOn x.1 x.2).all (fun n => n >= 0)) = true := by decide

-- Triple deletion: four binary automorphism classes.
theorem tripleProfiles :
  ([([4,5,6],[7,11,12]),([4,5,8],[12,13,15]),
    ([4,8,12],[13,14,15]),([4,8,13],[12,14,15])] : List (List Nat × List Nat)).all
    (fun x => (gapsOn x.1 x.2).all (fun n => n >= 0)) = true := by decide

-- Exact degree budget for the Boolean-slice contradiction.
theorem sliceBudget (p m : Int) (hp : p >= 5) (hm : m >= p) (hcap : 2*m <= 3*p-5) :
  let r := 2*m+1-2*p
  let d := m-p+1
  0 <= d ∧ d <= r ∧ r < p := by omega

theorem tripleDegree (p m : Int) :
  3*(p-1) - (4*p-7-m+3) = m-p+1 := by omega

theorem sameScalarTotal (p : Int) : 2*(p-1)+3 = 2*p+1 := by omega

#print axioms pairProfiles
#print axioms tripleProfiles
#print axioms sliceBudget
#print axioms tripleDegree
#print axioms sameScalarTotal
