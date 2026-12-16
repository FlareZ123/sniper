import Std
namespace ReducibleCubic56
set_option maxHeartbeats 0
set_option maxRecDepth 1000000
abbrev K := Fin 5
abbrev V := Fin 625

def coord (v : V) (i : Fin 4) : K :=
  ⟨v.val / (5 ^ i.val) % 5, Nat.mod_lt _ (by decide)⟩
def enc (a b c d : K) : V := ⟨a.val+5*b.val+25*c.val+125*d.val, by
  have ha:=a.isLt; have hb:=b.isLt; have hc:=c.isLt; have hd:=d.isLt; omega⟩
def addv (a b : V) : V := enc (coord a 0+coord b 0) (coord a 1+coord b 1)
  (coord a 2+coord b 2) (coord a 3+coord b 3)
def smul (k : K) (a : V) : V := enc (k*coord a 0) (k*coord a 1)
  (k*coord a 2) (k*coord a 3)
def ys : Array V := #[1,1,5,5,25,25,125,125,505,505,105,105]
def hs : List K := [3,2,1,1]
def B : List (List K) := [[4,3,4,4],[3,3,4,4],[4,4,0,3],[4,4,3,0]]
def B6 : List (List K) := [[4,3,4,4,4,4],[3,3,4,4,4,4],[4,4,0,3,1,4],
  [4,4,3,0,4,1],[4,4,1,4,0,3],[4,4,4,1,3,0]]
def h6 : List K := [3,2,1,1,1,1]
def dot (a b : List K) : K := (List.zipWith (·*·) a b).sum
def vec (a : V) : List K := (List.finRange 4).map (coord a)
def h (a : V) : K := dot hs (vec a)
def gram (a b : V) : K := dot (vec a) (B.map (fun r => dot r (vec b)))
def q (s : V) : K := let v := addv s 16; h v * (3 * gram v v + 2)
-- T=23, T/2=14, and -14=16 in coordinatewise F5 arithmetic.
def codeword (m : Nat) : Nat := (List.range 12).foldl
  (fun r j => if m.testBit j then r ^^^ (j+4) else r) 0
def oddsum (m : Nat) : V := (List.range 12).foldl
  (fun r j => if m.testBit j then addv r ys[j]! else r) 0

theorem total : smul 4 (oddsum 4095) = 23 := by decide
theorem centered_restriction : ∀ m : Fin 4096, codeword m.val = 0 →
  q (smul 4 (oddsum m.val)) = if m.val=0 then 1 else if m.val=4095 then 4 else 0 := by decide

def det : Nat → List (List K) → K
  | 0, _ => 1
  | _+1, [] => 0
  | n+1, r::rs => ((List.range (n+1)).map fun j =>
      (if j%2=0 then 1 else 4) * r.getD j 0 * det n (rs.map (fun t => t.eraseIdx j))).sum

def minor1 : List (List K) := [[1,2,2,2,2],[2,3,3,3,3],[3,2,1,0,0],[3,2,0,1,0],[3,2,0,0,0]]
def minor2 (t : K) : List (List K) := [[1-t,t,4,4,4],[t,1-t,4,4,4],
  [4,4,1-t,1,4],[4,4,t,1,4],[4,4,0,4,1]]
theorem rank5_first : det 5 minor1 ≠ 0 := by decide
theorem rank5_second : ∀ t : K, t ≠ 3 → det 5 (minor2 t) ≠ 0 := by decide
theorem rank4_basis : det 4 B ≠ 0 := by decide

def chooseCols (row : List K) (js : List Nat) : List K := js.map (fun j => row.getD j 0)
def submatrix (M : List (List K)) (is js : List Nat) : List (List K) :=
  is.map (fun i => chooseCols (M.getD i []) js)
-- Determinant witnesses: after omitting any duplicate group, the five other
-- bilinear covectors together with h span four dimensions.
def witnessRows : Array (List Nat) := #[[1, 2, 3, 6],[0, 2, 3, 4],[0, 1, 3, 5],[0, 1, 2, 4],[0, 1, 2, 3],[0, 1, 2, 3]]
def witnessCols : Array (List Nat) := #[[0, 1, 2, 3],[0, 1, 2, 3],[0, 1, 2, 3],[0, 1, 2, 3],[0, 1, 2, 3],[0, 1, 2, 3]]
theorem duplicate_covectors : ∀ k : Fin 6,
    k.val ∉ witnessRows[k.val]! ∧
    det 4 (submatrix (B6 ++ [h6]) witnessRows[k.val]! witnessCols[k.val]!) ≠ 0 := by decide

theorem exact_gram : ∀ i j : Fin 6,
    gram ys[2*i.val]! ys[2*j.val]! = (B6.getD i.val []).getD j.val 0 := by decide

theorem exact_h : ∀ i : Fin 6, h ys[2*i.val]! = h6.getD i.val 0 := by decide

def pol (a b c : V) : K := h a * gram b c + h b * gram a c + h c * gram a b
-- The first two directions have nonzero cubes; each remaining direction
-- has nonzero double contraction with some vector, hence capacity at most 2.
theorem cube_first : pol ys[0]! ys[0]! ys[0]! ≠ 0 ∧
    pol ys[2]! ys[2]! ys[2]! ≠ 0 := by decide

theorem double_contraction : ∀ i : Fin 6, ∃ j : Fin 4,
    pol ys[2*i.val]! ys[2*i.val]! ys[2*j.val]! ≠ 0 := by decide

theorem capacity (a b c d e f : Nat) (ha:a≤1) (hb:b≤1)
    (hc:c≤2) (hd:d≤2) (he:e≤2) (hf:f≤2) : a+b+c+d+e+f ≤ 10 := by omega

#print axioms centered_restriction
#print axioms rank5_first
#print axioms rank5_second
#print axioms duplicate_covectors
#print axioms double_contraction
#print axioms capacity
end ReducibleCubic56
