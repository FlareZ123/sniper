import Std

namespace Mahler149

/-- This is the exact step congruence of the normalized class map
    x ↦ S(r+px) (odd p), or x ↦ S(r+32x)/256 (p=2). -/
def DigitLaw (p : Nat) (f : Nat → Int) : Prop :=
  ∀ n a t : Nat, ∃ z : Int,
    f (a + p^n * t) = f a + (p : Int)^n * t + (p : Int)^(n+1) * z

/-- A zero in the inverse system of ordinary residue rings. -/
def CompatibleZero (p : Nat) (f : Nat → Int) (x : Nat → Nat) : Prop :=
  (∀ n, x n < p^n) ∧
  (∀ n, x (n+1) % p^n = x n) ∧
  (∀ n, (p : Int)^n ∣ f (x n))

theorem digit_root_iff
    (p : Nat) (hp : 0 < p) (f : Nat → Int) (H : DigitLaw p f)
    (n a t : Nat) (k : Int) (hk : f a = (p : Int)^n * k) :
    (p : Int)^(n+1) ∣ f (a + p^n * t) ↔ (p : Int) ∣ k + t := by
  obtain ⟨z,hz⟩ := H n a t
  have hq : (p : Int)^n ≠ 0 := Int.pow_ne_zero (by omega)
  rw [hz,hk,Int.pow_succ,Int.mul_assoc,← Int.mul_add,← Int.mul_add]
  rw [Int.mul_dvd_mul_iff_left hq]
  constructor
  · intro hh
    have hz' : (p : Int) ∣ (p : Int) * z := Int.dvd_mul_right _ _
    have h := Int.dvd_sub hh hz'
    simpa using h
  · intro hh
    exact Int.dvd_add hh (Int.dvd_mul_right _ _)

theorem one_digit
    (p : Nat) (hp : 0 < p) (f : Nat → Int) (H : DigitLaw p f)
    (n a : Nat) (ha : (p : Int)^n ∣ f a) :
    ∃ t : Nat, t < p ∧ (p : Int)^(n+1) ∣ f (a+p^n*t) ∧
      ∀ u : Nat, u < p → (p : Int)^(n+1) ∣ f (a+p^n*u) → u = t := by
  obtain ⟨k,hk⟩ := ha
  let d : Int := (-k) % (p : Int)
  let t : Nat := d.toNat
  have hd0 : 0 ≤ d := Int.emod_nonneg _ (by omega)
  have hdp : d < (p : Int) := Int.emod_lt_of_pos _ (by omega)
  have ht : (t : Int) = d := Int.toNat_of_nonneg hd0
  have htp : t < p := by omega
  have hzero : (p : Int) ∣ k + (t : Int) := by
    rw [Int.dvd_iff_emod_eq_zero,ht]
    unfold d
    rw [Int.add_comm,Int.emod_add_emod]
    have heq : -k+k = 0 := by omega
    rw [heq,Int.zero_emod]
  refine ⟨t,htp,(digit_root_iff p hp f H n a t k hk).2 hzero,?_⟩
  intro u hup hu
  have hu' := (digit_root_iff p hp f H n a u k hk).1 hu
  have hmod : (k + (u : Int)) % (p : Int) = (k + (t : Int)) % (p : Int) := by
    rw [Int.dvd_iff_emod_eq_zero.mp hu',Int.dvd_iff_emod_eq_zero.mp hzero]
  have hmod' := Int.add_emod_eq_add_emod_left (-k) hmod
  have hequ : -k+(k+(u : Int)) = (u : Int) := by omega
  have heqt : -k+(k+(t : Int)) = (t : Int) := by omega
  rw [hequ,heqt,Int.emod_eq_of_lt (by omega : 0 ≤ (u : Int))
    (by omega : (u : Int) < (p : Int)),
    Int.emod_eq_of_lt (by omega : 0 ≤ (t : Int))
    (by omega : (t : Int) < (p : Int))] at hmod'
  omega

/-- Kernel proof of uniqueness and existence of the zero in each
    admissible residue-class parametrization. The only analytic bridge
    needed is identifying Z_p with this inverse limit. -/
theorem one_compatible_zero
    (p : Nat) (hp : 0 < p) (f : Nat → Int) (H : DigitLaw p f) :
    ∃ x : Nat → Nat, CompatibleZero p f x ∧
      ∀ y : Nat → Nat, CompatibleZero p f y → y = x := by
  let next (n a : Nat) : Nat := a + p^n * (((-(f a / (p : Int)^n)) % (p : Int)).toNat)
  let x : Nat → Nat := fun n => Nat.rec 0 next n
  have hx0 : x 0 = 0 := rfl
  have hxs (n : Nat) : x (n+1) = next n (x n) := rfl
  have hdigit (n a : Nat) : ((-(f a / (p : Int)^n)) % (p : Int)).toNat < p := by
    have h0 := Int.emod_nonneg (-(f a / (p : Int)^n)) (by omega : (p : Int) ≠ 0)
    have h1 := Int.emod_lt_of_pos (-(f a / (p : Int)^n)) (by omega : 0 < (p : Int))
    omega
  have hgood : ∀ n, x n < p^n ∧ (p : Int)^n ∣ f (x n) := by
    intro n
    induction n with
    | zero => simp [hx0]
    | succ n ih =>
      have hq : (p : Int)^n ≠ 0 := Int.pow_ne_zero (by omega)
      have hnatq : 0 < p^n := Nat.pow_pos hp
      let d : Nat := ((-(f (x n) / (p : Int)^n)) % (p : Int)).toNat
      have hdp : d < p := hdigit n (x n)
      have hd : (d : Int) = (-(f (x n) / (p : Int)^n)) % (p : Int) :=
        Int.toNat_of_nonneg (Int.emod_nonneg _ (by omega))
      have hdiv : f (x n) = (p : Int)^n * (f (x n) / (p : Int)^n) := by
        have h := Int.ediv_mul_cancel ih.2
        rw [Int.mul_comm] at h
        exact h.symm
      have hdvd : (p : Int) ∣ f (x n) / (p : Int)^n + (d : Int) := by
        rw [Int.dvd_iff_emod_eq_zero, hd,Int.add_comm,Int.emod_add_emod]
        have heq : -(f (x n) / (p : Int)^n) + f (x n) / (p : Int)^n = 0 := by omega
        rw [heq,Int.zero_emod]
      have hr := (digit_root_iff p hp f H n (x n) d _ hdiv).2 hdvd
      have hmul := Nat.mul_le_mul_left (p^n) (show d+1 ≤ p by omega)
      rw [Nat.mul_succ] at hmul
      have hbound : x n + p^n * d < p^n*p := by omega
      rw [hxs]
      exact ⟨by simpa [next,d,Nat.pow_succ] using hbound, by simpa [next,d] using hr⟩
  have hcompat (n : Nat) : x (n+1) % p^n = x n := by
    rw [hxs]
    unfold next
    rw [Nat.add_mul_mod_self_left,Nat.mod_eq_of_lt (hgood n).1]
  refine ⟨x, ⟨fun n => (hgood n).1, hcompat, fun n => (hgood n).2⟩, ?_⟩
  intro y hy
  funext n
  induction n with
  | zero =>
    have h := hy.1 0
    simp only [Nat.pow_zero] at h
    omega
  | succ n ih =>
    let u : Nat := y (n+1) / p^n
    let d : Nat := ((-(f (x n) / (p : Int)^n)) % (p : Int)).toNat
    have hu : u < p := Nat.div_lt_of_lt_mul (by simpa [Nat.pow_succ] using hy.1 (n+1))
    have hrepr : y (n+1) = x n + p^n * u := by
      have h := Nat.mod_add_div (y (n+1)) (p^n)
      rw [hy.2.1 n,ih] at h
      exact h.symm
    have hreprx : x (n+1) = x n + p^n * d := rfl
    obtain ⟨t,ht,_,hunique⟩ := one_digit p hp f H n (x n) (hgood n).2
    have hu0 : (p : Int)^(n+1) ∣ f (x n+p^n*u) := by
      rw [← hrepr]
      exact hy.2.2 (n+1)
    have hd0 : (p : Int)^(n+1) ∣ f (x n+p^n*d) := by
      rw [← hreprx]
      exact (hgood (n+1)).2
    rw [hrepr,hreprx,hunique u hu hu0,hunique d (hdigit n (x n)) hd0]

/-- Binary recurrence computes the factorial-unit sum without factorials. -/
def binaryStep (k : Nat) (t : Int) : Int :=
  if k % 2 = 0 then -(2*(k : Int)-1)*t else (2*(k : Int)-1)*t

def binaryT : Nat → Int
  | 0 => 1
  | n+1 => binaryStep (n+1) (binaryT n)

def binaryS : Nat → Int
  | 0 => 0
  | n+1 => binaryS n + binaryT (n+1)

theorem binary_base : binaryS 32 % 512 = 256 := by decide
theorem binary_second_class : binaryS 16 % 256 = 0 := by decide
theorem binary_candidates :
    (List.range 32).filter (fun n => binaryS n % 64 == 0) = [0,16] := by decide
theorem binary_low_valuation :
    (List.range 32).all (fun n =>
      if n%2 ≠ 0 then binaryS n % 2 == 1
      else if n%4 ≠ 0 then binaryS n % 4 == 2
      else if n%8 ≠ 0 then binaryS n % 16 == 8
      else if n%16 ≠ 0 then binaryS n % 64 == 32
      else true) = true := by decide


/-- Any reduction path has cumulative valuation budget k+v, ordinary
    exponent decrease at most p*i+(p-1)*k, and terminal exponent j<p.
    These inequalities classify all paths surviving the sharp lower bound. -/
theorem surviving_path_large_prime
    (p h r j i k v : Int)
    (hp : 5 ≤ p) (hr : 1 ≤ r) (_hr' : r ≤ p-1)
    (hj : 0 ≤ j) (hj' : j ≤ p-1)
    (hi : 0 ≤ i) (_hk : 0 ≤ k) (_hv : 0 ≤ v)
    (hw : 5*i ≤ 3*v) (hbudget : k+v ≤ h)
    (hstep : h*(p-1)+r-j ≤ p*i+(p-1)*k) :
    (i=0 ∧ k=h ∧ v=0 ∧ r≤j) ∨
    (i=1 ∧ v=2 ∧ k=h-2 ∧ r=1 ∧ j=p-1) := by
  have hb := Int.mul_le_mul_of_nonneg_left hbudget (show 0 ≤ p-1 by omega)
  have hdef : (p-1)*v-p*i ≤ j-r := by grind
  have hdef' : (p-1)*v-p*i ≤ p-2 := by omega
  by_cases hi2 : 2 ≤ i
  · have hh := Int.mul_le_mul_of_nonneg_left hw (show 0 ≤ p-1 by omega)
    have hh' := Int.mul_le_mul_of_nonneg_left hi2 (show 0 ≤ 2*p-5 by omega)
    grind
  · have hic : i=0 ∨ i=1 := by omega
    rcases hic with hzero | hone
    · left
      have hh : v=0 := by
        by_cases heq : v=0
        · exact heq
        have hv1 : 1≤v := by omega
        have hh := Int.mul_le_mul_of_nonneg_left hv1 (show 0 ≤ p-1 by omega)
        grind
      have hkr : k=h := by
        by_cases heq : k=h
        · exact heq
        have hkh : k+1 ≤ h := by omega
        have hh := Int.mul_le_mul_of_nonneg_left hkh (show 0 ≤ p-1 by omega)
        grind
      refine ⟨hzero,hkr,hh,?_⟩
      grind
    · right
      have hv2 : 2≤v := by omega
      have hh := Int.mul_le_mul_of_nonneg_left hv2 (show 0 ≤ p-1 by omega)
      have hvr : v=2 := by
        by_cases heq : v=2
        · exact heq
        have hv3 : 3≤v := by omega
        have hh' := Int.mul_le_mul_of_nonneg_left hv3 (show 0 ≤ p-1 by omega)
        grind
      have hjr : j-r=p-2 := by grind
      have hr1 : r=1 := by omega
      have hj1 : j=p-1 := by omega
      have hkr : k=h-2 := by
        by_cases heq : k=h-2
        · exact heq
        have hkh : k+3 ≤ h := by omega
        have hh' := Int.mul_le_mul_of_nonneg_left hkh (show 0 ≤ p-1 by omega)
        grind
      exact ⟨hone,hvr,hkr,hr1,hj1⟩

theorem surviving_path_three
    (h r j i k v : Int)
    (hr : 1 ≤ r) (hr' : r ≤ 2)
    (hj : 0 ≤ j) (hj' : j ≤ 2)
    (hi : 0 ≤ i) (_hk : 0 ≤ k) (hv : 0 ≤ v)
    (hw : 5*i ≤ 3*v) (hfirst : i=1 → 3≤v)
    (hbudget : k+v ≤ h)
    (hstep : 2*h+r-j ≤ 3*i+2*k) :
    (i=0 ∧ k=h ∧ v=0 ∧ r≤j) ∨
    (i=3 ∧ v=5 ∧ k=h-5 ∧ r=1 ∧ j=2) := by
  have hib : i ≤ 3 := by omega
  have hic : i=0 ∨ i=1 ∨ i=2 ∨ i=3 := by omega
  rcases hic with h0 | h1 | h2 | h3
  · left; omega
  · have hv3 := hfirst h1
    omega
  · omega
  · right; omega

/-- A path with no p-step has total deficit sum(j_i-1). The final
    reduction is legal automatically when the starting residue is positive. -/
theorem terminal_reduction_legal (p r j d : Int)
    (hr : 1 ≤ r) (_hd : 0 ≤ d) (hs : d ≤ j-r) :
    p ≤ j + (p-1-d) := by omega

#print axioms digit_root_iff
#print axioms one_digit
#print axioms one_compatible_zero
#print axioms binary_base
#print axioms binary_second_class
#print axioms binary_candidates
#print axioms binary_low_valuation
#print axioms surviving_path_large_prime
#print axioms surviving_path_three
#print axioms terminal_reduction_legal
end Mahler149
