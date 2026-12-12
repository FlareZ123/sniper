import Std

namespace PoolParity60

def xorFold {n : Nat} : List (BitVec n) → BitVec n
  | [] => 0
  | g::gs => g ^^^ xorFold gs

def retained {n : Nat} : List (BitVec n) → List Bool → List (BitVec n)
  | g::gs,b::bs => if b then g::retained gs bs else retained gs bs
  | _,_ => []

def parity : List Bool → Bool
  | [] => false
  | b::bs => b ^^ parity bs

def pool {n : Nat} (gs : List (BitVec n)) (bs : List Bool) : BitVec n × Bool :=
  (xorFold (retained gs bs),parity bs)

def add {n : Nat} (x y : BitVec n × Bool) : BitVec n × Bool :=
  (x.1 ^^^ y.1,x.2 ^^ y.2)

theorem retain_length_parity {n : Nat} (gs : List (BitVec n)) (bs : List Bool)
    (h : gs.length=bs.length) :
  parity bs = decide ((retained gs bs).length % 2 = 1) := by
  induction gs generalizing bs with
  | nil =>
    cases bs with
    | nil => rfl
    | cons b bs => simp at h
  | cons g gs ih =>
    cases bs with
    | nil => simp at h
    | cons b bs =>
      have ht : gs.length=bs.length := by simpa using h
      have hp := ih bs ht
      cases b with
      | false => simpa [retained,parity] using hp
      | true =>
        simp only [retained,parity,ite_true,List.length_cons]
        rw [hp]
        by_cases e : (retained gs bs).length % 2 = 1 <;> simp [e] <;> omega

private theorem xor_swap_mid {n : Nat} (a b c : BitVec n) :
  a ^^^ (b ^^^ c) = b ^^^ (a ^^^ c) := by
  rw [← BitVec.xor_assoc, BitVec.xor_comm a b, BitVec.xor_assoc]

private theorem xor_cancel_pair {n : Nat} (a b c : BitVec n) :
  b ^^^ c = a ^^^ (b ^^^ (a ^^^ c)) := by
  rw [xor_swap_mid b a c, ← BitVec.xor_assoc a a (b ^^^ c), BitVec.xor_self, BitVec.zero_xor]

theorem pool_linear {n : Nat} (gs : List (BitVec n)) (xs ys : List Bool)
    (hx : gs.length=xs.length) (hy : gs.length=ys.length) :
  pool gs (List.zipWith Bool.xor xs ys) = add (pool gs xs) (pool gs ys) := by
  induction gs generalizing xs ys with
  | nil =>
    cases xs with
    | cons x xs => simp at hx
    | nil =>
      cases ys with
      | cons y ys => simp at hy
      | nil => simp [pool,retained,xorFold,parity,add]
  | cons g gs ih =>
    cases xs with
    | nil => simp at hx
    | cons x xs =>
      cases ys with
      | nil => simp at hy
      | cons y ys =>
        have hxt : gs.length=xs.length := by simpa using hx
        have hyt : gs.length=ys.length := by simpa using hy
        have ht := ih xs ys hxt hyt
        have ht1 := congrArg Prod.fst ht
        have ht2 := congrArg Prod.snd ht
        simp only [pool,add] at ht1 ht2
        cases x <;> cases y <;>
          simp [pool,add,retained,xorFold,parity,List.zipWith,ht1,ht2,
            BitVec.xor_assoc, Bool.xor_comm]
        · exact xor_swap_mid _ _ _
        · exact xor_cancel_pair _ _ _

theorem same_target_kernel {n : Nat} (gs : List (BitVec n)) (xs ys : List Bool)
    (hx : gs.length=xs.length) (hy : gs.length=ys.length)
    (h : pool gs xs = pool gs ys) :
  pool gs (List.zipWith Bool.xor xs ys) = (0,false) := by
  rw [pool_linear gs xs ys hx hy,h]
  simp [add]

/-- The arithmetic surplus after adjoining the one count-parity row, including
    the linear-rank loss from an arbitrary number of residual constraints. -/
theorem affine_surplus (k d r : Nat) (hr : r ≤ d) (hk : 2*d ≤ k) :
    2*(k-r)-k ≥ k-2*d := by omega

theorem positive_surplus (k d r h : Nat) (hr : r ≤ d) (hk : 2*d+h ≤ k) :
    2*(k-r)-k ≥ h := by omega

#print axioms retain_length_parity
#print axioms pool_linear
#print axioms same_target_kernel
#print axioms affine_surplus
#print axioms positive_surplus

end PoolParity60
