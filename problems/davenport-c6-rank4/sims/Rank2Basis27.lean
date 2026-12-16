import Lean
abbrev F := Fin 5
private theorem add_assocF : ∀ a b c : F, (a+b)+c=a+(b+c) := by decide
private theorem add_commF : ∀ a b : F, a+b=b+a := by decide
private theorem add_zeroF : ∀ a : F, a+0=a := by decide
private theorem zero_addF : ∀ a : F, 0+a=a := by decide
private theorem mul_addF : ∀ a b c : F, a*(b+c)=a*b+a*c := by decide
private theorem add_mulF : ∀ a b c : F, (a+b)*c=a*c+b*c := by decide
local instance : Std.Associative (fun a b : F => a+b) := ⟨add_assocF⟩
local instance : Std.Commutative (fun a b : F => a+b) := ⟨add_commF⟩
abbrev Mat (n m : Nat) := Fin n → Fin m → F
abbrev Vec (n : Nat) := Fin n → F
def s4 (f : Fin 4 → F) : F := f 0+f 1+f 2+f 3
def s2 (f : Fin 2 → F) : F := f 0+f 1
def mul4 {n m : Nat} (A : Mat n 4) (B : Mat 4 m) : Mat n m := fun i j => s4 fun k => A i k * B k j
def tr {n m : Nat} (A : Mat n m) : Mat m n := fun i j => A j i
def eye : Mat 4 4 := fun i j => if i=j then 1 else 0
set_option maxHeartbeats 1000000 in
theorem mul4_assoc {n m : Nat} (A : Mat n 4) (B : Mat 4 4) (C : Mat 4 m) :
  mul4 (mul4 A B) C = mul4 A (mul4 B C) := by
  funext i j
  simp only [mul4,s4,add_mulF,mul_addF,Fin.mul_assoc]
  ac_rfl
theorem mul4_eye {n : Nat} (A : Mat n 4) : mul4 A eye = A := by
  funext i j
  have h : j=0 ∨ j=1 ∨ j=2 ∨ j=3 := by omega
  rcases h with h|h|h|h <;> subst j <;> simp [mul4,s4,eye,Fin.mul_zero,Fin.mul_one]
theorem recoverM (M P Q K : Mat 4 4) (hK : mul4 M P = K) (hQ : mul4 P Q = eye) : mul4 K Q = M := by
  rw [← hK,mul4_assoc,hQ,mul4_eye]
theorem recoverN {r : Nat} (M : Mat 4 4) (P : Mat 4 r) (K : Mat 4 r) (h : mul4 M P = K) :
    mul4 (tr P) K = mul4 (mul4 (tr P) M) P := by
  rw [← h,mul4_assoc]
#print axioms recoverM
#print axioms recoverN

def s3 (f : Fin 3 → F) : F := f 0+f 1+f 2
def mul3 {n m : Nat} (A : Mat n 3) (B : Mat 3 m) : Mat n m := fun i j => s3 fun k => A i k * B k j
def eye3 : Mat 3 3 := fun i j => if i=j then 1 else 0
set_option maxHeartbeats 1000000 in
theorem mixed_assoc {n m : Nat} (A : Mat n 4) (R : Mat 4 3) (X : Mat 3 m) :
  mul4 A (mul3 R X) = mul3 (mul4 A R) X := by
  funext i j
  simp only [mul4,mul3,s3,s4,add_mulF,mul_addF,Fin.mul_assoc]
  ac_rfl
set_option maxHeartbeats 1000000 in
theorem mul3_assoc {n m : Nat} (A : Mat n 3) (B : Mat 3 3) (C : Mat 3 m) :
  mul3 (mul3 A B) C = mul3 A (mul3 B C) := by
  funext i j
  simp only [mul3,s3,add_mulF,mul_addF,Fin.mul_assoc]
  ac_rfl
theorem mul3_eye {n : Nat} (A : Mat n 3) : mul3 A eye3 = A := by
  funext i j
  have h : j=0 ∨ j=1 ∨ j=2 := by omega
  rcases h with h|h|h <;> subst j <;> simp [mul3,s3,eye3,Fin.mul_zero,Fin.mul_one]
-- The actual hyperplane inverse linearization used by the finite checker.
theorem recoverR (M : Mat 4 4) (P R K : Mat 4 3) (X Y : Mat 3 3)
    (hp : P = mul3 R X) (hk : mul4 M P = K) (hi : mul3 X Y = eye3) :
    mul4 M R = mul3 K Y := by
  rw [← hk,hp,mixed_assoc,mul3_assoc,hi,mul3_eye]
theorem transpose4_mul {n m : Nat} (A : Mat n 4) (B : Mat 4 m) :
    tr (mul4 A B) = mul4 (tr B) (tr A) := by
  funext i j
  simp only [tr,mul4,s4]
  rw [Fin.mul_comm (A j 0), Fin.mul_comm (A j 1), Fin.mul_comm (A j 2), Fin.mul_comm (A j 3)]

theorem symmetricN {r : Nat} (M : Mat 4 4) (P K : Mat 4 r)
    (hs : tr M = M) (hk : mul4 M P = K) :
    tr (mul4 (tr P) K) = mul4 (tr P) K := by
  rw [← hk,transpose4_mul,transpose4_mul,hs]
  change mul4 (mul4 (tr P) M) P = mul4 (tr P) (mul4 M P)
  exact mul4_assoc _ _ _
#print axioms recoverR
#print axioms symmetricN
