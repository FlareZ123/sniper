import Std

namespace UniversalLowHalf16

-- A complement orientation with no conflicting pair is an order ideal.
-- This formulation allows a square midpoint (a fixed point) to be omitted.
theorem orientation_is_ideal {A : Type} (le : A → A → Prop) (c : A → A)
    (trans : ∀ {a b d}, le a b → le b d → le a d)
    (inv : ∀ a, c (c a) = a)
    (rev : ∀ {a b}, le a b → le (c b) (c a))
    (selected : A → Prop)
    (cover : ∀ a, c a ≠ a → selected a ∨ selected (c a))
    (compat : ∀ a b, selected a → selected b → ¬ le (c a) b)
    {a b : A} (hab : le a b) (hb : selected b) : selected a := by
  have hfixed : c a ≠ a := by
    intro h
    have hr := rev hab
    rw [h] at hr
    exact compat b b hb hb (trans hr hab)
  rcases cover a hfixed with ha | ha
  · exact ha
  · have hh := compat (c a) b ha hb
    rw [inv] at hh
    exact False.elim (hh hab)

-- Literal prime-valuation conflict and complement relation.
theorem conflict_iff_complement_le {w : Nat} (e a b : Fin w → Nat)
    (ha : ∀ i, a i ≤ e i) :
    (∀ i, e i ≤ a i + b i) ↔ (∀ i, e i - a i ≤ b i) := by
  constructor <;> intro h i <;> have h1 := h i <;> have h2 := ha i <;> omega

theorem complement_involutive {w : Nat} (e a : Fin w → Nat)
    (ha : ∀ i, a i ≤ e i) : (fun i => e i - (e i - a i)) = a := by
  funext i
  have h := ha i
  omega

-- Lexicographic first-differing-coordinate slab sizes.  The zero vector
-- is included for counting upper bounds; a fixed midpoint is excluded.
def volume : List Nat → Nat
  | [] => 1
  | e::es => (e+1)*volume es

def midpoint : List Nat → Nat
  | [] => 1
  | e::es => if e%2=0 then midpoint es else 0

def halfSlots : List Nat → Nat
  | [] => 0
  | e::es => ((e+1)/2)*volume es + if e%2=0 then halfSlots es else 0

theorem slab_count (es : List Nat) : 2*halfSlots es + midpoint es = volume es := by
  induction es with
  | nil => decide
  | cons e es ih =>
    by_cases h : e%2=0
    · have he : 2*((e+1)/2)=e := by omega
      simp [halfSlots,midpoint,volume,h,Nat.mul_add]
      rw [← Nat.mul_assoc,he,Nat.add_mul]
      omega
    · have he : 2*((e+1)/2)=e+1 := by omega
      simp [halfSlots,midpoint,volume,h]
      rw [← Nat.mul_assoc,he]

-- Two-dimensional ideal boundary: antitone heights in [0,b] give an
-- injective strictly increasing choice of a positions in [0,a+b).
def pathPosition {a : Nat} (b : Nat) (h : Fin a → Nat) (i : Fin a) : Fin (a+b) :=
  ⟨i.val + (b-h i), by have hi := i.isLt; omega⟩

theorem path_strict {a b : Nat} (h : Fin a → Nat)
    (anti : ∀ i j, i.val ≤ j.val → h j ≤ h i) {i j : Fin a}
    (hij : i.val < j.val) : (pathPosition b h i).val < (pathPosition b h j).val := by
  have hh := anti i j (Nat.le_of_lt hij)
  simp only [pathPosition]
  omega

theorem path_injective {a b : Nat} (h g : Fin a → Nat)
    (hh : ∀ i, h i ≤ b) (hg : ∀ i, g i ≤ b)
    (eq : ∀ i, pathPosition b h i = pathPosition b g i) : h=g := by
  funext i
  have hi := congrArg Fin.val (eq i)
  have h1 := hh i
  have h2 := hg i
  simp only [pathPosition] at hi
  omega

-- The exact multiplicative margin used by normalized low-half curvature.
-- Nat version clears denominators. If x >= 0 and x <= 9u/20 with u<=1/3,
-- then 2x+x^2 < u (for u>0). The numerator constants here are exact.
theorem low_half_margin : 2*9*20*3 + 9^2 < 20^2*3 := by decide

theorem scalar_three_prime_base : 1000*70^12 ≤ 3^12*2^65 := by decide
theorem scalar_three_prime_step : 71^12 ≤ 2*70^12 := by decide

-- Induction establishing the uniform Omega >=67 cutoff, not just its base.
theorem three_prime_cutoff (j : Nat) :
    1000*(70+j)^12 ≤ 3^12*2^(65+j) := by
  induction j with
  | zero => exact scalar_three_prime_base
  | succ j ih =>
    have h : 70*(70+j+1) ≤ 71*(70+j) := by omega
    have hp := Nat.pow_le_pow_left h 12
    rw [Nat.mul_pow,Nat.mul_pow] at hp
    have hs := Nat.mul_le_mul_right ((70+j)^12) scalar_three_prime_step
    have hc : 70^12 * (70+j+1)^12 ≤ 70^12 * (2*(70+j)^12) := by
      calc
        _ ≤ 71^12*(70+j)^12 := hp
        _ ≤ 2*70^12*(70+j)^12 := hs
        _ = _ := by ac_rfl
    have hk : (70+j+1)^12 ≤ 2*(70+j)^12 := Nat.le_of_mul_le_mul_left hc (by decide)
    calc
      1000*(70+(j+1))^12 ≤ 1000*(2*(70+j)^12) := Nat.mul_le_mul_left 1000 hk
      _ = 2*(1000*(70+j)^12) := by ac_rfl
      _ ≤ 2*(3^12*2^(65+j)) := Nat.mul_le_mul_left 2 ih
      _ = 3^12*2^(65+(j+1)) := by
        change 2*(3^12*2^(65+j)) = 3^12*2^((65+j)+1)
        rw [Nat.pow_succ 2 (65+j)]
        rw [Nat.mul_left_comm 2 (3^12) (2^(65+j)), Nat.mul_comm 2 (2^(65+j))]

theorem ratio_monotone_from5 (p e : Nat) (hp : 2≤p) (he : 5≤e) :
    (e+2)^4 ≤ p*(e+1)^4 := by
  have h : 6*(e+2) ≤ 7*(e+1) := by omega
  have h1 := Nat.pow_le_pow_left h 4
  rw [Nat.mul_pow,Nat.mul_pow] at h1
  have h2 : 7^4 ≤ 2*6^4 := by decide
  have h3 := Nat.mul_le_mul_right ((e+1)^4) h2
  have h4 : 6^4 * (e+2)^4 ≤ 6^4 * (2*(e+1)^4) := by
    calc
      _ ≤ 7^4 * (e+1)^4 := h1
      _ ≤ 2*6^4 * (e+1)^4 := h3
      _ = _ := by ac_rfl
  have h5 : (e+2)^4 ≤ 2*(e+1)^4 := Nat.le_of_mul_le_mul_left h4 (by decide)
  exact Nat.le_trans h5 (Nat.mul_le_mul_right ((e+1)^4) hp)

theorem ratio_monotone_large_prime (p e : Nat) (hp : 7≤p) (he : 1≤e) :
    (e+2)^4 ≤ p*(e+1)^4 := by
  have h : 2*(e+2) ≤ 3*(e+1) := by omega
  have h1 := Nat.pow_le_pow_left h 4
  rw [Nat.mul_pow,Nat.mul_pow] at h1
  have h2 : 3^4 ≤ 7*2^4 := by decide
  have h3 := Nat.mul_le_mul_right ((e+1)^4) h2
  have h4 : 2^4 * (e+2)^4 ≤ 2^4 * (7*(e+1)^4) := by
    calc
      _ ≤ 3^4 * (e+1)^4 := h1
      _ ≤ 7*2^4 * (e+1)^4 := h3
      _ = _ := by ac_rfl
  have h5 : (e+2)^4 ≤ 7*(e+1)^4 := Nat.le_of_mul_le_mul_left h4 (by decide)
  exact Nat.le_trans h5 (Nat.mul_le_mul_right ((e+1)^4) hp)

-- Per-prime minima used in the many-distinct-prime reduction.  The
-- finite exponent checks and the monotonicity above together prove them.
theorem min_two_first (e : Nat) (h : 1≤e) (h5 : e≤5) :
    (e+1)^4 ≤ 81*2^(e-1) := by
  have hh : e=1 ∨ e=2 ∨ e=3 ∨ e=4 ∨ e=5 := by omega
  rcases hh with h|h|h|h|h <;> subst e <;> decide

theorem min_three_second (e : Nat) (h : 1≤e) (h5 : e≤5) :
    9*(e+1)^4 ≤ 256*3^(e-1) := by
  have hh : e=1 ∨ e=2 ∨ e=3 ∨ e=4 ∨ e=5 := by omega
  rcases hh with h|h|h|h|h <;> subst e <;> decide

theorem min_five (e : Nat) (h : 1≤e) (h5 : e≤5) :
    25*(e+1)^4 ≤ 81*5^e := by
  have hh : e=1 ∨ e=2 ∨ e=3 ∨ e=4 ∨ e=5 := by omega
  rcases hh with h|h|h|h|h <;> subst e <;> decide

-- Lower bound n/(p_min^2 tau^4) using p1^2<=p1*p2.
def P17 : Nat := 7*11*13*17*19*23*29*31*37*41*43*47*53*59

theorem seventeen_prime_margin : 9*25*P17*6400 > 8*81*81*81*256*16^14 := by decide
-- For 18 primes the simpler bound K<=tau^2/8, C=w+10 suffices.
theorem eighteen_prime_margin : 9*25*P17*61*64 > 28*81*81*256*16^15 := by decide

theorem logbase : 27^5 > 10^5*2^7 := by decide

#print axioms orientation_is_ideal
#print axioms conflict_iff_complement_le
#print axioms complement_involutive
#print axioms slab_count
#print axioms path_strict
#print axioms path_injective
#print axioms low_half_margin
#print axioms scalar_three_prime_base
#print axioms scalar_three_prime_step
#print axioms three_prime_cutoff
#print axioms ratio_monotone_from5
#print axioms ratio_monotone_large_prime
#print axioms min_two_first
#print axioms min_three_second
#print axioms min_five
#print axioms seventeen_prime_margin
#print axioms eighteen_prime_margin
#print axioms logbase
end UniversalLowHalf16
