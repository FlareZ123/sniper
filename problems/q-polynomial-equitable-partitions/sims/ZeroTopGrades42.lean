import Std

/-! Logical core of the terminal degree-six and degree-seven exclusions.
The Fourier hypotheses and selected-orbit product bounds are analytic.
This file checks the residue-count mixed difference, the finite partition
lemma, and the complete binary terminal cube. -/
namespace ZeroTopGrades42

/-- A three-coordinate alternating difference. -/
def diff3 {X Y Z : Type} (f : X -> Y -> Z -> Int)
    (x0 x : X) (y0 y : Y) (z0 z : Z) : Int :=
  f x y z - f x0 y z - f x y0 z - f x y z0 +
  f x0 y0 z + f x0 y z0 + f x y0 z0 - f x0 y0 z0

theorem diff3_invariant_x {X Y Z : Type} (f : X -> Y -> Z -> Int)
    (x0 x : X) (y0 y : Y) (z0 z : Z)
    (h : ∀ y z, f x y z = f x0 y z) :
    diff3 f x0 x y0 y z0 z = 0 := by
  unfold diff3
  rw [h y z, h y0 z, h y z0, h y0 z0]
  omega

theorem diff3_invariant_y {X Y Z : Type} (f : X -> Y -> Z -> Int)
    (x0 x : X) (y0 y : Y) (z0 z : Z)
    (h : ∀ x z, f x y z = f x y0 z) :
    diff3 f x0 x y0 y z0 z = 0 := by
  unfold diff3
  rw [h x z, h x0 z, h x z0, h x0 z0]
  omega

theorem diff3_invariant_z {X Y Z : Type} (f : X -> Y -> Z -> Int)
    (x0 x : X) (y0 y : Y) (z0 z : Z)
    (h : ∀ x y, f x y z = f x y z0) :
    diff3 f x0 x y0 y z0 z = 0 := by
  unfold diff3
  rw [h x y, h x0 y, h x y0, h x0 y0]
  omega

theorem diff3_add {X Y Z : Type} (f g : X -> Y -> Z -> Int)
    (x0 x : X) (y0 y : Y) (z0 z : Z) :
    diff3 (fun x y z => f x y z + g x y z) x0 x y0 y z0 z =
      diff3 f x0 x y0 y z0 z + diff3 g x0 x y0 y z0 z := by
  dsimp [diff3]
  omega

theorem diff3_plane_vanish {X Y Z : Type} (f : X -> Y -> Z -> Int)
    (x0 x : X) (y0 y : Y) (z0 z : Z)
    (hx : ∀ y z, f x0 y z = 0) (hy : ∀ x z, f x y0 z = 0)
    (hz : ∀ x y, f x y z0 = 0) :
    diff3 f x0 x y0 y z0 z = f x y z := by
  unfold diff3
  simp [hx,hy,hz]

/-- The nine proper partitions of A,B,C,D in which D is not isolated.
The omitted proper partitions isolate D; the indiscrete partition is
excluded by the no-greatest-residue-partition theorem. -/
inductive Part4 where
  | ad | bd | cd | ab_cd | ac_bd | ad_bc | abd | acd | bcd
  deriving DecidableEq

def zeroSums (p : Part4) (a b c d : Int) : Prop := match p with
  | .ad => a+d=0 ∧ b=0 ∧ c=0
  | .bd => b+d=0 ∧ a=0 ∧ c=0
  | .cd => c+d=0 ∧ a=0 ∧ b=0
  | .ab_cd => a+b=0 ∧ c+d=0
  | .ac_bd => a+c=0 ∧ b+d=0
  | .ad_bc => a+d=0 ∧ b+c=0
  | .abd => a+b+d=0 ∧ c=0
  | .acd => a+c+d=0 ∧ b=0
  | .bcd => b+c+d=0 ∧ a=0

def joinsA : Part4 -> Prop
  | .ad | .ad_bc | .abd | .acd => True
  | _ => False

def joinsB : Part4 -> Prop
  | .bd | .ac_bd | .abd | .bcd => True
  | _ => False

def joinsC : Part4 -> Prop
  | .cd | .ab_cd | .acd | .bcd => True
  | _ => False

/-- A nonzero D mixed-difference coordinate and three distinct proper
partitions force D to be merged with a common low class at all primes. -/
theorem common_D (p q r : Part4) (hpq : p ≠ q) (hpr : p ≠ r) (hqr : q ≠ r)
    (a b c d : Int) (hd : d ≠ 0)
    (hp : zeroSums p a b c d) (hq : zeroSums q a b c d)
    (hr : zeroSums r a b c d) :
    (joinsA p ∧ joinsA q ∧ joinsA r) ∨
    (joinsB p ∧ joinsB q ∧ joinsB r) ∨
    (joinsC p ∧ joinsC q ∧ joinsC r) := by
  cases p <;> cases q <;> cases r <;>
    simp_all [zeroSums, joinsA, joinsB, joinsC] <;> omega

/-- The two relevant residue classes for full W3, d=6 cannot coexist
with the terminal multiplicity and two unit-coordinate replacements. -/
theorem full_six_transport (a5 a6 b5 b6 c5 : Nat)
    (ha : a6 > 0) (hq : a5+a6=b5+b6) (hb : b6=0)
    (hp : b5=c5) (hc : c5=0) : False := by omega

/-- Bits of a partition encode the classes of grades 5,6,7. Grades 1,3
are in class zero and grades 2,4 in class one. -/
def bit (n i : Nat) : Nat := (n / 2^i) % 2

def cls (p l : Nat) : Nat :=
  if l=1 || l=3 then 0 else if l=2 || l=4 then 1 else bit p (l-5)

def top (m : Nat) : Nat := 7 - (bit m 0 + bit m 1 + bit m 2)

/-- At each coatom the missing prime and its grade-5 residue uniquely
determine the lower grade, since comparison to (3,4) gives one of each
binary residue. The selector c encodes only the remaining four choices. -/
def low (p q r c m : Nat) : Nat :=
  if m=0 then 5+bit c 0 else
  if m=1 then 4+bit c 1 else
  if m=2 then 4+bit c 2 else
  if m=4 then 4+bit c 3 else
  if m=3 then 4-bit r 0 else
  if m=5 then 4-bit q 0 else
  if m=6 then 4-bit p 0 else 3

def cnt (s p q r c m : Nat) : Nat :=
  cls s (low p q r c m) + cls s (top m)

def cubeOK (p q r c : Nat) : Bool :=
  (cnt p p q r c 0 == cnt p p q r c 1) &&
  (cnt p p q r c 2 == cnt p p q r c 3) &&
  (cnt p p q r c 4 == cnt p p q r c 5) &&
  (cnt p p q r c 6 == cnt p p q r c 7) &&
  (cnt q p q r c 0 == cnt q p q r c 2) &&
  (cnt q p q r c 1 == cnt q p q r c 3) &&
  (cnt q p q r c 4 == cnt q p q r c 6) &&
  (cnt q p q r c 5 == cnt q p q r c 7) &&
  (cnt r p q r c 0 == cnt r p q r c 4) &&
  (cnt r p q r c 1 == cnt r p q r c 5) &&
  (cnt r p q r c 2 == cnt r p q r c 6) &&
  (cnt r p q r c 3 == cnt r p q r c 7)

set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
theorem cube_no_distinct : ∀ p q r : Fin 8, ∀ c : Fin 16,
    p ≠ q -> p ≠ r -> q ≠ r -> cubeOK p.val q.val r.val c.val = false := by
  decide

#print axioms diff3_invariant_x
#print axioms diff3_invariant_y
#print axioms diff3_invariant_z
#print axioms diff3_add
#print axioms diff3_plane_vanish
#print axioms common_D
#print axioms full_six_transport
#print axioms cube_no_distinct
end ZeroTopGrades42
