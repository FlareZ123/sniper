import Std
namespace CorralSplice95
def w (q i : Int) : Int := if i % 2 = 1 then (i+1)/2 else 2*q+1-i/2
def gap (q i j : Int) : Int := if w q i <= w q j then w q j - w q i else w q i - w q j
set_option maxHeartbeats 1000000
theorem walecki_bounds (q i : Int) (h : 1 <= i ∧ i <= 2*q) :
    1 <= w q i ∧ w q i <= 2*q := by
  unfold w
  split <;> omega
theorem walecki_inj (q i j : Int) (hi : 1 <= i ∧ i <= 2*q)
    (hj : 1 <= j ∧ j <= 2*q) (h : w q i = w q j) : i = j := by
  unfold w at h
  split at h <;> split at h <;> omega
theorem walecki_adjacent (q i : Int) (h : 1 <= i ∧ i < 2*q) :
    gap q i (i+1) = 2*q-i := by
  unfold gap w
  repeat' first | split | omega
theorem family3 (k : Int) (hk : k >= 1) :
    let q := 3*k+1
    let p := 2*k+1
    let m := 2*q
    0 < k ∧ k < 2*k ∧ 2*k < 2*k+1 ∧ 2*k+1 < 3*k+1 ∧
      3*k+1 < 4*k+1 ∧ 4*k+1 < 4*k+2 ∧ 4*k+2 < 6*k+1 ∧ 6*k+1 < m ∧
    0 < p ∧ p < q ∧
    w q (4*k+2) = m+1-p ∧ w q (2*k+1) = q+1-p ∧ w q m = q+1 := by
  dsimp
  unfold w
  repeat' first | split | constructor | omega
theorem family3_joins (k : Int) (hk : k >= 1) :
    let q := 3*k+1
    let m := 2*q
    gap q (4*k+2) (2*k+1) = m-(3*k+1) ∧
    gap q (2*k+1) m = m-(4*k+1) ∧
    gap q (6*k+2) (2*k+2) = m-(4*k+2) ∧
    gap q (3*k+1) k = m-(2*k) ∧
    gap q 1 (2*k) = m-k ∧
    gap q (k+1) (3*k+2) = m-(2*k+1) ∧
    gap q (4*k+1) (4*k+3) = m-(6*k+1) := by
  dsimp
  repeat' constructor
  all_goals unfold gap w
  all_goals repeat' first | split | omega
theorem family7 (k : Int) (hk : k >= 1) :
    let q := 7*k+3
    let p := 4*k+2
    let m := 2*q
    0 < 5*k+2 ∧ 5*k+2 < 6*k+2 ∧ 6*k+2 < 6*k+3 ∧
    6*k+3 < 7*k+3 ∧ 7*k+3 < 8*k+3 ∧ 8*k+3 < 8*k+4 ∧
    8*k+4 < 10*k+4 ∧ 10*k+4 < 10*k+5 ∧ 10*k+5 < 12*k+5 ∧ 12*k+5 < m ∧
    0 < p ∧ p < q ∧
    w q (8*k+4) = m+1-p ∧ w q (6*k+3) = q+1-p ∧ w q m = q+1 := by
  dsimp
  unfold w
  repeat' first | split | constructor | omega
theorem family7_joins (k : Int) (hk : k >= 1) :
    let q := 7*k+3
    let m := 2*q
    gap q (8*k+4) (6*k+3) = m-(7*k+3) ∧
    gap q (6*k+3) m = m-(10*k+4) ∧
    gap q (12*k+6) (8*k+5) = m-(10*k+5) ∧
    gap q (10*k+4) 1 = m-(5*k+2) ∧
    gap q (5*k+2) (7*k+3) = m-(6*k+2) ∧
    gap q (6*k+4) (10*k+5) = m-(8*k+4) ∧
    gap q (10*k+5) (6*k+2) = m-(8*k+3) ∧
    gap q (5*k+3) (7*k+4) = m-(6*k+3) ∧
    gap q (8*k+3) (12*k+5) = m-(12*k+5) := by
  dsimp
  repeat' constructor
  all_goals unfold gap w
  all_goals repeat' first | split | omega
theorem patch_pair (n p q : Int) :
    let A := n-p; let B := q; let C := n-2*q; let D := n-q
    let v0 := -q; let v1 := -p-q; let v2 := -p; let v3 := -p-2*q; let v4 := -p-3*q
    v0+A = v1+n ∧ v0+A+n = v1+2*n ∧
    v0+A+n+B = v2+2*n ∧ v0+A+n+B+C = v3+3*n ∧
    v0+n+B = n ∧ v0+n+B+n = 2*n ∧
    v0+n+B+n+A = v2+3*n ∧ v0+n+B+n+A+C = v3+4*n ∧
    v0+A+n+B+C+D = v4+4*n := by
  dsimp
  omega
theorem patch_triple (n p q : Int) :
    let A := n-p; let B := q; let C := n-2*q; let D := n-q
    let v0 := -q; let v1 := -p-q; let v2 := -p; let v3 := -p-2*q; let v4 := -p-3*q
    v0+A = v1+n ∧ v0+A+n = v1+2*n ∧
    v0+A+n+D = v3+3*n ∧ v0+A+n+D+B = v1+3*n ∧
    v0+n+B = n ∧ v0+n+B+A = v2+2*n ∧
    v0+n+B+A+n = v2+3*n ∧ v0+n+B+A+n+C = v3+4*n ∧
    v0+2*n+B = 2*n ∧ v0+2*n+B+n = 3*n ∧
    v0+2*n+B+n+A = v2+4*n ∧ v0+2*n+B+n+A+C = v3+5*n ∧
    v0+A+n+D+B+C = v4+4*n := by
  dsimp
  omega
#print axioms walecki_bounds
#print axioms walecki_inj
#print axioms walecki_adjacent
#print axioms family3
#print axioms family3_joins
#print axioms family7
#print axioms family7_joins
#print axioms patch_pair
#print axioms patch_triple
end CorralSplice95
