import Std
open Lean.Grind
namespace YuS4
attribute [local instance] Ring.intCast
set_option linter.unusedSimpArgs false
set_option maxRecDepth 10000
set_option maxHeartbeats 10000000

/-- Eight squarefree variables, masks in [0,256). -/
def degree8 (m : Nat) : Nat := ((List.range 8).filter (Nat.testBit m)).length

def fTerms : List (Nat × Int) := [(23,-1), (141,-1), (57,-1), (225,-1), (102,1), (90,1), (178,1), (92,-1), (180,-1)]

def gTerms : List (Nat × Int) := [(3,1),(5,1)]

def coeff (ts : List (Nat × Int)) (m : Nat) : Int :=
  ((ts.filter (fun t => t.1 == m)).map Prod.snd).sum

/-- Squarefree multiplication: overlapping factors are discarded. -/
def mulTerms (fs gs : List (Nat × Int)) : List (Nat × Int) :=
  fs.flatMap (fun f => gs.filterMap (fun g =>
    if Nat.land f.1 g.1 = 0 then some (Nat.lor f.1 g.1, f.2*g.2) else none))

theorem f_homogeneous : fTerms.all (fun t => t.1 < 256 && degree8 t.1 == 4) = true := by decide

theorem g_homogeneous : gTerms.all (fun t => t.1 < 256 && degree8 t.1 == 2) = true := by decide

theorem g_nonzero : coeff gTerms 3 = 1 := by decide

/-- All 256 squarefree coefficients of f*g vanish, over the integers. -/
theorem annihilator_certificate : (List.range 256).all (fun m => coeff (mulTerms fTerms gTerms) m == 0) = true := by decide

def pairMasks : List Nat := [3, 5, 9, 17, 33, 65, 129, 6, 10, 18, 34, 66, 130, 12, 20, 36, 68, 132, 24, 40, 72, 136, 48, 80, 144, 96, 160, 192]

theorem pairMasks_length : pairMasks.length = 28 := by decide

theorem pairMasks_distinct : pairMasks.Nodup := by decide

theorem pairMasks_complete : (List.range 256).all (fun m => (degree8 m == 2) == pairMasks.contains m) = true := by decide

def mask (i : Fin 28) : Nat := pairMasks.getD i.val 0

/-- The perfect-pairing matrix for multiplication by Df. Its coefficient is
    f at the union of the two degree-two masks, if disjoint. -/
def entry (i j : Fin 28) : Int :=
  if Nat.land (mask i) (mask j) = 0 then coeff fTerms (Nat.lor (mask i) (mask j)) else 0

def sign (i j : Fin 28) : Option Bool :=
  if entry i j = 1 then some true else if entry i j = -1 then some false else none

theorem entry_values : (List.finRange 28).all (fun i => (List.finRange 28).all (fun j =>
    entry i j == 0 || entry i j == 1 || entry i j == -1)) = true := by decide

def row (i : Fin 28) : List (Fin 28 × Bool) :=
  (List.finRange 28).filterMap (fun j => (sign i j).map (fun b => (j,b)))

def evalSparse {K : Type u} [CommRing K] (v : Fin 28 → K) (l : List (Fin 28 × Bool)) : K :=
  l.foldr (fun (j,b) acc => (if b then v j else -v j) + acc) 0

def matVal {K : Type u} [CommRing K] (i j : Fin 28) : K :=
  match sign i j with
  | none => 0
  | some true => 1
  | some false => -1

def evalDense {K : Type u} [CommRing K] (i : Fin 28) (v : Fin 28 → K) (l : List (Fin 28)) : K :=
  l.foldr (fun j acc => matVal i j * v j + acc) 0

theorem sparse_eq_dense {K : Type u} [CommRing K] (i : Fin 28) (v : Fin 28 → K) (l : List (Fin 28)) :
  evalSparse v (l.filterMap (fun j => (sign i j).map (fun b => (j,b)))) = evalDense i v l := by
  induction l with
  | nil => rfl
  | cons j l ih =>
    cases h : sign i j with
    | none => simp [evalSparse,evalDense, List.filterMap,h,matVal,Semiring.zero_mul] at *; grind
    | some b =>
      cases b <;> simp [List.filterMap,h,evalSparse,evalDense,matVal,Semiring.one_mul] at * <;> grind

/-- Exact row certificates, then elimination over any field of char != 2. -/
theorem kernel_trivial {K : Type u} [Field K] (h2 : (2:K) ≠ 0) (v : Fin 28 → K)
    (h : ∀ i, evalSparse v (row i) = 0) : ∀ i, v i = 0 := by
  have row0 : row 0 = [(14,false)] := by decide
  have e0 := h 0
  rw [row0] at e0
  simp only [evalSparse,List.foldr,↓reduceIte,Semiring.add_zero] at e0
  have row1 : row 1 = [(9,false), (21,false)] := by decide
  have e1 := h 1
  rw [row1] at e1
  simp only [evalSparse,List.foldr,↓reduceIte,Semiring.add_zero] at e1
  have row2 : row 2 = [(17,false), (22,false)] := by decide
  have e2 := h 2
  rw [row2] at e2
  simp only [evalSparse,List.foldr,↓reduceIte,Semiring.add_zero] at e2
  have row3 : row 3 = [(7,false), (19,false)] := by decide
  have e3 := h 3
  rw [row3] at e3
  simp only [evalSparse,List.foldr,↓reduceIte,Semiring.add_zero] at e3
  have row4 : row 4 = [(18,false), (27,false)] := by decide
  have e4 := h 4
  rw [row4] at e4
  simp only [evalSparse,List.foldr,↓reduceIte,Semiring.add_zero] at e4
  have row5 : row 5 = [(26,false)] := by decide
  have e5 := h 5
  rw [row5] at e5
  simp only [evalSparse,List.foldr,↓reduceIte,Semiring.add_zero] at e5
  have row6 : row 6 = [(13,false), (25,false)] := by decide
  have e6 := h 6
  rw [row6] at e6
  simp only [evalSparse,List.foldr,↓reduceIte,Semiring.add_zero] at e6
  have row7 : row 7 = [(3,false), (25,true)] := by decide
  have e7 := h 7
  rw [row7] at e7
  simp only [evalSparse,List.foldr,↓reduceIte,Semiring.add_zero] at e7
  have row8 : row 8 = [(23,true)] := by decide
  have e8 := h 8
  rw [row8] at e8
  simp only [evalSparse,List.foldr,↓reduceIte,Semiring.add_zero] at e8
  have row9 : row 9 = [(1,false), (20,true), (26,true)] := by decide
  have e9 := h 9
  rw [row9] at e9
  simp only [evalSparse,List.foldr,↓reduceIte,Semiring.add_zero] at e9
  have row10 : row 10 = [(16,true), (24,true)] := by decide
  have e10 := h 10
  rw [row10] at e10
  simp only [evalSparse,List.foldr,↓reduceIte,Semiring.add_zero] at e10
  have row11 : row 11 = [(15,true), (18,true)] := by decide
  have e11 := h 11
  rw [row11] at e11
  simp only [evalSparse,List.foldr,↓reduceIte,Semiring.add_zero] at e11
  have row12 : row 12 = [(22,true)] := by decide
  have e12 := h 12
  rw [row12] at e12
  simp only [evalSparse,List.foldr,↓reduceIte,Semiring.add_zero] at e12
  have row13 : row 13 = [(6,false), (23,false)] := by decide
  have e13 := h 13
  rw [row13] at e13
  simp only [evalSparse,List.foldr,↓reduceIte,Semiring.add_zero] at e13
  have row14 : row 14 = [(0,false), (20,false), (26,false)] := by decide
  have e14 := h 14
  rw [row14] at e14
  simp only [evalSparse,List.foldr,↓reduceIte,Semiring.add_zero] at e14
  have row15 : row 15 = [(11,true), (24,false)] := by decide
  have e15 := h 15
  rw [row15] at e15
  simp only [evalSparse,List.foldr,↓reduceIte,Semiring.add_zero] at e15
  have row16 : row 16 = [(10,true), (18,false)] := by decide
  have e16 := h 16
  rw [row16] at e16
  simp only [evalSparse,List.foldr,↓reduceIte,Semiring.add_zero] at e16
  have row17 : row 17 = [(2,false), (22,false)] := by decide
  have e17 := h 17
  rw [row17] at e17
  simp only [evalSparse,List.foldr,↓reduceIte,Semiring.add_zero] at e17
  have row18 : row 18 = [(4,false), (11,true), (16,false)] := by decide
  have e18 := h 18
  rw [row18] at e18
  simp only [evalSparse,List.foldr,↓reduceIte,Semiring.add_zero] at e18
  have row19 : row 19 = [(3,false)] := by decide
  have e19 := h 19
  rw [row19] at e19
  simp only [evalSparse,List.foldr,↓reduceIte,Semiring.add_zero] at e19
  have row20 : row 20 = [(9,true), (14,false)] := by decide
  have e20 := h 20
  rw [row20] at e20
  simp only [evalSparse,List.foldr,↓reduceIte,Semiring.add_zero] at e20
  have row21 : row 21 = [(1,false)] := by decide
  have e21 := h 21
  rw [row21] at e21
  simp only [evalSparse,List.foldr,↓reduceIte,Semiring.add_zero] at e21
  have row22 : row 22 = [(2,false), (12,true), (17,false)] := by decide
  have e22 := h 22
  rw [row22] at e22
  simp only [evalSparse,List.foldr,↓reduceIte,Semiring.add_zero] at e22
  have row23 : row 23 = [(8,true), (13,false)] := by decide
  have e23 := h 23
  rw [row23] at e23
  simp only [evalSparse,List.foldr,↓reduceIte,Semiring.add_zero] at e23
  have row24 : row 24 = [(10,true), (15,false)] := by decide
  have e24 := h 24
  rw [row24] at e24
  simp only [evalSparse,List.foldr,↓reduceIte,Semiring.add_zero] at e24
  have row25 : row 25 = [(6,false), (7,true)] := by decide
  have e25 := h 25
  rw [row25] at e25
  simp only [evalSparse,List.foldr,↓reduceIte,Semiring.add_zero] at e25
  have row26 : row 26 = [(5,false), (9,true), (14,false)] := by decide
  have e26 := h 26
  rw [row26] at e26
  simp only [evalSparse,List.foldr,↓reduceIte,Semiring.add_zero] at e26
  have row27 : row 27 = [(4,false)] := by decide
  have e27 := h 27
  rw [row27] at e27
  simp only [evalSparse,List.foldr,↓reduceIte,Semiring.add_zero] at e27
  have z14 : v 14 = 0 := by grind
  have z26 : v 26 = 0 := by grind
  have z23 : v 23 = 0 := by grind
  have z22 : v 22 = 0 := by grind
  have z17 : v 17 = 0 := by grind
  have z6 : v 6 = 0 := by grind
  have z3 : v 3 = 0 := by grind
  have z25 : v 25 = 0 := by grind
  have z9 : v 9 = 0 := by grind
  have z21 : v 21 = 0 := by grind
  have z4 : v 4 = 0 := by grind
  have t1 : (2:K) * v 11 = 0 := by grind
  have t2 : (2:K) * v 10 = 0 := by grind
  have z11 : v 11 = 0 := (Field.of_mul_eq_zero t1).resolve_left h2
  have z10 : v 10 = 0 := (Field.of_mul_eq_zero t2).resolve_left h2
  have z15 : v 15 = 0 := by grind
  have z16 : v 16 = 0 := by grind
  have z18 : v 18 = 0 := by grind
  have z24 : v 24 = 0 := by grind
  have z27 : v 27 = 0 := by grind
  have z1 : v 1 = 0 := by grind
  have z20 : v 20 = 0 := by grind
  have z7 : v 7 = 0 := by grind
  have z19 : v 19 = 0 := by grind
  have z13 : v 13 = 0 := by grind
  have z2 : v 2 = 0 := by grind
  have z12 : v 12 = 0 := by grind
  have z8 : v 8 = 0 := by grind
  have z5 : v 5 = 0 := by grind
  have z0 : v 0 = 0 := by grind
  intro i
  have hi : i = 0 ∨ i = 1 ∨ i = 2 ∨ i = 3 ∨ i = 4 ∨ i = 5 ∨ i = 6 ∨ i = 7 ∨ i = 8 ∨ i = 9 ∨ i = 10 ∨ i = 11 ∨ i = 12 ∨ i = 13 ∨ i = 14 ∨ i = 15 ∨ i = 16 ∨ i = 17 ∨ i = 18 ∨ i = 19 ∨ i = 20 ∨ i = 21 ∨ i = 22 ∨ i = 23 ∨ i = 24 ∨ i = 25 ∨ i = 26 ∨ i = 27 := by omega
  rcases hi with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl <;> assumption

/-- The nonsingularity certificate in its ordinary matrix-vector form. -/
theorem dense_kernel_trivial {K : Type u} [Field K] (h2 : (2:K) ≠ 0) (v : Fin 28 → K)
    (h : ∀ i, evalDense i v (List.finRange 28) = 0) : ∀ i, v i = 0 := by
  apply kernel_trivial h2 v
  intro i
  rw [row,sparse_eq_dense]
  exact h i

/-- Finite coefficient table values, as a universally quantified proposition. -/
theorem entry_range : ∀ i j : Fin 28, entry i j = 0 ∨ entry i j = 1 ∨ entry i j = -1 := by decide

theorem matrix_cast {K : Type u} [CommRing K] (i j : Fin 28) :
    matVal (K := K) i j = (Int.cast (R := K) (entry i j)) := by
  rcases entry_range i j with hz | hp | hn
  · simp [matVal, sign, hz, Ring.intCast_zero]
  · simp [matVal, sign, hp, Ring.intCast_one]
  · simp [matVal, sign, hn, Ring.intCast_neg, Ring.intCast_one]

def evalIntMatrix {K : Type u} [CommRing K] (i : Fin 28) (v : Fin 28 → K) : K :=
  (List.finRange 28).foldr (fun j acc => (Int.cast (R := K) (entry i j))*v j+acc) 0

theorem integer_matrix_kernel_trivial {K : Type u} [Field K] (h2 : (2:K) ≠ 0)
    (v : Fin 28 → K) (h : ∀ i, evalIntMatrix i v = 0) : ∀ i, v i = 0 := by
  apply dense_kernel_trivial h2 v
  intro i
  simpa only [evalIntMatrix,evalDense,matrix_cast] using h i

/-- The determinant expression for a symmetric four-by-four zero-diagonal
    matrix is invariant under complementing every edge of K4. -/
def det4 {K : Type u} [CommRing K] (a b c d e f : K) : K :=
  a*a*f*f + b*b*e*e + c*c*d*d - 2*(a*b*e*f + a*c*d*f + b*c*d*e)

theorem n1_det_complement {K : Type u} [CommRing K] (a b c d e f : K) :
    det4 a b c d e f = det4 f e d c b a := by
  simp [det4]; grind

#print axioms f_homogeneous
#print axioms g_homogeneous
#print axioms g_nonzero
#print axioms annihilator_certificate
#print axioms pairMasks_complete
#print axioms pairMasks_distinct
#print axioms entry_values
#print axioms dense_kernel_trivial
#print axioms integer_matrix_kernel_trivial
#print axioms n1_det_complement
end YuS4

