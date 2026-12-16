import Std

/-! Finite incidence check of the characteristic-seven rank-three arithmetic
configuration over F_49 and F_343.  Both fields use base-7 coefficient encoding.
The projective reconstruction and q-matroid lifting are mathematical. -/
namespace FieldSpectrum20
set_option maxRecDepth 100000
set_option maxHeartbeats 0

structure FSpec where
  d : Nat
  negMod : Nat

def f2 : FSpec := ⟨2,11⟩ -- T^2 = T+4

def f3 : FSpec := ⟨3,313⟩ -- T^3 = 6T^2+2T+5

def digit (a i : Nat) : Nat := a / 7^i % 7

def add (f : FSpec) (a b : Nat) : Nat :=
  ((a%7+b%7)%7) + 7*((a/7%7+b/7%7)%7) +
  if f.d == 2 then 0 else 49*((a/49+b/49)%7)

def scale (f : FSpec) (a c : Nat) : Nat :=
  ((a%7*c)%7) + 7*((a/7%7*c)%7) +
  if f.d == 2 then 0 else 49*((a/49*c)%7)

def sub (f : FSpec) (a b : Nat) : Nat := add f a (scale f b 6)

def mul (f : FSpec) (a b : Nat) : Nat :=
  let a0 := a%7; let a1 := a/7%7
  let b0 := b%7; let b1 := b/7%7
  if f.d == 2 then
    (a0*b0+4*a1*b1)%7 + 7*((a0*b1+a1*b0+a1*b1)%7)
  else
    let a2 := a/49; let b2 := b/49
    let p3 := a1*b2+a2*b1; let p4 := a2*b2
    (a0*b0+5*p3+2*p4)%7 + 7*((a0*b1+a1*b0+2*p3+3*p4)%7) +
      49*((a0*b2+a1*b1+a2*b0+6*p3+3*p4)%7)

def shiftT (f : FSpec) (a : Nat) : Nat → Nat
  | 0 => a
  | i+1 => mul f 7 (shiftT f a i)

def powT (f : FSpec) (i : Nat) : Nat := shiftT f 1 i

abbrev Point := Nat × Nat × Nat

def points (f : FSpec) : Array Point :=
  #[(0,0,1),(1,0,0),(0,1,0),(1,0,1),(0,1,1),(1,6,0),
    (7,0,1),(0,7,1),(1,7,1),(7,1,1)] ++
    ((List.range 4).flatMap (fun j =>
      let k := j+2
      [(powT f (k-1),powT f k,1),(0,powT f k,1),(powT f k,0,1)])).toArray

def det (f : FSpec) : Point → Point → Point → Nat
  | (a,b,c),(d,e,g),(h,i,j) =>
    add f (sub f (mul f a (sub f (mul f e j) (mul f g i)))
                 (mul f b (sub f (mul f d j) (mul f g h))))
          (mul f c (sub f (mul f d i) (mul f e h)))

def independentPair (f : FSpec) : Point → Point → Bool
  | (a,b,c),(d,e,g) =>
      sub f (mul f a e) (mul f b d) != 0 ||
      sub f (mul f a g) (mul f c d) != 0 ||
      sub f (mul f b g) (mul f c e) != 0

def ps2 := points f2
def ps3 := points f3

def pairs : List (Nat × Nat) := (List.range 22).flatMap (fun i =>
  (List.range 22).filterMap (fun j => if i < j then some (i,j) else none))

def triplesAt (i : Nat) : List (Nat × Nat × Nat) := (List.range 22).flatMap (fun j =>
  (List.range 22).filterMap (fun k => if i < j && j < k then some (i,j,k) else none))

def samePattern (t : Nat × Nat × Nat) : Bool :=
  let (i,j,k) := t
  (det f2 ps2[i]! ps2[j]! ps2[k]! == 0) == (det f3 ps3[i]! ps3[j]! ps3[k]! == 0)

def dependent (t : Nat × Nat × Nat) : Bool :=
  let (i,j,k) := t
  det f2 ps2[i]! ps2[j]! ps2[k]! == 0

theorem pair_independence : pairs.all (fun (i,j) =>
    independentPair f2 ps2[i]! ps2[j]! && independentPair f3 ps3[i]! ps3[j]!) = true := by decide

theorem point_counts : ps2.size = 22 ∧ ps3.size = 22 := by decide

-- Chunk the exact kernel checks by first point, avoiding a long proof term.
def batch (i : Nat) : Bool := (triplesAt i).all samePattern

theorem batch_0 : batch 0 = true := by decide
theorem batch_1 : batch 1 = true := by decide
theorem batch_2 : batch 2 = true := by decide
theorem batch_3 : batch 3 = true := by decide
theorem batch_4 : batch 4 = true := by decide
theorem batch_5 : batch 5 = true := by decide
theorem batch_6 : batch 6 = true := by decide
theorem batch_7 : batch 7 = true := by decide
theorem batch_8 : batch 8 = true := by decide
theorem batch_9 : batch 9 = true := by decide
theorem batch_10 : batch 10 = true := by decide
theorem batch_11 : batch 11 = true := by decide
theorem batch_12 : batch 12 = true := by decide
theorem batch_13 : batch 13 = true := by decide
theorem batch_14 : batch 14 = true := by decide
theorem batch_15 : batch 15 = true := by decide
theorem batch_16 : batch 16 = true := by decide
theorem batch_17 : batch 17 = true := by decide
theorem batch_18 : batch 18 = true := by decide
theorem batch_19 : batch 19 = true := by decide
theorem batch_20 : batch 20 = true := by decide
theorem batch_21 : batch 21 = true := by decide

theorem triple_count : ((List.range 22).flatMap triplesAt).length = 1540 := by decide

theorem dependent_count : (((List.range 22).flatMap triplesAt).filter dependent).length = 162 := by decide

theorem factors_no_roots : (List.range 7).all (fun t =>
  (t*t + 6*t + 3)%7 != 0 && (t*t*t+t*t+5*t+2)%7 != 0) = true := by decide

-- O,X,Y form a basis, P5,T,D are collinear. All other construction
-- incidences are directly obtained from the displayed point coordinates.
theorem base_and_final : det f2 ps2[0]! ps2[1]! ps2[2]! != 0 ∧
  det f2 ps2[21]! ps2[9]! ps2[5]! = 0 := by decide

#print axioms batch_0
#print axioms batch_1
#print axioms batch_2
#print axioms batch_3
#print axioms batch_4
#print axioms batch_5
#print axioms batch_6
#print axioms batch_7
#print axioms batch_8
#print axioms batch_9
#print axioms batch_10
#print axioms batch_11
#print axioms batch_12
#print axioms batch_13
#print axioms batch_14
#print axioms batch_15
#print axioms batch_16
#print axioms batch_17
#print axioms batch_18
#print axioms batch_19
#print axioms batch_20
#print axioms batch_21
#print axioms pair_independence
#print axioms triple_count
#print axioms dependent_count
#print axioms factors_no_roots
#print axioms base_and_final
end FieldSpectrum20
