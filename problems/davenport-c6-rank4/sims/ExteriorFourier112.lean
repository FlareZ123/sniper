import Std

namespace ExteriorFourier112

def types : List Nat := List.range' 4 12
def words : List Nat := List.range 16

def dot (w g : Nat) : Bool :=
  (List.range 4).foldl (fun b i => b != (w.testBit i && g.testBit i)) false

def support (w : Nat) : List Nat := types.filter (dot w)
def nOn (w : Nat) (s : List Nat) : Nat := (s.filter (dot w)).length

def interior (e : List Nat) : List Nat := types.filter (fun g => !e.contains g)
def isMinimum (e q : List Nat) : Bool :=
  q.all (fun g => (interior e).contains g) &&
  words.all (fun w => 2 * nOn w q <= nOn w (interior e))
def ties (e q : List Nat) : List Nat :=
  words.filter (fun w => 2 * nOn w q == nOn w (interior e))

-- Four three-type orbits and six four-type orbits.
theorem triple_profiles :
  isMinimum [4,5,6] [7,8,15] = true ∧ ties [4,5,6] [7,8,15] = [0,11,13,14] ∧
  isMinimum [4,5,8] [6,7,14] = true ∧ ties [4,5,8] [6,7,14] = [0,2,4,9,15] ∧
  isMinimum [4,8,12] [5,6,7] = true ∧ ties [4,8,12] [5,6,7] = [0,4,9,10,11,12] ∧
  isMinimum [4,8,13] [5,6,7] = true ∧ ties [4,8,13] [5,6,7] = [0,4,10,12] := by decide

theorem quadruple_profiles :
  isMinimum [4,5,6,7] [8,9] = true ∧ ties [4,5,6,7] [8,9] = [0,10,12,14] ∧
  isMinimum [4,5,6,8] [7,15] = true ∧ ties [4,5,6,8] [7,15] = [0] ∧
  isMinimum [4,5,8,9] [6,7,14] = true ∧ ties [4,5,8,9] [6,7,14] = [0,2,3,4,5,9,10,12,14,15] ∧
  isMinimum [4,5,8,10] [6,12] = true ∧ ties [4,5,8,10] [6,12] = [0,11] ∧
  isMinimum [4,5,8,12] [6,7] = true ∧ ties [4,5,8,12] [6,7] = [0,10] ∧
  isMinimum [4,5,8,14] [6,7] = true ∧ ties [4,5,8,14] [6,7] = [0] := by decide

theorem nonzero_support_lower : (words.drop 1).all (fun w => 6 <= (support w).length) = true := by decide

theorem bit_zero_marks : dot 11 4 = false ∧ dot 11 10 = false ∧
  dot 10 4 = false ∧ dot 10 5 = false := by decide

-- A second family of full profiles used at mass p.
def delta (e : List Nat) (plus : Nat) (q : List Nat) (g : Nat) : Int :=
  if e.contains g then (if g == plus then 1 else -1)
  else if q.contains g then 1 else 0

def fullGap (e : List Nat) (plus : Nat) (q : List Nat) (w : Nat) : Int :=
  (support w).foldl (fun a g => a + 1 - 2 * delta e plus q g) 0

def fullTies (e : List Nat) (plus : Nat) (q : List Nat) : List Nat :=
  words.filter (fun w => fullGap e plus q w == 0)

def maxSafe (e : List Nat) (plus : Nat) (q : List Nat) : Bool :=
  words.all (fun w => 0 <= fullGap e plus q w) &&
  (fullTies e plus q).all (fun w =>
    let shift := e.foldl (fun a g => a + if dot w g then 1 - delta e plus q g else delta e plus q g) (0 : Int)
    shift <= -1 && (shift != -1 || nOn w e == 0))

theorem full_profiles :
  maxSafe [4,8,13] 4 [5,6,10,15] = true ∧
  maxSafe [4,8,13] 8 [6,9,10,15] = true ∧
  maxSafe [4,8,13] 13 [6,10,12,15] = true ∧
  maxSafe [4,5,8] 4 [9,13,14,15] = true ∧
  maxSafe [4,5,8] 5 [9,12,14,15] = true ∧
  maxSafe [4,5,8] 8 [6,9,10,11] = true := by decide

-- Arithmetic translating character weight and remaining polynomial degree.
theorem mass_threshold (p m r : Nat) (hp : 5 <= p)
    (h : 4*p - 7 - m + r <= 3*(p-1)) (hm : m <= 4*p-7) : p + r <= m + 4 := by omega
theorem threshold_quad (p : Nat) (hp : 5 <= p) : 2*(p-2)+4 = 2*p := by omega
theorem degree_one (p : Nat) (hp : 5 <= p) : 3*(p-1) - (4*p-7-p+3) = 1 := by omega

-- Affine obstruction: a linear function vanishing on two disjoint sums and their
-- union must vanish at zero. Generic statement only uses addition and cancellation.
theorem affine_union (c x y : Int) (hx : c+x=0) (hy : c+y=0) (hxy : c+x+y=0) : c=0 := by omega

theorem affine_union_mod (p c x y : Nat)
    (hp : 0 < p) (hc : c < p) (hx : (c+x)%p=0) (hy : (c+y)%p=0)
    (hxy : (c+x+y)%p=0) : c=0 := by
  have h : (c+x+(c+y))%p=0 := by rw [Nat.add_mod, hx, hy]; simp
  have hh : (c+(c+x+y))%p=0 := by
    rw [show c+(c+x+y) = c+x+(c+y) by omega]; exact h
  rw [Nat.add_mod, hxy, Nat.mod_eq_of_lt hc] at hh
  simpa [Nat.mod_eq_of_lt hc] using hh

#print axioms triple_profiles
#print axioms quadruple_profiles
#print axioms nonzero_support_lower
#print axioms bit_zero_marks
#print axioms full_profiles
#print axioms mass_threshold
#print axioms threshold_quad
#print axioms degree_one
#print axioms affine_union_mod
end ExteriorFourier112
