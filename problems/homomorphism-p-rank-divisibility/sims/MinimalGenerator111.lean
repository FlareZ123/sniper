import Std

namespace MinimalGenerator111

def geom (p : Int) : Nat → Int
  | 0 => 0
  | n+1 => geom p n * p + 1

theorem geom_factor (p : Int) (d : Nat) :
    p^d - 1 = (p-1)*geom p d := by
  induction d with
  | zero => simp [geom]
  | succ d ih =>
    rw [Int.pow_succ, geom]
    calc
      p^d*p-1 = (p^d-1)*p+(p-1) := by grind
      _ = (p-1)*(geom p d*p+1) := by rw [ih]; grind

theorem linear_neutral (m p a b : Int) (d : Nat)
    (h : ((a-b)*(p-1)) % m = 0) :
    ((a-b)*(p^d-1)) % m = 0 := by
  rw [geom_factor, ← Int.mul_assoc, Int.mul_emod, h]
  simp

theorem padding_precision (m p : Int) (l r : Nat) (hp : p ≠ 1)
    (h : p^l % (m*(p-1)) = p^r % (m*(p-1))) :
    geom p l % m = geom p r % m := by
  have hd := Int.emod_eq_emod_iff_emod_sub_eq_zero.mp h
  obtain ⟨k,hk⟩ := Int.dvd_iff_emod_eq_zero.mpr hd
  have hfac : p^l-p^r = (p-1)*(geom p l-geom p r) := by
    have hl := geom_factor p l
    have hr := geom_factor p r
    grind
  have hh : (p-1)*(geom p l-geom p r) = (p-1)*(m*k) := by
    grind
  have hn : p-1 ≠ 0 := by omega
  have he := Int.eq_of_mul_eq_mul_left hn hh
  exact Int.emod_eq_emod_iff_emod_sub_eq_zero.mpr (Int.emod_eq_zero_of_dvd ⟨k,he⟩)

def block (p : Int) (j : Nat) (x : Int) : Int := x^j-1-geom p j*(x-1)

theorem block_at_one (p : Int) (j : Nat) : block p j 1 = 0 := by simp [block, Int.one_pow]

theorem block_at_p (p : Int) (j : Nat) : block p j p = 0 := by
  unfold block
  rw [geom_factor]
  grind

theorem block_rank_one (p x : Int) : block p 1 x = 0 := by simp [block,geom,Int.pow_succ]

theorem block_rank_two (p x : Int) : block p 2 x = (x-1)*(x-p) := by
  simp [block,geom,Int.pow_succ]
  grind

theorem rank_two_obstruction (p m : Int) (h : ((p^2-1)*(p^2-p)) % m ≠ 0) :
    (1+block p 2 (p^2)) % m ≠ 1 % m := by
  intro he
  have hh := Int.emod_eq_emod_iff_emod_sub_eq_zero.mp he
  rw [block_rank_two] at hh
  have hx : 1 + (p^2-1)*(p^2-p)-1 = (p^2-1)*(p^2-p) := by omega
  rw [hx] at hh
  contradiction

theorem normalized_sum (m : Int) (a b : Int) (xs : List Int)
    (h : a % m = b % m) :
    (a+xs.sum) % m = (b+xs.sum) % m := by
  rw [Int.add_emod, Int.add_emod b, h]

theorem block_padding (p m a : Int) (d l : Nat)
    (h : (a*(p-1)) % m = (geom p l*(p-1)) % m) (xs : List Int) :
    (1+a*(p^d-1)+xs.sum) % m =
      (1+geom p l*(p^d-1)+xs.sum) % m := by
  have hh := Int.emod_eq_emod_iff_emod_sub_eq_zero.mp h
  have hd : ((a-geom p l)*(p-1)) % m = 0 := by
    have he : (a-geom p l)*(p-1) = a*(p-1)-geom p l*(p-1) := by grind
    rw [he]; exact hh
  have hz := linear_neutral m p a (geom p l) d hd
  have hdiff : a*(p^d-1)-geom p l*(p^d-1) = (a-geom p l)*(p^d-1) := by grind
  have hm := Int.emod_eq_emod_iff_emod_sub_eq_zero.mpr (show (a*(p^d-1)-geom p l*(p^d-1)) % m = 0 by rw [hdiff]; exact hz)
  apply normalized_sum
  rw [Int.add_emod, Int.add_emod 1, hm]

-- Integral coordinate model for the Heisenberg group before reduction mod p.
structure Triple where
  x : Int
  y : Int
  z : Int
  deriving DecidableEq

def mul (a b : Triple) : Triple :=
  ⟨a.x+b.x,a.y+b.y,a.z+b.z+a.x*b.y⟩

theorem heisenberg_assoc (a b c : Triple) : mul (mul a b) c = mul a (mul b c) := by
  cases a; cases b; cases c
  simp [mul]
  grind

theorem heisenberg_commute (a b : Triple) : mul a b = mul b a ↔ a.x*b.y = b.x*a.y := by
  cases a; cases b
  simp [mul]
  omega

def tri : Nat → Int
  | 0 => 0
  | n+1 => tri n + Int.ofNat n

theorem triangular (n : Nat) : 2*tri n = Int.ofNat n*(Int.ofNat n-1) := by
  induction n with
  | zero => simp [tri]
  | succ n ih =>
    rw [tri]
    grind

def hpow (a : Triple) : Nat → Triple
  | 0 => ⟨0,0,0⟩
  | n+1 => mul (hpow a n) a

theorem heisenberg_power (a : Triple) (n : Nat) :
    hpow a n = ⟨Int.ofNat n*a.x,Int.ofNat n*a.y,
      Int.ofNat n*a.z+tri n*a.x*a.y⟩ := by
  induction n with
  | zero => simp [hpow,tri]
  | succ n ih =>
    rw [hpow,ih]
    simp [mul,tri,Int.natCast_succ]
    grind

theorem odd_triangular (k : Nat) : tri (2*k+1) = Int.ofNat (2*k+1)*Int.ofNat k := by
  have h := triangular (2*k+1)
  grind

theorem odd_power_central (a : Triple) (k : Nat) :
    (hpow a (2*k+1)).z % Int.ofNat (2*k+1) = 0 := by
  rw [heisenberg_power]
  simp only [odd_triangular]
  apply Int.emod_eq_zero_of_dvd
  refine ⟨a.z+Int.ofNat k*a.x*a.y, ?_⟩
  grind

#print axioms geom_factor
#print axioms linear_neutral
#print axioms padding_precision
#print axioms block_at_one
#print axioms block_at_p
#print axioms block_rank_one
#print axioms block_rank_two
#print axioms rank_two_obstruction
#print axioms block_padding
#print axioms heisenberg_assoc
#print axioms heisenberg_commute
#print axioms triangular
#print axioms heisenberg_power
#print axioms odd_triangular
#print axioms odd_power_central

end MinimalGenerator111
