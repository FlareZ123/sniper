import Std

-- The rank-four determinant identity, expressed over the integers.
def det4 (a b c d e f g h i j : Int) : Int :=
  a * (d * (h*j-i*i) - f * (f*j-g*i) + g * (f*i-g*h))
  - b * (b * (h*j-i*i) - f * (c*j-e*i) + g * (c*i-e*h))
  + c * (b * (f*j-g*i) - d * (c*j-e*i) + g * (c*g-e*f))
  - e * (b * (f*i-g*h) - d * (c*i-e*h) + f * (c*g-e*f))

-- Symmetric matrix [[a,b,c,e],[b,d,f,g],[c,f,h,i],[e,g,i,j]].
theorem det4_cross (a b c d e f g h i j : Int) :
  det4 a b c d e f g h i j =
    (c*g-e*f)^2 + (a*d-b*b)*(h*j-i*i)
    - a*f*f*j + 2*a*f*g*i - a*g*g*h
    + 2*b*c*f*j - 2*b*c*g*i - 2*b*e*f*i + 2*b*e*g*h
    - d*c*c*j + 2*d*c*e*i - d*e*e*h := by
  unfold det4
  grind

-- In the valuation argument h(A), h(B) > max(0,h(C)).
-- If h(X) is below the claimed threshold, every two-cross term
-- has strictly lower height than the square of the cross determinant.
theorem cross_height (A B C X : Int)
    (ha : max 0 C < A) (hb : max 0 C < B)
    (hx : X < A+B-max 0 C) :
    0 < A+B ∧ X+C < A+B ∧
    A < A+B ∧ B < A+B ∧ C < A+B ∧ X < A+B := by
  omega

theorem forced_height (A B C X : Int)
    (ha : max 0 C < A) (hb : max 0 C < B)
    (hx : A+B-max 0 C ≤ X) : A < X ∧ B < X := by
  omega

-- Seven-vertex local gadget: triangle (0,1,2), closed tetrahedral
-- shells attached along (0,2) and (1,2), using four fresh labels.
def faces : List (List Nat) :=
  [[0,1,2], [0,2,3], [0,2,4], [0,3,4], [2,3,4],
   [1,2,5], [1,2,6], [1,5,6], [2,5,6]]
def degree (a b : Nat) : Nat :=
  (faces.filter (fun f => f.contains a && f.contains b)).length

theorem incidence_one_boundary : ∀ a b : Fin 7, a < b →
    (degree a.val b.val = 1 ↔ a.val = 0 ∧ b.val = 1) := by decide

theorem odd_boundary : ∀ a b : Fin 7, a < b →
    (degree a.val b.val % 2 = 1 ↔
      (a.val = 0 ∧ b.val = 1) ∨ (a.val = 0 ∧ b.val = 2) ∨
      (a.val = 1 ∧ b.val = 2)) := by decide

theorem all_faces_distinct : faces.Nodup := by decide

#print axioms det4_cross
#print axioms cross_height
#print axioms forced_height
#print axioms incidence_one_boundary
#print axioms odd_boundary
#print axioms all_faces_distinct

-- A square with leading null edges U=(2,2i,0), V=(2,0,2i).
-- For separation L, cross squares are real integers after taking residues.
def sx (i : Fin 4) : Int := if i = 1 ∨ i = 2 then 1 else 0
def sy (i : Fin 4) : Int := if i = 2 ∨ i = 3 then 1 else 0
def succ4 (i : Fin 4) : Fin 4 := i + 1
def crossSq (L : Int) (a b : Fin 4) : Int :=
  let dx := sx b - sx a
  let dy := sy b - sy a
  (L+2*(dx+dy))^2 - 4*dx^2 - 4*dy^2

def crossMinor (L : Int) (a b : Fin 4) : Int :=
  crossSq L a b * crossSq L (succ4 a) (succ4 b) -
  crossSq L a (succ4 b) * crossSq L (succ4 a) b

theorem crossSq_ten : ∀ a b : Fin 4, crossSq 10 a b ≠ 0 := by decide

theorem crossMinor_ten : ∀ a b : Fin 4, crossMinor 10 a b ≠ 0 := by decide

-- Verify the symbolic factored determinants at every pair of edge indices.
def detTable (L : Int) (a b : Fin 4) : Int :=
  if a = 0 then
    if b = 0 then 16*L^2 else if b = 1 then 8*L^2 else if b = 2 then -16*(L+2)^2 else -8*L^2
  else if a = 1 then
    if b = 0 then 8*L^2 else if b = 1 then 16*L^2 else if b = 2 then -8*L^2 else -16*(L-2)^2
  else if a = 2 then
    if b = 0 then -16*(L-2)^2 else if b = 1 then -8*L^2 else if b = 2 then 16*L^2 else 8*L^2
  else
    if b = 0 then -8*L^2 else if b = 1 then -16*(L+2)^2 else if b = 2 then 8*L^2 else 16*L^2

theorem fin4_cases : ∀ a : Fin 4, a = 0 ∨ a = 1 ∨ a = 2 ∨ a = 3 := by decide

theorem crossMinor_formula (L : Int) (a b : Fin 4) :
    crossMinor L a b = detTable L a b := by
  rcases fin4_cases a with h|h|h|h <;> rcases fin4_cases b with k|k|k|k <;>
    rw [h,k] <;> simp [crossMinor, crossSq, sx, sy, succ4, detTable, Fin.add_def] <;> grind

-- A support vertex adjacent to at most three of four square vertices
-- covers at most two cyclic edges. Equality covers two consecutive edges.
def bit (b : Bool) : Nat := if b then 1 else 0
def support (a b c d : Bool) : Nat :=
  bit (a && b) + bit (b && c) + bit (c && d) + bit (d && a)
theorem support_bound : ∀ a b c d : Bool,
    !(a && b && c && d) = true → support a b c d ≤ 2 := by decide

theorem support_two : ∀ a b c d : Bool, support a b c d = 2 →
    (a && b && c) || (b && c && d) || (c && d && a) || (d && a && b) = true := by decide

-- Four target vertices, each with a total capacity at most two,
-- must all attain capacity if each of two squares requires four edges.
theorem support_budget (a0 a1 a2 a3 b0 b1 b2 b3 : Nat)
    (h0 : a0+b0 ≤ 2) (h1 : a1+b1 ≤ 2)
    (h2 : a2+b2 ≤ 2) (h3 : a3+b3 ≤ 2)
    (ha : 4 ≤ a0+a1+a2+a3) (hb : 4 ≤ b0+b1+b2+b3) :
    a0+b0=2 ∧ a1+b1=2 ∧ a2+b2=2 ∧ a3+b3=2 ∧
    a0+a1+a2+a3=4 ∧ b0+b1+b2+b3=4 := by omega

theorem cycle_cross : ∀ a b c d : Bool,
    bit a + bit b + bit c + bit d = 2 →
    a ≠ b ∨ b ≠ c ∨ c ≠ d ∨ d ≠ a := by decide

#print axioms crossSq_ten
#print axioms crossMinor_ten
#print axioms crossMinor_formula
#print axioms support_bound
#print axioms support_two
#print axioms support_budget
#print axioms cycle_cross

-- Repeated source squares use any integral separation L >= 10.
theorem sq_ge36 (x : Int) (h : 6 ≤ x) : 36 ≤ x^2 := by
  have h1 : 6*6 ≤ x*6 := Int.mul_le_mul_of_nonneg_right h (by decide)
  have h2 : x*6 ≤ x*x := Int.mul_le_mul_of_nonneg_left h (by omega)
  have h3 := Int.le_trans h1 h2
  rw [show x^2=x*x by grind]
  omega

theorem crossSq_large (L : Int) (hL : 10 ≤ L) (a b : Fin 4) :
    0 < crossSq L a b := by
  have h0 := sq_ge36 L (by omega)
  have h1 := sq_ge36 (L+2) (by omega)
  have h2 := sq_ge36 (L+4) (by omega)
  have h3 := sq_ge36 (L+(-2)) (by omega)
  have h4 := sq_ge36 (L+(-4)) (by omega)
  rcases fin4_cases a with h|h|h|h <;> rcases fin4_cases b with k|k|k|k <;>
    rw [h,k] <;> simp [crossSq, sx, sy] <;> omega

theorem crossMinor_large (L : Int) (hL : 10 ≤ L) (a b : Fin 4) :
    crossMinor L a b ≠ 0 := by
  have h0 : L^2 ≠ 0 := Int.pow_ne_zero (by omega)
  have h1 : (L+2)^2 ≠ 0 := Int.pow_ne_zero (by omega)
  have h2 : (L-2)^2 ≠ 0 := Int.pow_ne_zero (by omega)
  rw [crossMinor_formula]
  rcases fin4_cases a with h|h|h|h <;> rcases fin4_cases b with k|k|k|k <;>
    rw [h,k] <;> simp [detTable,h0,h1,h2]

#print axioms crossSq_large
#print axioms crossMinor_large

-- Polynomial identity over any commutative ring, including residue fields.
theorem det4_cross_ring {R : Type} [Lean.Grind.CommRing R]
    (a b c d e f g h i j : R) :
  a * (d * (h*j-i*i) - f * (f*j-g*i) + g * (f*i-g*h))
  - b * (b * (h*j-i*i) - f * (c*j-e*i) + g * (c*i-e*h))
  + c * (b * (f*j-g*i) - d * (c*j-e*i) + g * (c*g-e*f))
  - e * (b * (f*i-g*h) - d * (c*i-e*h) + f * (c*g-e*f)) =
    (c*g-e*f)^2 + (a*d-b*b)*(h*j-i*i)
    - a*f*f*j + 2*a*f*g*i - a*g*g*h
    + 2*b*c*f*j - 2*b*c*g*i - 2*b*e*f*i + 2*b*e*g*h
    - d*c*c*j + 2*d*c*e*i - d*e*e*h := by grind

-- Over a field containing a square root of -1, a null vector orthogonal
-- to (1,i,0) and (1,0,i) is necessarily zero.
theorem null_orthogonal {R : Type} [Lean.Grind.Field R]
    (x y z i : R) (hi : i*i = -1)
    (h1 : x+i*y=0) (h2 : x+i*z=0) (hn : x*x+y*y+z*z=0) :
    x=0 ∧ y=0 ∧ z=0 := by
  have hy : y=i*x := by grind
  have hz : z=i*x := by grind
  have hx2 : x*x=0 := by grind
  have hx : x=0 := by grind
  grind

#print axioms fin4_cases
#print axioms sq_ge36
#print axioms det4_cross_ring
#print axioms null_orthogonal
