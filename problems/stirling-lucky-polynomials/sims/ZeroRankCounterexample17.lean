import Std

namespace ZeroRankCounterexample17

abbrev State := List Nat
abbrev Event := Nat × Nat
abbrev History := List Event

-- The carry trace and first-zero displacement are the same recursion used by
-- DisplacementReverse76.lean and reverse_displacement76.py.
def firstGap : List Bool → Nat
  | [] => 0
  | false :: _ => 0
  | true :: bs => 1 + firstGap bs

def carryTrace (q : Nat) : List Nat → List Bool
  | [] => []
  | c :: cs => decide (0 < q + c - 1) :: carryTrace (q + c - 1) cs

def displacement (c : State) (j : Nat) : Nat :=
  firstGap ((carryTrace 0 (c ++ List.replicate c.length 0)).drop j)

def noHigherSingleton (c : State) (j : Nat) : Bool :=
  !((List.range (c.length - (j + 1))).any
    (fun k => c.getD (j + 1 + k) 0 == 1))

def eventOK (c : State) (ev : Event) : Bool :=
  let (j, d) := ev
  j < c.length && (c.getD j 0 == 1 || c.getD j 0 == 2) &&
    noHigherSingleton c j && displacement c j == d

def decAt : Nat → State → State
  | _, [] => []
  | 0, x :: xs => (x - 1) :: xs
  | j + 1, x :: xs => x :: decAt j xs

def historyOK (c : State) : History → Bool
  | [] => c.all (fun x => x == 0)
  | ev :: rest => eventOK c ev && historyOK (decAt ev.1 c) rest

def word : History → List Nat := List.map Prod.snd

def zeroLabels : History → List Nat
  | [] => []
  | (j, d) :: rest => if d == 0 then j :: zeroLabels rest else zeroLabels rest

def rankSignature (h : History) : List Nat :=
  let zs := zeroLabels h
  zs.map (fun j => (zs.filter (fun k => k < j)).length)

def c0 : State := [2, 2, 0, 0, 2, 2, 2, 2]

def H1 : History :=
  [(4, 7), (4, 0), (5, 5), (5, 0), (1, 2), (1, 1),
   (7, 2), (7, 1), (0, 1), (0, 0), (6, 1), (6, 0)]

def H2 : History :=
  [(4, 7), (4, 0), (5, 5), (5, 0), (7, 2), (7, 1),
   (1, 2), (1, 1), (0, 1), (0, 0), (6, 1), (6, 0)]

def H3 : History :=
  [(4, 7), (4, 0), (5, 5), (5, 0), (7, 2), (7, 1),
   (1, 2), (1, 1), (6, 1), (6, 0), (0, 1), (0, 0)]

def H4 : History :=
  [(4, 7), (4, 0), (5, 5), (5, 0), (1, 2), (1, 1),
   (7, 2), (7, 1), (6, 1), (6, 0), (0, 1), (0, 0)]

def commonPrefix : History := [(4, 7), (4, 0), (5, 5), (5, 0)]
def internalBlock : History := [(1, 2), (1, 1)]
def externalBlock : History := [(7, 2), (7, 1)]
def commonSuffix : History := [(0, 1), (0, 0), (6, 1), (6, 0)]

def legalChoices (c : State) : List Event :=
  (List.range c.length).filterMap (fun j =>
    if (c.getD j 0 == 1 || c.getD j 0 == 2) && noHigherSingleton c j
    then some (j, displacement c j) else none)

def historiesWithWord (c : State) : List Nat → List History
  | [] => if c.all (fun x => x == 0) then [[]] else []
  | d :: ds =>
      (legalChoices c).flatMap (fun ev =>
        if ev.2 == d then
          (historiesWithWord (decAt ev.1 c) ds).map (fun h => ev :: h)
        else [])

def carryNat (q : Nat) : List Nat → List Nat
  | [] => []
  | c :: cs => let q' := q + c - 1; q' :: carryNat q' cs

def carryProfile (c : State) : List Nat :=
  carryNat 0 (c ++ List.replicate c.length 0)

def carryAt (c : State) (j : Nat) : Nat := (carryProfile c).getD j 0

def externalCarry (c : State) : Nat := (carryNat 0 c).getD (c.length - 1) 0

def countVal (c : State) (v : Nat) : Nat := (c.filter (fun x => x == v)).length

def singletonLabels (c : State) : List Nat :=
  (List.range c.length).filter (fun j => c.getD j 0 == 1)

def aCount (c : State) : Nat :=
  (singletonLabels c).filter (fun j => carryAt c j == 0) |>.length

def uCount (c : State) : Nat :=
  (singletonLabels c).filter (fun j => carryAt c j > 0 && carryAt c j % 2 == 0) |>.length

def vCount (c : State) : Nat :=
  (singletonLabels c).filter (fun j => carryAt c j % 2 == 1) |>.length

def pValue (c : State) : Nat := 2 * countVal c 2 + countVal c 1 - externalCarry c

def hValue (c : State) : Nat := (pValue c + 1) / 2

def zeroCount (h : History) : Nat :=
  (word h).filter (fun d => d == 0) |>.length

def largeCount (h : History) : Nat :=
  (word h).filter (fun d => d >= 2) |>.length

def oddLargeCount (h : History) : Nat :=
  (word h).filter (fun d => d >= 3 && d % 2 == 1) |>.length

def nonrootDoubleCount (c : State) (h : History) : Nat :=
  (List.range c.length).filter (fun j =>
    c.getD j 0 == 2 && !((zeroLabels h).any (fun k => k == j))) |>.length

def bValue (c : State) (h : History) : Nat :=
  countVal c 2 + aCount c - zeroCount h

def fValue (c : State) (h : History) : Nat := bValue c h + vCount c - aCount c

def eCritical (c : State) (h : History) : Nat :=
  2 * bValue c h + uCount c + vCount c - aCount c

def carryBefore (c : State) (j : Nat) : Nat :=
  if j == 0 then 0 else carryAt c (j - 1)

def firstReturn (c : State) (j : Nat) : Nat :=
  let len := 2 * c.length - (j + 1)
  match (List.range len).find? (fun k => carryAt c (j + 1 + k) == carryBefore c j) with
  | some k => j + 1 + k
  | none => 2 * c.length

def hasDescendantDouble (c : State) (j : Nat) : Bool :=
  (List.range (firstReturn c j - j - 1)).any
    (fun k => c.getD (j + 1 + k) 0 == 2)

def nonleafCount (c : State) : Nat :=
  (List.range c.length).filter
    (fun j => c.getD j 0 == 2 && hasDescendantDouble c j) |>.length

def externalEventCount (h : History) : Nat :=
  h.filter (fun ev => ev.1 + ev.2 >= c0.length) |>.length

def internalLargeCount (h : History) : Nat :=
  h.filter (fun ev => ev.2 >= 2 && ev.1 + ev.2 < c0.length) |>.length

def externalLargeCount (h : History) : Nat :=
  h.filter (fun ev => ev.2 >= 2 && ev.1 + ev.2 >= c0.length) |>.length

def firstMoment (h : History) : Nat :=
  h.foldl (fun acc ev => acc + ev.1 * ev.2) 0

def temporalMomentAux (i : Nat) : History → Nat
  | [] => 0
  | ev :: rest => i * ev.1 * ev.2 + temporalMomentAux (i + 1) rest

def temporalMoment (h : History) : Nat := temporalMomentAux 0 h

theorem H1_legal : historyOK c0 H1 = true := by decide
theorem H2_legal : historyOK c0 H2 = true := by decide
theorem H3_legal : historyOK c0 H3 = true := by decide
theorem H4_legal : historyOK c0 H4 = true := by decide

theorem same_word_H1_H2 : word H1 = word H2 := by decide
theorem same_zero_sequence_H1_H2 : zeroLabels H1 = zeroLabels H2 := by decide
theorem same_rank_H1_H2 : rankSignature H1 = rankSignature H2 := by decide
theorem H1_H2_distinct : H1 ≠ H2 := by decide

theorem block_swap_decomposition :
    H1 = commonPrefix ++ internalBlock ++ externalBlock ++ commonSuffix ∧
    H2 = commonPrefix ++ externalBlock ++ internalBlock ++ commonSuffix := by decide

theorem same_first_moment : firstMoment H1 = 83 ∧ firstMoment H2 = 83 := by decide

theorem temporal_moment_distinguishes :
    temporalMoment H1 = 256 ∧ temporalMoment H2 = 220 ∧
    temporalMoment H3 = 208 ∧ temporalMoment H4 = 244 := by decide

theorem direct_nonroot_count : nonrootDoubleCount c0 H1 = 2 ∧ nonrootDoubleCount c0 H2 = 2 := by decide

theorem initial_carry_profile :
    carryProfile c0 = [1, 2, 1, 0, 1, 2, 3, 4, 3, 2, 1, 0, 0, 0, 0, 0] := by decide

theorem matching_endpoints :
    firstReturn c0 0 = 3 ∧ firstReturn c0 1 = 2 ∧
    firstReturn c0 4 = 11 ∧ firstReturn c0 5 = 10 ∧
    firstReturn c0 6 = 9 ∧ firstReturn c0 7 = 8 := by decide

theorem same_word_all_four : word H1 = word H2 ∧ word H1 = word H3 ∧ word H1 = word H4 := by decide

theorem rank_signatures :
    rankSignature H1 = [1, 2, 0, 3] ∧
    rankSignature H2 = [1, 2, 0, 3] ∧
    rankSignature H3 = [1, 2, 3, 0] ∧
    rankSignature H4 = [1, 2, 3, 0] := by decide

theorem exact_critical_parameters :
    countVal c0 2 = 6 ∧ countVal c0 1 = 0 ∧
    aCount c0 = 0 ∧ uCount c0 = 0 ∧ vCount c0 = 0 ∧
    externalCarry c0 = 4 ∧ pValue c0 = 8 ∧ hValue c0 = 4 ∧
    zeroCount H1 = 4 ∧ largeCount H1 = 4 ∧
    bValue c0 H1 = 2 ∧ fValue c0 H1 = 2 ∧
    eCritical c0 H1 = 4 ∧ oddLargeCount H1 = 2 ∧
    nonleafCount c0 = 4 ∧
    externalEventCount H1 = 4 ∧ externalEventCount H2 = 4 ∧
    internalLargeCount H1 = 1 ∧ internalLargeCount H2 = 1 ∧
    externalLargeCount H1 = 3 ∧ externalLargeCount H2 = 3 := by decide

def fixedWordFiber : List History := historiesWithWord c0 (word H1)

theorem fixed_word_fiber_has_at_least_four :
    H1 ∈ fixedWordFiber ∧ H2 ∈ fixedWordFiber ∧
    H3 ∈ fixedWordFiber ∧ H4 ∈ fixedWordFiber := by decide

theorem fixed_word_fiber_size : fixedWordFiber.length = 4 := by decide

#print axioms H1_legal
#print axioms H2_legal
#print axioms exact_critical_parameters
#print axioms fixed_word_fiber_size

end ZeroRankCounterexample17
