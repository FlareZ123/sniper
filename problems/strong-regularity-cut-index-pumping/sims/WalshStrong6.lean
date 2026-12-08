import Lean
open Lean.Grind

namespace WalshStrong6

/-- The finite type of length-n bit strings. -/
def Bits : Nat → Type
  | 0 => Unit
  | n+1 => Bool × Bits n

def zeroBits : (n : Nat) → Bits n
  | 0 => ()
  | n+1 => (false, zeroBits n)

def xorBits : (n : Nat) → Bits n → Bits n → Bits n
  | 0, _, _ => ()
  | n+1, a, b => (xor a.1 b.1, xorBits n a.2 b.2)

def chi : (n : Nat) → Bits n → Bits n → Int
  | 0, _, _ => 1
  | n+1, a, x => if a.1 && x.1 then -(chi n a.2 x.2) else chi n a.2 x.2

/-- Sum over every bit string, without any typeclass enumeration assumptions. -/
def sumBits : (n : Nat) → (Bits n → Int) → Int
  | 0, f => f ()
  | n+1, f => sumBits n (fun x => f (false,x)) + sumBits n (fun x => f (true,x))

theorem sum_add (n : Nat) (f g : Bits n → Int) :
    sumBits n (fun x => f x + g x) = sumBits n f + sumBits n g := by
  induction n with
  | zero => rfl
  | succ n ih => simp only [sumBits, ih]; omega

theorem sum_smul (n : Nat) (a : Int) (f : Bits n → Int) :
    sumBits n (fun x => a * f x) = a * sumBits n f := by
  induction n with
  | zero => rfl
  | succ n ih => simp only [sumBits, ih, Int.mul_add]

theorem sum_neg (n : Nat) (f : Bits n → Int) :
    sumBits n (fun x => -f x) = -sumBits n f := by
  induction n with
  | zero => rfl
  | succ n ih => simp only [sumBits, ih]; omega

theorem sum_const (n : Nat) (a : Int) :
    sumBits n (fun _ => a) = (2:Int)^n * a := by
  induction n with
  | zero => simp [sumBits]
  | succ n ih => simp only [sumBits, ih, Int.pow_succ]; grind

theorem chi_sign (n : Nat) (a x : Bits n) : chi n a x = 1 ∨ chi n a x = -1 := by
  induction n with
  | zero => simp [chi]
  | succ n ih =>
    cases a with | mk p a =>
      cases x with | mk q x =>
        cases p <;> cases q <;> simp [chi] <;> have h := ih a x <;> omega

theorem chi_mul (n : Nat) (a b x : Bits n) :
    chi n a x * chi n b x = chi n (xorBits n a b) x := by
  induction n with
  | zero => rfl
  | succ n ih =>
    cases a with | mk pa a =>
      cases b with | mk pb b =>
        cases x with | mk px x =>
          cases pa <;> cases pb <;> cases px <;>
            simp [chi, xorBits, Int.neg_mul, Int.mul_neg, ih]

theorem xor_zero_iff (n : Nat) (a b : Bits n) :
    xorBits n a b = zeroBits n ↔ a=b := by
  induction n with
  | zero => cases a; cases b; simp [xorBits, zeroBits]
  | succ n ih =>
    cases a with | mk pa a =>
      cases b with | mk pb b =>
        cases pa <;> cases pb
        · change ((false,xorBits n a b) = (false,zeroBits n)) ↔ ((false,a) = (false,b))
          simp [Prod.mk.injEq, ih]
        · change ((true,xorBits n a b) = (false,zeroBits n)) ↔ ((false,a) = (true,b))
          simp
        · change ((true,xorBits n a b) = (false,zeroBits n)) ↔ ((true,a) = (false,b))
          simp
        · change ((false,xorBits n a b) = (false,zeroBits n)) ↔ ((true,a) = (true,b))
          simp [Prod.mk.injEq, ih]

theorem sum_chi (n : Nat) (a : Bits n) :
    (a = zeroBits n → sumBits n (chi n a) = (2:Int)^n) ∧
    (a ≠ zeroBits n → sumBits n (chi n a) = 0) := by
  induction n with
  | zero =>
    cases a
    constructor
    · intro _; rfl
    · intro h; exact False.elim (h rfl)
  | succ n ih =>
    cases a with | mk p a =>
      cases p with
      | false =>
        have h := ih a
        constructor
        · intro hz
          have hz' : a = zeroBits n := by
            change (false,a) = (false,zeroBits n) at hz
            exact congrArg Prod.snd hz
          simp [sumBits, chi, h.1 hz', Int.pow_succ]; omega
        · intro hz
          have hn : a ≠ zeroBits n := by intro h'; apply hz; change (false,a) = (false,zeroBits n); rw [h']
          simp [sumBits, chi, h.2 hn]
      | true =>
        constructor
        · intro hz
          change (true,a) = (false,zeroBits n) at hz
          cases congrArg Prod.fst hz
        · intro _
          change sumBits n (chi n a) + sumBits n (fun x => -chi n a x) = 0
          rw [sum_neg]; omega

theorem orthogonality (n : Nat) (a b : Bits n) :
    (a=b → sumBits n (fun x => chi n a x * chi n b x) = (2:Int)^n) ∧
    (a≠b → sumBits n (fun x => chi n a x * chi n b x) = 0) := by
  simp only [chi_mul]
  constructor
  · intro h; exact (sum_chi n _).1 ((xor_zero_iff n a b).2 h)
  · intro h; exact (sum_chi n _).2 (fun z => h ((xor_zero_iff n a b).1 z))

def centered {I : Type} (n : Nat) (mask : I → Bits n)
    (i j : I) (x y : Bits n) : Int := chi n (mask j) x * chi n (mask i) y

theorem centered_symm {I : Type} (n : Nat) (mask : I → Bits n)
    (i j : I) (x y : Bits n) : centered n mask i j x y = centered n mask j i y x := by
  simp [centered, Int.mul_comm]

theorem centered_binary {I : Type} (n : Nat) (mask : I → Bits n)
    (i j : I) (x y : Bits n) : centered n mask i j x y = 1 ∨ centered n mask i j x y = -1 := by
  rcases chi_sign n (mask j) x with h|h <;> rcases chi_sign n (mask i) y with g|g <;> simp [centered,h,g]

theorem block_row_zero {I : Type} (n : Nat) (mask : I → Bits n)
    (i j : I) (x : Bits n) (h : mask i ≠ zeroBits n) :
    sumBits n (fun y => centered n mask i j x y)=0 := by
  simp [centered, sum_smul, (sum_chi n _).2 h]

theorem swap_action {I : Type} (n : Nat) (mask : I → Bits n)
    (inj : ∀ i j, mask i=mask j → i=j) (i j k : I) (x : Bits n) :
    (i=j → sumBits n (fun y => centered n mask i k x y * chi n (mask j) y) = (2:Int)^n * chi n (mask k) x) ∧
    (i≠j → sumBits n (fun y => centered n mask i k x y * chi n (mask j) y) = 0) := by
  have h : (fun y => centered n mask i k x y * chi n (mask j) y) =
      (fun y => chi n (mask k) x * (chi n (mask i) y * chi n (mask j) y)) := by
    funext y; simp [centered, Int.mul_assoc]
  rw [h, sum_smul]
  constructor
  · intro hij
    rw [(orthogonality n (mask i) (mask j)).1 (congrArg mask hij), Int.mul_comm]
  · intro hij
    rw [(orthogonality n (mask i) (mask j)).2 (fun h => hij (inj i j h)), Int.mul_zero]

/-- All positive-sign points of the local witness have centered kernel +1. -/
theorem witness_value {I : Type} (n : Nat) (mask : I → Bits n)
    (i j : I) (x y : Bits n) (hx : chi n (mask j) x = 1)
    (hy : chi n (mask i) y = 1) : centered n mask i j x y = 1 := by
  simp [centered,hx,hy]

def pos (n : Nat) (a x : Bits n) : Int := if chi n a x = 1 then 1 else 0

theorem twice_pos (n : Nat) (a x : Bits n) : 2*pos n a x=1+chi n a x := by
  rcases chi_sign n a x with h|h <;> simp [pos,h]

theorem witness_half (n : Nat) (a : Bits n) (hn : a ≠ zeroBits n) :
    2*sumBits n (pos n a)=(2:Int)^n := by
  rw [← sum_smul]
  have he : (fun x => 2 * pos n a x) = (fun x => 1 + chi n a x) := by
    funext x; exact twice_pos n a x
  rw [he, sum_add, sum_const, (sum_chi n a).2 hn]
  simp

/-- Kronecker delta on the same recursively enumerated finite set. -/
def deltaBits : (n : Nat) → Bits n → Bits n → Int
  | 0, _, _ => 1
  | n+1, x, y => if x.1 = y.1 then deltaBits n x.2 y.2 else 0

theorem sum_delta (n : Nat) (x : Bits n) (f : Bits n → Int) :
    sumBits n (fun y => deltaBits n x y * f y) = f x := by
  induction n with
  | zero => cases x; simp [sumBits,deltaBits]
  | succ n ih =>
    cases x with | mk p x =>
      cases p <;> simp [sumBits, deltaBits, ih, sum_const]

theorem sum_sub (n : Nat) (f g : Bits n → Int) :
    sumBits n (fun x => f x - g x) = sumBits n f - sumBits n g := by
  induction n with
  | zero => rfl
  | succ n ih => simp only [sumBits, ih]; omega

/-- Integer-scaled literal loop-free residual. Multiply the ordinary
    adjacency-minus-original-stepping entries by 2*q, q=2^n. -/
def loopResidual {I : Type} [DecidableEq I] (n : Nat) (mask : I → Bits n)
    (i j : I) (x y : Bits n) : Int :=
  (2:Int)^n * centered n mask i j x y -
    (if i=j then 2*(2:Int)^n * deltaBits n x y - 2 else 0)

theorem loop_row_zero {I : Type} [DecidableEq I] (n : Nat) (mask : I → Bits n)
    (i j : I) (x : Bits n) (h : mask i ≠ zeroBits n) :
    sumBits n (fun y => loopResidual n mask i j x y)=0 := by
  unfold loopResidual
  rw [sum_sub, sum_smul, block_row_zero n mask i j x h, Int.mul_zero]
  by_cases hij : i=j
  · simp only [hij, ite_true, sum_sub, sum_smul, sum_const]
    have hd := sum_delta n x (fun _ => 1)
    simp only [Int.mul_one] at hd
    rw [hd]; grind
  · simp [hij, sum_const]

theorem loop_swap_action {I : Type} [DecidableEq I] (n : Nat) (mask : I → Bits n)
    (inj : ∀ i j, mask i=mask j → i=j) (nz : ∀ i, mask i ≠ zeroBits n)
    (i j k : I) (x : Bits n) :
    sumBits n (fun y => loopResidual n mask i k x y * chi n (mask j) y) =
      (if i=j then (2:Int)^n * ((2:Int)^n * chi n (mask k) x) else 0) -
      (if i=k then 2*(2:Int)^n * chi n (mask j) x else 0) := by
  have he : (fun y => loopResidual n mask i k x y * chi n (mask j) y) =
      (fun y => (2:Int)^n * (centered n mask i k x y * chi n (mask j) y) -
        (if i=k then (2*(2:Int)^n) * (deltaBits n x y * chi n (mask j) y) - 2 * chi n (mask j) y else 0)) := by
    funext y; by_cases h : i=k <;> simp [loopResidual,h,Int.sub_mul,Int.mul_assoc]
  have hc : sumBits n (fun y => if i=k then (2*(2:Int)^n) * (deltaBits n x y * chi n (mask j) y) - 2 * chi n (mask j) y else 0) =
      (if i=k then 2*(2:Int)^n * chi n (mask j) x else 0) := by
    by_cases hik : i=k
    · simp [hik,sum_sub,sum_smul,sum_delta,(sum_chi n _).2 (nz j)]
    · simp [hik,sum_const]
  rw [he,sum_sub,sum_smul,hc]
  by_cases hij : i=j
  · rw [(swap_action n mask inj i j k x).1 hij, if_pos hij]
  · rw [(swap_action n mask inj i j k x).2 hij, Int.mul_zero, if_neg hij]

/-- Explicit encoding of nonzero labels by Walsh masks. -/
def bitsOfNat : (n : Nat) → Nat → Bits n
  | 0, _ => ()
  | n+1, a => (a%2 == 1, bitsOfNat n (a/2))

def bitsToNat : (n : Nat) → Bits n → Nat
  | 0, _ => 0
  | n+1, a => (if a.1 then 1 else 0) + 2*bitsToNat n a.2

theorem to_of (n a : Nat) (h : a<2^n) : bitsToNat n (bitsOfNat n a)=a := by
  induction n generalizing a with
  | zero => simp [bitsToNat] at *; omega
  | succ n ih =>
    have ha : a/2<2^n := by rw [Nat.pow_succ] at h; omega
    have hb := ih (a/2) ha
    simp only [bitsToNat,bitsOfNat,hb]
    by_cases hh : a%2=1 <;> simp [hh] <;> omega

theorem zero_encode (n : Nat) : bitsToNat n (zeroBits n)=0 := by
  induction n with
  | zero => rfl
  | succ n ih => simp [bitsToNat,zeroBits,ih]

def labelMask (n k : Nat) (i : Fin k) : Bits n := bitsOfNat n (i.val+1)

theorem labelMask_injective (n k : Nat) (h : k<2^n) (i j : Fin k)
    (hm : labelMask n k i = labelMask n k j) : i=j := by
  have hi : i.val+1<2^n := by have := i.isLt; omega
  have hj : j.val+1<2^n := by have := j.isLt; omega
  have he := congrArg (bitsToNat n) hm
  change bitsToNat n (bitsOfNat n (i.val+1)) = bitsToNat n (bitsOfNat n (j.val+1)) at he
  rw [to_of n _ hi,to_of n _ hj] at he
  apply Fin.ext; omega

theorem labelMask_nonzero (n k : Nat) (h : k<2^n) (i : Fin k) :
    labelMask n k i ≠ zeroBits n := by
  intro hm
  have hi : i.val+1<2^n := by have := i.isLt; omega
  have he := congrArg (bitsToNat n) hm
  change bitsToNat n (bitsOfNat n (i.val+1)) = bitsToNat n (zeroBits n) at he
  rw [to_of n _ hi,zero_encode n] at he
  omega

theorem small_power (k : Nat) : ∃ n : Nat, k<2^n ∧ 2^n≤2*(k+1) := by
  induction k with
  | zero => exact ⟨0,by decide,by decide⟩
  | succ k ih =>
    obtain ⟨n,hl,hu⟩ := ih
    by_cases h : k+1<2^n
    · exact ⟨n,h,by omega⟩
    · have he : 2^n=k+1 := by omega
      refine ⟨n+1,?_,?_⟩ <;> rw [Nat.pow_succ,he] <;> omega

#print axioms sum_const
#print axioms chi_sign
#print axioms chi_mul
#print axioms xor_zero_iff
#print axioms sum_chi
#print axioms orthogonality
#print axioms centered_symm
#print axioms centered_binary
#print axioms block_row_zero
#print axioms swap_action
#print axioms witness_value
#print axioms witness_half
#print axioms sum_delta
#print axioms loop_row_zero
#print axioms loop_swap_action
#print axioms to_of
#print axioms zero_encode
#print axioms labelMask_injective
#print axioms labelMask_nonzero
#print axioms small_power
end WalshStrong6
