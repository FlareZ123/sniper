import Std

/-! Concrete order-64 counterexample to HPPS, Question 3.8.
Coordinates are (a,b,c,t), with a,t modulo 4 and b,c modulo 2.
The bitvector representation is bijective by construction: six bits.
All finite identities are proved by kernel reduction (decide), then the impossibility
of a class-two subgroup quotient is proved for arbitrary predicates and maps.
-/
namespace HPPSClassThree

abbrev G := BitVec 6
abbrev A := BitVec 4

def aa (x : G) : BitVec 2 := x.extractLsb' 0 2
def bb (x : G) : BitVec 1 := x.extractLsb' 2 1
def cc (x : G) : BitVec 1 := x.extractLsb' 3 1
def tt (x : G) : BitVec 2 := x.extractLsb' 4 2
def lo (x : BitVec 2) : BitVec 1 := x.extractLsb' 0 1
def hi (x : BitVec 2) : BitVec 1 := x.extractLsb' 1 1
def pack (a : BitVec 2) (b c : BitVec 1) (t : BitVec 2) : G :=
  t ++ c ++ b ++ a

def mul (x y : G) : G :=
  pack (aa x + aa y)
    (bb x + bb y + lo (tt x) * lo (aa y))
    (cc x + cc y + lo (tt x) * bb y + hi (tt x) * lo (aa y))
    (tt x + tt y)

def inv (x : G) : G :=
  let a := -aa x
  let b := -(bb x + lo (tt x) * lo a)
  let c := -(cc x + lo (tt x) * b + hi (tt x) * lo a)
  pack a b c (-tt x)

def comm (x y : G) : G := mul (mul (mul x y) (inv x)) (inv y)

def addA (x y : A) : A :=
  (x.extractLsb' 2 2 + y.extractLsb' 2 2) ++
  (x.extractLsb' 0 2 + y.extractLsb' 0 2)

def proj (x : G) : A := tt x ++ aa x

def liftA (x : A) : G := pack (x.extractLsb' 0 2) 0 0 (x.extractLsb' 2 2)

-- Coordinate lemmas avoid a large 64^3 brute-force associativity check.
theorem aa_pack : ∀ (a : BitVec 2) (b c : BitVec 1) (t : BitVec 2), aa (pack a b c t) = a := by decide
theorem bb_pack : ∀ (a : BitVec 2) (b c : BitVec 1) (t : BitVec 2), bb (pack a b c t) = b := by decide
theorem cc_pack : ∀ (a : BitVec 2) (b c : BitVec 1) (t : BitVec 2), cc (pack a b c t) = c := by decide
theorem tt_pack : ∀ (a : BitVec 2) (b c : BitVec 1) (t : BitVec 2), tt (pack a b c t) = t := by decide
theorem pack_eta : ∀ x : G, pack (aa x) (bb x) (cc x) (tt x) = x := by decide

theorem aa_mul (x y : G) : aa (mul x y) = aa x + aa y := by simp [mul, aa_pack]
theorem bb_mul (x y : G) : bb (mul x y) = bb x + bb y + lo (tt x) * lo (aa y) := by simp [mul, bb_pack]
theorem cc_mul (x y : G) : cc (mul x y) = cc x + cc y + lo (tt x) * bb y + hi (tt x) * lo (aa y) := by simp [mul, cc_pack]
theorem tt_mul (x y : G) : tt (mul x y) = tt x + tt y := by simp [mul, tt_pack]

set_option maxHeartbeats 0 in
set_option maxRecDepth 1000000 in
theorem b_small_id : ∀ (t u a v : BitVec 2),
    lo t * lo a + lo (t + u) * lo v =
    lo u * lo v + lo t * lo (a + v) := by decide

theorem b_assoc_id (b d e : BitVec 1) (t u a v : BitVec 2) :
    (b + d + lo t * lo a) + e + lo (t + u) * lo v =
    b + (d + e + lo u * lo v) + lo t * lo (a + v) := by
  calc
    _ = b + d + e + (lo t * lo a + lo (t + u) * lo v) := by ac_rfl
    _ = b + d + e + (lo u * lo v + lo t * lo (a + v)) := by rw [b_small_id]
    _ = _ := by ac_rfl

set_option maxHeartbeats 0 in
set_option maxRecDepth 1000000 in
theorem c_small_id : ∀ (b h : BitVec 1) (t u a v : BitVec 2),
    lo t * b + hi t * lo a + lo (t + u) * h + hi (t + u) * lo v =
    lo u * h + hi u * lo v + lo t * (b + h + lo u * lo v) + hi t * lo (a + v) := by decide

theorem c_assoc_id (c d e b h : BitVec 1) (t u a v : BitVec 2) :
    (c + d + lo t * b + hi t * lo a) + e + lo (t + u) * h + hi (t + u) * lo v =
    c + (d + e + lo u * h + hi u * lo v) + lo t * (b + h + lo u * lo v) + hi t * lo (a + v) := by
  calc
    _ = c + d + e + (lo t * b + hi t * lo a + lo (t + u) * h + hi (t + u) * lo v) := by ac_rfl
    _ = c + d + e + (lo u * h + hi u * lo v + lo t * (b + h + lo u * lo v) + hi t * lo (a + v)) := by rw [c_small_id]
    _ = _ := by ac_rfl

theorem group_assoc (x y z : G) : mul (mul x y) z = mul x (mul y z) := by
  have ha : aa (mul (mul x y) z) = aa (mul x (mul y z)) := by simp [aa_mul, BitVec.add_assoc]
  have ht : tt (mul (mul x y) z) = tt (mul x (mul y z)) := by simp [tt_mul, BitVec.add_assoc]
  have hb : bb (mul (mul x y) z) = bb (mul x (mul y z)) := by
    simp only [bb_mul, tt_mul, aa_mul]
    exact b_assoc_id (bb x) (bb y) (bb z) (tt x) (tt y) (aa y) (aa z)
  have hc : cc (mul (mul x y) z) = cc (mul x (mul y z)) := by
    simp only [cc_mul, bb_mul, tt_mul, aa_mul]
    exact c_assoc_id (cc x) (cc y) (cc z) (bb y) (bb z) (tt x) (tt y) (aa y) (aa z)
  calc
    mul (mul x y) z = pack (aa (mul (mul x y) z)) (bb (mul (mul x y) z)) (cc (mul (mul x y) z)) (tt (mul (mul x y) z)) := (pack_eta _).symm
    _ = pack (aa (mul x (mul y z))) (bb (mul x (mul y z))) (cc (mul x (mul y z))) (tt (mul x (mul y z))) := by rw [ha,hb,hc,ht]
    _ = mul x (mul y z) := pack_eta _

theorem group_id : ∀ (x : G), mul 0 x = x ∧ mul x 0 = x := by
  decide

theorem group_inverse : ∀ (x : G), mul x (inv x) = 0 ∧ mul (inv x) x = 0 := by
  decide

theorem quotient_hom : ∀ (x y : G), proj (mul x y) = addA (proj x) (proj y) := by
  decide

theorem quotient_surjective : ∀ (z : A), proj (liftA z) = z := by
  decide

theorem quotient_assoc : ∀ (x y z : A), addA (addA x y) z = addA x (addA y z) := by
  decide

theorem quotient_abelian : ∀ (x y : A), addA x y = addA y x := by
  decide

theorem quotient_id : ∀ (x : A), addA 0 x = x ∧ addA x 0 = x := by
  decide

def negA (x : A) : A := (-x.extractLsb' 2 2) ++ (-x.extractLsb' 0 2)

theorem quotient_inverse : ∀ (x : A), addA x (negA x) = 0 := by
  decide

-- The two displayed cyclic coordinates of A both have order exactly four.
theorem quotient_order_four : ∀ (x : A), addA (addA x x) (addA x x) = 0 := by
  decide

theorem quotient_coordinate_basis : ∀ (x : A),
    x = addA ((0 : BitVec 2) ++ x.extractLsb' 0 2)
             (x.extractLsb' 2 2 ++ (0 : BitVec 2)) := by
  decide

-- Every pair with two independent order-four quotient images has a nonzero
-- triple commutator: either a square obstruction or a class-two obstruction.
set_option maxHeartbeats 0 in
set_option maxRecDepth 1000000 in
theorem pair_obstruction : ∀ (x y : G),
    mul x x = 0 ∨ mul y y = 0 ∨ mul (mul x y) (mul x y) = 0 ∨
    comm (comm x y) x ≠ 0 ∨ comm (comm x y) y ≠ 0 := by
  decide

theorem no_class_two_quotient
    (H : G → Prop) (φ : G → A)
    (closed : ∀ x y, H x → H y → H (mul x y))
    (idPres : φ 0 = 0)
    (hom : ∀ x y, H x → H y → φ (mul x y) = addA (φ x) (φ y))
    (surj : ∀ z, ∃ x, H x ∧ φ x = z)
    (classTwo : ∀ x y, H x → H y → comm (comm x y) x = 0 ∧ comm (comm x y) y = 0) :
    False := by
  obtain ⟨x,hx,hfx⟩ := surj 1
  obtain ⟨y,hy,hfy⟩ := surj 4
  have hxy : H (mul x y) := closed x y hx hy
  have hfxy : φ (mul x y) = 5 := by
    rw [hom x y hx hy, hfx, hfy]
    decide
  have nx : mul x x ≠ 0 := by
    intro h
    have hh := hom x x hx hx
    rw [h,idPres,hfx] at hh
    exact (by decide : (0 : A) ≠ addA 1 1) hh
  have ny : mul y y ≠ 0 := by
    intro h
    have hh := hom y y hy hy
    rw [h,idPres,hfy] at hh
    exact (by decide : (0 : A) ≠ addA 4 4) hh
  have nxy : mul (mul x y) (mul x y) ≠ 0 := by
    intro h
    have hh := hom (mul x y) (mul x y) hxy hxy
    rw [h,idPres,hfxy] at hh
    exact (by decide : (0 : A) ≠ addA 5 5) hh
  have hc := classTwo x y hx hy
  rcases pair_obstruction x y with h | h | h | h | h
  · exact nx h
  · exact ny h
  · exact nxy h
  · exact h hc.1
  · exact h hc.2

#print axioms group_assoc
#print axioms group_id
#print axioms group_inverse
#print axioms quotient_hom
#print axioms quotient_surjective
#print axioms quotient_assoc
#print axioms quotient_abelian
#print axioms quotient_id
#print axioms quotient_inverse
#print axioms quotient_order_four
#print axioms quotient_coordinate_basis
#print axioms pair_obstruction
#print axioms no_class_two_quotient
end HPPSClassThree
