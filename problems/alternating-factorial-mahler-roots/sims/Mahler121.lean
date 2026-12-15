import Std

namespace Mahler121

def units (p k : Nat) : Nat :=
  (((List.range (p*k)).map (fun i => i+1)).filter (fun i => i % p != 0)).prod

def term (p k : Nat) : Int :=
  if (k/p)%2 = 0 then Int.ofNat (units p k) else -(Int.ofNat (units p k))

def S (p n : Nat) : Int :=
  ((List.range n).map (fun k => term p (k+1))).sum

set_option maxRecDepth 10000 in
set_option maxHeartbeats 0 in
theorem binary_base : S 2 32 % 512 = 256 ∧ S 2 16 % 256 = 0 := by decide

set_option maxRecDepth 10000 in
set_option maxHeartbeats 0 in
theorem binary_disks : ((List.range 32).filter (fun r => S 2 r % 64 == 0)) = [0,16] := by decide

set_option maxRecDepth 10000 in
set_option maxHeartbeats 0 in
theorem binary_other_residues : ∀ r : Fin 32,
  (r.val % 2 = 1 → S 2 r.val % 2 = 1) ∧
  (r.val % 4 = 2 → S 2 r.val % 4 = 2) ∧
  (r.val % 8 = 4 → S 2 r.val % 16 = 8) ∧
  (r.val % 16 = 8 → S 2 r.val % 64 = 32) := by decide

-- The source and forward-difference signs agree, including m=1.
theorem source_sign (m j h : Nat) (hj : j < m) :
  (m+h+1+j)%2 = (m-1-j+h)%2 := by omega

-- A digit correction over any integral radix; primality is not used.
theorem digit_correction (p : Nat) (hp : 0 < p) (z : Int) :
    ∃ t : Nat, (t < p ∧ (z + t) % (p : Int) = 0) ∧ (∀ y : Nat, y < p ∧ (z + y) % (p : Int) = 0 → y = t) := by
  let t := (-z % (p : Int)).toNat
  have hnon : 0 ≤ -z % (p : Int) := Int.emod_nonneg _ (by omega)
  have hlt : -z % (p : Int) < (p : Int) := Int.emod_lt_of_pos _ (by omega)
  have ht : (t : Int) = -z % (p : Int) := Int.toNat_of_nonneg hnon
  refine ⟨t, ⟨by omega, ?_⟩, ?_⟩
  · rw [ht, Int.add_comm]
    rw [Int.emod_add_emod, show -z + z = 0 by omega, Int.zero_emod]
  · intro y hy
    have heq : (z + (y : Int)) % (p : Int) = (z + -z) % (p : Int) := by rw [show z + -z = 0 by omega, Int.zero_emod]; exact hy.2
    have hh := Int.emod_add_cancel_left.mp heq
    rw [Int.emod_eq_of_lt (by omega) (by omega)] at hh
    omega

-- Congruence on a disk after normalization. For odd primes apply with
-- f(x)=S_p(r+p*x); for binary disks with f(x)=S_2(r+32*x)/256.
def LiftLaw (p : Nat) (f : Nat → Int) : Prop :=
  ∀ n j t : Nat, (↑(p^j * p) : Int) ∣
    f (n+p^j*t) - (f n + (↑(p^j * t) : Int))

def RootAt (p : Nat) (f : Nat → Int) (j x : Nat) : Prop :=
  x < p^j ∧ (↑(p^j) : Int) ∣ f x

-- Finite root lifts: existence, uniqueness, and compatibility are proved,
-- not assumed as an axiom about finite surjections.
theorem unique_root_at (p : Nat) (hp : 0 < p) (f : Nat → Int)
    (h : LiftLaw p f) (j : Nat) :
    ∃ x : Nat, RootAt p f j x ∧ ∀ y, RootAt p f j y → y = x := by
  induction j with
  | zero =>
    refine ⟨0, ⟨by simp, by simp⟩, ?_⟩
    intro y hy
    have := hy.1
    simp at this
    omega
  | succ j ih =>
    obtain ⟨x, ⟨hx, hdiv⟩, huniq⟩ := ih
    let q := p^j
    have hq : 0 < q := Nat.pow_pos hp
    have hqI : (q : Int) ≠ 0 := by omega
    obtain ⟨z, hz⟩ := hdiv
    change f x = (q : Int) * z at hz
    obtain ⟨t, ⟨ht, htmod⟩, htuniq⟩ := digit_correction p hp z
    let a := x+q*t
    have ha : a < q*p := by
      have hm := Nat.mul_le_mul_left q (show t+1 ≤ p by omega)
      rw [Nat.mul_succ] at hm
      change x+q*t < q*p
      change x < q at hx
      omega
    have hstep := h x j t
    change (↑(q*p) : Int) ∣ f a - (f x + (↑(q*t) : Int)) at hstep
    have hsum : (↑(q*p) : Int) ∣ f x + (↑(q*t) : Int) := by
      have hzt : (p : Int) ∣ z + (t : Int) := Int.dvd_iff_emod_eq_zero.mpr htmod
      have hmul := Int.mul_dvd_mul_left (q : Int) hzt
      rw [hz, Int.natCast_mul, Int.natCast_mul, ← Int.mul_add]
      exact hmul
    have hroot := (Int.dvd_iff_dvd_of_dvd_sub hstep).mpr hsum
    refine ⟨a, ⟨by simpa [Nat.pow_succ, q] using ha, by simpa [Nat.pow_succ, q] using hroot⟩, ?_⟩
    intro y hy
    obtain ⟨hylt, hyd⟩ := hy
    have hylt' : y < q*p := by simpa [q,Nat.pow_succ] using hylt
    have hyd' : (↑(q*p) : Int) ∣ f y := by simpa [q,Nat.pow_succ] using hyd
    let b := y%q
    let c := y/q
    have hb : b < q := Nat.mod_lt y hq
    have hc : c < p := (Nat.div_lt_iff_lt_mul hq).2 (by simpa [Nat.mul_comm] using hylt')
    have hybc : b+q*c = y := Nat.mod_add_div y q
    have hstep' := h b j c
    change (↑(q*p) : Int) ∣ f (b+q*c) - (f b + (↑(q*c) : Int)) at hstep'
    rw [hybc] at hstep'
    have hd := (Int.dvd_iff_dvd_of_dvd_sub hstep').mp hyd'
    have hqsum : (q : Int) ∣ f b + (↑(q*c) : Int) :=
      Int.dvd_trans (by rw [Int.natCast_mul]; exact Int.dvd_mul_right _ _) hd
    have hqb : (q : Int) ∣ f b := by
      apply (Int.dvd_add_left (show (q : Int) ∣ (↑(q*c) : Int) by rw [Int.natCast_mul]; exact Int.dvd_mul_right _ _)).mp
      exact hqsum
    have hbx : b = x := huniq b ⟨hb,hqb⟩
    rw [hbx, hz, Int.natCast_mul, Int.natCast_mul, ← Int.mul_add] at hd
    have hcmod : (z + (c : Int)) % (p : Int) = 0 :=
      Int.dvd_iff_emod_eq_zero.mp ((Int.mul_dvd_mul_iff_left hqI).mp hd)
    have hct := htuniq c ⟨hc,hcmod⟩
    change y = x+q*t
    calc
      y = b+q*c := hybc.symm
      _ = x+q*t := by rw [hbx,hct]

-- Congruence descends from level j+1 to j.
theorem root_reduces (p : Nat) (hp : 0 < p) (f : Nat → Int)
    (h : LiftLaw p f) (j y : Nat) (hy : RootAt p f (j+1) y) :
    RootAt p f j (y % p^j) := by
  let q := p^j
  let b := y%q
  let c := y/q
  have hq : 0 < q := Nat.pow_pos hp
  have hybc : b+q*c = y := Nat.mod_add_div y q
  have hyd : (↑(q*p) : Int) ∣ f y := by simpa [q,Nat.pow_succ] using hy.2
  have hstep := h b j c
  change (↑(q*p) : Int) ∣ f (b+q*c) - (f b + (↑(q*c) : Int)) at hstep
  rw [hybc] at hstep
  have hd := (Int.dvd_iff_dvd_of_dvd_sub hstep).mp hyd
  have hqsum : (q : Int) ∣ f b + (↑(q*c) : Int) :=
    Int.dvd_trans (by rw [Int.natCast_mul]; exact Int.dvd_mul_right _ _) hd
  have hqb : (q : Int) ∣ f b := by
    apply (Int.dvd_add_left (show (q : Int) ∣ (↑(q*c) : Int) by rw [Int.natCast_mul]; exact Int.dvd_mul_right _ _)).mp
    exact hqsum
  exact ⟨Nat.mod_lt y hq, hqb⟩

-- A point of the inverse limit Z/(p^j Z), the standard model of Z_p.
structure RadixPoint (p : Nat) where
  res : Nat → Nat
  bound : ∀ j, res j < p^j
  compatible : ∀ j, res (j+1) % p^j = res j

theorem RadixPoint.ext {p : Nat} {x y : RadixPoint p} (h : x.res = y.res) : x = y := by
  cases x
  cases y
  cases h
  rfl

def RadixRoot (p : Nat) (f : Nat → Int) (x : RadixPoint p) : Prop :=
  ∀ j, (↑(p^j) : Int) ∣ f (x.res j)

-- Unique root as a genuine compatible inverse-limit point.
theorem unique_radix_root (p : Nat) (hp : 0 < p) (f : Nat → Int)
    (h : LiftLaw p f) :
    ∃ x : RadixPoint p, RadixRoot p f x ∧ ∀ y : RadixPoint p, RadixRoot p f y → y = x := by
  classical
  let a := fun j => Classical.choose (unique_root_at p hp f h j)
  have ha (j : Nat) : RootAt p f j (a j) ∧ ∀ y, RootAt p f j y → y = a j :=
    Classical.choose_spec (unique_root_at p hp f h j)
  let x : RadixPoint p := ⟨a, fun j => (ha j).1.1,
    fun j => (ha j).2 _ (root_reduces p hp f h j _ (ha (j+1)).1)⟩
  refine ⟨x, fun j => (ha j).1.2, ?_⟩
  intro y hy
  have he : y.res = x.res := funext (fun j => (ha j).2 _ ⟨y.bound j,hy j⟩)
  exact RadixPoint.ext he

-- Algebra for the new analytic-radius theorem, including p=2 where
-- the ordinary slope-one coefficient estimate is insufficient.
theorem binary_step_ratio (r x : Int) :
    -(4*x+2*r+1)*(4*x+2*r+3)-1 =
      -4*(r+1)^2 - 16*(r+1)*x - 16*x^2 := by grind

-- Three times the coefficient valuation minus four times the degree.
-- The binary step polynomial has coefficient valuations >= 2,4,4.
theorem binary_weight (d v : Nat) (hd : d ≤ 2)
    (h : (d = 0 → 2 ≤ v) ∧ (d = 1 → 4 ≤ v) ∧ (d = 2 → 4 ≤ v)) :
    4*d + 4 ≤ 3*v := by omega

theorem odd_weight (d v : Nat) (h : (d = 0 → 2 ≤ v) ∧ (0 < d → 2*d ≤ v)) :
    d+1 ≤ v := by omega

-- Iterating the one-step congruence gives the full lifting hypothesis.
theorem lift_law_of_step (p : Nat) (f : Nat → Int)
    (h : ∀ n j : Nat, (↑(p^j*p) : Int) ∣ f (n+p^j) - (f n + (↑(p^j) : Int))) :
    LiftLaw p f := by
  intro n j t
  induction t with
  | zero => simp
  | succ t ih =>
    have hh := h (n+p^j*t) j
    have hsum := Int.dvd_add hh ih
    rw [Nat.mul_succ, ← Nat.add_assoc, Int.natCast_add]
    have he : f (n+p^j*t+p^j) - (f (n+p^j*t) + (↑(p^j) : Int)) +
        (f (n+p^j*t) - (f n + (↑(p^j*t) : Int))) =
        f (n+p^j*t+p^j) - (f n + ((↑(p^j*t) : Int) + (↑(p^j) : Int))) := by omega
    rw [he] at hsum
    exact hsum

#print axioms binary_base
#print axioms binary_disks
#print axioms binary_other_residues
#print axioms source_sign
#print axioms digit_correction
#print axioms unique_root_at
#print axioms root_reduces
#print axioms unique_radix_root
#print axioms binary_step_ratio
#print axioms binary_weight
#print axioms odd_weight
#print axioms lift_law_of_step

end Mahler121
