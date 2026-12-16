import Std

/- The matrices are the selected degree-profile minors in the manuscript.
   Quotient-count correspondence is proved in prose and replayed independently
   by check_fixed_source.py.  This file kernel-checks integer determinants. -/
set_option maxRecDepth 100000
set_option maxHeartbeats 0

def det : Nat → List (List Int) → Int
  | 0, _ => 1
  | n+1, [] => 0
  | n+1, row :: tail =>
    ((List.range (n+1)).map fun j =>
      (if j % 2 = 0 then 1 else -1) * (row[j]?.getD 0) *
        det n (tail.map fun r => r.eraseIdx j)).sum

theorem det_8_1 : det 1 [[1]] = (1 : Int) := by decide
#print axioms det_8_1

theorem det_8_2 : det 4 [[1, 15, 1, 18], [0, 32, 0, 24], [1, 21, 0, 6], [0, 8, 0, 0]] = (192 : Int) := by decide
#print axioms det_8_2

theorem det_8_3 : det 5 [[10, 60, 0, 30, 0], [21, 45, 0, 18, 6], [8, 90, 2, 24, 6], [6, 78, 0, 30, 0], [1, 21, 0, 6, 0]] = (-6480 : Int) := by decide
#print axioms det_8_3

theorem det_8_4 : det 5 [[15, 0, 0, 0, 9], [60, 6, 0, 90, 24], [0, 6, 1, 60, 15], [27, 0, 0, 90, 6], [0, 0, 0, 26, 6]] = (72468 : Int) := by decide
#print axioms det_8_4

theorem det_8_5 : det 3 [[45, 0, 0], [20, 6, 60], [2, 0, 15]] = (4050 : Int) := by decide
#print axioms det_8_5

theorem det_8_6 : det 2 [[15, 0], [0, 2]] = (30 : Int) := by decide
#print axioms det_8_6

theorem det_8_7 : det 1 [[1]] = (1 : Int) := by decide
#print axioms det_8_7

theorem det_8_8 : det 1 [[1]] = (1 : Int) := by decide
#print axioms det_8_8

theorem det_9_1 : det 1 [[1]] = (1 : Int) := by decide
#print axioms det_9_1

theorem det_9_2 : det 4 [[1, 27, 0, 98], [1, 36, 1, 46], [0, 28, 0, 8], [0, 9, 0, 0]] = (72 : Int) := by decide
#print axioms det_9_2

theorem det_9_3 : det 7 [[10, 0, 0, 10, 4, 4, 20], [25, 1, 60, 46, 8, 108, 50], [5, 0, 30, 26, 0, 134, 2], [3, 0, 63, 20, 0, 44, 10], [10, 0, 84, 50, 6, 174, 4], [3, 1, 108, 24, 2, 42, 0], [0, 0, 28, 4, 0, 0, 0]] = (-1665152 : Int) := by decide
#print axioms det_9_3

theorem det_9_4 : det 6 [[15, 0, 0, 0, 10, 3], [60, 4, 0, 0, 28, 4], [15, 10, 1, 90, 20, 0], [25, 0, 0, 60, 16, 1], [6, 6, 0, 126, 14, 0], [1, 0, 0, 36, 0, 1]] = (357120 : Int) := by decide
#print axioms det_9_4

theorem det_9_5 : det 5 [[3, 0, 0, 0, 12], [4, 45, 12, 0, 64], [0, 20, 0, 0, 22], [2, 10, 8, 60, 26], [0, 1, 0, 21, 4]] = (-4320 : Int) := by decide
#print axioms det_9_5

theorem det_9_6 : det 3 [[6, 0, 0], [0, 15, 4], [0, 1, 0]] = (-24 : Int) := by decide
#print axioms det_9_6

theorem det_9_7 : det 2 [[1, 0], [0, 1]] = (1 : Int) := by decide
#print axioms det_9_7

theorem det_9_8 : det 1 [[1]] = (1 : Int) := by decide
#print axioms det_9_8

theorem det_9_9 : det 1 [[1]] = (1 : Int) := by decide
#print axioms det_9_9

