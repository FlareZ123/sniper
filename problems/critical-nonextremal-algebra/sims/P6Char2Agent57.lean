import Std

namespace P6Char2
abbrev F := Fin 2
abbrev V (n : Nat) := Fin n → F

private theorem addAssoc : ∀ a b c : F, (a+b)+c=a+(b+c) := by decide
private theorem addComm : ∀ a b : F, a+b=b+a := by decide
private theorem leftDist : ∀ a b c : F, a*(b+c)=a*b+a*c := by decide
private theorem rightDist : ∀ a b c : F, (a+b)*c=a*c+b*c := by decide
private theorem rearrange : ∀ a b c d : F, (a+b)+(c+d)=(a+c)+(b+d) := by decide

def sumF : (n : Nat) → V n → F
  | 0, _ => 0
  | n+1, f => f 0 + sumF n (fun i => f i.succ)

@[simp] theorem sumF_zero (n : Nat) : sumF n (fun _ => 0) = 0 := by
  induction n with
  | zero => rfl
  | succ n ih => simp [sumF, ih]

theorem sumF_add (n : Nat) (f g : V n) :
    sumF n (fun i => f i + g i) = sumF n f + sumF n g := by
  induction n with
  | zero => rfl
  | succ n ih =>
    simp only [sumF, ih]
    exact rearrange _ _ _ _

theorem sumF_lmul (n : Nat) (a : F) (f : V n) :
    sumF n (fun i => a * f i) = a * sumF n f := by
  induction n with
  | zero => simp [sumF, Fin.mul_zero]
  | succ n ih => simp [sumF, ih, leftDist]

theorem sumF_rmul (n : Nat) (a : F) (f : V n) :
    sumF n (fun i => f i * a) = sumF n f * a := by
  induction n with
  | zero => simp [sumF, Fin.zero_mul]
  | succ n ih => simp [sumF, ih, rightDist]

theorem sumF_swap (n m : Nat) (f : Fin n → Fin m → F) :
    sumF n (fun i => sumF m (f i)) = sumF m (fun j => sumF n (fun i => f i j)) := by
  induction n with
  | zero => simp [sumF]
  | succ n ih =>
    change sumF m (f 0) + sumF n (fun i => sumF m (f i.succ)) = _
    rw [ih]
    symm
    exact sumF_add m _ _

def delta {n : Nat} (i j : Fin n) : F := if i=j then 1 else 0

theorem sumF_delta (n : Nat) (f : V n) (i : Fin n) :
    sumF n (fun j => delta i j * f j) = f i := by
  induction n with
  | zero => exact Fin.elim0 i
  | succ n ih =>
    refine Fin.cases ?_ (fun k => ?_) i
    · simp [sumF, delta, Ne.symm (Fin.succ_ne_zero _), Fin.one_mul, Fin.zero_mul, Fin.add_zero]
    · simp [sumF, delta, Fin.succ_ne_zero, Fin.succ_inj, Fin.zero_mul, Fin.zero_add]
      exact ih (fun j => f j.succ) k

def lin {m n : Nat} (M : Fin m → Fin n → F) (v : V n) : V m :=
  fun i => sumF n (fun j => M i j * v j)

def leftInverse {m n : Nat} (L : Fin n → Fin m → F) (M : Fin m → Fin n → F) : Prop :=
  ∀ i j, sumF m (fun k => L i k * M k j) = delta i j

theorem left_inverse_action {m n : Nat} (L : Fin n → Fin m → F) (M : Fin m → Fin n → F)
    (h : leftInverse L M) (v : V n) : lin L (lin M v) = v := by
  funext i
  change sumF m (fun k => L i k * sumF n (fun j => M k j * v j)) = v i
  calc
    _ = sumF m (fun k => sumF n (fun j => (L i k * M k j) * v j)) := by
      congr 1
      funext k
      rw [← sumF_lmul]
      congr 1
      funext j
      rw [Fin.mul_assoc]
    _ = sumF n (fun j => sumF m (fun k => (L i k * M k j) * v j)) := sumF_swap _ _ _
    _ = sumF n (fun j => delta i j * v j) := by
      congr 1
      funext j
      rw [sumF_rmul, h]
    _ = v i := sumF_delta _ _ _

theorem injection_of_leftInverse {m n : Nat} (L : Fin n → Fin m → F) (M : Fin m → Fin n → F)
    (h : leftInverse L M) : Function.Injective (lin M) := by
  intro v w e
  have e' := congrArg (lin L) e
  simpa only [left_inverse_action L M h] using e'


-- T = F2[X,Y,Z]/(X^4,Y^4,Z^4). Coefficient a,b,c has bit 16a+4b+c.
-- Shift/mask is multiplication by a generator, XOR is addition.
def mono (a b c : Nat) : Nat := if a<4 && b<4 && c<4 then 1 <<< (16*a+4*b+c) else 0

def shiftX (v : Nat) : Nat := (v &&& 281474976710655) <<< 16
def shiftY (v : Nat) : Nat := (v &&& 1152657617789587455) <<< 4
def shiftZ (v : Nat) : Nat := (v &&& 8608480567731124087) <<< 1

def mulLinear (v mask : Nat) : Nat :=
  (if mask.testBit 0 then shiftX v else 0) ^^^
  (if mask.testBit 1 then shiftY v else 0) ^^^
  (if mask.testBit 2 then shiftZ v else 0)

-- All three shifts match the actual truncated monomial multiplication.
theorem shift_correct : ∀ a b c : Fin 4,
    shiftX (mono a b c) = mono (a.val+1) b c ∧
    shiftY (mono a b c) = mono a (b.val+1) c ∧
    shiftZ (mono a b c) = mono a b (c.val+1) := by decide

theorem shiftX_linear (v w : Nat) : shiftX (v ^^^ w) = shiftX v ^^^ shiftX w := by
  simp [shiftX, Nat.and_xor_distrib_right, Nat.shiftLeft_xor_distrib]
theorem shiftY_linear (v w : Nat) : shiftY (v ^^^ w) = shiftY v ^^^ shiftY w := by
  simp [shiftY, Nat.and_xor_distrib_right, Nat.shiftLeft_xor_distrib]
theorem shiftZ_linear (v w : Nat) : shiftZ (v ^^^ w) = shiftZ v ^^^ shiftZ w := by
  simp [shiftZ, Nat.and_xor_distrib_right, Nat.shiftLeft_xor_distrib]

def iterMul (v mask : Nat) : Nat → Nat
  | 0 => v
  | e+1 => iterMul (mulLinear v mask) mask e

def eval (v : Nat) : List Nat → List Nat → Nat
  | m::ms,e::es => eval (iterMul v m e) ms es
  | _,_ => v

def fB : Nat := mono 0 1 1
def fA : Nat := mono 0 0 2 ^^^ mono 1 1 0

def allExp : Nat → List (List Nat)
  | 0 => [[]]
  | k+1 => [1,2,3].flatMap (fun e => (allExp k).map (fun es => e::es))

def fullColumns (k : Nat) : List (List Nat) := (allExp k).filter (fun es => es.sum≤7)
def columns (k : Nat) : List (List Nat) :=
  if k=4 then (fullColumns k).filter (· != [2,2,2,1]) else fullColumns k

structure Cert where
  rows : Array (List Nat × Nat)
  matrixBits : Array Nat
  inverseBits : Array Nat

def bitF (v i : Nat) : F := if v.testBit i then 1 else 0

def actualMatrix (f k n : Nat) (cert : Cert) : Fin n → Fin n → F := fun i j =>
  let (masks,coord) := cert.rows.getD i.val ([],0)
  bitF (eval f masks ((columns k).getD j.val [])) coord

def literalMatrix (n : Nat) (cert : Cert) : Fin n → Fin n → F := fun i j =>
  bitF (cert.matrixBits.getD i.val 0) j.val

def inverseMatrix (n : Nat) (cert : Cert) : Fin n → Fin n → F := fun i j =>
  bitF (cert.inverseBits.getD i.val 0) j.val

def certShape (k n : Nat) (c : Cert) : Prop :=
  (columns k).length=n ∧ c.rows.size=n ∧ c.matrixBits.size=n ∧ c.inverseBits.size=n ∧
  ∀ i : Fin n, let (ms,coord) := c.rows.getD i.val ([],0)
      ms.length=k ∧ coord<64 ∧ ∀ m ∈ ms, m<8

set_option maxHeartbeats 0
set_option maxRecDepth 10000

def certB1 : Cert :=
  ⟨#[
    ([7], 6),
    ([7], 7),
    ([7], 11)],
   #[1, 2, 4],
   #[1, 2, 4]⟩

theorem certB1_shape : certShape 1 3 certB1 := by unfold certShape; decide

theorem certB1_correct : ∀ i j : Fin 3, actualMatrix fB 1 3 certB1 i j = literalMatrix 3 certB1 i j := by decide

theorem certB1_inverse : leftInverse (inverseMatrix 3 certB1) (literalMatrix 3 certB1) := by unfold leftInverse; decide

theorem certB1_injective : Function.Injective (lin (actualMatrix fB 1 3 certB1)) := by
  have he : actualMatrix fB 1 3 certB1 = literalMatrix 3 certB1 := funext (fun i => funext (fun j => certB1_correct i j))
  rw [he]
  exact injection_of_leftInverse (inverseMatrix 3 certB1) _ certB1_inverse

#print axioms certB1_injective

def certB2 : Cert :=
  ⟨#[
    ([3, 3], 13),
    ([3, 3], 29),
    ([4, 5], 23),
    ([4, 5], 39),
    ([4, 5], 54),
    ([4, 5], 55),
    ([1, 4], 54),
    ([1, 4], 55),
    ([6, 3], 47)],
   #[1, 10, 8, 20, 4, 32, 64, 128, 256],
   #[1, 6, 16, 4, 24, 32, 64, 128, 256]⟩

theorem certB2_shape : certShape 2 9 certB2 := by unfold certShape; decide

theorem certB2_correct : ∀ i j : Fin 9, actualMatrix fB 2 9 certB2 i j = literalMatrix 9 certB2 i j := by decide

theorem certB2_inverse : leftInverse (inverseMatrix 9 certB2) (literalMatrix 9 certB2) := by unfold leftInverse; decide

theorem certB2_injective : Function.Injective (lin (actualMatrix fB 2 9 certB2)) := by
  have he : actualMatrix fB 2 9 certB2 = literalMatrix 9 certB2 := funext (fun i => funext (fun j => certB2_correct i j))
  rw [he]
  exact injection_of_leftInverse (inverseMatrix 9 certB2) _ certB2_inverse

#print axioms certB2_injective

def certB3 : Cert :=
  ⟨#[
    ([2, 3, 1], 29),
    ([2, 3, 1], 45),
    ([2, 3, 1], 57),
    ([2, 3, 1], 61),
    ([3, 4, 1], 27),
    ([3, 4, 1], 31),
    ([3, 4, 1], 43),
    ([3, 4, 1], 46),
    ([3, 4, 1], 47),
    ([3, 4, 1], 58),
    ([3, 4, 1], 59),
    ([3, 4, 1], 62),
    ([3, 4, 1], 63),
    ([2, 1, 6], 59),
    ([2, 1, 6], 62),
    ([2, 1, 6], 63),
    ([5, 5, 4], 55),
    ([1, 7, 4], 47),
    ([1, 7, 4], 59),
    ([1, 7, 4], 63),
    ([7, 4, 6], 63),
    ([2, 3, 7], 63),
    ([2, 5, 4], 63)],
   #[1, 514, 10, 5188, 8, 4096, 16, 132096, 1056768, 131076, 1048608, 264192, 2113536, 128, 32768, 65792, 1040, 41088, 262272, 6356992, 2621440, 81920, 65536],
   #[1, 20, 66240, 16, 64, 156928, 680, 8192, 4227072, 22, 65600, 272384, 32, 155648, 6291456, 16384, 4194304, 65728, 270336, 7344128, 155904, 6295552, 2625536]⟩

theorem certB3_shape : certShape 3 23 certB3 := by unfold certShape; decide

theorem certB3_correct : ∀ i j : Fin 23, actualMatrix fB 3 23 certB3 i j = literalMatrix 23 certB3 i j := by decide

theorem certB3_inverse : leftInverse (inverseMatrix 23 certB3) (literalMatrix 23 certB3) := by unfold leftInverse; decide

theorem certB3_injective : Function.Injective (lin (actualMatrix fB 3 23 certB3)) := by
  have he : actualMatrix fB 3 23 certB3 = literalMatrix 23 certB3 := funext (fun i => funext (fun j => certB3_correct i j))
  rw [he]
  exact injection_of_leftInverse (inverseMatrix 23 certB3) _ certB3_inverse

#print axioms certB3_injective

def certB4 : Cert :=
  ⟨#[
    ([6, 7, 4, 6], 15),
    ([6, 7, 4, 6], 31),
    ([6, 7, 4, 6], 46),
    ([6, 7, 4, 6], 47),
    ([6, 7, 4, 6], 62),
    ([6, 7, 4, 6], 63),
    ([6, 2, 2, 5], 31),
    ([6, 2, 2, 5], 46),
    ([6, 2, 2, 5], 47),
    ([6, 2, 2, 5], 62),
    ([6, 2, 2, 5], 63),
    ([3, 7, 6, 2], 47),
    ([3, 7, 6, 2], 59),
    ([3, 7, 6, 2], 62),
    ([3, 7, 6, 2], 63),
    ([1, 6, 7, 5], 47),
    ([1, 6, 7, 5], 62),
    ([1, 6, 7, 5], 63),
    ([6, 7, 3, 5], 59),
    ([6, 7, 3, 5], 63),
    ([7, 5, 4, 2], 63),
    ([4, 5, 5, 3], 63),
    ([4, 3, 5, 2], 63),
    ([6, 3, 3, 2], 63),
    ([6, 3, 7, 2], 63),
    ([4, 5, 1, 7], 63),
    ([4, 3, 4, 6], 63),
    ([2, 4, 1, 7], 63),
    ([4, 3, 2, 1], 63),
    ([1, 1, 3, 7], 63)],
   #[1, 131082, 256, 8407552, 16384, 33652736, 131072, 2, 262148, 4, 524288, 76810320, 68175872, 67387904, 710979584, 9716292, 68176404, 994652320, 76564500, 424256672, 270602240, 19399712, 56656000, 824180736, 824287360, 19432576, 32768, 21505024, 36175872, 2626720],
   #[1, 128, 512, 194, 370968, 607273984, 264464, 571622400, 4, 310040, 692601856, 327704, 736100384, 387579904, 16, 67108864, 814236672, 64, 768, 1024, 100352, 612909088, 528483360, 113432, 701645856, 881345568, 301064, 89145344, 1072694272, 841613312]⟩

theorem certB4_shape : certShape 4 30 certB4 := by unfold certShape; decide

theorem certB4_correct : ∀ i j : Fin 30, actualMatrix fB 4 30 certB4 i j = literalMatrix 30 certB4 i j := by decide

theorem certB4_inverse : leftInverse (inverseMatrix 30 certB4) (literalMatrix 30 certB4) := by unfold leftInverse; decide

theorem certB4_injective : Function.Injective (lin (actualMatrix fB 4 30 certB4)) := by
  have he : actualMatrix fB 4 30 certB4 = literalMatrix 30 certB4 := funext (fun i => funext (fun j => certB4_correct i j))
  rw [he]
  exact injection_of_leftInverse (inverseMatrix 30 certB4) _ certB4_inverse

#print axioms certB4_injective

def certB5 : Cert :=
  ⟨#[
    ([5, 2, 4, 3, 1], 31),
    ([5, 2, 4, 3, 1], 47),
    ([5, 2, 4, 3, 1], 59),
    ([5, 2, 4, 3, 1], 62),
    ([5, 2, 4, 3, 1], 63),
    ([6, 2, 6, 2, 5], 47),
    ([6, 2, 6, 2, 5], 63),
    ([3, 2, 4, 6, 7], 59),
    ([3, 2, 4, 6, 7], 63),
    ([3, 4, 4, 1, 7], 63),
    ([5, 5, 2, 5, 1], 63),
    ([7, 3, 3, 1, 2], 63),
    ([1, 2, 6, 2, 7], 63),
    ([5, 7, 5, 5, 6], 63),
    ([2, 1, 7, 4, 2], 63),
    ([2, 1, 4, 7, 4], 63),
    ([7, 6, 5, 2, 1], 63),
    ([6, 6, 1, 1, 2], 63),
    ([7, 5, 7, 2, 1], 63),
    ([7, 3, 4, 6, 1], 63),
    ([6, 1, 4, 1, 3], 63)],
   #[1, 1090, 74, 33794, 1325220, 2, 4, 32770, 1837188, 131120, 128, 1900544, 1310852, 2052, 21248, 671776, 1276800, 405648, 65680, 1407280, 1321236],
   #[1, 32, 64, 142, 272640, 1820416, 170, 1024, 563728, 733264, 136, 8256, 487424, 1869648, 301632, 160, 11520, 2092032, 144976, 12608, 139792]⟩

theorem certB5_shape : certShape 5 21 certB5 := by unfold certShape; decide

theorem certB5_correct : ∀ i j : Fin 21, actualMatrix fB 5 21 certB5 i j = literalMatrix 21 certB5 i j := by decide

theorem certB5_inverse : leftInverse (inverseMatrix 21 certB5) (literalMatrix 21 certB5) := by unfold leftInverse; decide

theorem certB5_injective : Function.Injective (lin (actualMatrix fB 5 21 certB5)) := by
  have he : actualMatrix fB 5 21 certB5 = literalMatrix 21 certB5 := funext (fun i => funext (fun j => certB5_correct i j))
  rw [he]
  exact injection_of_leftInverse (inverseMatrix 21 certB5) _ certB5_inverse

#print axioms certB5_injective

def certB6 : Cert :=
  ⟨#[
    ([6, 5, 3, 4, 2, 1], 59),
    ([6, 5, 3, 4, 2, 1], 63),
    ([1, 5, 2, 5, 1, 3], 63),
    ([2, 3, 1, 3, 4, 4], 63),
    ([1, 4, 2, 7, 3, 6], 63),
    ([7, 7, 6, 5, 4, 7], 63),
    ([7, 6, 3, 1, 3, 2], 63)],
   #[1, 60, 124, 104, 120, 12, 118],
   #[1, 112, 20, 52, 24, 58, 6]⟩

theorem certB6_shape : certShape 6 7 certB6 := by unfold certShape; decide

theorem certB6_correct : ∀ i j : Fin 7, actualMatrix fB 6 7 certB6 i j = literalMatrix 7 certB6 i j := by decide

theorem certB6_inverse : leftInverse (inverseMatrix 7 certB6) (literalMatrix 7 certB6) := by unfold leftInverse; decide

theorem certB6_injective : Function.Injective (lin (actualMatrix fB 6 7 certB6)) := by
  have he : actualMatrix fB 6 7 certB6 = literalMatrix 7 certB6 := funext (fun i => funext (fun j => certB6_correct i j))
  rw [he]
  exact injection_of_leftInverse (inverseMatrix 7 certB6) _ certB6_inverse

#print axioms certB6_injective

def certB7 : Cert :=
  ⟨#[
    ([2, 5, 1, 2, 4, 5, 4], 63)],
   #[1],
   #[1]⟩

theorem certB7_shape : certShape 7 1 certB7 := by unfold certShape; decide

theorem certB7_correct : ∀ i j : Fin 1, actualMatrix fB 7 1 certB7 i j = literalMatrix 1 certB7 i j := by decide

theorem certB7_inverse : leftInverse (inverseMatrix 1 certB7) (literalMatrix 1 certB7) := by unfold leftInverse; decide

theorem certB7_injective : Function.Injective (lin (actualMatrix fB 7 1 certB7)) := by
  have he : actualMatrix fB 7 1 certB7 = literalMatrix 1 certB7 := funext (fun i => funext (fun j => certB7_correct i j))
  rw [he]
  exact injection_of_leftInverse (inverseMatrix 1 certB7) _ certB7_inverse

#print axioms certB7_injective

def certA1 : Cert :=
  ⟨#[
    ([7], 3),
    ([7], 10),
    ([7], 11)],
   #[1, 2, 4],
   #[1, 2, 4]⟩

theorem certA1_shape : certShape 1 3 certA1 := by unfold certShape; decide

theorem certA1_correct : ∀ i j : Fin 3, actualMatrix fA 1 3 certA1 i j = literalMatrix 3 certA1 i j := by decide

theorem certA1_inverse : leftInverse (inverseMatrix 3 certA1) (literalMatrix 3 certA1) := by unfold leftInverse; decide

theorem certA1_injective : Function.Injective (lin (actualMatrix fA 1 3 certA1)) := by
  have he : actualMatrix fA 1 3 certA1 = literalMatrix 3 certA1 := funext (fun i => funext (fun j => certA1_correct i j))
  rw [he]
  exact injection_of_leftInverse (inverseMatrix 3 certA1) _ certA1_inverse

#print axioms certA1_injective

def certA2 : Cert :=
  ⟨#[
    ([3, 3], 10),
    ([3, 3], 14),
    ([4, 5], 35),
    ([4, 5], 39),
    ([4, 5], 51),
    ([4, 5], 54),
    ([4, 5], 55),
    ([1, 4], 55),
    ([7, 4], 47)],
   #[1, 10, 2, 68, 4, 20, 160, 32, 256],
   #[1, 4, 16, 6, 48, 128, 24, 192, 256]⟩

theorem certA2_shape : certShape 2 9 certA2 := by unfold certShape; decide

theorem certA2_correct : ∀ i j : Fin 9, actualMatrix fA 2 9 certA2 i j = literalMatrix 9 certA2 i j := by decide

theorem certA2_inverse : leftInverse (inverseMatrix 9 certA2) (literalMatrix 9 certA2) := by unfold leftInverse; decide

theorem certA2_injective : Function.Injective (lin (actualMatrix fA 2 9 certA2)) := by
  have he : actualMatrix fA 2 9 certA2 = literalMatrix 9 certA2 := funext (fun i => funext (fun j => certA2_correct i j))
  rw [he]
  exact injection_of_leftInverse (inverseMatrix 9 certA2) _ certA2_inverse

#print axioms certA2_injective

def certA3 : Cert :=
  ⟨#[
    ([2, 3, 1], 26),
    ([2, 3, 1], 30),
    ([2, 3, 1], 42),
    ([2, 3, 1], 46),
    ([2, 3, 1], 58),
    ([2, 3, 1], 62),
    ([3, 4, 1], 27),
    ([3, 4, 1], 31),
    ([3, 4, 1], 43),
    ([3, 4, 1], 46),
    ([3, 4, 1], 47),
    ([3, 4, 1], 55),
    ([3, 4, 1], 59),
    ([3, 4, 1], 62),
    ([3, 4, 1], 63),
    ([2, 1, 6], 47),
    ([2, 1, 6], 59),
    ([2, 1, 6], 63),
    ([1, 7, 4], 59),
    ([1, 7, 4], 63),
    ([7, 4, 6], 63),
    ([2, 3, 7], 63),
    ([2, 5, 4], 63)],
   #[1, 520, 514, 132176, 5188, 1345696, 512, 131072, 132160, 4096, 294912, 131140, 264320, 1056768, 4784128, 1050656, 32800, 4210944, 1050624, 4276480, 6897664, 4735232, 4276224],
   #[1, 68, 912, 66, 264, 294912, 2832, 33824, 4718592, 64, 2704, 331808, 512, 77856, 6438912, 360448, 655360, 128, 361472, 2228224, 69664, 7471104, 2637824]⟩

theorem certA3_shape : certShape 3 23 certA3 := by unfold certShape; decide

theorem certA3_correct : ∀ i j : Fin 23, actualMatrix fA 3 23 certA3 i j = literalMatrix 23 certA3 i j := by decide

theorem certA3_inverse : leftInverse (inverseMatrix 23 certA3) (literalMatrix 23 certA3) := by unfold leftInverse; decide

theorem certA3_injective : Function.Injective (lin (actualMatrix fA 3 23 certA3)) := by
  have he : actualMatrix fA 3 23 certA3 = literalMatrix 23 certA3 := funext (fun i => funext (fun j => certA3_correct i j))
  rw [he]
  exact injection_of_leftInverse (inverseMatrix 23 certA3) _ certA3_inverse

#print axioms certA3_injective

def certA4 : Cert :=
  ⟨#[
    ([6, 7, 4, 6], 15),
    ([6, 7, 4, 6], 31),
    ([6, 7, 4, 6], 43),
    ([6, 7, 4, 6], 47),
    ([6, 7, 4, 6], 55),
    ([6, 7, 4, 6], 59),
    ([6, 7, 4, 6], 62),
    ([6, 7, 4, 6], 63),
    ([6, 2, 2, 5], 43),
    ([6, 2, 2, 5], 47),
    ([6, 2, 2, 5], 59),
    ([6, 2, 2, 5], 62),
    ([6, 2, 2, 5], 63),
    ([3, 3, 2, 2], 62),
    ([3, 7, 6, 2], 47),
    ([3, 7, 6, 2], 59),
    ([3, 7, 6, 2], 62),
    ([3, 7, 6, 2], 63),
    ([1, 6, 7, 5], 63),
    ([6, 7, 3, 5], 63),
    ([7, 5, 4, 2], 63),
    ([4, 5, 5, 3], 63),
    ([4, 3, 5, 2], 63),
    ([6, 3, 3, 2], 63),
    ([5, 7, 4, 2], 63),
    ([6, 3, 7, 2], 63),
    ([4, 5, 1, 7], 63),
    ([4, 3, 4, 6], 63),
    ([2, 2, 3, 7], 63),
    ([5, 2, 2, 3], 63)],
   #[1, 131082, 131330, 9454160, 256, 8389120, 8407552, 33665024, 2, 67109392, 4, 262144, 134743072, 1313280, 68157460, 76808768, 75498064, 694682752, 862561408, 536876032, 975811712, 153092096, 457225248, 134218784, 979997824, 687969312, 136351744, 50402304, 4727840, 939525152],
   #[1, 256, 1024, 22, 76392, 537788544, 124488, 1006895104, 16, 58472, 832442496, 28160, 937693312, 173670528, 28256, 510529664, 13762560, 276, 2048, 8392704, 41576, 1016729600, 189399168, 58440, 766115840, 587333632, 117760, 286265344, 653393920, 108134400]⟩

theorem certA4_shape : certShape 4 30 certA4 := by unfold certShape; decide

theorem certA4_correct : ∀ i j : Fin 30, actualMatrix fA 4 30 certA4 i j = literalMatrix 30 certA4 i j := by decide

theorem certA4_inverse : leftInverse (inverseMatrix 30 certA4) (literalMatrix 30 certA4) := by unfold leftInverse; decide

theorem certA4_injective : Function.Injective (lin (actualMatrix fA 4 30 certA4)) := by
  have he : actualMatrix fA 4 30 certA4 = literalMatrix 30 certA4 := funext (fun i => funext (fun j => certA4_correct i j))
  rw [he]
  exact injection_of_leftInverse (inverseMatrix 30 certA4) _ certA4_inverse

#print axioms certA4_injective

def certA5 : Cert :=
  ⟨#[
    ([5, 2, 4, 3, 1], 43),
    ([5, 2, 4, 3, 1], 47),
    ([5, 2, 4, 3, 1], 59),
    ([5, 2, 4, 3, 1], 63),
    ([6, 2, 6, 2, 5], 47),
    ([6, 2, 6, 2, 5], 62),
    ([6, 2, 6, 2, 5], 63),
    ([3, 2, 4, 6, 7], 47),
    ([3, 2, 4, 6, 7], 63),
    ([3, 4, 4, 1, 7], 63),
    ([5, 5, 2, 5, 1], 63),
    ([7, 3, 3, 1, 2], 63),
    ([1, 2, 6, 2, 7], 63),
    ([5, 7, 5, 5, 6], 63),
    ([2, 1, 7, 4, 2], 63),
    ([2, 1, 4, 7, 4], 63),
    ([6, 6, 1, 1, 2], 63),
    ([7, 5, 7, 2, 1], 63),
    ([7, 3, 4, 6, 1], 63),
    ([1, 5, 3, 2, 6], 63),
    ([6, 6, 3, 2, 6], 63)],
   #[1, 33864, 1090, 1272496, 32832, 2, 65668, 32840, 1129120, 1972612, 640, 6564, 985620, 18432, 817312, 862208, 473088, 745908, 1466644, 1860020, 256],
   #[1, 32, 341504, 144, 1576968, 2022144, 166, 1108032, 1048576, 1109056, 130, 1621504, 242496, 943624, 1613312, 182, 1433088, 212032, 166152, 69376, 1993544]⟩

theorem certA5_shape : certShape 5 21 certA5 := by unfold certShape; decide

theorem certA5_correct : ∀ i j : Fin 21, actualMatrix fA 5 21 certA5 i j = literalMatrix 21 certA5 i j := by decide

theorem certA5_inverse : leftInverse (inverseMatrix 21 certA5) (literalMatrix 21 certA5) := by unfold leftInverse; decide

theorem certA5_injective : Function.Injective (lin (actualMatrix fA 5 21 certA5)) := by
  have he : actualMatrix fA 5 21 certA5 = literalMatrix 21 certA5 := funext (fun i => funext (fun j => certA5_correct i j))
  rw [he]
  exact injection_of_leftInverse (inverseMatrix 21 certA5) _ certA5_inverse

#print axioms certA5_injective

def certA6 : Cert :=
  ⟨#[
    ([1, 5, 2, 5, 1, 3], 62),
    ([1, 5, 2, 5, 1, 3], 63),
    ([7, 3, 2, 2, 1, 1], 63),
    ([1, 4, 2, 7, 3, 6], 63),
    ([6, 5, 4, 4, 2, 2], 63),
    ([2, 6, 7, 3, 6, 4], 63),
    ([2, 5, 7, 6, 1, 1], 63)],
   #[1, 40, 30, 102, 32, 100, 14],
   #[1, 40, 122, 18, 68, 16, 74]⟩

theorem certA6_shape : certShape 6 7 certA6 := by unfold certShape; decide

theorem certA6_correct : ∀ i j : Fin 7, actualMatrix fA 6 7 certA6 i j = literalMatrix 7 certA6 i j := by decide

theorem certA6_inverse : leftInverse (inverseMatrix 7 certA6) (literalMatrix 7 certA6) := by unfold leftInverse; decide

theorem certA6_injective : Function.Injective (lin (actualMatrix fA 6 7 certA6)) := by
  have he : actualMatrix fA 6 7 certA6 = literalMatrix 7 certA6 := funext (fun i => funext (fun j => certA6_correct i j))
  rw [he]
  exact injection_of_leftInverse (inverseMatrix 7 certA6) _ certA6_inverse

#print axioms certA6_injective

def certA7 : Cert :=
  ⟨#[
    ([2, 5, 2, 3, 7, 1, 4], 63)],
   #[1],
   #[1]⟩

theorem certA7_shape : certShape 7 1 certA7 := by unfold certShape; decide

theorem certA7_correct : ∀ i j : Fin 1, actualMatrix fA 7 1 certA7 i j = literalMatrix 1 certA7 i j := by decide

theorem certA7_inverse : leftInverse (inverseMatrix 1 certA7) (literalMatrix 1 certA7) := by unfold leftInverse; decide

theorem certA7_injective : Function.Injective (lin (actualMatrix fA 7 1 certA7)) := by
  have he : actualMatrix fA 7 1 certA7 = literalMatrix 1 certA7 := funext (fun i => funext (fun j => certA7_correct i j))
  rw [he]
  exact injection_of_leftInverse (inverseMatrix 1 certA7) _ certA7_inverse

#print axioms certA7_injective

-- The sole excluded full-support monomial at k=4 is expressible via this
-- common characteristic-two relation on 3-dimensional linear inputs.
def commonRelation (a b c d : Nat) : Nat :=
  let ms := [a,b,c,d]
  eval 1 ms [1,2,2,2] ^^^ eval 1 ms [2,1,2,2] ^^^
  eval 1 ms [2,2,1,2] ^^^ eval 1 ms [2,2,2,1]

theorem commonRelation_zero : ∀ a b c d : Fin 8,
    commonRelation a b c d = 0 := by decide

theorem fullColumnCounts : (List.range 7 |>.map (fun k => (fullColumns (k+1)).length)) = [3,9,23,31,21,7,1] := by decide

#print axioms shift_correct
#print axioms commonRelation_zero
#print axioms fullColumnCounts
end P6Char2
