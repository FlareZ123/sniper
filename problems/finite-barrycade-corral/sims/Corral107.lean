import Std
namespace Corral107
def inner : Int → List Int → List Int
  | _, [] => []
  | _, [_] => []
  | s, a :: b :: xs => (s+a) :: inner (s+a) (b::xs)
def a (p q : Int) := 4*q+1-p
def b (q : Int) := q
def c (q : Int) := 2*q+1
def d (q : Int) := 3*q+1
def n (q : Int) := 4*q+1
theorem widths_order (p q : Int) (hp : 0 < p) (hq : p < q) :
    0 < b q ∧ b q < c q ∧ c q < d q ∧ d q < a p q ∧ a p q < n q := by
  simp [a,b,c,d,n]; omega
theorem patch_sum (p q : Int) : a p q + b q + c q + d q + n q = 4*n q-p-2*q := by
  simp [a,b,c,d,n]; omega
theorem patch2_first (p q : Int) :
    inner (-q) [a p q,n q,b q,c q,d q] =
      [-p-q+n q,-p-q+2*n q,-p+2*n q,-p-2*q+3*n q] := by
  simp [inner,a,b,c,d,n]; omega
theorem patch2_second (p q : Int) :
    inner (-q+n q) [b q,n q,a p q,c q,d q] =
      [n q,2*n q,-p+3*n q,-p-2*q+4*n q] := by
  simp [inner,a,b,c,d,n]; omega
theorem patch3_first (p q : Int) :
    inner (-q) [a p q,n q,d q,b q,c q] =
      [-p-q+n q,-p-q+2*n q,-p-2*q+3*n q,-p-q+3*n q] := by
  simp [inner,a,b,c,d,n]; omega
theorem patch3_second (p q : Int) :
    inner (-q+n q) [b q,a p q,n q,c q,d q] =
      [n q,-p+2*n q,-p+3*n q,-p-2*q+4*n q] := by
  simp [inner,a,b,c,d,n]; omega
theorem patch3_third (p q : Int) :
    inner (-q+2*n q) [b q,n q,a p q,c q,d q] =
      [2*n q,3*n q,-p+4*n q,-p-2*q+5*n q] := by
  simp [inner,a,b,c,d,n]; omega
theorem distinct_residues (p q : Int) (hp : 0 < p) (hq : p < q) :
    -n q < -p-3*q ∧ -p-3*q < -p-2*q ∧ -p-2*q < -p-q ∧
    -p-q < -q ∧ -q < -p ∧ -p < 0 := by
  simp [n]; omega
def rot (h s : Int) := if s = 0 then h-1 else s-1
def invRot (h s : Int) := if s = h-1 then 0 else s+1
def refl (h s : Int) := h-1-s
def swap (m s : Int) := if s=m then m+1 else if s=m+1 then m else s
def endpoint (m s : Int) := rot (2*m) (swap m s)
def invEndpoint (m s : Int) := swap m (invRot (2*m) s)
theorem endpoint_inverse (m s : Int) (hm : 2 ≤ m) (hs : 0 ≤ s) (ht : s < 2*m) :
    invEndpoint m (endpoint m s) = s := by
  unfold invEndpoint endpoint rot invRot swap
  repeat' first | split | omega
theorem reflected_two_step (m s : Int) (hm : 2 ≤ m) (hs : 0 ≤ s) (ht : s < 2*m) :
    refl (2*m) (invEndpoint m (refl (2*m) (endpoint m s))) = rot (2*m) (rot (2*m) s) := by
  unfold refl invEndpoint endpoint rot invRot swap
  repeat' first | split | omega
theorem ordinary_pair_endpoint (h s a : Int) :
    s+(2*h-2-a)+a-(2*h-1)=s-1 := by omega
theorem short_rotation_middle (h j : Int) (hj : 1 ≤ j) (hh : j < h) :
    j+2*h-2*j=2*h-j ∧ j+2*h-(2*j+1)=2*h-j-1 := by omega
theorem short_rotation_end (h s : Int) :
    s+(2*h+2)-(2*h+1)=s+1 ∧ (h-1)+(h+2)-(2*h+1)=0 := by omega
#print axioms widths_order
#print axioms patch_sum
#print axioms patch2_first
#print axioms patch2_second
#print axioms patch3_first
#print axioms patch3_second
#print axioms patch3_third
#print axioms distinct_residues
#print axioms endpoint_inverse
#print axioms reflected_two_step
#print axioms ordinary_pair_endpoint
#print axioms short_rotation_middle
#print axioms short_rotation_end
end Corral107
