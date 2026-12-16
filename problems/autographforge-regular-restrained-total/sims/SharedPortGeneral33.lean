import Std
namespace SharedPortGeneral33

def bit (m i : Nat) : Bool := ((m / 2^i) % 2 == 1)
def count (n m : Nat) : Nat := ((List.range n).filter (bit m)).length

-- F = complement of C7, closed neighborhood misses the two cycle neighbors.
def near7 (v : Nat) : Nat := 127 ^^^ (2^((v+1)%7) ||| 2^((v+6)%7))
def cov7 (s : Nat) : Nat := ((List.range 7).filter (bit s)).foldl (fun c i => c ||| near7 i) 0
-- Whole group {3,4,5,6}, residual X={2}, Y={0,1}.
def dem7 (f : Nat) : Nat := (if bit f 0 then 120 else 0) ||| (if bit f 1 then 4 else 0) ||| (if bit f 2 then 3 else 0)
def cost7 (f : Nat) : Nat := (if bit f 0 then 1 else 0) + (if bit f 1 || bit f 2 then 1 else 0)
theorem local5 : forall (s : Fin 128) (f : Fin 8), (cov7 s.val &&& dem7 f.val) = dem7 f.val -> cost7 f.val <= count 7 s.val := by decide

def touched5 (p : Nat) : Nat := ((List.range 5).filter (fun j => bit p j || bit p ((j+1)%5))).length
def proper5 (p : Nat) : Nat := if p != 0 && p != 31 then 1 else 0
theorem cycle5 : forall p : Fin 32, count 5 p.val + proper5 p.val <= touched5 p.val := by decide

-- The degree-eight strict two-port module: 12-vertex size-based component and
-- 14-vertex component using the complement of circulant ±1,±3,±4.
def offsets14 : List Nat := [1,3,4,10,11,13]
def opp14 (v : Nat) : Nat := offsets14.foldl (fun m a => m ||| 2^((v+a)%14)) 0
def even14 : Nat := 5461  -- bits 0,2,4,6,8,10,12
-- every H-neighborhood meets both halves and every two H-neighborhoods intersect
set_option maxHeartbeats 0 in
theorem common14 : forall (a b : Fin 14), (opp14 a.val &&& opp14 b.val) != 0 := by decide
theorem halves14 : forall a : Fin 14, (opp14 a.val &&& even14) != 0 && (opp14 a.val &&& (16383 ^^^ even14)) != 0 := by decide

theorem one_whole_plus_residual (d r size : Nat) (hd : d >= 2) (hr : r >= 2) (h : size >= d-1+r) : size>d := by omega
def near8 (v : Nat) : Nat := 255 ^^^ (2^((v+1)%8) ||| 2^((v+7)%8))
def cov8 (s : Nat) : Nat := ((List.range 8).filter (bit s)).foldl (fun c i => c ||| near8 i) 0
def dem8 (f : Nat) : Nat := (if bit f 0 then 248 else 0) ||| (if bit f 1 then 4 else 0) ||| (if bit f 2 then 3 else 0)
set_option maxRecDepth 20000 in
set_option maxHeartbeats 0 in
theorem local6 : forall (s : Fin 256) (f : Fin 8), (cov8 s.val &&& dem8 f.val) = dem8 f.val -> cost7 f.val <= count 8 s.val := by decide

-- Degree-eight two-port cheap module, H on two halves of six.
def hn12 (v : Nat) : Nat := if v < 6 then
  (2^((v+1)%6)) ||| (2^((v+5)%6)) ||| (2^(6+v)) ||| (2^(6+(v+1)%6))
  else let w := v-6
  (2^(6+(w+2)%6)) ||| (2^(6+(w+4)%6)) ||| (2^w) ||| (2^((w+5)%6))
theorem cheap_halves : forall v : Fin 12, (hn12 v.val &&& 63) != 0 && (hn12 v.val &&& 4032) != 0 := by decide
theorem cheap_cross : forall (a b : Fin 6), (hn12 a.val &&& hn12 (6+b.val)) != 0 := by decide

theorem special_cost (a b p c1 c2 : Nat)
    (h1 : c1 >= a + (if p=0 then 0 else 1)) (h2 : c2 >= b+p) :
    c1+c2 >= a+b+p+(if p=0 then 0 else 1) := by omega

-- Scalar excess inequality: d*k >= n + (d-1)*u is the incidence count.
theorem excess (d k n u r : Nat) (hd : d>=2) (hinc : d*k >= n+(d-1)*u)
    (hr : r<=k+u) : r<=k+(d*k-n)/(d-1) := by
  have hm : (d-1)*u <= d*k-n := by omega
  have hp : 0<d-1 := by omega
  have hdiv : u <= (d*k-n)/(d-1) := by
    apply (Nat.le_div_iff_mul_le hp).2
    simpa [Nat.mul_comm] using hm
  omega

#print axioms local5
#print axioms local6
#print axioms cheap_halves
#print axioms cheap_cross
#print axioms special_cost
#print axioms cycle5
#print axioms common14
#print axioms halves14
#print axioms one_whole_plus_residual
#print axioms excess
end SharedPortGeneral33
