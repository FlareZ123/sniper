/-! Kernel-checked finite uniform-cover obstruction profile for 142123134102. -/
namespace UniformWitness142123

def word : List Nat := [1,4,2,1,2,3,1,3,4,1,0,2]
def inMask (F c : Nat) : Bool := decide ((F / (2^c)) % 2 = 1)
def segment (w : List Nat) (s t : Nat) : List Nat := (w.drop s).take (t-s)
def insertAt (w : List Nat) (g c : Nat) : List Nat := w.take g ++ [c] ++ w.drop g
def absDiff (a b : Nat) : Nat := if a ≤ b then b-a else a-b
def parikhEq (q : Nat) (u v : List Nat) : Bool :=
  (List.range q).all (fun c => decide (u.count c = v.count c))
def hasSquare (q : Nat) (w : List Nat) : Bool :=
  (List.range (w.length+1)).any (fun s =>
    (List.range (w.length+1)).any (fun k =>
      (decide (0 < k)) && (decide (s+2*k ≤ w.length)) &&
      parikhEq q (segment w s (s+k)) (segment w (s+k) (s+2*k))))
def squareFree (q : Nat) (w : List Nat) : Bool := !(hasSquare q w)
def localSurvive (q : Nat) : Nat → List Nat → List Nat → Bool
  | 0, w, _ => squareFree q w
  | n+1, w, P =>
      squareFree q w &&
      (List.range (w.length+1)).all (fun g =>
        P.any (fun c => localSurvive q n (insertAt w g c) P))
def frozenBalanced (q F : Nat) (u v : List Nat) : Bool :=
  (List.range q).all (fun c =>
    if inMask F c then decide (u.count c = v.count c) else true)
def frozenNonzero (q F : Nat) (u : List Nat) : Bool :=
  (List.range q).any (fun c => inMask F c && decide (u.count c > 0))
def activeCost (q F : Nat) (u v : List Nat) : Nat :=
  (List.range q).foldl (fun total c =>
    if inMask F c then total else total + absDiff (u.count c) (v.count c)) 0
def cutObstructable (q F h : Nat) (w : List Nat) (s t e : Nat) : Bool :=
  let u := segment w s t
  let v := segment w t e
  frozenBalanced q F u v && frozenNonzero q F u && decide (activeCost q F u v ≤ h)
def hasLowCut (q F h : Nat) (w : List Nat) : Bool :=
  (List.range (w.length+1)).any (fun s =>
    (List.range (w.length+1)).any (fun t =>
      (List.range (w.length+1)).any (fun e =>
        decide (s < t) && decide (t < e) && cutObstructable q F h w s t e))

/-- Every proper nonempty frozen mask other than 1 and 30 has a balanced,
    nonzero-frozen old cut with active deficit at most two. -/
def allOtherMasksHaveLowCut : Bool :=
  (List.range 31).all (fun F =>
    if F = 0 || F = 1 || F = 30 then true
    else hasLowCut 5 F 2 word)

theorem word_square_free : squareFree 5 word = true := by decide
theorem all_other_masks_have_low_cut : allOtherMasksHaveLowCut = true := by decide

def splitRunsAux (F : Nat) : List Nat → List (List Nat) → List (List Nat)
  | [], runs => runs
  | c::cs, runs =>
      if inMask F c then splitRunsAux F cs (runs ++ [[]])
      else
        match runs.reverse with
        | [] => splitRunsAux F cs [[c]]
        | last::rest => splitRunsAux F cs (rest.reverse ++ [last ++ [c]])
def splitRuns (F : Nat) (w : List Nat) : List (List Nat) :=
  splitRunsAux F w [[]]
def maskColors (q F : Nat) : List Nat :=
  (List.range q).filter (fun c => !(inMask F c))

theorem F1_run_decomposition :
    splitRuns 1 word = [[1,4,2,1,2,3,1,3,4,1],[2]] := by decide
theorem F30_run_decomposition :
    splitRuns 30 word = [[],[],[],[],[],[],[],[],[],[],[0],[]] := by decide

def localFailureF1 : Bool :=
  !(localSurvive 5 1 ((splitRuns 1 word).getD 0 []) (maskColors 5 1))
def localFailureF30 : Bool :=
  !(localSurvive 5 1 ((splitRuns 30 word).getD 10 []) (maskColors 5 30))
theorem F1_local_hminus1_failure : localFailureF1 = true := by decide
theorem F30_local_hminus1_failure : localFailureF30 = true := by decide

def uniformObstruction (F : Nat) : Bool :=
  if F = 0 then true
  else if F = 1 then localFailureF1
  else if F = 30 then localFailureF30
  else hasLowCut 5 F 2 word

def allUniformObstructed : Bool :=
  (List.range 31).all uniformObstruction

theorem no_uniform_frozen_certificate : allUniformObstructed = true := by decide

end UniformWitness142123
