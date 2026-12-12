import Std
namespace LayoutThreshold112

-- Pascal grid G(E,k) = binom(E+k,k).
def grid : Nat → Nat → Nat
  | 0, _ => 1
  | _+1, 0 => 1
  | E+1, k+1 => grid E (k+1) + grid (E+1) k
termination_by E k => E+k

def pref (f : Nat → Nat) : Nat → Nat
  | 0 => f 0
  | E+1 => pref f E + f (E+1)

theorem pref_add (f g : Nat → Nat) (E : Nat) :
    pref (fun j => f j + g j) E = pref f E + pref g E := by
  induction E with
  | zero => rfl
  | succ E ih => simp only [pref, ih]; omega

theorem grid_one (E : Nat) : grid E 1=E+1 := by
  induction E with
  | zero => simp [grid]
  | succ E ih => rw [grid,ih]; simp [grid]

theorem grid_sum (E k : Nat) : pref (fun j => grid j k) E = grid E (k+1) := by
  induction E with
  | zero => simp [pref,grid]
  | succ E ih => simp only [pref, ih]; rw [grid]

-- Divide layout upper by m!, then iterate first-internal spine sums,
-- starting at the two-internal bound E+2.
def scaled : Nat → Nat → Nat
  | E, 0 => E+2
  | E, k+1 => pref (fun j => scaled j k) E

theorem scaled_closed (E k : Nat) : scaled E k = grid E (k+1) + grid E k := by
  induction k generalizing E with
  | zero => rw [scaled, grid_one]; cases E <;> simp [grid]
  | succ k ih =>
    rw [scaled]
    have he : (fun j => scaled j k) = (fun j => grid j (k+1) + grid j k) := by
      funext j; exact ih j
    rw [he, pref_add, grid_sum, grid_sum]

-- Binomial first two terms: powers pay the m-factor refined bound.
theorem pow_gap (a k : Nat) : a^(k+1)+(k+1)*a^k ≤ (a+1)^(k+1) := by
  induction k with
  | zero => simp [Nat.pow_succ]
  | succ k ih =>
    rw [Nat.pow_succ (a+1)]
    have hm := Nat.mul_le_mul_right (a+1) ih
    have hl : a^(k+2)+(k+2)*a^(k+1) ≤ (a^(k+1)+(k+1)*a^k)*(a+1) := by
      rw [Nat.mul_add, Nat.add_mul, Nat.mul_one, Nat.add_mul, Nat.mul_assoc ((k+1))]
      rw [← Nat.pow_succ a k, ← Nat.pow_succ a (k+1)]
      rw [show k+2=k+1+1 by omega, Nat.add_mul, Nat.one_mul]
      simp only [Nat.succ_eq_add_one]
      omega
    exact Nat.le_trans hl hm

theorem prefactor (d : Nat) : 2*d+1 ≤ 3^d := by
  induction d with
  | zero => decide
  | succ d ih =>
    rw [Nat.pow_succ]
    omega

theorem imbalance (z o h p L e m d : Int)
    (hzo : z+o=p+e-L) (hh : p≤2*h) (hm : m=L-e+1)
    (hd : d=h-min z o) : m-1+max (z-o) (o-z)≤2*d := by
  simp only [Int.min_def,Int.max_def] at *
  split at hd <;> split <;> omega

theorem parameter_imbalance (t B a u v K e h : Int)
    (hh : 2*t+a+u+v-e≤2*h) :
    let L:=B+u+K
    let m:=L-e+1
    let z:=t-B+a
    let o:=t+v-K
    let d:=h-min z o
    m-1+max (K-(B+v-a)) ((B+v-a)-K)≤2*d := by
  dsimp
  simp only [Int.min_def,Int.max_def]
  split <;> split <;> omega

-- Low K: 3 L^2 paid by the remaining factorial factors.
theorem small_L (s L y : Nat) (_hs : 1≤s) (hL : L+1≤2*s)
    (hy : 12*s*s+1≤y+s) : 3*L*L≤y := by
  have h1 := Nat.mul_le_mul_right L (show 3*L≤6*s by omega)
  have h2 := Nat.mul_le_mul_left (6*s) hL
  rw [Nat.mul_add, Nat.mul_one] at h2
  have he : (6*s)*(2*s)=12*s*s := by
    calc
      _ = (6*2)*s*s := by ac_rfl
      _ = _ := rfl
  rw [he] at h2
  omega

-- K<=6s and T>=12s^2 imply y>=10s^2, s>=4.
theorem low_base (s T K y : Nat) (hs : 4≤s) (hT : 12*s*s≤T)
    (hK : K≤6*s) (hy : y+K=T+1) : 10*s*s≤y := by
  have hh := Nat.mul_le_mul_right s (show 6≤2*s by omega)
  rw [Nat.mul_assoc] at hT ⊢ hh
  omega

-- Four universal dimensionless comparisons used for K in (q*s,(q+1)*s].
theorem band_two : (16:Nat)^4 ≤ 10^4 * 8 := by decide
theorem band_three : (25:Nat)^5 ≤ 10^5 * 12^2 := by decide
theorem band_four : (36:Nat)^6 ≤ 10^6 * 16^3 := by decide
theorem band_five : (49:Nat)^7 ≤ 10^7 * 20^4 := by decide

-- The high-K scalar ratio is at most (9/(2s))^s; s>=5 is immediate,
-- and s=4 is paid by the unused factor 2s*T^2.
theorem high_s (s : Nat) (hs : 5≤s) : 2*6^6≤12^4*s := by omega
theorem high_four : (2*6^6:Nat)^4 ≤ (12^4*4)^4 * 8 := by decide

#print axioms pref_add
#print axioms grid_one
#print axioms grid_sum
#print axioms scaled_closed
#print axioms pow_gap
#print axioms prefactor
#print axioms imbalance
#print axioms parameter_imbalance
#print axioms small_L
#print axioms low_base
#print axioms band_two
#print axioms band_three
#print axioms band_four
#print axioms band_five
#print axioms high_s
#print axioms high_four
end LayoutThreshold112
