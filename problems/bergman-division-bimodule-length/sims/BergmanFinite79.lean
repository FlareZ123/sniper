import Std
namespace BergmanFinite79

-- Polynomial-basis representation of F_4 = F_2[t]/(t^2+t+1).
abbrev K := Fin 4

def add (a b : K) : K := ⟨(a.val ^^^ b.val) % 4, Nat.mod_lt _ (by decide)⟩

-- Multiplication table ordered 0,1,t,t+1.
def mul (a b : K) : K :=
  if a = 0 ∨ b = 0 then 0 else
  if a = 1 then b else if b = 1 then a else
  if a = b then (if a = 2 then 3 else 2) else 1

theorem add_comm : ∀ a b : K, add a b = add b a := by decide

theorem add_assoc : ∀ a b c : K, add (add a b) c = add a (add b c) := by decide

theorem mul_comm : ∀ a b : K, mul a b = mul b a := by decide

theorem mul_assoc : ∀ a b c : K, mul (mul a b) c = mul a (mul b c) := by decide

theorem distrib : ∀ a b c : K, mul a (add b c) = add (mul a b) (mul a c) := by decide

theorem field_identities : ∀ a : K, add a 0 = a ∧ add a a = 0 ∧ mul a 1 = a ∧ mul a 0 = 0 ∧ (a ≠ 0 → ∃ b : K, mul a b = 1) := by decide

abbrev V := K × K × K

def zeroV : V := (0,0,0)

def B (x y : V) : V :=
  (mul x.1 y.1, mul x.2.1 y.2.1,
    add (mul (add x.1 x.2.1) y.2.2) (mul x.2.2 (add y.1 y.2.1)))

def base (x : K) : Prop := x = 0 ∨ x = 1

def baseV (x : V) : Prop := base x.1 ∧ base x.2.1 ∧ base x.2.2
instance (x : K) : Decidable (base x) := by unfold base; infer_instance
instance (x : V) : Decidable (baseV x) := by unfold baseV; infer_instance

-- Every rational vector has a nonzero rational partner; write witnesses explicitly.
def partner (x : V) : V :=
  if x.1 = 0 ∧ x.2.1 = 0 then (0,0,1) else
  if x.1 = 0 then (1,0,x.2.2) else
  if x.2.1 = 0 then (0,1,x.2.2) else (0,0,1)

theorem symmetric (x y : V) : B x y = B y x := by
  simp [B, mul_comm, add_comm]

theorem coverage : ∀ a b c : K, baseV (a,b,c) →
    let y := partner (a,b,c)
    y ≠ zeroV ∧ baseV y ∧ B (a,b,c) y = zeroV := by
  decide

def exceptional : V := (2,1,0)

theorem gap : ∀ a b c : K, B exceptional (a,b,c) = zeroV → (a,b,c) = zeroV := by
  decide

theorem two_sided_gap (y : V) (hy : B y exceptional = zeroV) : y = zeroV := by
  rw [symmetric] at hy
  exact gap y.1 y.2.1 y.2.2 hy

-- Coordinate realization of the annihilator of the three symmetric forms.
abbrev Mat := V × V × V

def zeroMat : Mat := (zeroV,zeroV,zeroV)
def outer (y x : V) : Mat :=
  ((mul y.1 x.1,mul y.1 x.2.1,mul y.1 x.2.2),
   (mul y.2.1 x.1,mul y.2.1 x.2.1,mul y.2.1 x.2.2),
   (mul y.2.2 x.1,mul y.2.2 x.2.1,mul y.2.2 x.2.2))

def admissible (A : Mat) : Prop :=
  A.1.1 = 0 ∧ A.2.1.2.1 = 0 ∧
  add (add A.1.2.2 A.2.1.2.2) (add A.2.2.1 A.2.2.2.1) = 0

instance (A : Mat) : Decidable (admissible A) := by unfold admissible; infer_instance

def dot (x y : V) : K := add (add (mul x.1 y.1) (mul x.2.1 y.2.1)) (mul x.2.2 y.2.2)
def applyMat (A : Mat) (v : V) : V := (dot A.1 v,dot A.2.1 v,dot A.2.2 v)

def swap : Mat := ((0,1,0),(1,0,0),(0,0,1))

theorem swap_ok : admissible swap := by decide

theorem swap_inverse : ∀ a b c : K, applyMat swap (applyMat swap (a,b,c)) = (a,b,c) := by decide

set_option maxRecDepth 10000 in
set_option maxHeartbeats 0 in
theorem outer_iff : ∀ a b c d e f : K,
  admissible (outer (a,b,c) (d,e,f)) ↔ B (d,e,f) (a,b,c) = zeroV := by decide

theorem exceptional_row : ∀ a b c : K,
  dot (a,b,c) (1,2,0) = 0 → dot (a,b,c) (0,0,1) = 0 →
  (a,b,c) = (mul b 2,b,0) := by decide

theorem exceptional_annihilator (A : Mat) (hA : admissible A)
    (h1 : applyMat A (1,2,0) = zeroV) (h2 : applyMat A (0,0,1) = zeroV) : A = zeroMat := by
  have h11 := congrArg Prod.fst h1
  have h12 := congrArg (fun v => v.2.1) h1
  have h13 := congrArg (fun v => v.2.2) h1
  have h21 := congrArg Prod.fst h2
  have h22 := congrArg (fun v => v.2.1) h2
  have h23 := congrArg (fun v => v.2.2) h2
  have r1 := exceptional_row A.1.1 A.1.2.1 A.1.2.2 h11 h21
  have r2 := exceptional_row A.2.1.1 A.2.1.2.1 A.2.1.2.2 h12 h22
  have r3 := exceptional_row A.2.2.1 A.2.2.2.1 A.2.2.2.2 h13 h23
  let y : V := (A.1.2.1,A.2.1.2.1,A.2.2.2.1)
  have unit : ∀ a : K, mul a 1 = a := fun a => (field_identities a).2.2.1
  have annihil : ∀ a : K, mul a 0 = 0 := fun a => (field_identities a).2.2.2.1
  have heq : A = outer y exceptional := by
    change (A.1,A.2.1,A.2.2) = outer y exceptional
    unfold outer y exceptional
    rw [unit,unit,unit,annihil,annihil,annihil]
    exact Prod.ext r1 (Prod.ext r2 r3)
  have hB : B exceptional y = zeroV := (outer_iff y.1 y.2.1 y.2.2 2 1 0).mp (heq ▸ hA)
  have hy : y = zeroV := gap y.1 y.2.1 y.2.2 hB
  rw [heq,hy]
  decide

def transpose (A : Mat) : Mat :=
  ((A.1.1,A.2.1.1,A.2.2.1),
   (A.1.2.1,A.2.1.2.1,A.2.2.2.1),
   (A.1.2.2,A.2.1.2.2,A.2.2.2.2))

theorem transpose_involutive (A : Mat) : transpose (transpose A) = A := rfl

theorem transpose_ok (A : Mat) (hA : admissible A) : admissible (transpose A) := by
  rcases hA with ⟨h1,h2,h3⟩
  refine ⟨h1,h2,?_⟩
  change add (add A.2.2.1 A.2.2.2.1) (add A.1.2.2 A.2.1.2.2) = 0
  rw [add_comm]
  exact h3

theorem exceptional_range (A : Mat) (hA : admissible A)
    (h1 : applyMat (transpose A) (1,2,0) = zeroV)
    (h2 : applyMat (transpose A) (0,0,1) = zeroV) : A = zeroMat := by
  have h := exceptional_annihilator (transpose A) (transpose_ok A hA) h1 h2
  have hh := congrArg transpose h
  exact hh

#print axioms add_comm
#print axioms add_assoc
#print axioms mul_comm
#print axioms mul_assoc
#print axioms distrib
#print axioms field_identities
#print axioms symmetric
#print axioms coverage
#print axioms gap
#print axioms two_sided_gap
#print axioms swap_ok
#print axioms swap_inverse
#print axioms outer_iff
#print axioms exceptional_annihilator
#print axioms exceptional_range
end BergmanFinite79
