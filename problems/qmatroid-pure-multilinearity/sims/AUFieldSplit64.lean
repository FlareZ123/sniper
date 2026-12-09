import Std

namespace AUFieldSplit64
set_option maxHeartbeats 0
set_option maxRecDepth 100000

/- H = F_3[t]/(t^3-t-2), digits a+3*b+9*c. -/
def d0 (x : Nat) := x % 3
def d1 (x : Nat) := x / 3 % 3
def d2 (x : Nat) := x / 9 % 3
def enc (a b c : Nat) := a%3 + 3*(b%3) + 9*(c%3)
def add (x y : Nat) := enc (d0 x+d0 y) (d1 x+d1 y) (d2 x+d2 y)
def neg (x : Nat) := enc (2*d0 x) (2*d1 x) (2*d2 x)
def mul (x y : Nat) :=
  let a := d0 x*d0 y
  let b := d0 x*d1 y+d1 x*d0 y
  let c := d0 x*d2 y+d1 x*d1 y+d2 x*d0 y
  let d := d1 x*d2 y+d2 x*d1 y
  let e := d2 x*d2 y
  enc (a+2*d) (b+d+2*e) (c+e)
def pow (x : Nat) : Nat → Nat
  | 0 => 1
  | n+1 => mul x (pow x n)
def frob1Table : List Nat := [0, 1, 2, 5, 3, 4, 7, 8, 6, 13, 14, 12, 15, 16, 17, 11, 9, 10, 26, 24, 25, 19, 20, 18, 21, 22, 23]
def frob2Table : List Nat := [0, 1, 2, 4, 5, 3, 8, 6, 7, 16, 17, 15, 11, 9, 10, 12, 13, 14, 23, 21, 22, 24, 25, 26, 19, 20, 18]
def invTable : List Nat := [0, 1, 2, 19, 21, 24, 11, 12, 15, 25, 23, 6, 7, 22, 18, 8, 20, 26, 14, 3, 16, 4, 13, 10, 5, 9, 17]
def frob (j x : Nat) := if j%3 == 0 then x else if j%3 == 1 then frob1Table[x]?.getD 0 else frob2Table[x]?.getD 0
def inv (x : Nat) := invTable[x]?.getD 0
def field : List Nat := List.range 27
def nz : List Nat := (List.range 27).drop 1
def squares := nz.filter fun x => (pow x 13) == 1
def projective : List Nat := [1,3,4,5,9,10,11,12,13,14,15,16,17]

theorem frob_tables : field.all (fun x => frob 1 x == pow x 3 && frob 2 x == pow x 9) = true := by decide
theorem inverses : nz.all (fun x => mul x (inv x) == 1) = true := by decide
theorem norm_character : nz.all (fun x => pow x 13 == 1 || pow x 13 == 2) = true := by decide
theorem square_list : squares = [1,6,7,8,9,11,12,13,15,16,20,22,25] := by decide
theorem frobenius3 : field.all (fun x => pow x 27 == x) = true := by decide
theorem same_square_cosets : nz.all (fun x => (List.range 3).all fun j =>
  (List.range 3).all fun k => if j == k then true else
    let y := mul (frob j x) (inv (frob k x)); squares.contains y) = true := by decide
-- Every off-diagonal Frobenius exponent difference has exactly the square image.
def imageDiff (j k : Nat) := nz.map (fun x => mul (frob j x) (inv (frob k x)))
theorem frobenius_image : (List.range 3).all (fun j => (List.range 3).all fun k =>
  if j == k then true else squares.all (fun s => (imageDiff j k).contains s)) = true := by decide

structure Coeff where
  a : Nat
  b : Nat
  c : Nat
  deriving DecidableEq, BEq, Repr

def eval (C : Coeff) (x : Nat) := add (add (mul C.a x) (mul C.b (frob 1 x))) (mul C.c (frob 2 x))
def valid (C : Coeff) := projective.all fun x => eval C x != 0

def normalize (C : Coeff) : Coeff :=
  let s := inv (if C.a != 0 then C.a else if C.b != 0 then C.b else C.c)
  ⟨mul s C.a, mul s C.b, mul s C.c⟩
def label (C : Coeff) : Nat := if C.a != 0 then 27*C.b+C.c else if C.b != 0 then 729+C.c else 756
def coeff (C : Coeff) (i : Nat) := if i%3 == 0 then C.a else if i%3 == 1 then C.b else C.c
def transform (C : Coeff) (p q t : Nat) : Coeff :=
  let j := (3-(p+q)%3)%3
  let k := (j+1)%3
  let l := (j+2)%3
  normalize ⟨frob p (mul (coeff C j) (frob j t)),
             frob p (mul (coeff C k) (frob k t)),
             frob p (mul (coeff C l) (frob l t))⟩

def representatives : List Coeff := [⟨0,0,1⟩,⟨0,1,1⟩,⟨1,1,2⟩,⟨1,1,3⟩,⟨1,1,9⟩,⟨1,1,10⟩,⟨1,1,11⟩,⟨1,1,20⟩]
def orbitLabels (C : Coeff) : List Nat := (List.range 3).flatMap fun p =>
  (List.range 3).flatMap fun q => nz.map fun t => label (transform C p q t)
def orbitMask (C : Coeff) : Nat := (orbitLabels C).foldl (fun m i => m ||| (1 <<< i)) 0

def mask0 : Nat := 0x1000000200000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001
theorem mask0_correct : orbitMask ⟨0,0,1⟩ = mask0 := by decide
def mask1 : Nat := 0x4a377840000000000000800000000000000000004000000000000100000000000000000000000000100000020000000000000800000100000020000000000000800000100000020000004000000000000000000000000000000000a51bbc2
theorem mask1_correct : orbitMask ⟨0,1,1⟩ = mask1 := by decide
def mask2 : Nat := 0x80100004000000000048084000001000000000504000000000022004010000201000020000000004020400000020000000008000002100080000002001000000010000008000000404001001000041000000000180000020000000
theorem mask2_correct : orbitMask ⟨1,1,2⟩ = mask2 := by decide
def mask3 : Nat := 0x128212200020412492002202940201008214540000600103123000883044140a050100042085000010409120050004124000031000001180c401020084004004008080820800100a03036006006186000c00007e000001c0000000
theorem mask3_correct : orbitMask ⟨1,1,3⟩ = mask3 := by decide
def mask4 : Nat := 0x12008000000000000000014200000000002100800000000000000000000000000902022020000000000040410402080400048000000000008210000a800030080000c4000000000000000000000000000000091000000000
theorem mask4_correct : orbitMask ⟨1,1,9⟩ = mask4 := by decide
def mask5 : Nat := 0x120484400400120180d1010a04904000051802824020000c0c501410108a8080088b08400082008010020229a40000800804100440040082013a0200100a00400a0400000310002a118000b18400418940094910000122000000000
theorem mask5_correct : orbitMask ⟨1,1,10⟩ = mask5 := by decide
def mask6 : Nat := 0x418000000000000000000a100000000001108000000000000000000000200a00008004040000000080900201000202040040000000208400040014040003000400300000000000000000000000000000004c000000000
theorem mask6_correct : orbitMask ⟨1,1,11⟩ = mask6 := by decide
def mask7 : Nat := 0x4410000000000000000044080000000008042000000000000000000000010240400208000000000090800100900081010000000000011400118000080600080028000000000000000000000000000012800000000000
theorem mask7_correct : orbitMask ⟨1,1,20⟩ = mask7 := by decide
def masks : List Nat := [mask0,mask1,mask2,mask3,mask4,mask5,mask6,mask7]
theorem masks_correct : representatives.map orbitMask = masks := by
  simp [representatives,masks,mask0_correct,mask1_correct,mask2_correct,mask3_correct,mask4_correct,mask5_correct,mask6_correct,mask7_correct]
def allMask := masks.foldl (fun m n => m ||| n) 0
def normalizedCandidates : List Coeff :=
  field.flatMap (fun b => field.map fun c => ⟨1,b,c⟩) ++
  field.map (fun c => ⟨0,1,c⟩) ++ [⟨0,0,1⟩]

theorem reps_invertible : representatives.all valid = true := by decide
-- Re-use one computed mask as a parameter rather than unfolding it per candidate.
def coveredBy (mask : Nat) (C : Coeff) : Bool := valid C == mask.testBit (label C)
def coverage : Bool := normalizedCandidates.all (coveredBy allMask)

theorem orbit_coverage : coverage = true := by decide
-- Sizes and disjointness of the normalized orbits; scaling contributes factor 26.
def bits (m : Nat) := ((List.range 757).filter fun i => m.testBit i).length

theorem orbit_sizes : masks.map bits = [3,39,39,117,39,117,39,39] := by decide

theorem normalized_total : bits allMask = 432 := by decide

/- The following abstract lemmas isolate necessary pruning rules used by the
   exact finite bipartite-potential search, independently of any arithmetic. -/
section Potentials
variable {R C G : Type} (sub : G → G → G) (allowed : R → C → G → Prop)

def Feasible : Prop := ∃ (f : R → G) (g : C → G), ∀ i j, allowed i j (sub (g j) (f i))
def PairDiff (i k : R) (d : G) : Prop := ∀ j, ∃ u v, allowed i j u ∧ allowed k j v ∧ sub u v = d

theorem row_difference_necessary (hsub : ∀ g a b, sub (sub g a) (sub g b) = sub b a)
    (f : R → G) (g : C → G) (h : ∀ i j, allowed i j (sub (g j) (f i)))
    (i k : R) : PairDiff sub allowed i k (sub (f k) (f i)) := by
  intro j
  exact ⟨sub (g j) (f i), sub (g j) (f k), h i j, h k j, hsub _ _ _⟩

theorem empty_pair_rejects (hsub : ∀ g a b, sub (sub g a) (sub g b) = sub b a)
    (i k : R) (hempty : ∀ d, ¬ PairDiff sub allowed i k d) : ¬ Feasible sub allowed := by
  intro h
  obtain ⟨f,g,h⟩ := h
  exact hempty _ (row_difference_necessary sub allowed hsub f g h i k)

theorem translation_gauge (zero : G) (hself : ∀ x, sub x x = zero)
    (hsub : ∀ g a b, sub (sub g a) (sub b a) = sub g b)
    (i0 : R) (h : Feasible sub allowed) :
    ∃ (f : R → G) (g : C → G), f i0 = zero ∧ ∀ i j, allowed i j (sub (g j) (f i)) := by
  obtain ⟨f,g,h⟩ := h
  refine ⟨fun i => sub (f i) (f i0), fun j => sub (g j) (f i0), hself _, ?_⟩
  intro i j
  rw [hsub]
  exact h i j

theorem column_domain_necessary (f : R → G) (g : C → G)
    (h : ∀ i j, allowed i j (sub (g j) (f i))) (assigned : R → Prop) (j : C) :
    ∃ y, ∀ i, assigned i → allowed i j (sub y (f i)) := by
  exact ⟨g j,fun i _ => h i j⟩
end Potentials

#print axioms frob_tables
#print axioms inverses
#print axioms norm_character
#print axioms square_list
#print axioms frobenius3
#print axioms same_square_cosets
#print axioms frobenius_image
#print axioms reps_invertible
#print axioms masks_correct
#print axioms orbit_coverage
#print axioms orbit_sizes
#print axioms normalized_total
#print axioms row_difference_necessary
#print axioms empty_pair_rejects
#print axioms translation_gauge
#print axioms column_domain_necessary

end AUFieldSplit64
