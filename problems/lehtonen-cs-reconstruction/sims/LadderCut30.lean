import Std

set_option linter.unusedVariables false
namespace LadderCut30

def reflect (L r x : Int) : Int := if x≤r then r-x else r+L-x

def score (L H r x y : Int) : Int :=
  (if r<x then 1 else 0) + (if r<y then 1 else 0) -
  (if H≤x ∨ H≤y then 1 else 0) -
  (if H≤reflect L r x ∨ H≤reflect L r y then 1 else 0)

def plusM (L n : Int) : Int :=
  if 4≤n then 2 else if n=3 then 1 else if n=0 ∧ L=3 then -1 else 0

def minusM (L n : Int) : Int :=
  if 6≤n then 2 else if 4≤n then 1 else
  if 2≤n then 0 else
  if n=1 then (if 5≤L then 0 else -1) else
  if 6≤L then 0 else if L=3 then -2 else -1

set_option maxHeartbeats 3000000 in
theorem plus_upper (L r x y : Int) (hL : 3≤L) (hr : 0≤r ∧ r<L)
    (hx : 0≤x ∧ x<y ∧ y<L) : score L (L-1) r x y ≤ plusM L (L-1-r) := by
  unfold score reflect plusM
  repeat (first | omega | split)

set_option maxHeartbeats 3000000 in
theorem minus_upper (L r x y : Int) (hL : 3≤L) (hr : 0≤r ∧ r<L)
    (hx : 0≤x ∧ x<y ∧ y<L) : score L (L-2) r x y ≤ minusM L (L-1-r) := by
  unfold score reflect minusM
  repeat (first | omega | split)

-- Explicit maximizers, with every score checked at arbitrary symbolic L,r.
def plusPair (L r : Int) : Int × Int :=
  let n := L-1-r
  if 4≤n then (r+2,r+3) else if n=3 then (r+1,r+2) else
  if n=2 then (r+1,r+2) else if n=1 then (0,1) else
  if L=3 then (0,1) else (1,2)

def minusPair (L r : Int) : Int × Int :=
  let n := L-1-r
  if 6≤n then (r+3,r+4) else if 4≤n then (L-2,L-1) else
  if 2≤n then (r+1,r+2) else if n=1 then
    (if 5≤L then (1,2) else (L-2,L-1)) else
  if 6≤L then (2,3) else if L=3 then (0,1) else (L-2,L-1)

set_option maxHeartbeats 3000000 in
theorem plus_attain (L r : Int) (hL : 3≤L) (hr : 0≤r ∧ r<L) :
    let (x,y) := plusPair L r
    (0≤x ∧ x<y ∧ y<L) ∧ score L (L-1) r x y = plusM L (L-1-r) := by
  unfold plusPair
  dsimp
  repeat (first | omega | split | simp only [score, reflect, plusM])

set_option maxHeartbeats 3000000 in
theorem minus_attain (L r : Int) (hL : 3≤L) (hr : 0≤r ∧ r<L) :
    let (x,y) := minusPair L r
    (0≤x ∧ x<y ∧ y<L) ∧ score L (L-2) r x y = minusM L (L-1-r) := by
  unfold minusPair
  dsimp
  repeat (first | omega | split | simp only [score, reflect, minusM])

-- Monotonicity within a block and the maximum upward jump at the wrap.
set_option maxHeartbeats 3000000 in
theorem plus_monotone (L n : Int) (hL : 3≤L) (hn : 1≤n ∧ n<L) :
    plusM L (n-1) ≤ plusM L n := by
  unfold plusM
  repeat (first | omega | split)

set_option maxHeartbeats 3000000 in
theorem minus_monotone (L n : Int) (hL : 3≤L) (hn : 1≤n ∧ n<L) :
    minusM L (n-1) ≤ minusM L n := by
  unfold minusM
  repeat (first | omega | split)

theorem plus_wrap (L : Int) (hL : 3≤L) : plusM L (L-1) ≤ plusM L 0+2 := by
  unfold plusM
  repeat (first | omega | split)

theorem minus_wrap (L : Int) (hL : 3≤L) : minusM L (L-1) ≤ minusM L 0+2 := by
  unfold minusM
  repeat (first | omega | split)

-- Reduction of a product of an increasing and a decreasing stock cap.
theorem envelope (C c T d z p : Int) (hc : 0≤c) (hd : 0≤d)
    (hl : C+c*z≤T-d*z) (hr : T-d*(z+1)≤C+c*(z+1)) :
    min (C+c*p) (T-d*p) ≤
      max (min (C+c*z) (T-d*z)) (min (C+c*(z+1)) (T-d*(z+1))) := by
  by_cases hp : p≤z
  · have hm := Int.mul_le_mul_of_nonneg_left hp hc
    have h1 : min (C+c*p) (T-d*p) ≤ C+c*p := Int.min_le_left _ _
    rw [Int.min_eq_left hl]
    exact Int.le_trans h1 (Int.le_trans (by omega) (Int.le_max_left _ _))
  · have hp' : z+1≤p := by omega
    have hm := Int.mul_le_mul_of_nonneg_left hp' hd
    have h1 : min (C+c*p) (T-d*p) ≤ T-d*p := Int.min_le_right _ _
    rw [Int.min_eq_right hr]
    exact Int.le_trans h1 (Int.le_trans (by omega) (Int.le_max_right _ _))

theorem negative_cross (C c T d p : Int) (hd : 0≤d) (hp : 0≤p) (h : T≤C) :
    min (C+c*p) (T-d*p) ≤ min C T := by
  rw [Int.min_eq_right h]
  have hm := Int.mul_nonneg hd hp
  exact Int.le_trans (Int.min_le_right _ _) (by omega)

end LadderCut30
