import Std

set_option maxRecDepth 100000
set_option maxHeartbeats 0

namespace OrderEightCritic

abbrev E := Fin 8
-- Encode (i,j) in Z/4 x Z/2 by 2*i+j; a=2, b=1, z=4.
def add (x y : E) : E := ⟨2 * ((x.val / 2 + y.val / 2) % 4) + (x.val % 2 + y.val % 2) % 2, by omega⟩
def smul (n : Nat) (x : E) : E := ⟨2 * ((n * (x.val / 2)) % 4) + (n * (x.val % 2)) % 2, by omega⟩

structure Tbl where
  aa : E
  ab : E
  ba : E
  bb : E

def mul (t : Tbl) (x y : E) : E :=
  add (add (smul ((x.val / 2) * (y.val / 2)) t.aa) (smul ((x.val / 2) * (y.val % 2)) t.ab))
      (add (smul ((x.val % 2) * (y.val / 2)) t.ba) (smul ((x.val % 2) * (y.val % 2)) t.bb))

def torsion (x : Fin 4) : E := ⟨4 * (x.val / 2) + x.val % 2, by omega⟩
def tab (aa : E) (ab ba bb : Fin 4) : Tbl := ⟨aa,torsion ab,torsion ba,torsion bb⟩

def rep (r : Fin 20) : Tbl :=
  match r.val with
  | 0 => ⟨0,0,0,0⟩
  | 1 => ⟨0,0,0,1⟩
  | 2 => ⟨0,0,0,4⟩
  | 3 => ⟨0,0,4,0⟩
  | 4 => ⟨0,0,4,4⟩
  | 5 => ⟨0,4,0,0⟩
  | 6 => ⟨0,4,4,0⟩
  | 7 => ⟨0,4,4,4⟩
  | 8 => ⟨1,0,0,0⟩
  | 9 => ⟨1,4,4,0⟩
  | 10 => ⟨1,5,5,5⟩
  | 11 => ⟨2,0,0,0⟩
  | 12 => ⟨2,0,0,1⟩
  | 13 => ⟨2,0,1,0⟩
  | 14 => ⟨2,1,0,0⟩
  | 15 => ⟨2,1,1,0⟩
  | 16 => ⟨2,1,1,4⟩
  | 17 => ⟨4,0,0,0⟩
  | 18 => ⟨4,0,4,4⟩
  | _ => ⟨4,4,4,0⟩

def basis (i : Fin 2) : E := if i.val = 0 then 2 else 1

def assocBasis (t : Tbl) : Prop := ∀ i j k : Fin 2,
  mul t (mul t (basis i) (basis j)) (basis k) = mul t (basis i) (mul t (basis j) (basis k))

instance (t : Tbl) : Decidable (assocBasis t) := inferInstanceAs (Decidable (∀ i j k : Fin 2, _))

def change (a b : E) (x : E) : E := add (smul (x.val / 2) a) (smul (x.val % 2) b)

def IsoOK (t u : Tbl) (a b : E) : Prop :=
  (∀ x y : E, change a b (add x y) = add (change a b x) (change a b y)) ∧
  (∀ x y : E, change a b (mul t x y) = mul u (change a b x) (change a b y)) ∧
  (∀ x y : E, change a b x = change a b y → x = y) ∧
  (∀ y : E, ∃ x : E, change a b x = y)
instance (t u : Tbl) (a b : E) : Decidable (IsoOK t u a b) := by unfold IsoOK; infer_instance

def cert : Nat → Nat → Nat → Nat → Fin 20 × E × E
  | 0, 0, 0, 0 => (0, 2, 1)
  | 0, 0, 0, 1 => (1, 2, 1)
  | 0, 0, 0, 2 => (2, 2, 1)
  | 0, 0, 0, 3 => (1, 2, 5)
  | 0, 0, 2, 0 => (3, 2, 1)
  | 0, 0, 2, 2 => (4, 2, 1)
  | 0, 2, 0, 0 => (5, 2, 1)
  | 0, 2, 0, 2 => (4, 3, 1)
  | 0, 2, 2, 0 => (6, 2, 1)
  | 0, 2, 2, 2 => (7, 2, 1)
  | 1, 0, 0, 0 => (8, 2, 1)
  | 1, 1, 1, 1 => (1, 3, 1)
  | 1, 2, 2, 0 => (9, 2, 1)
  | 1, 3, 3, 3 => (10, 2, 1)
  | 2, 0, 0, 0 => (11, 2, 1)
  | 2, 0, 0, 1 => (12, 2, 1)
  | 2, 0, 1, 0 => (13, 2, 1)
  | 2, 1, 0, 0 => (14, 2, 1)
  | 2, 1, 1, 0 => (15, 2, 1)
  | 2, 1, 1, 1 => (12, 3, 1)
  | 2, 1, 1, 2 => (16, 2, 1)
  | 2, 1, 1, 3 => (12, 3, 5)
  | 2, 1, 2, 0 => (14, 2, 5)
  | 2, 2, 1, 0 => (13, 2, 5)
  | 2, 2, 2, 0 => (11, 2, 5)
  | 2, 2, 2, 3 => (12, 2, 5)
  | 3, 0, 0, 0 => (11, 3, 1)
  | 3, 1, 1, 0 => (15, 3, 1)
  | 3, 2, 2, 0 => (11, 7, 5)
  | 3, 3, 3, 2 => (16, 3, 5)
  | 4, 0, 0, 0 => (17, 2, 1)
  | 4, 0, 0, 1 => (10, 3, 5)
  | 4, 0, 0, 2 => (7, 3, 1)
  | 4, 0, 0, 3 => (10, 3, 1)
  | 4, 0, 2, 0 => (3, 3, 1)
  | 4, 0, 2, 2 => (18, 2, 1)
  | 4, 2, 0, 0 => (5, 3, 1)
  | 4, 2, 0, 2 => (18, 3, 1)
  | 4, 2, 2, 0 => (19, 2, 1)
  | 4, 2, 2, 2 => (2, 3, 1)
  | 5, 0, 0, 0 => (8, 2, 5)
  | 5, 1, 1, 1 => (10, 2, 5)
  | 5, 2, 2, 0 => (9, 2, 5)
  | 5, 3, 3, 3 => (1, 3, 5)
  | 6, 0, 0, 0 => (11, 6, 1)
  | 6, 0, 0, 1 => (12, 6, 1)
  | 6, 0, 1, 0 => (13, 6, 1)
  | 6, 1, 0, 0 => (14, 6, 1)
  | 6, 1, 1, 0 => (15, 6, 1)
  | 6, 1, 1, 1 => (12, 7, 1)
  | 6, 1, 1, 2 => (16, 6, 1)
  | 6, 1, 1, 3 => (12, 7, 5)
  | 6, 1, 2, 0 => (14, 6, 5)
  | 6, 2, 1, 0 => (13, 6, 5)
  | 6, 2, 2, 0 => (11, 6, 5)
  | 6, 2, 2, 3 => (12, 6, 5)
  | 7, 0, 0, 0 => (11, 7, 1)
  | 7, 1, 1, 0 => (15, 3, 5)
  | 7, 2, 2, 0 => (11, 3, 5)
  | 7, 3, 3, 2 => (16, 3, 1)
  | _, _, _, _ => (0, 0, 0)

def certOK (a : E) (b c d : Fin 4) : Prop :=
  let (r,x,y) := cert a.val b.val c.val d.val
  assocBasis (tab a b c d) → IsoOK (tab a b c d) (rep r) x y
instance (a : E) (b c d : Fin 4) : Decidable (certOK a b c d) := by unfold certOK; infer_instance

theorem mixed_classification : ∀ a : E, ∀ b c d : Fin 4, certOK a b c d := by decide


def assoc (t : Tbl) : Prop := ∀ x y z : E, mul t (mul t x y) z = mul t x (mul t y z)
def comm (t : Tbl) : Prop := ∀ x y : E, mul t x y = mul t y x
def tripleZero (t : Tbl) : Prop := ∀ x y z : E, mul t (mul t x y) z = 0
def squareZero (t : Tbl) : Prop := ∀ x : E, mul t x x = 0
def pow (t : Tbl) (x : E) (n : Nat) : E := match n with
  | 0 => 0 -- unused; no unit in the signature
  | 1 => x
  | n+2 => mul t (pow t x (n+1)) x

def cubeDouble (t : Tbl) : Prop := ∀ x : E, pow t x 3 = add x x
def stablePow (t : Tbl) : Prop := ∀ x : E, pow t x 8 = pow t x 4
def sepPoly (t : Tbl) (x : E) : E :=
  let y := add (mul t x x) (smul 3 x)
  mul t x (mul t y y)
instance (t : Tbl) : Decidable (assoc t) := by unfold assoc; infer_instance
instance (t : Tbl) : Decidable (comm t) := by unfold comm; infer_instance
instance (t : Tbl) : Decidable (tripleZero t) := by unfold tripleZero; infer_instance
instance (t : Tbl) : Decidable (squareZero t) := by unfold squareZero; infer_instance
instance (t : Tbl) : Decidable (cubeDouble t) := by unfold cubeDouble; infer_instance
instance (t : Tbl) : Decidable (stablePow t) := by unfold stablePow; infer_instance

theorem literal_assoc_classification (a : E) (b c d : Fin 4) (h : assoc (tab a b c d)) :
    ∃ (r : Fin 20) (x y : E), IsoOK (tab a b c d) (rep r) x y := by
  have hB : assocBasis (tab a b c d) := fun i j k => h (basis i) (basis j) (basis k)
  have hC := mixed_classification a b c d
  unfold certOK at hC
  generalize he : cert a.val b.val c.val d.val = w at hC
  obtain ⟨r,x,y⟩ := w
  exact ⟨r,x,y,hC hB⟩

-- All representatives themselves satisfy literal associativity.

-- A subset represented by a bitmask. Additive closure implies subgroup
-- closure because the finite additive group has exponent dividing four.
def inMask (m : Nat) (x : E) : Prop := m.testBit x.val = true
instance (m : Nat) (x : E) : Decidable (inMask m x) := inferInstanceAs (Decidable (_ = true))
def nonzeroIdeal (t : Tbl) (m : Nat) : Prop :=
  inMask m 0 ∧ (∃ x : E, x ≠ 0 ∧ inMask m x) ∧
  (∀ x y : E, inMask m x → inMask m y → inMask m (add x y)) ∧
  (∀ x y : E, inMask m x → inMask m (mul t x y) ∧ inMask m (mul t y x))
instance (t : Tbl) (m : Nat) : Decidable (nonzeroIdeal t m) := by unfold nonzeroIdeal; infer_instance

def disjointIdeals (t : Tbl) (m n : Nat) : Prop :=
  nonzeroIdeal t m ∧ nonzeroIdeal t n ∧ (∀ x : E, inMask m x → inMask n x → x = 0)
instance (t : Tbl) (m n : Nat) : Decidable (disjointIdeals t m n) := by unfold disjointIdeals; infer_instance

def splitIndex (r : Fin 20) : Prop := r.val = 0 ∨ r.val = 1 ∨ r.val = 8 ∨ r.val = 10 ∨
    r.val = 11 ∨ r.val = 12 ∨ r.val = 13 ∨ r.val = 14 ∨ r.val = 15 ∨ r.val = 17
instance (r : Fin 20) : Decidable (splitIndex r) := by unfold splitIndex; infer_instance

theorem split_cases : ∀ r : Fin 20, splitIndex r →
    disjointIdeals (rep r) (if r.val = 10 then 17 else 3) (if r.val = 10 then 33 else 17) := by decide

-- Three remaining noncritical reps are quotients of products of literal
-- proper subrings. The domains have 16 elements, represented as pairs in Fin 4.
abbrev C := Fin 4

def cadd (x y : C) : C := ⟨(x.val+y.val)%4, by omega⟩
def cmul (k x y : C) : C := ⟨(k.val*x.val*y.val)%4, by omega⟩
def eadd (x y : C) : C := ⟨2*((x.val/2+y.val/2)%2)+(x.val%2+y.val%2)%2, by omega⟩
def escale (n : Nat) (x : C) : C := ⟨2*((n*(x.val/2))%2)+(n*(x.val%2))%2, by omega⟩
def emul (aa ab ba bb : C) (x y : C) : C :=
  eadd (eadd (escale ((x.val/2)*(y.val/2)) aa) (escale ((x.val/2)*(y.val%2)) ab))
       (eadd (escale ((x.val%2)*(y.val/2)) ba) (escale ((x.val%2)*(y.val%2)) bb))

-- N has generator 2, square 1, all other basis products zero.
def nMul := emul 1 0 0 0

def cyclicTo (a : E) (x : C) := smul x.val a

def nilTo (x : C) := add (smul (x.val/2) 1) (smul (x.val%2) 4)

def hspMap (a : E) (x y : C) := add (cyclicTo a x) (nilTo y)

def cyclicSubring (t : Tbl) (a : E) (k : C) : Prop :=
  (∀ x y : C, cyclicTo a (cadd x y) = add (cyclicTo a x) (cyclicTo a y)) ∧
  (∀ x y : C, cyclicTo a (cmul k x y) = mul t (cyclicTo a x) (cyclicTo a y)) ∧
  (∀ x y : C, cyclicTo a x = cyclicTo a y → x = y)
instance (t : Tbl) (a : E) (k : C) : Decidable (cyclicSubring t a k) := by unfold cyclicSubring; infer_instance

def nilSubring (t : Tbl) : Prop :=
  (∀ x y : C, nilTo (eadd x y) = add (nilTo x) (nilTo y)) ∧
  (∀ x y : C, nilTo (nMul x y) = mul t (nilTo x) (nilTo y)) ∧
  (∀ x y : C, nilTo x = nilTo y → x = y)
instance (t : Tbl) : Decidable (nilSubring t) := by unfold nilSubring; infer_instance

def productSurj (t : Tbl) (a : E) (k : C) : Prop :=
  (∀ x y u v : C, hspMap a (cadd x u) (eadd y v) = add (hspMap a x y) (hspMap a u v)) ∧
  (∀ x y u v : C, hspMap a (cmul k x u) (nMul y v) = mul t (hspMap a x y) (hspMap a u v)) ∧
  (∀ z : E, ∃ x y : C, hspMap a x y = z)
instance (t : Tbl) (a : E) (k : C) : Decidable (productSurj t a k) := by unfold productSurj; infer_instance

theorem case2_proper_product : cyclicSubring (rep 2) 2 0 ∧ nilSubring (rep 2) ∧ productSurj (rep 2) 2 0 := by decide
theorem case7_proper_product : cyclicSubring (rep 7) 3 2 ∧ nilSubring (rep 7) ∧ productSurj (rep 7) 3 2 := by decide

def hsp19 (x y : C) : E := add (smul ((x.val+4-y.val)%4) 2) (smul y.val 1)
def product19 : Prop :=
  (∀ x y u v : C, hsp19 (cadd x u) (cadd y v) = add (hsp19 x y) (hsp19 u v)) ∧
  (∀ x y u v : C, hsp19 (cmul 2 x u) (cmul 2 y v) = mul (rep 19) (hsp19 x y) (hsp19 u v)) ∧
  (∀ z : E, ∃ x y : C, hsp19 x y = z)
instance : Decidable product19 := by unfold product19; infer_instance

theorem case19_proper_product : cyclicSubring (rep 19) 2 2 ∧ product19 := by decide

-- Identity witnesses for the seven remaining types.
theorem noncommutative_cases : ∀ r : Fin 20,
    (r.val = 3 ∨ r.val = 4 ∨ r.val = 5 ∨ r.val = 18) → tripleZero (rep r) ∧ ¬ comm (rep r) := by decide
theorem alternating_case : squareZero (rep 6) ∧ tripleZero (rep 6) ∧ mul (rep 6) 2 1 ≠ 0 := by decide
theorem cubic_case : cubeDouble (rep 9) ∧ add 2 2 ≠ 0 := by decide
theorem unital_case : comm (rep 16) ∧ stablePow (rep 16) ∧ sepPoly (rep 16) 3 ≠ 0 := by decide

-- Literal check on *all* bilinear products of C2^2 (256 choices), not only
-- representatives. For C4 all bilinear products are k*x*y mod 4.
def eAssoc (a b c d : C) : Prop := ∀ x y z : C,
    emul a b c d (emul a b c d x y) z = emul a b c d x (emul a b c d y z)
def eTriple (a b c d : C) : Prop := ∀ x y z : C, emul a b c d (emul a b c d x y) z = 0
def eComm (a b c d : C) : Prop := ∀ x y : C, emul a b c d x y = emul a b c d y x
def eSquare (a b c d : C) : Prop := ∀ x : C, emul a b c d x x = 0
def eZero (a b c d : C) : Prop := ∀ x y : C, emul a b c d x y = 0
def ePow (a b c d x : C) (n : Nat) : C := match n with
  | 0 => 0
  | 1 => x
  | n+2 => emul a b c d (ePow a b c d x (n+1)) x
def eStable (a b c d : C) : Prop := ∀ x : C, ePow a b c d x 8 = ePow a b c d x 4
def eSep (a b c d : C) : Prop := ∀ x : C,
    let y := eadd (emul a b c d x x) x
    emul a b c d x (emul a b c d y y) = 0
instance (a b c d : C) : Decidable (eAssoc a b c d) := by unfold eAssoc; infer_instance
instance (a b c d : C) : Decidable (eTriple a b c d) := by unfold eTriple; infer_instance
instance (a b c d : C) : Decidable (eComm a b c d) := by unfold eComm; infer_instance
instance (a b c d : C) : Decidable (eSquare a b c d) := by unfold eSquare; infer_instance
instance (a b c d : C) : Decidable (eZero a b c d) := by unfold eZero; infer_instance
instance (a b c d : C) : Decidable (eStable a b c d) := by unfold eStable; infer_instance
instance (a b c d : C) : Decidable (eSep a b c d) := by unfold eSep; infer_instance

theorem small_elementary_triple_comm : ∀ a b c d : C, eTriple a b c d → eAssoc a b c d → eComm a b c d := by decide
theorem small_elementary_alternating_zero : ∀ a b c d : C, eTriple a b c d → eAssoc a b c d → eSquare a b c d → eZero a b c d := by decide
theorem small_elementary_sep : ∀ a b c d : C, eComm a b c d → eAssoc a b c d → eStable a b c d → eSep a b c d := by decide

theorem small_cyclic_comm : ∀ k x y : C, cmul k x y = cmul k y x := by decide
theorem small_cyclic_alternating_zero : ∀ k : C, (∀ x : C, cmul k x x = 0) → (∀ x y : C, cmul k x y = 0) := by decide
theorem small_cyclic_cube_impossible : ∀ k : C, cmul k (cmul k 1 1) 1 ≠ cadd 1 1 := by decide
theorem small_cyclic_sep : ∀ k x : C,
    let y := cadd (cmul k x x) (⟨(3*x.val)%4, by omega⟩ : C)
    cmul k x (cmul k y y) = 0 := by decide

-- Exhaustive disposition of representative indices.
theorem rep_partition : ∀ r : Fin 20, splitIndex r ∨ r.val = 2 ∨ r.val = 7 ∨ r.val = 19 ∨
    r.val = 3 ∨ r.val = 4 ∨ r.val = 5 ∨ r.val = 18 ∨ r.val = 6 ∨ r.val = 9 ∨ r.val = 16 := by decide

#print axioms mixed_classification
#print axioms literal_assoc_classification
#print axioms split_cases
#print axioms case2_proper_product
#print axioms case7_proper_product
#print axioms case19_proper_product
#print axioms noncommutative_cases
#print axioms alternating_case
#print axioms cubic_case
#print axioms unital_case
#print axioms small_elementary_triple_comm
#print axioms small_elementary_alternating_zero
#print axioms small_elementary_sep
#print axioms small_cyclic_comm
#print axioms small_cyclic_alternating_zero
#print axioms small_cyclic_cube_impossible
#print axioms small_cyclic_sep
#print axioms rep_partition
end OrderEightCritic
