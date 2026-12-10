import Std

namespace GMRDense12

/-- Integer parameters of a literal cyclic shift. No finite-field assumptions. -/
def intersectionCount (d : Nat) (x y : List Nat) (k : Nat) : Nat :=
  (x.filter (fun a => (y.map (fun b => (b+k)%d)).contains a)).length

def X29 : List Nat := [0,4,5,6,9,10,12,13,15,16,18,20,25,27,28]
def Y29 : List Nat := [1,2,3,7,8,11,14,17,19,21,22,23,24,26]

def intersections29 : List Nat := (List.range 29).map (intersectionCount 29 X29 Y29)
def intersections2 : List Nat := (List.range 2).map (intersectionCount 2 [0] [1])

theorem support_partition29 : X29.length = 15 ∧ Y29.length = 14 ∧
    (X29 ++ Y29).eraseDups.length = 29 ∧
    (X29 ++ Y29).all (· < 29) = true := by decide

theorem support_counts29 : intersections29 =
    [0,8,8,8,8,7,7,7,8,7,7,8,8,7,7,7,7,8,8,7,7,8,7,7,7,8,8,8,8] := by decide

theorem profile29 : (intersections29.filter (· == 7)).length = 14 ∧
    (intersections29.filter (· == 8)).length = 14 := by decide

theorem support_counts2 : intersections2 = [0,1] := by decide

/-- |H|=12*2^15, |J|=12*2^14; k-th coset size from actual overlap. -/
def weight (k : Nat) : Nat := 12^(2 - intersectionCount 2 [0] [1] (k%2)) *
  2^(29 - intersectionCount 29 X29 Y29 (k%29))

def mid : Nat := ((List.range 58).map weight).foldl (· + ·) 0
def total : Nat := ((List.range 59).map weight).foldl (· + ·) 0
def end1 : Nat := 59*12*2^14
def end2 : Nat := 59*12*2^15

theorem period_endpoint : weight 0 = weight 58 ∧ weight 0 = 77309411328 := by decide

theorem explicit_sizes : total = 174801813504 ∧ mid = 97492402176 ∧
    ((List.range 58).map (fun i => weight (i+1))).foldl (· + ·) 0 = mid ∧
    end1 = 11599872 ∧ end2 = 23199744 := by decide

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem deficit_below_n_minus_two : total ^ 58 > end1 * end2 * mid ^ 58 := by decide

/-- An independent normalized free-group witness: a^u b^j a^v is encoded
by (u,j,v), except for j=0, when it is encoded by (u+v,0,0). -/
def freeCode (u j v : Int) : Int × Int × Int := if j = 0 then (u+v,0,0) else (u,j,v)
def U : List Int := [0,1,2,3,4]
def V : List Int := [0,1,2,3,4,5,6]
def Y : List Int := [0,1,4,6]
def diffs (a b : List Int) : List Int := (a.flatMap (fun x => b.map (fun y => x-y))).eraseDups

def freeSize (u a b v : List Int) : Nat :=
  (u.flatMap (fun x => a.flatMap (fun y => b.flatMap (fun z => v.map (fun t => freeCode x (y-z) t))))).eraseDups.length

def freeSlices : List Nat :=
  [(U.map (fun x => freeSize [x] Y Y V)).foldl max 0,
   (Y.map (fun y => freeSize U [y] Y V)).foldl max 0,
   (Y.map (fun z => freeSize U Y [z] V)).foldl max 0,
   (V.map (fun t => freeSize U Y Y [t])).foldl max 0]

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem free_smaller : freeSize U Y Y V = 431 ∧ freeSlices = [91,116,116,65] := by decide

theorem free_strict : 431^3 > 91*116*116*65 := by decide

/-- Normalized p^3 difference, using an exact positive-coefficient expansion. -/
theorem modular_polynomial (p : Nat) (hp : 7 ≤ p) :
    (6*p+1)^3 > 49*p*(2*p+1)^2 := by
  obtain ⟨k,rfl⟩ : ∃ k : Nat, p = 7+k := ⟨p-7, by omega⟩
  have he : (6*(7+k)+1)^3 = 49*(7+k)*(2*(7+k)+1)^2 +
      (20*k^3 + 332*k^2 + 1677*k + 2332) := by grind
  rw [he]
  omega

/-- Independent literal orbit representatives for the two affine witnesses. -/
def orbitRep (p : Nat) (K : List Nat) (x : Nat) : Nat := (K.map (fun k => k*x%p)).foldl min p
def reps (p : Nat) (K Y : List Nat) : List Nat :=
  (Y.flatMap (fun a => (Y.filter (· != a)).map (fun b => orbitRep p K ((a+p-b)%p)))).eraseDups

theorem orbit183 : (reps 61 [1,13,47] [0,1,3,21,55]).length = 20 := by decide
theorem orbit155 : (reps 31 [1,2,4,8,16] [0,1,6]).length = 6 := by decide

theorem original_four_strict : 2053^3 > 169^2*532^2 ∧
    183^3 > 63^2*39^2 ∧ 301^3 > 49^2*105^2 ∧ 475^3 > 115^2*90^2 := by decide

#print axioms support_partition29
#print axioms support_counts29
#print axioms profile29
#print axioms support_counts2
#print axioms period_endpoint
#print axioms explicit_sizes
#print axioms deficit_below_n_minus_two
#print axioms free_smaller
#print axioms free_strict
#print axioms modular_polynomial
#print axioms orbit183
#print axioms orbit155
#print axioms original_four_strict
end GMRDense12
