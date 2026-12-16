import Std

/- Binomial coefficient identities used in the ordinary domination logarithmic
   correction. The proof of analytic bounds is conventional mathematics. -/
namespace GammaTwoLogarithmic

def choose : Nat → Nat → Nat
  | 0, 0 => 1
  | 0, _ + 1 => 0
  | _ + 1, 0 => 1
  | n + 1, k + 1 => choose n k + choose n (k + 1)

@[simp] theorem choose_zero_right (n : Nat) : choose n 0 = 1 := by
  cases n <;> rfl

@[simp] theorem choose_zero_succ (k : Nat) : choose 0 (k+1) = 0 := rfl

theorem choose_pascal (n k : Nat) :
    choose (n+1) (k+1) = choose n k + choose n (k+1) := rfl

theorem choose_lt {n k : Nat} (h : n < k) : choose n k = 0 := by
  induction n generalizing k with
  | zero =>
    cases k with
    | zero => omega
    | succ k => rfl
  | succ n ih =>
    cases k with
    | zero => omega
    | succ k =>
      rw [choose_pascal, ih (by omega : n < k), ih (by omega : n < k+1)]

@[simp] theorem choose_diag (n : Nat) : choose n n = 1 := by
  induction n with
  | zero => rfl
  | succ n ih => rw [choose_pascal, ih, choose_lt (by omega : n < n+1)]

/-- The coefficient of z^j in (1-z)^(-k), including k=0. -/
def geomCoeff (k j : Nat) : Nat :=
  if k = 0 then (if j = 0 then 1 else 0) else choose (k+j-1) j

def geomSum : Nat → Nat → Nat
  | 0, _ => 0
  | s+1, j => geomSum s j + geomCoeff s j

/-- Sum of the coefficients of the powers k=0,...,s-1. -/
theorem geomSum_succ (s j : Nat) :
    geomSum (s+1) j = (if j=0 then 1 else 0) + choose (s+j) (j+1) := by
  induction s with
  | zero =>
    simp [geomSum, geomCoeff, choose_lt (by omega : j < j+1)]
  | succ s ih =>
    rw [geomSum, ih]
    have he : s+1+j-1 = s+j := by omega
    simp only [geomCoeff, Nat.succ_ne_zero, ite_false, he]
    have h : s+1+j = (s+j)+1 := by omega
    rw [h, choose_pascal]
    omega

/-- A prefix of binomial coefficients. -/
def binPrefix (m : Nat) : Nat → Nat
  | 0 => choose m m
  | d+1 => binPrefix m d + choose (m+d+1) m

theorem prefix_closed (m d : Nat) :
    binPrefix m d = choose (m+d+1) (m+1) := by
  induction d with
  | zero => simp [binPrefix]
  | succ d ih =>
    rw [binPrefix, ih]
    have h : m+(d+1)+1=(m+d+1)+1 := by omega
    rw [h]
    have hp := choose_pascal (m+d+1) m
    omega

/-- Double prefix: sum_{r=0}^d (d+1-r) choose(m+r,m). -/
def doublePrefix (m : Nat) : Nat → Nat
  | 0 => binPrefix m 0
  | d+1 => doublePrefix m d + binPrefix m (d+1)

theorem doublePrefix_closed (m d : Nat) :
    doublePrefix m d = choose (m+d+2) (m+2) := by
  induction d with
  | zero => simp [doublePrefix, binPrefix]
  | succ d ih =>
    rw [doublePrefix, ih, prefix_closed]
    have h1 : m+(d+1)+2=(m+d+2)+1 := by omega
    have h2 : m+(d+1)+1=m+d+2 := by omega
    rw [h1,h2]
    have hp := choose_pascal (m+d+2) (m+1)
    have he : m+1+1=m+2 := by omega
    rw [he] at hp
    omega

/-- Hockey-stick sum of all birth-time survival numerators. -/
def birthPrefix (g : Nat) : Nat → Nat
  | 0 => choose 0 g
  | n+1 => birthPrefix g n + choose (n+1) g

theorem birthPrefix_closed (g n : Nat) :
    birthPrefix g n = choose (n+1) (g+1) := by
  induction n with
  | zero =>
    rw [birthPrefix, choose_pascal, choose_zero_succ, Nat.add_zero]
  | succ n ih =>
    rw [birthPrefix, ih]
    have h := choose_pascal (n+1) g
    omega

#print axioms geomSum_succ
#print axioms prefix_closed
#print axioms doublePrefix_closed
#print axioms birthPrefix_closed
end GammaTwoLogarithmic
