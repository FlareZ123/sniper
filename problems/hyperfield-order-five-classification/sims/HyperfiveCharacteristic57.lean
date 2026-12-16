import Std

/- Finite arithmetic certificates for the exact characteristic spectrum of the
   fifteen infinite-quotient hyperfields of order five.  Labels 0..3 are
   multiplicative labels; this file handles nonzero polynomial evaluations.
   The transcendence, finite-field and Weil bridges are analytic in the note. -/
namespace HyperfiveCharacteristic57
abbrev G := Fin 4

def gadd (a b : G) : G := ⟨(a.val+b.val)%4, by omega⟩
def gsub (a b : G) : G := ⟨(a.val+4-b.val)%4, by omega⟩
def row (r : Nat) (a : G) : Nat :=
  ([ [1,3,31,9], [5,3,31,9], [3,11,31,13], [7,11,31,13], [11,15,31,15], [15,15,31,15] ][r]?.getD [0,0,0,0])[a.val]?.getD 0

def has (r : Nat) (a b c : G) : Bool := (row r (gsub b a)).testBit (gsub c a).val

structure Poly where
  c0 : Nat
  c1 : Nat
  c2 : Nat
  deriving DecidableEq, Repr

def cf (a : Poly) (i : Nat) : Nat := if i=0 then a.c0 else if i=1 then a.c1 else if i=2 then a.c2 else 0

def valid (p : Nat) (a : Poly) : Bool :=
  a.c0 < p && a.c1 < p && a.c2 < p &&
  (a.c2 = 1 || (a.c2=0 && a.c1=1) || (a.c2=0 && a.c1=0 && a.c0=1))

def addId (p : Nat) (a b c : Poly) (s t : Nat) : Bool :=
  valid p a && valid p b && valid p c && 0<s && s<p && 0<t && t<p &&
  (List.range 3).all (fun i => (cf a i + s*cf b i)%p == (t*cf c i)%p)

def mulId (p : Nat) (a b c : Poly) : Bool :=
  valid p a && valid p b && valid p c &&
  (List.range 5).all (fun i => (((List.range (i+1)).foldl (fun u j => u+cf a j*cf b (i-j)) 0)%p == cf c i%p))

-- Every multiplicative character evaluated on nonzero monic polynomials
-- at a transcendental field element satisfies these conditions.
structure CharAxioms (p r : Nat) (sc : Nat → G) (f : Poly → G) : Prop where
  add_ok : ∀ a b c s t, addId p a b c s t = true → has r (f a) (gadd (f b) (sc s)) (gadd (f c) (sc t)) = true
  mul_ok : ∀ a b c, mulId p a b c = true → f c = gadd (f a) (f b)

def sc3 (a : Nat) : G := if a=2 then 2 else 0
def sc5 (a : Nat) : G := if a=2 then 1 else if a=3 then 3 else if a=4 then 2 else 0


-- char3_A13: 5 multiplicative and 12 additive identities, 4 free labels after substitution.
theorem char3_A13_finite : ∀ (v0 v1 v2 v3 : G), ¬ (
  has 3 (gadd 0 v0) (gadd (gadd 1 1) (sc3 2)) (gadd 0 (sc3 2)) = true ∧
  has 3 (gadd 0 v0) (gadd v3 (sc3 2)) (gadd 0 (sc3 1)) = true ∧
  has 3 v1 (gadd (gadd v0 v0) (sc3 2)) (gadd 0 (sc3 2)) = true ∧
  has 3 v1 (gadd v2 (sc3 2)) (gadd 1 (sc3 2)) = true ∧
  has 3 v1 (gadd v2 (sc3 1)) (gadd (gadd 0 v0) (sc3 2)) = true ∧
  has 3 (gadd v0 v0) (gadd (gadd 1 1) (sc3 1)) (gadd v1 (sc3 2)) = true ∧
  has 3 (gadd v0 v0) (gadd v2 (sc3 1)) (gadd (gadd 0 1) (sc3 2)) = true ∧
  has 3 (gadd v0 v0) (gadd v3 (sc3 2)) (gadd 1 (sc3 2)) = true ∧
  has 3 (gadd 1 1) (gadd (gadd 1 v0) (sc3 2)) (gadd 1 (sc3 2)) = true ∧
  has 3 (gadd 1 1) (gadd (gadd 1 v0) (sc3 1)) (gadd (gadd 0 1) (sc3 2)) = true ∧
  has 3 (gadd 1 1) (gadd v3 (sc3 1)) (gadd (gadd 0 v0) (sc3 2)) = true ∧
  has 3 v2 (gadd v3 (sc3 1)) (gadd (gadd 1 v0) (sc3 2)) = true) := by decide
theorem char3_A13 (f : Poly → G) (h : CharAxioms 3 3 sc3 f)
    (hfix0 : f (⟨1,0,0⟩ : Poly) = 0)
    (hfix1 : f (⟨0,1,0⟩ : Poly) = 0)
    (hfix2 : f (⟨1,1,0⟩ : Poly) = 1)
    : False := by
  have hm0 := h.mul_ok (⟨0,1,0⟩ : Poly) (⟨1,1,0⟩ : Poly) (⟨0,1,1⟩ : Poly) (by decide)
  have hm1 := h.mul_ok (⟨0,1,0⟩ : Poly) (⟨2,1,0⟩ : Poly) (⟨0,2,1⟩ : Poly) (by decide)
  have hm2 := h.mul_ok (⟨1,1,0⟩ : Poly) (⟨1,1,0⟩ : Poly) (⟨1,2,1⟩ : Poly) (by decide)
  have hm3 := h.mul_ok (⟨1,1,0⟩ : Poly) (⟨2,1,0⟩ : Poly) (⟨2,0,1⟩ : Poly) (by decide)
  have hm4 := h.mul_ok (⟨2,1,0⟩ : Poly) (⟨2,1,0⟩ : Poly) (⟨1,1,1⟩ : Poly) (by decide)
  have ha0 := h.add_ok (⟨0,2,1⟩ : Poly) (⟨1,2,1⟩ : Poly) (⟨1,0,0⟩ : Poly) 2 2 (by decide)
  have ha1 := h.add_ok (⟨0,2,1⟩ : Poly) (⟨2,2,1⟩ : Poly) (⟨1,0,0⟩ : Poly) 2 1 (by decide)
  have ha2 := h.add_ok (⟨1,0,1⟩ : Poly) (⟨1,1,1⟩ : Poly) (⟨0,1,0⟩ : Poly) 2 2 (by decide)
  have ha3 := h.add_ok (⟨1,0,1⟩ : Poly) (⟨2,1,1⟩ : Poly) (⟨1,1,0⟩ : Poly) 2 2 (by decide)
  have ha4 := h.add_ok (⟨1,0,1⟩ : Poly) (⟨2,1,1⟩ : Poly) (⟨0,2,1⟩ : Poly) 1 2 (by decide)
  have ha5 := h.add_ok (⟨1,1,1⟩ : Poly) (⟨1,2,1⟩ : Poly) (⟨1,0,1⟩ : Poly) 1 2 (by decide)
  have ha6 := h.add_ok (⟨1,1,1⟩ : Poly) (⟨2,1,1⟩ : Poly) (⟨0,1,1⟩ : Poly) 1 2 (by decide)
  have ha7 := h.add_ok (⟨1,1,1⟩ : Poly) (⟨2,2,1⟩ : Poly) (⟨1,1,0⟩ : Poly) 2 2 (by decide)
  have ha8 := h.add_ok (⟨1,2,1⟩ : Poly) (⟨2,0,1⟩ : Poly) (⟨1,1,0⟩ : Poly) 2 2 (by decide)
  have ha9 := h.add_ok (⟨1,2,1⟩ : Poly) (⟨2,0,1⟩ : Poly) (⟨0,1,1⟩ : Poly) 1 2 (by decide)
  have ha10 := h.add_ok (⟨1,2,1⟩ : Poly) (⟨2,2,1⟩ : Poly) (⟨0,2,1⟩ : Poly) 1 2 (by decide)
  have ha11 := h.add_ok (⟨2,1,1⟩ : Poly) (⟨2,2,1⟩ : Poly) (⟨2,0,1⟩ : Poly) 1 2 (by decide)
  simp only [hfix0, hfix1, hfix2, hm0, hm1, hm2, hm3, hm4] at ha0 ha1 ha2 ha3 ha4 ha5 ha6 ha7 ha8 ha9 ha10 ha11
  exact char3_A13_finite (f (⟨2,1,0⟩ : Poly)) (f (⟨1,0,1⟩ : Poly)) (f (⟨2,1,1⟩ : Poly)) (f (⟨2,2,1⟩ : Poly)) ⟨ha0, ha1, ha2, ha3, ha4, ha5, ha6, ha7, ha8, ha9, ha10, ha11⟩

-- char5_A13: 0 multiplicative and 12 additive identities, 3 free labels after substitution.
theorem char5_A13_finite : ∀ (v0 v1 v2 : G), ¬ (
  has 3 0 (gadd v0 (sc5 4)) (gadd 0 (sc5 3)) = true ∧
  has 3 0 (gadd v1 (sc5 4)) (gadd 0 (sc5 2)) = true ∧
  has 3 2 (gadd v0 (sc5 2)) (gadd 0 (sc5 3)) = true ∧
  has 3 2 (gadd v1 (sc5 4)) (gadd 0 (sc5 3)) = true ∧
  has 3 2 (gadd v2 (sc5 4)) (gadd 0 (sc5 2)) = true ∧
  has 3 2 (gadd v2 (sc5 1)) (gadd 0 (sc5 2)) = true ∧
  has 3 v0 (gadd v1 (sc5 4)) (gadd 0 (sc5 4)) = true ∧
  has 3 v0 (gadd v1 (sc5 1)) (gadd 0 (sc5 2)) = true ∧
  has 3 v0 (gadd v2 (sc5 2)) (gadd 0 (sc5 3)) = true ∧
  has 3 v0 (gadd v2 (sc5 3)) (gadd 2 (sc5 4)) = true ∧
  has 3 v1 (gadd v2 (sc5 4)) (gadd 0 (sc5 4)) = true ∧
  has 3 v1 (gadd v2 (sc5 1)) (gadd 2 (sc5 2)) = true) := by decide
theorem char5_A13 (f : Poly → G) (h : CharAxioms 5 3 sc5 f)
    (hfix0 : f (⟨1,0,0⟩ : Poly) = 0)
    (hfix1 : f (⟨0,1,0⟩ : Poly) = 0)
    (hfix2 : f (⟨1,1,0⟩ : Poly) = 2)
    : False := by
  have ha0 := h.add_ok (⟨0,1,0⟩ : Poly) (⟨2,1,0⟩ : Poly) (⟨1,0,0⟩ : Poly) 4 3 (by decide)
  have ha1 := h.add_ok (⟨0,1,0⟩ : Poly) (⟨3,1,0⟩ : Poly) (⟨1,0,0⟩ : Poly) 4 2 (by decide)
  have ha2 := h.add_ok (⟨1,1,0⟩ : Poly) (⟨2,1,0⟩ : Poly) (⟨0,1,0⟩ : Poly) 2 3 (by decide)
  have ha3 := h.add_ok (⟨1,1,0⟩ : Poly) (⟨3,1,0⟩ : Poly) (⟨1,0,0⟩ : Poly) 4 3 (by decide)
  have ha4 := h.add_ok (⟨1,1,0⟩ : Poly) (⟨4,1,0⟩ : Poly) (⟨1,0,0⟩ : Poly) 4 2 (by decide)
  have ha5 := h.add_ok (⟨1,1,0⟩ : Poly) (⟨4,1,0⟩ : Poly) (⟨0,1,0⟩ : Poly) 1 2 (by decide)
  have ha6 := h.add_ok (⟨2,1,0⟩ : Poly) (⟨3,1,0⟩ : Poly) (⟨1,0,0⟩ : Poly) 4 4 (by decide)
  have ha7 := h.add_ok (⟨2,1,0⟩ : Poly) (⟨3,1,0⟩ : Poly) (⟨0,1,0⟩ : Poly) 1 2 (by decide)
  have ha8 := h.add_ok (⟨2,1,0⟩ : Poly) (⟨4,1,0⟩ : Poly) (⟨0,1,0⟩ : Poly) 2 3 (by decide)
  have ha9 := h.add_ok (⟨2,1,0⟩ : Poly) (⟨4,1,0⟩ : Poly) (⟨1,1,0⟩ : Poly) 3 4 (by decide)
  have ha10 := h.add_ok (⟨3,1,0⟩ : Poly) (⟨4,1,0⟩ : Poly) (⟨1,0,0⟩ : Poly) 4 4 (by decide)
  have ha11 := h.add_ok (⟨3,1,0⟩ : Poly) (⟨4,1,0⟩ : Poly) (⟨1,1,0⟩ : Poly) 1 2 (by decide)
  simp only [hfix0, hfix1, hfix2] at ha0 ha1 ha2 ha3 ha4 ha5 ha6 ha7 ha8 ha9 ha10 ha11
  exact char5_A13_finite (f (⟨2,1,0⟩ : Poly)) (f (⟨3,1,0⟩ : Poly)) (f (⟨4,1,0⟩ : Poly)) ⟨ha0, ha1, ha2, ha3, ha4, ha5, ha6, ha7, ha8, ha9, ha10, ha11⟩

-- char5_A29: 12 multiplicative and 11 additive identities, 3 free labels after substitution.
theorem char5_A29_finite : ∀ (v0 v1 v2 : G), ¬ (
  has 4 (gadd 0 0) (gadd (gadd 3 3) (sc5 4)) (gadd v1 (sc5 3)) = true ∧
  has 4 (gadd 0 0) (gadd (gadd v1 v2) (sc5 4)) (gadd 3 (sc5 3)) = true ∧
  has 4 (gadd 0 v0) (gadd (gadd 3 3) (sc5 4)) (gadd 0 (sc5 4)) = true ∧
  has 4 (gadd 0 v0) (gadd (gadd v1 v2) (sc5 4)) (gadd 0 (sc5 3)) = true ∧
  has 4 (gadd v0 v1) (gadd (gadd 3 v2) (sc5 4)) (gadd 0 (sc5 2)) = true ∧
  has 4 (gadd v0 v1) (gadd (gadd 3 v2) (sc5 1)) (gadd (gadd 0 0) (sc5 2)) = true ∧
  has 4 (gadd 3 3) (gadd (gadd 3 v2) (sc5 4)) (gadd 3 (sc5 2)) = true ∧
  has 4 (gadd 3 3) (gadd (gadd 3 v2) (sc5 1)) (gadd (gadd 0 3) (sc5 2)) = true ∧
  has 4 (gadd v2 v2) (gadd (gadd 3 v0) (sc5 4)) (gadd 0 (sc5 4)) = true ∧
  has 4 (gadd 3 v0) (gadd (gadd v1 v1) (sc5 2)) (gadd (gadd 0 0) (sc5 3)) = true ∧
  has 4 (gadd v0 v2) (gadd (gadd v0 v0) (sc5 3)) (gadd (gadd 0 v0) (sc5 4)) = true) := by decide
theorem char5_A29 (f : Poly → G) (h : CharAxioms 5 4 sc5 f)
    (hfix0 : f (⟨1,0,0⟩ : Poly) = 0)
    (hfix1 : f (⟨0,1,0⟩ : Poly) = 0)
    (hfix2 : f (⟨1,1,0⟩ : Poly) = 3)
    : False := by
  have hm0 := h.mul_ok (⟨0,1,0⟩ : Poly) (⟨0,1,0⟩ : Poly) (⟨0,0,1⟩ : Poly) (by decide)
  have hm1 := h.mul_ok (⟨0,1,0⟩ : Poly) (⟨1,1,0⟩ : Poly) (⟨0,1,1⟩ : Poly) (by decide)
  have hm2 := h.mul_ok (⟨0,1,0⟩ : Poly) (⟨2,1,0⟩ : Poly) (⟨0,2,1⟩ : Poly) (by decide)
  have hm3 := h.mul_ok (⟨1,1,0⟩ : Poly) (⟨1,1,0⟩ : Poly) (⟨1,2,1⟩ : Poly) (by decide)
  have hm4 := h.mul_ok (⟨1,1,0⟩ : Poly) (⟨2,1,0⟩ : Poly) (⟨2,3,1⟩ : Poly) (by decide)
  have hm5 := h.mul_ok (⟨1,1,0⟩ : Poly) (⟨4,1,0⟩ : Poly) (⟨4,0,1⟩ : Poly) (by decide)
  have hm6 := h.mul_ok (⟨2,1,0⟩ : Poly) (⟨2,1,0⟩ : Poly) (⟨4,4,1⟩ : Poly) (by decide)
  have hm7 := h.mul_ok (⟨2,1,0⟩ : Poly) (⟨3,1,0⟩ : Poly) (⟨1,0,1⟩ : Poly) (by decide)
  have hm8 := h.mul_ok (⟨2,1,0⟩ : Poly) (⟨4,1,0⟩ : Poly) (⟨3,1,1⟩ : Poly) (by decide)
  have hm9 := h.mul_ok (⟨3,1,0⟩ : Poly) (⟨3,1,0⟩ : Poly) (⟨4,1,1⟩ : Poly) (by decide)
  have hm10 := h.mul_ok (⟨3,1,0⟩ : Poly) (⟨4,1,0⟩ : Poly) (⟨2,2,1⟩ : Poly) (by decide)
  have hm11 := h.mul_ok (⟨4,1,0⟩ : Poly) (⟨4,1,0⟩ : Poly) (⟨1,3,1⟩ : Poly) (by decide)
  have ha0 := h.add_ok (⟨0,0,1⟩ : Poly) (⟨1,2,1⟩ : Poly) (⟨3,1,0⟩ : Poly) 4 3 (by decide)
  have ha1 := h.add_ok (⟨0,0,1⟩ : Poly) (⟨2,2,1⟩ : Poly) (⟨1,1,0⟩ : Poly) 4 3 (by decide)
  have ha2 := h.add_ok (⟨0,2,1⟩ : Poly) (⟨1,2,1⟩ : Poly) (⟨1,0,0⟩ : Poly) 4 4 (by decide)
  have ha3 := h.add_ok (⟨0,2,1⟩ : Poly) (⟨2,2,1⟩ : Poly) (⟨1,0,0⟩ : Poly) 4 3 (by decide)
  have ha4 := h.add_ok (⟨1,0,1⟩ : Poly) (⟨4,0,1⟩ : Poly) (⟨1,0,0⟩ : Poly) 4 2 (by decide)
  have ha5 := h.add_ok (⟨1,0,1⟩ : Poly) (⟨4,0,1⟩ : Poly) (⟨0,0,1⟩ : Poly) 1 2 (by decide)
  have ha6 := h.add_ok (⟨1,2,1⟩ : Poly) (⟨4,0,1⟩ : Poly) (⟨1,1,0⟩ : Poly) 4 2 (by decide)
  have ha7 := h.add_ok (⟨1,2,1⟩ : Poly) (⟨4,0,1⟩ : Poly) (⟨0,1,1⟩ : Poly) 1 2 (by decide)
  have ha8 := h.add_ok (⟨1,3,1⟩ : Poly) (⟨2,3,1⟩ : Poly) (⟨1,0,0⟩ : Poly) 4 4 (by decide)
  have ha9 := h.add_ok (⟨2,3,1⟩ : Poly) (⟨4,1,1⟩ : Poly) (⟨0,0,1⟩ : Poly) 2 3 (by decide)
  have ha10 := h.add_ok (⟨3,1,1⟩ : Poly) (⟨4,4,1⟩ : Poly) (⟨0,2,1⟩ : Poly) 3 4 (by decide)
  simp only [hfix0, hfix1, hfix2, hm0, hm1, hm2, hm3, hm4, hm5, hm6, hm7, hm8, hm9, hm10, hm11] at ha0 ha1 ha2 ha3 ha4 ha5 ha6 ha7 ha8 ha9 ha10
  exact char5_A29_finite (f (⟨2,1,0⟩ : Poly)) (f (⟨3,1,0⟩ : Poly)) (f (⟨4,1,0⟩ : Poly)) ⟨ha0, ha1, ha2, ha3, ha4, ha5, ha6, ha7, ha8, ha9, ha10⟩

-- For affine constants a0=0,a1=1,a2,a3,a4, bit k of mask 42 is 1 iff
-- a_j-a_i is nonsquare, for lexicographically ordered pairs i<j.
-- The following constraints encode L_i-L_j=a_i-a_j and
-- (a_j-a_k)L_i+(a_k-a_i)L_j=(a_j-a_i)L_k, where L_i=x+a_i.
def paleyCondition (f : Fin 5 → G) : Prop :=
  has 3 (f 0) (gadd (f 1) 2) 2 = true ∧
  has 3 (f 0) (gadd (f 2) 2) 0 = true ∧
  has 3 (f 0) (gadd (f 3) 2) 2 = true ∧
  has 3 (f 0) (gadd (f 4) 2) 0 = true ∧
  has 3 (f 1) (gadd (f 2) 2) 2 = true ∧
  has 3 (f 1) (gadd (f 3) 2) 0 = true ∧
  has 3 (f 1) (gadd (f 4) 2) 2 = true ∧
  has 3 (f 2) (gadd (f 3) 2) 2 = true ∧
  has 3 (f 2) (gadd (f 4) 2) 2 = true ∧
  has 3 (f 3) (gadd (f 4) 2) 2 = true ∧
  has 3 (gadd (f 0) 2) (gadd (f 1) 2) (gadd (f 2) 0) = true ∧
  has 3 (gadd (f 0) 0) (gadd (f 1) 0) (gadd (f 3) 0) = true ∧
  has 3 (gadd (f 0) 2) (gadd (f 1) 2) (gadd (f 4) 0) = true ∧
  has 3 (gadd (f 0) 2) (gadd (f 2) 0) (gadd (f 3) 2) = true ∧
  has 3 (gadd (f 0) 2) (gadd (f 2) 2) (gadd (f 4) 2) = true ∧
  has 3 (gadd (f 0) 2) (gadd (f 3) 2) (gadd (f 4) 0) = true ∧
  has 3 (gadd (f 1) 2) (gadd (f 2) 2) (gadd (f 3) 0) = true ∧
  has 3 (gadd (f 1) 2) (gadd (f 2) 0) (gadd (f 4) 0) = true ∧
  has 3 (gadd (f 1) 2) (gadd (f 3) 0) (gadd (f 4) 2) = true ∧
  has 3 (gadd (f 2) 2) (gadd (f 3) 0) (gadd (f 4) 0) = true

instance (f : Fin 5 → G) : Decidable (paleyCondition f) := by unfold paleyCondition; infer_instance

def five (a b c : G) (i : Fin 5) : G := if i=0 then 0 else if i=1 then 1 else if i=2 then a else if i=3 then b else c

theorem paley_finite : ∀ a b c : G, ¬ paleyCondition (five a b c) := by decide

theorem paley_obstruction (f : Fin 5 → G) (h0 : f 0 = 0) (h1 : f 1 = 1) (h : paleyCondition f) : False := by
  have hf : f = five (f 2) (f 3) (f 4) := by
    funext i
    have hi : i=0 ∨ i=1 ∨ i=2 ∨ i=3 ∨ i=4 := by omega
    rcases hi with h|h|h|h|h <;> subst i <;> simp [five,h0,h1]
  exact paley_finite (f 2) (f 3) (f 4) (hf ▸ h)

def smallWitnesses : List (Nat × Nat × Nat × Nat) := [
  (7,3,4,5),
  (11,2,3,6),
  (19,2,9,18),
  (23,5,6,7),
  (31,3,4,11),
  (43,2,6,12),
  (47,5,6,13),
  (59,2,3,6),
  (67,2,6,27),
  (71,7,8,11),
  (79,3,4,12),
  (83,2,3,13),
  (103,3,4,5),
  (107,2,3,15),
  (127,3,4,5),
  (131,2,3,6),
  (139,2,9,39),
  (151,3,4,12),
  (163,2,6,27),
  (167,5,6,13),
  (179,2,3,6),
  (191,7,8,11),
  (199,3,4,11),
  (211,2,11,15),
  (223,3,4,5),
  (227,2,3,13),
  (239,7,8,13),
  (251,2,3,6),
  (263,5,6,7),
  (271,3,4,12),
  (283,2,6,12),
  (307,2,6,12),
  (311,11,12,17),
  (331,2,16,32),
  (347,2,3,15),
  (359,7,8,13)
]

def square (p x : Nat) : Bool := (List.range p).any (fun u => u ≠ 0 && u*u%p == x%p)
def points (a b c i : Nat) : Nat := if i=0 then 0 else if i=1 then 1 else if i=2 then a else if i=3 then b else c

def pairList : List (Nat × Nat) := [(0,1),(0,2),(0,3),(0,4),(1,2),(1,3),(1,4),(2,3),(2,4),(3,4)]
def patternOK (p a b c : Nat) : Bool :=
  a<p && b<p && c<p &&
  (pairList.zipIdx).all (fun ((i,j),k) =>
    let d := (points a b c j+p-points a b c i)%p
    d≠0 && (square p d == !Nat.testBit 42 k))

def primeTest (p : Nat) : Bool := p≥2 && (List.range (p-2)).all (fun d => p%(d+2) != 0)

set_option maxRecDepth 10000 in
set_option maxHeartbeats 0 in
theorem small_pattern_table : smallWitnesses.all (fun (p,a,b,c) => patternOK p a b c) = true := by decide

set_option maxRecDepth 10000 in
set_option maxHeartbeats 0 in
theorem small_primes_covered : ∀ p : Fin 361, p.val≥7 → p.val%4=3 → primeTest p.val=true →
  smallWitnesses.any (fun w => w.1==p.val)=true := by decide

-- All cyclic index-four prime field restrictions with -1 of label 2,
-- at primes p≡5 mod 8 below the uniform Weil cutoff 57.
def modPow (g p n : Nat) : Nat := (List.range n).foldl (fun z _ => z*g%p) 1
def labels (p g k : Nat) : List (Nat × Nat) := (List.range (p-1)).map (fun i => (modPow g p i,i*k%4))
def labelAt (p g k a : Nat) : Nat := if a%p=0 then 4 else ((labels p g k).find? (fun x => x.1 == a%p)).map Prod.snd |>.getD 5

def prim (p g : Nat) : Bool := ((labels p g 1).map Prod.fst).eraseDups.length == p-1

def primeFields : List (Nat × Nat) := [(5,2),(13,2),(29,2),(37,2),(53,2)]
def compatible (r p g k : Nat) : Bool := (List.range (p-1)).all (fun i =>
  let a := modPow g p i
  let b := i*k%4
  let c := labelAt p g k (1+a)
  (row r ⟨b,by dsimp [b]; omega⟩).testBit c)

def restrictions (r : Nat) : List (Nat × Nat) := primeFields.flatMap (fun (p,g) =>
  [1,3].filterMap (fun k => if compatible r p g k then some (p,k) else none))

set_option maxRecDepth 10000 in
set_option maxHeartbeats 0 in
theorem prime_generators : primeFields.all (fun (p,g) => prim p g && modPow g p (p-1)==1)=true := by decide

set_option maxRecDepth 10000 in
set_option maxHeartbeats 0 in
theorem prime_restrictions : (List.range 6).map restrictions = [[],[],[(5,1)],[(5,1),(13,1)],[(5,1),(5,3),(29,1),(29,3)],[(5,1),(5,3),(13,1),(13,3),(29,1),(29,3),(37,1),(37,3),(53,1),(53,3)]] := by decide

set_option maxRecDepth 10000 in
set_option maxHeartbeats 0 in
theorem small_prime_fields_covered : ∀ p : Fin 57, p.val%8=5 → primeTest p.val=true →
  primeFields.any (fun w => w.1==p.val)=true := by decide

#print axioms char3_A13
#print axioms char5_A13
#print axioms char5_A29
#print axioms paley_obstruction
#print axioms small_pattern_table
#print axioms small_primes_covered
#print axioms prime_generators
#print axioms prime_restrictions
#print axioms small_prime_fields_covered
end HyperfiveCharacteristic57
