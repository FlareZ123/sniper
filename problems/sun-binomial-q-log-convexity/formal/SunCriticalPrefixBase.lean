import Std
set_option maxRecDepth 100000
set_option maxHeartbeats 0

namespace SunCritical47

-- Exact integer rows 2^j * choose(2n-j,n).
-- The initial central coefficient and subsequent entries use exact division.
def central (n : Nat) : Nat :=
  (List.range n).foldl (fun c k => c * (2*(2*k+1)) / (k+1)) 1

def row (n : Nat) : List Nat :=
  (List.range n).scanl (fun b j => (2*(n-j)*b)/(2*n-j)) (central n)

def cumSquares (n : Nat) : List Nat :=
  ((row n).scanl (fun s b => s+b*b) 0).drop 1

theorem rowLength (n : Nat) : (row n).length = n+1 := by simp [row]

theorem cumLength (n : Nat) : (cumSquares n).length = n+1 := by
  simp [cumSquares, rowLength]

def cumVal (n j : Nat) : Nat :=
  (cumSquares n)[min j n]'(by rw [cumLength]; omega)

def prevPad (n : Nat) : List Nat :=
  cumSquares (n-1) ++ [cumVal (n-1) (n-1)]

theorem padLen (n : Nat) (hn : 1 ≤ n) : (prevPad n).length = n+1 := by
  simp [prevPad,cumLength]
  omega

theorem padVal (n j : Nat) (hn : 1 ≤ n) (hj : j ≤ n) :
  (prevPad n)[j]'(by rw [padLen n hn]; omega) = cumVal (n-1) j := by
  by_cases h : j ≤ n-1
  · have h' : j < (cumSquares (n-1)).length := by rw [cumLength]; omega
    simp [prevPad,List.getElem_append_left h',cumVal,Nat.min_eq_left h]
  · have he : j = n := by omega
    have hl : (cumSquares (n-1)).length = n := by rw [cumLength]; omega
    have h' : (cumSquares (n-1)).length ≤ j := by omega
    have hd : j - (cumSquares (n-1)).length = 0 := by omega
    simp [prevPad,List.getElem_append_right h',hd,cumVal,Nat.min_eq_right (by omega : n-1 ≤ j)]

def compareList (n : Nat) : List Bool :=
  List.zipWith (fun a b => decide (a < b)) ((cumSquares n).map (fun x => x*x))
    (List.zipWith (· * ·) (prevPad n) (cumSquares (n+1)))

def checkPrefix (n : Nat) : Bool := (compareList n).all id

theorem compareLength (n : Nat) (hn : 1 ≤ n) : (compareList n).length = n+1 := by
  simp [compareList,cumLength,padLen n hn]

theorem checkSound (n j : Nat) (hn : 1 ≤ n) (hj : j ≤ n)
    (hc : checkPrefix n = true) :
  cumVal n j ^ 2 < cumVal (n-1) j * cumVal (n+1) j := by
  have hjz : j < (compareList n).length := by rw [compareLength n hn]; omega
  have h := (List.all_eq_true.mp hc) (compareList n)[j] (List.getElem_mem hjz)
  change (compareList n)[j] = true at h
  unfold compareList at hjz h
  simp only [List.getElem_zipWith,List.getElem_map] at h
  rw [padVal n j hn hj] at h
  unfold cumVal
  simp only [Nat.min_eq_left hj,Nat.min_eq_left (show j ≤ n+1 by omega)]
  have he := of_decide_eq_true h
  simpa [cumVal,Nat.min_eq_left hj,Nat.min_eq_left (show j ≤ n+1 by omega),Nat.pow_two] using he

def checkSpan (start : Nat) : Nat → Bool
  | 0 => true
  | len+1 => checkSpan start len && checkPrefix (start+len)

theorem spanStep (start len : Nat) (h1 : checkSpan start len = true)
    (h2 : checkPrefix (start+len) = true) : checkSpan start (len+1) = true := by
  simp [checkSpan,h1,h2]

theorem spanSound (start len n : Nat) (h : checkSpan start len = true)
    (hs : start ≤ n) (he : n < start+len) : checkPrefix n = true := by
  induction len with
  | zero => omega
  | succ len ih =>
    simp [checkSpan] at h
    by_cases hn : n < start+len
    · exact ih h.1 hn
    · have hEq : n = start+len := by omega
      rw [hEq]
      exact h.2

#print axioms checkSound
#print axioms spanSound

end SunCritical47
