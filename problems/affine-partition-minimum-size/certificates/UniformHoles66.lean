import Std
set_option maxHeartbeats 0
set_option maxRecDepth 100000
set_option synthInstance.maxSize 100000
set_option synthInstance.maxHeartbeats 0
namespace UniformHoles66
abbrev F := Fin 7
abbrev Pt := F × F

def pt (i : Fin 49) : Pt := (Fin.ofNat 7 (i.val / 7), Fin.ofNat 7 (i.val % 7))
def coords (d : Fin 8) (v : Pt) : F :=
  if d.val = 7 then v.1 else v.2 - Fin.ofNat 7 d.val * v.1

def uniformDir (xs : List Pt) (d : Fin 8) : Bool :=
  let n := xs.countP (fun p => coords d p == 0)
  xs.all (fun p => xs.countP (fun q => coords d q == coords d p) == n)
def uniform (xs : List Pt) : Bool :=
  uniformDir xs 7 && uniformDir xs 0 && (List.range 7).all (fun d => uniformDir xs (Fin.ofNat 8 d))
def base : List Pt := [(0,0),(1,0),(0,1)]
def extra (i : Fin 49) : Bool := i.val != 0 && i.val != 1 && i.val != 7

-- Every noncollinear set of size <=6 with the uniform-direction property can be
-- normalized to contain (0,0),(1,0),(0,1). In sizes 3 and 5, uniformity
-- makes the two coordinate parallel classes impossible by primality of the size.
-- At size four both coordinate directions are paired, forcing (1,1).
theorem no_rectangle : uniform (base ++ [(1,1)]) = false := by decide
-- At size six, if one coordinate direction has triple fibers, normalize it
-- to the first coordinate direction by swapping coordinates if necessary.
-- The fibers have x=0 and x=1; each contains three points.
theorem no_two_triples : ∀ u v w : F,
    u≠0 → u≠1 → v≠0 → w≠0 → v≠w →
    uniform (base ++ [(0,u),(1,v),(1,w)]) = false := by decide
-- Otherwise both coordinate directions are paired. Distinctness forces
-- the three remaining grid positions (1,b),(a,1),(a,b).
theorem no_grid_six : ∀ a b : F, a≠0 → a≠1 → b≠0 → b≠1 →
    uniform (base ++ [(1,b),(a,1),(a,b)]) = false := by decide

theorem possible_coordinate_fiber : ∀ h a b : Fin 7,
    3≤h.val → 2≤a.val → 2≤b.val → a.val*b.val=h.val →
    h.val=4 ∧ a.val=2 ∧ b.val=2 ∨ h.val=6 ∧ (a.val=2 ∧ b.val=3 ∨ a.val=3 ∧ b.val=2) := by decide

-- Pure parity argument for the no-unit case in the seven-fold plane cover.
-- At a support point with weights 2..6 summing to seven, exactly one weight is odd.
theorem seven_no_unit_odd_unique (n2 n3 n4 n5 n6 : Nat)
    (h : 2*n2 + 3*n3 + 4*n4 + 5*n5 + 6*n6 = 7) : n3+n5=1 := by omega

theorem seven_no_unit_even_exists (n2 n3 n4 n5 n6 : Nat)
    (h : 2*n2 + 3*n3 + 4*n4 + 5*n5 + 6*n6 = 7) : n2+n4+n6≥1 := by omega

theorem seven_fold_unit_bound (M w : Nat) (hw : w=1) (h : 49*(7-w) ≤ 7*(M-w)) : M≥43 := by omega

-- Two known empty-slice masses: no-unit gives at least seven disjoint odd planes.
theorem seven_fold_no_unit_bound (M N : Nat) (hN : N≥7) (hm : 49*N≤7*M) : M≥49 := by omega

theorem seven_slice_budget (b h g : Nat) (hb : b=7*g) (hh : h≤6)
    (hg : 1≤g) (hb2 : b+7*(h-g) = 7*h) : b≤42 := by omega

-- Horner evaluation for finite-field coefficient identities.
def cubic (a b c d t : F) : F := a+t*(b+t*(c+t*d))
theorem cubic_four_roots : ∀ a b c d : F,
    cubic a b c d 1=0 → cubic a b c d 2=0 → cubic a b c d 3=0 → cubic a b c d 4=0 →
    a=0 ∧ b=0 ∧ c=0 ∧ d=0 := by decide

def quadratic (a b c t : F) : F := a+t*(b+t*c)
theorem quadratic_three_roots : ∀ a b c : F,
    quadratic a b c 1=0 → quadratic a b c 2=0 → quadratic a b c 3=0 →
    a=0 ∧ b=0 ∧ c=0 := by decide

-- Burnside counts: the 3-coloring uses colors 0 and 2, color 1 optional.
def validFixed (c : Nat) : Nat := 3^c + 1 - 2*2^c
theorem burnside_order_five : (validFixed 5 + 5*validFixed 3 + 10*validFixed 2)/20 = 13 := by decide
theorem burnside_order_seven : (validFixed 7 + 7*validFixed 4 + 14*validFixed 3 + 14*validFixed 2)/42 = 59 := by decide

#print axioms no_rectangle
#print axioms no_two_triples
#print axioms no_grid_six
#print axioms possible_coordinate_fiber
#print axioms seven_no_unit_odd_unique
#print axioms seven_no_unit_even_exists
#print axioms seven_fold_unit_bound
#print axioms seven_fold_no_unit_bound
#print axioms seven_slice_budget
#print axioms cubic_four_roots
#print axioms quadratic_three_roots
#print axioms burnside_order_five
#print axioms burnside_order_seven
end UniformHoles66
