import Std
set_option maxRecDepth 20000
set_option maxHeartbeats 0
set_option linter.unusedVariables false

-- Aggregate counts in the six-direction aligned-double normal form.
-- All inequalities in the proof reduce to these integer implications.
theorem cRows (p a b c d e f j : Int)
    (hp : p >= 5) (ha : 0 <= a) (hb : 0 <= b) (hc : 0 <= c) (hd : 0 <= d)
    (he : 0 <= e) (hf : 0 <= f) (he' : e <= p-2) (hf' : f <= p-2)
    (h : a+b+c+d+e+f=3*p-6) (hj : a+b+c+d=j*p-4) (hj' : j=1 ∨ j=2 ∨ j=3) : j=2 ∧ e+f=p-2 := by
  rcases hj' with hj' | hj' | hj' <;> subst j <;> omega

theorem witnessCounts (p a c d e f : Int)
    (hp : p >= 5) (ha : 0 <= a) (hc : 0 <= c) (hd : 0 <= d)
    (he : 0 <= e) (hf : 0 <= f) (hc' : c <= p-2)
    (hs : 2*a+c+d=2*p-4) (hs2 : e+f=p-2)
    (hdiff : c-d=e-f+p) :
    0 <= a-e ∧ a-e <= a ∧ 0 <= a-e-1 ∧ a-e-1 <= f ∧
    a-e+c=p-1 ∧ -(a-e)+(a-e-1)= -1 ∧ c+(a-e-1)=p-2 := by omega

def binMask : List Nat := [8,9,14,15]
#eval binMask.foldl (· ^^^ ·) 0
theorem maskZero : binMask.foldl (· ^^^ ·) 0 = 0 := by decide

-- All p=7 normalized relations and the four disjoint shard totals.
def rels7 : List (List Nat) := (List.range 7).flatMap fun a =>
  (List.range 7).flatMap fun b => (List.range 7).flatMap fun c =>
  (List.range 7).filterMap fun d =>
    let l := [a,b,c,d]
    let supp := l.filter (· != 0)
    if supp.length >= 2 && supp.head? == some 1 && (supp.length != 2 || l.foldl (· + ·) 0 % 7 == 0) then some l else none

theorem countRels7 : rels7.length=366 := by decide

theorem shardTotals :
    453207+212284+117385+30060=812936 ∧
    4230+844+4789+1006=10869 ∧
    3464958+30940+2927155+104608=6527661 ∧
    3618397+33835+2954834+111635=6718701 ∧
    111792807+3088909+108616419+26829971=250328106 := by decide

#print axioms cRows
#print axioms witnessCounts
#print axioms maskZero
#print axioms countRels7
#print axioms shardTotals
