import Std
set_option maxHeartbeats 0
namespace SlidingCyclesAgent2

def w : List Nat :=
  [13,14,15,11,16,18,6,17,25,5,23,24,12,22,27,10,21,26,2,19,
   20,4,28,30,8,29,37,9,35,36,1,34,39,3,33,38,7,31,32,0]
def valAt (i : Nat) : Nat := w[i]!
def marker (h : Nat) : Bool :=
  valAt (3*h) < valAt (3*h+1) && valAt (3*h) < valAt (3*h+2) &&
  valAt (3*h+3) < valAt (3*h+1) && valAt (3*h+3) < valAt (3*h+2)
def std (xs : List Nat) : List Nat :=
  xs.map (fun x => (xs.filter (· < x)).length)
def code (h : Nat) : List Nat × List Nat :=
  (std [valAt (3*h),valAt (3*h+3)],
   std [valAt (3*h+1),valAt (3*h+2),valAt (3*h+4),valAt (3*h+5)])
def z : List Nat := [0,11,1,10,2,9,3,8,4,7,5,6]
def dest : List Nat := [2,0,4,1,6,3,8,5,10,7,11,9]
def active (h : Nat) : Bool :=
  let j := dest[h]!
  z[j]! == (z[h]!+1)%12 &&
  (j+1 == h || j+2 == h || h+1 == j || h+2 == j) &&
  valAt (3*min h j) > valAt (3*(max h j+2))

theorem witness_perm : w.length = 40 ∧ w.Nodup ∧ (∀ i ∈ w, i < 40) := by decide
theorem all_markers : (List.range 13).all marker = true := by decide
theorem code_distinct : ((List.range 12).map code).Nodup := by decide
theorem all_edges : (List.range 12).all active = true := by decide
theorem labels : z.Nodup ∧ z.length = 12 ∧ (∀ i ∈ z, i < 12) := by decide
theorem threshold (k L n lo hi : Nat) (hk : 0 < k) (hL : 0 < L)
    (hlo : 1 ≤ lo) (hhi : hi+3*k ≤ n)
    (hspan : lo+3*(L-1) ≤ hi) : 3*(L+k-1)+1 ≤ n := by omega
theorem degree14 : 3*2+8 = 14 ∧ 3*(12+2-1)+1 = 40 ∧ 2*14-1 < 39 := by decide
#print axioms witness_perm
#print axioms all_markers
#print axioms code_distinct
#print axioms all_edges
#print axioms labels
#print axioms threshold
#print axioms degree14
end SlidingCyclesAgent2
