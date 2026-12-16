import Std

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

def termsA : List (List Nat × Int) := [
  ([4,6,7,10,13], 1), ([4,6,10,11,13], 1),
  ([4,6,10,12,13], -2), ([4,9,10,11,13], 1)]

def termsB : List (List Nat × Int) := [
  ([4,6,7,8,9], -1), ([4,6,7,9,11], 1),
  ([4,6,7,9,13], 1), ([4,6,8,9,11], -2),
  ([4,6,9,10,11], 1), ([4,8,9,10,11], 1)]

def forbidden (c1 c2 s f w : Nat) : Bool :=
  (w != 0) && (hit w c1 || hit w c2 || (hit w s && hit w f))

def coefficientAt (c1 c2 : Nat) (terms : List (List Nat × Int)) (w : Nat) : Int :=
  terms.foldl (fun acc t => if gap c1 c2 t.1 w == 0 then acc + t.2 else acc) 0

def allAdmissible (c1 c2 : Nat) (terms : List (List Nat × Int)) : Bool :=
  terms.all (fun t => (List.range 16).all (fun w => decide (gap c1 c2 t.1 w >= 0)))

def allForbiddenCancel (c1 c2 s f : Nat) (terms : List (List Nat × Int)) : Bool :=
  (List.range 16).all (fun w =>
    if forbidden c1 c2 s f w then coefficientAt c1 c2 terms w == 0 else true)

def coefficientSum (terms : List (List Nat × Int)) : Int :=
  terms.foldl (fun acc t => acc + t.2) 0

def incidenceVector (c1 c2 : Nat) (terms : List (List Nat × Int)) : List Int :=
  (List.range 16).map (fun w => coefficientAt c1 c2 terms w)

theorem caseA_admissible : allAdmissible 5 8 termsA = true := by native_decide
theorem caseA_normalized : coefficientSum termsA = 1 := by native_decide
theorem caseA_forbidden_cancel : allForbiddenCancel 5 8 4 12 termsA = true := by native_decide
theorem caseA_incidence_vector : incidenceVector 5 8 termsA = [1,0,2,0,0,0,0,0,0,0,0,0,0,0,0,0] := by native_decide

theorem caseB_admissible : allAdmissible 5 12 termsB = true := by native_decide
theorem caseB_normalized : coefficientSum termsB = 1 := by native_decide
theorem caseB_forbidden_cancel : allForbiddenCancel 5 12 4 8 termsB = true := by native_decide
theorem caseB_incidence_vector : incidenceVector 5 12 termsB = [1,0,2,0,0,0,0,0,0,0,0,0,0,0,0,0] := by native_decide
