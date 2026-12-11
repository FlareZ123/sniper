import Std
namespace Chung111

/-- The arithmetic implication needed by every covering row. -/
theorem commonDivisor (p C n k : Nat) (hp : 1 < p)
    (hc : Nat.Coprime p C) (hn : (n % p) = 0) (hk : (C*k) % p = 0) :
    ¬ Nat.Coprime n k := by
  have hpn : p ∣ n := Nat.dvd_of_mod_eq_zero hn
  have hpk : p ∣ k := hc.dvd_of_dvd_mul_left (Nat.dvd_of_mod_eq_zero hk)
  exact Nat.not_coprime_of_dvd_of_dvd hp hpn hpk

/-- Exponents can be reduced modulo any certified period. -/
theorem periodic (p d a : Nat) (h : Nat.powMod 2 d p = 1) :
    (2^a) % p = Nat.powMod 2 (a % d) p := by
  rw [Nat.powMod_def] at h ⊢
  have split : a = a % d + d * (a / d) := (Nat.mod_add_div a d).symm
  conv => lhs; rw [split]
  rw [Nat.pow_add, Nat.pow_mul, Nat.mul_mod, Nat.pow_mod (2 ^ d), h, Nat.one_pow, Nat.mul_mod_mod, Nat.mul_one, Nat.mod_mod]

/-- Any zero-digit run that has already borrowed must keep borrowing. -/
def nextBorrow (top bottom incoming : Bool) : Bool :=
  (!top && (bottom || incoming)) || (bottom && incoming)

def scan : List (Bool × Bool) → Bool → Nat × Bool
| [], b => (0,b)
| (x,y)::rest, b =>
  let t := nextBorrow x y b
  let (s,f) := scan rest t
  (s + t.toNat, f)

theorem zeroIncoming (b : Bool) : nextBorrow false b true = true := by cases b <;> decide

theorem zeroRun (ys : List Bool) :
    scan (ys.map fun y => (false,y)) true = (ys.length, true) := by
  induction ys with
  | nil => rfl
  | cons y ys ih => simp [scan, zeroIncoming, ih]

/-- Cost of the coefficient at an R-zero-bit block followed by a 1. -/
def cost (R c : Nat) : Nat := ((List.range R).filter fun j => c % 2^(j+1) != 0).length

def block (R c : Nat) : List (Bool × Bool) :=
  (List.range (R+1)).map fun j => (j == R, c.testBit j)

def blockOK (R : Nat) : Bool :=
  (List.range (2^R+1)).all fun c => scan (block R c) false == (cost R c,false)

theorem block3 : blockOK 3 = true := by decide
theorem block4 : blockOK 4 = true := by decide

/-- If an omitted half-bit witness is odd, its gcd is one. -/
theorem halfWitness (n k a : Nat) (hk : k % 2 = 1) (h : n = 2*k + 2^a) :
    Nat.Coprime n k := by
  have h2 : Nat.Coprime 2 k := by
    rw [Nat.Coprime, Nat.gcd_rec 2 k, hk, Nat.gcd_one_left]
  have hp := h2.pow_left a
  change Nat.gcd n k = 1
  rw [h, Nat.gcd_add_left_left_of_dvd (2^a) (Nat.dvd_mul_left k 2)]
  exact hp

#print axioms commonDivisor
#print axioms periodic
#print axioms zeroRun
#print axioms block3
#print axioms block4
#print axioms halfWitness
end Chung111
