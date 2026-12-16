import Std
import Init.Grind.Ring.Field

set_option maxRecDepth 100000
set_option maxHeartbeats 0
open Lean.Grind

/-! Algebraic core of the aligned 3-space cut. `S` is the embedded base-field
predicate and `W` an F-linear subspace. The quotient geometry/dimension and
finite enumeration are proved separately in the manuscript. -/
namespace CutExtension25

variable {K : Type} [Field K]

structure ScalarSubspace (S : K → Prop) where
  mem : K → Prop
  zero_mem : mem 0
  add_mem : ∀ {x y}, mem x → mem y → mem (x+y)
  scale_mem : ∀ {a x}, S a → mem x → mem (a*x)

def Extend (S W : K → Prop) (e z : K) : Prop :=
  ∃ w a, W w ∧ S a ∧ z = w+a*e

def ContainsPencil (W : K → Prop) (r : K) : Prop :=
  ∃ w, w ≠ 0 ∧ W w ∧ W (r*w)

def CutRelation (W : K → Prop) (r s : K) : Prop :=
  ∃ x y z, W x ∧ W y ∧ W z ∧ (y ≠ 0 ∨ z ≠ 0) ∧ x+r*y+s*z = 0

theorem extend_contains_base {S W : K → Prop} (h0 : S 0) (e x : K)
    (hx : W x) : Extend S W e x := by
  refine ⟨x,0,hx,h0,?_⟩
  grind

theorem extend_contains_generator {S W : K → Prop} (h1 : S 1)
    (hw0 : W 0) (e : K) : Extend S W e e := by
  refine ⟨0,1,hw0,h1,?_⟩
  grind

theorem extend_pencil_of_two_points {S W : K → Prop} (h0 : S 0)
    (h1 : S 1) (hw0 : W 0) {r w : K} (hn : w ≠ 0) (hw : W w) :
    ContainsPencil (Extend S W (r*w)) r := by
  exact ⟨w,hn,extend_contains_base h0 _ _ hw,extend_contains_generator h1 hw0 _⟩

-- A common projective quotient line gives one common carrier.
theorem common_quotient_line {S W : K → Prop} (h0 : S 0) (h1 : S 1)
    (hw0 : W 0) {r s u v a z : K}
    (hu : u ≠ 0) (hv : v ≠ 0) (huw : W u) (hvw : W v)
    (ha : S a) (hz : W z) (heq : s*v = z+a*(r*u)) :
    ContainsPencil (Extend S W (r*u)) r ∧ ContainsPencil (Extend S W (r*u)) s := by
  exact ⟨extend_pencil_of_two_points h0 h1 hw0 hu huw,
    ⟨v,hv,extend_contains_base h0 _ _ hvw,⟨z,a,hz,ha,heq⟩⟩⟩

-- This handles every nonzero rank relation, including either zero component.
theorem relation_gives_carrier {S : K → Prop} (W : ScalarSubspace S)
    (h0 : S 0) (h1 : S 1) (hn1 : S (-1)) (hw1 : W.mem 1)
    {r s : K} (h : CutRelation W.mem r s) :
    ∃ e, ContainsPencil (Extend S W.mem e) r ∧
         ContainsPencil (Extend S W.mem e) s := by
  rcases h with ⟨x,y,z,hx,hy,hz,hn,heq⟩
  have hnx : W.mem (-x) := by
    have H := W.scale_mem hn1 hx
    have eq : (-1 : K)*x = -x := by grind
    rwa [eq] at H
  by_cases hy0 : y = 0
  · have hz0 : z ≠ 0 := hn.resolve_left (fun h => h hy0)
    have hs : s*z = -x := by grind
    refine ⟨r*1,extend_pencil_of_two_points h0 h1 W.zero_mem ?_ hw1,?_⟩
    · exact Field.zero_ne_one.symm
    · refine ⟨z,hz0,extend_contains_base h0 _ _ hz,?_⟩
      exact extend_contains_base h0 _ _ (hs ▸ hnx)
  · by_cases hz0 : z = 0
    · have hr : r*y = -x := by grind
      refine ⟨s*1,⟨y,hy0,extend_contains_base h0 _ _ hy,?_⟩,
        extend_pencil_of_two_points h0 h1 W.zero_mem ?_ hw1⟩
      · exact extend_contains_base h0 _ _ (hr ▸ hnx)
      · exact Field.zero_ne_one.symm
    · have he : s*z = -x+(-1)*(r*y) := by grind
      exact ⟨r*y,common_quotient_line h0 h1 W.zero_mem hy0 hz0 hy hz hn1 hnx he⟩

-- A quotient collision gives a nonzero relation; coefficients are not guessed.
theorem quotient_collision_relation {S : K → Prop} (W : ScalarSubspace S)
    (hn1 : S (-1)) {r s u v a z : K} (hu : W.mem u) (hv : W.mem v)
    (hv0 : v ≠ 0) (haNeg : S (-a)) (hz : W.mem z)
    (heq : s*v = z+a*(r*u)) : CutRelation W.mem r s := by
  have hzNeg : W.mem (-z) := by
    have H := W.scale_mem hn1 hz
    have eq : (-1 : K)*z = -z := by grind
    rwa [eq] at H
  refine ⟨-z,(-a)*u,v,hzNeg,W.scale_mem haNeg hu,hv,Or.inr hv0,?_⟩
  grind

-- If the least first entry of all transformed triples is a, it is
-- necessarily the least element of the orbit of a itself.
theorem canonical_first {G : Type} {a b c : Nat} (act : G → Nat → Nat)
    (h : ∀ g, a ≤ act g a ∧ a ≤ act g b ∧ a ≤ act g c) :
    ∀ g, a ≤ act g a := fun g => (h g).1

end CutExtension25
#print axioms CutExtension25.common_quotient_line
#print axioms CutExtension25.relation_gives_carrier
#print axioms CutExtension25.quotient_collision_relation
#print axioms CutExtension25.canonical_first

namespace CutField25
-- GF(2)[X]/(X^18+X^5+X^2+X+1). The coefficient encoding is little-endian.
def step (x : Nat) : Nat :=
  let y := x <<< 1
  if y.testBit 18 then y ^^^ 262183 else y

def mulLoop : Nat → Nat → Nat → Nat → Nat
  | 0, _, _, acc => acc
  | n+1, x, y, acc => mulLoop n (step x) (y >>> 1)
      (if y.testBit 0 then acc ^^^ x else acc)
def mul (x y : Nat) : Nat := mulLoop 18 x y 0
def powLoop : Nat → Nat → Nat → Nat → Nat
  | 0, _, _, acc => acc
  | n+1, x, y, acc => powLoop n (mul x x) (y >>> 1)
      (if y.testBit 0 then mul acc x else acc)
def pow (x y : Nat) : Nat := powLoop 18 x y 1

-- The exact prime factorization and power tests certify order 2^18-1.
theorem factor_order : (2^18-1 : Nat) = 3^3*7*19*73 := by decide
theorem primitive_powers : pow 2 262143 = 1 ∧
    pow 2 (262143/3) = 95781 ∧ pow 2 (262143/7) = 85488 ∧
    pow 2 (262143/19) = 231490 ∧ pow 2 (262143/73) = 476 := by decide

theorem scalars : pow 2 87381 = 95781 ∧ pow 2 174762 = 95780 ∧
    mul 95781 95781 = 95780 ∧ mul 95781 95780 = 1 ∧
    95781 ^^^ 95780 = 1 := by decide

theorem cubic_ratio : pow 906 64 = 906 ∧ pow 906 4 ≠ 906 := by decide

def F : List Nat := [0,1,95781,95780]
def inv (x : Nat) : Nat := pow x 262142
def slopeReps (r : Nat) : List Nat := r :: F.map (fun d => inv (r ^^^ d))
def orbit (r : Nat) : List Nat := (slopeReps r).flatMap (fun x =>
  F.tail.flatMap (fun a => F.map (fun d => mul x a ^^^ d)))

theorem subfield_ratio_orbit : (orbit 906).eraseDups.length = 60 ∧
    (orbit 906).all (fun x => pow x 64 == x && pow x 4 != x) = true := by decide

end CutField25
#print axioms CutField25.factor_order
#print axioms CutField25.primitive_powers
#print axioms CutField25.scalars
#print axioms CutField25.cubic_ratio
#print axioms CutField25.subfield_ratio_orbit
