import Std

namespace CatenaryPeriod40

/-- Integer ceiling division, valid for positive denominator. -/
def ceilD (x k : Int) : Int := -((-x) / k)

theorem ceil_le_iff (x k m : Int) (hk : 0 < k) :
    ceilD x k <= m ↔ x <= m*k := by
  unfold ceilD
  have H := Int.le_ediv_iff_mul_le (a := -m) (b := -x) hk
  rw [Int.neg_mul] at H
  omega

theorem ceil_spec (x k : Int) (hk : 0 < k) :
    x <= ceilD x k * k ∧ (ceilD x k - 1)*k < x := by
  constructor
  · exact (ceil_le_iff x k (ceilD x k) hk).1 (Int.le_refl _)
  · have H := (ceil_le_iff x k (ceilD x k - 1) hk).2
    by_cases hn : (ceilD x k - 1)*k < x
    · exact hn
    · have H' := H (by omega)
      omega

theorem ceil_add_mul (x k b : Int) (hk : k ≠ 0) :
    ceilD (x+b*k) k = ceilD x k+b := by
  unfold ceilD
  have H : -(x+b*k) = -x+(-b)*k := by
    rw [Int.neg_mul]
    omega
  rw [H, Int.add_mul_ediv_right _ _ hk]
  omega

theorem ceil_monotone (x y k : Int) (hk : 0 < k) (hxy : x <= y) :
    ceilD x k <= ceilD y k := by
  exact (ceil_le_iff x k _ hk).2 (Int.le_trans hxy (ceil_spec y k hk).1)

theorem ceil_increment (x a k : Int) (hk : 0 < k) (_ha : 0 <= a) :
    a/k <= ceilD (x+a) k-ceilD x k ∧
    ceilD (x+a) k-ceilD x k <= ceilD a k := by
  have hp := Int.ediv_mul_le a (show k ≠ 0 by omega)
  have hq := (ceil_spec a k hk).1
  have h1 := ceil_monotone (x+(a/k)*k) (x+a) k hk (by omega)
  have h2 := ceil_monotone (x+a) (x+(ceilD a k)*k) k hk (by omega)
  rw [ceil_add_mul _ _ _ (by omega)] at h1 h2
  omega

/-- A nonempty proper initial cyclic interval has no nontrivial translation symmetry. -/
theorem cyclic_prefix_stabilizer (a ell t : Nat) (hell : 0 < ell) (ha : ell < a)
    (H : ∀ n : Nat, n % a < ell ↔ (n+t) % a < ell) : a ∣ t := by
  have ht := (H 0).1 (by simpa using hell)
  simp only [Nat.zero_add] at ht
  have hd : t % a = 0 := by
    by_cases hn : t % a = 0
    · exact hn
    · exfalso
      let n := ell-t%a
      have hn0 : n < ell := by dsimp [n]; omega
      have hn1 : n < a := by omega
      have hsum : n+t%a = ell := by dsimp [n]; omega
      have hx := (H n).1 (by simpa [Nat.mod_eq_of_lt hn1] using hn0)
      rw [Nat.add_mod, Nat.mod_eq_of_lt hn1, hsum, Nat.mod_eq_of_lt ha] at hx
      omega
  exact Nat.dvd_of_mod_eq_zero hd

/-- Finite telescoping: an eventual constant shift is constant under any iteration. -/
theorem iterate_shift (F : Nat → Int) (j N : Nat) (c : Int)
    (H : ∀ n, N <= n → F (n+j) = F n+c) (n b : Nat) (hn : N <= n) :
    F (n+b*j)=F n+(b : Int)*c := by
  induction b with
  | zero => simp
  | succ b ih =>
    have he : n+(b+1)*j = (n+b*j)+j := by simp [Nat.add_mul, Nat.add_assoc]
    rw [he, H _ (by omega), ih, Int.natCast_succ, Int.add_mul, Int.one_mul]
    omega

/-- The ceiling sequence with step a and denominator k. -/
def layer (r a k : Int) (t : Nat) : Int := ceilD (r+a*(t : Int)) k

theorem layer_shift_k (r a : Int) (k j n : Nat) (hk : 0 < k) :
    layer r a k (n+k*j)=layer r a k n+a*(j : Int) := by
  unfold layer
  simp only [Int.natCast_add, Int.natCast_mul, Int.mul_add]
  rw [show r+(a*(n : Int)+a*((k : Int)*(j : Int))) =
      (r+a*(n : Int))+(a*(j : Int))*(k : Int) by
    rw [Int.mul_comm (k : Int) (j : Int), ← Int.mul_assoc, ← Int.add_assoc]]
  exact ceil_add_mul _ _ _ (by omega)

/-- The actual ceiling pattern cannot have a shift whose mean is nonintegral. -/
theorem integer_mean_shift (r a : Int) (k j N : Nat) (c : Int) (hk : 0 < k)
    (H : ∀ n, N <= n → layer r a k (n+j)=layer r a k n+c) :
    (k : Int)*c=a*(j : Int) := by
  have h1 := iterate_shift (layer r a k) j N c H N k (Nat.le_refl _)
  have h2 := layer_shift_k r a k j N hk
  omega

/-- Primitive ceiling period divides every possible eventual index shift. -/
theorem primitive_ceiling_shift (r : Int) (a k j N : Nat) (c : Int) (hk : 0 < k)
    (H : ∀ n, N <= n → layer r a k (n+j)=layer r a k n+c) :
    k / Nat.gcd k a ∣ j := by
  have hm := integer_mean_shift r a k j N c hk H
  have hd : k ∣ a*j := by
    apply Int.natCast_dvd_natCast.mp
    refine ⟨c, ?_⟩
    simpa [Int.natCast_mul] using hm.symm
  let g := Nat.gcd k a
  have hkg : g*(k/g)=k := Nat.mul_div_cancel' (Nat.gcd_dvd_left k a)
  have hag : g*(a/g)=a := Nat.mul_div_cancel' (Nat.gcd_dvd_right k a)
  have hg : 0 < g := Nat.gcd_pos_of_pos_left a hk
  have hc : Nat.Coprime (k/g) (a/g) := Nat.gcd_div_gcd_div_gcd_of_pos_left hk
  obtain ⟨w, hw⟩ := hd
  have he : g*((a/g)*j)=g*((k/g)*w) := by
    rw [← Nat.mul_assoc, ← Nat.mul_assoc, hag, hkg, hw]
  have hh : (a/g)*j=(k/g)*w := Nat.eq_of_mul_eq_mul_left hg he
  apply Nat.Coprime.dvd_of_dvd_mul_right hc
  exact ⟨w, by simpa [Nat.mul_comm j (a/g)] using hh⟩

/-- A constant q-shift in d*t+h*L_t forces a constant ceiling shift. -/
def qLayer (r a h d : Int) (k t : Nat) : Int := d*(t : Int)+h*layer r a k t

theorem q_shift_ceiling (r a h d p : Int) (k j N : Nat) (hh : 0 < h)
    (H : ∀ n, N <= n → qLayer r a h d k (n+j)=qLayer r a h d k n+p) :
    ∃ c : Int, ∀ n, N <= n → layer r a k (n+j)=layer r a k n+c := by
  refine ⟨layer r a k (N+j)-layer r a k N, ?_⟩
  intro n hn
  have h1 := H n hn
  have h2 := H N (Nat.le_refl _)
  unfold qLayer at h1 h2
  simp only [Int.natCast_add, Int.mul_add] at h1 h2
  have he : h*(layer r a k (n+j)-layer r a k n)=
      h*(layer r a k (N+j)-layer r a k N) := by
    simp only [Int.mul_sub]
    omega
  have hc := Int.eq_of_mul_eq_mul_left (show h ≠ 0 by omega) he
  omega

/-- The actual shifted ceiling imposes the divisibility on a q-layer shift. -/
theorem q_shift_index_divides (r h d p : Int) (a k j N : Nat) (hh : 0 < h) (hk : 0 < k)
    (H : ∀ n, N <= n → qLayer r a h d k (n+j)=qLayer r a h d k n+p) :
    k / Nat.gcd k a ∣ j := by
  obtain ⟨c,hc⟩ := q_shift_ceiling r a h d p k j N hh H
  exact primitive_ceiling_shift r a k j N c hk hc

/-- Exact q-shift after an integer number of k-period blocks. -/
theorem q_shift_k (r a h d : Int) (k j n : Nat) (hk : 0 < k) :
    qLayer r a h d k (n+k*j)=qLayer r a h d k n+(k : Int)*d*(j : Int)+h*a*(j : Int) := by
  unfold qLayer
  rw [layer_shift_k r a k j n hk]
  simp only [Int.natCast_add, Int.natCast_mul, Int.mul_add, Int.mul_assoc]
  rw [← Int.mul_assoc d (k : Int) (j : Int), Int.mul_comm d (k : Int), Int.mul_assoc]
  omega

end CatenaryPeriod40

#print axioms CatenaryPeriod40.ceil_le_iff
#print axioms CatenaryPeriod40.ceil_spec
#print axioms CatenaryPeriod40.ceil_add_mul
#print axioms CatenaryPeriod40.ceil_monotone
#print axioms CatenaryPeriod40.ceil_increment
#print axioms CatenaryPeriod40.cyclic_prefix_stabilizer
#print axioms CatenaryPeriod40.iterate_shift
#print axioms CatenaryPeriod40.layer_shift_k
#print axioms CatenaryPeriod40.integer_mean_shift
#print axioms CatenaryPeriod40.primitive_ceiling_shift
#print axioms CatenaryPeriod40.q_shift_ceiling
#print axioms CatenaryPeriod40.q_shift_index_divides
#print axioms CatenaryPeriod40.q_shift_k
