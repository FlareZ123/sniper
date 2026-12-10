import Std
open Lean.Grind
namespace Newton29
set_option maxRecDepth 100000
set_option maxHeartbeats 0
variable {R : Type u} [CommRing R]
attribute [local instance] Semiring.natCast Ring.intCast

def rs (f : Nat → R) : Nat → R
  | 0 => 0
  | n+1 => rs f n + f n

theorem rs_congr (f g : Nat → R) (n : Nat)
    (h : ∀ i, i < n → f i = g i) : rs f n = rs g n := by
  induction n with
  | zero => rfl
  | succ n ih =>
    rw [rs, rs, ih (fun i hi => h i (by omega)), h n (by omega)]

theorem rs_zero (n : Nat) : rs (fun _ => (0:R)) n = 0 := by
  induction n with
  | zero => rfl
  | succ n ih => rw [rs, ih]; grind

theorem rs_add (f g : Nat → R) (n : Nat) :
    rs (fun i => f i + g i) n = rs f n + rs g n := by
  induction n with
  | zero => simp [rs, Semiring.add_zero]
  | succ n ih => simp only [rs, ih]; grind

theorem rs_sub (f g : Nat → R) (n : Nat) :
    rs (fun i => f i - g i) n = rs f n - rs g n := by
  induction n with
  | zero => simp only [rs]; grind
  | succ n ih => simp only [rs, ih]; grind

theorem rs_mul_left (x : R) (f : Nat → R) (n : Nat) :
    rs (fun i => x * f i) n = x * rs f n := by
  induction n with
  | zero => simp [rs, Semiring.mul_zero]
  | succ n ih => simp only [rs, ih]; grind

theorem rs_head (f : Nat → R) (n : Nat) :
    rs f (n+1) = f 0 + rs (fun i => f (i+1)) n := by
  induction n with
  | zero => simp [rs, Semiring.add_zero]; grind
  | succ n ih =>
    change rs f (n+1) + f (n+1) = f 0 + (rs (fun i => f (i+1)) n + f (n+1))
    rw [ih]; grind

/-- Coefficients of product_i (1 - root_i t), in ascending t order. -/
def coeff (roots : List R) (k : Nat) : R :=
  match roots,k with
  | [],0 => 1
  | [],_+1 => 0
  | _::_,0 => 1
  | x::xs,j+1 => coeff xs (j+1) - x * coeff xs j

def power (roots : List R) (k : Nat) : R :=
  match roots with
  | [] => 0
  | x::xs => x^k + power xs k

theorem coeff_zero (roots : List R) : coeff roots 0 = 1 := by cases roots <;> rfl

def conv (c p : Nat → R) (k : Nat) : R := rs (fun i => c i * p (k-i)) k

def update (c : Nat → R) (x : R) : Nat → R
  | 0 => c 0
  | i+1 => c (i+1) - x*c i

theorem coeff_cons (x : R) (xs : List R) :
    coeff (x::xs) = update (coeff xs) x := by
  funext k
  cases k with
  | zero => simp [update, coeff_zero]
  | succ k => rfl

theorem conv_add (c p q : Nat → R) (k : Nat) :
    conv c (fun i => p i + q i) k = conv c p k + conv c q k := by
  unfold conv
  simp only [Semiring.left_distrib, rs_add]

theorem conv_update (c p : Nat → R) (x : R) (k : Nat) :
    conv (update c x) p (k+1) = conv c p (k+1) - x * conv c p k := by
  unfold conv
  rw [rs_head (fun i => update c x i * p (k+1-i)) k,
      rs_head (fun i => c i * p (k+1-i)) k]
  simp only [update, Nat.sub_zero, Nat.add_sub_add_right]
  have he : rs (fun i => (c (i+1) - x*c i) * p (k-i)) k =
      rs (fun i => c (i+1)*p (k-i) - x*(c i*p (k-i))) k := by
    apply rs_congr; intro i _; grind
  rw [he, rs_sub, rs_mul_left]
  grind

theorem geom_step (c : Nat → R) (x : R) (k : Nat) :
    conv c (fun i => x^i) (k+1) - x*conv c (fun i => x^i) k = x*c k := by
  unfold conv
  rw [rs]
  have he : rs (fun i => c i*x^(k+1-i)) k = x*rs (fun i => c i*x^(k-i)) k := by
    rw [← rs_mul_left]
    apply rs_congr; intro i hi
    have h : k+1-i = (k-i)+1 := by omega
    rw [h, Semiring.pow_succ]
    grind
  rw [he]
  have h : k+1-k=1 := by omega
  simp only [h, Semiring.pow_one]
  grind

/-- Newton's identities, all orders, in every commutative ring. -/
theorem newton (roots : List R) (k : Nat) :
    conv (coeff roots) (power roots) k = -(Nat.cast k : R)*coeff roots k := by
  induction roots generalizing k with
  | nil =>
    cases k with
    | zero => simp [conv,rs,Semiring.natCast_zero]; grind
    | succ k => simp only [conv,power,coeff,Semiring.mul_zero,rs_zero]
  | cons x xs ih =>
    cases k with
    | zero => simp [conv,rs,Semiring.natCast_zero]; grind
    | succ k =>
      rw [coeff_cons]
      change conv (update (coeff xs) x) (fun i => x^i + power xs i) (k+1) =
        -(Nat.cast (k+1):R)*update (coeff xs) x (k+1)
      rw [conv_add, conv_update, conv_update, ih (k+1), ih k]
      have hg := geom_step (coeff xs) x k
      rw [Semiring.natCast_succ]
      simp only [update]
      grind

theorem power_zero (roots : List R) : power roots 0 = (roots.length : R) := by
  induction roots with
  | nil => simp [power, Semiring.natCast_zero]
  | cons x xs ih => simp only [power, Semiring.pow_zero, ih, List.length_cons,
      Semiring.natCast_succ]; grind

theorem newton_rec (roots : List R) (k : Nat) :
    power roots (k+1) = -(Nat.cast (k+1):R)*coeff roots (k+1) -
      rs (fun i => coeff roots (i+1)*power roots (k-i)) k := by
  have h := newton roots (k+1)
  unfold conv at h
  rw [rs_head] at h
  simp only [coeff_zero, Semiring.one_mul, Nat.sub_zero, Nat.add_sub_add_right] at h
  grind

theorem rs_mul_right (f : Nat → R) (x : R) (n : Nat) :
    rs (fun i => f i*x) n = rs f n*x := by
  induction n with
  | zero => simp [rs, Semiring.zero_mul]
  | succ n ih => simp only [rs, ih]; grind

def eval (a : Nat → R) (n : Nat) (x : R) : R := rs (fun i => a i*x^i) n

def hankel (a p : Nat → R) (n : Nat) : R :=
  rs (fun i => rs (fun j => a i*a j*p (i+j)) n) n

theorem hankel_add (a p q : Nat → R) (n : Nat) :
    hankel a (fun i => p i+q i) n = hankel a p n + hankel a q n := by
  unfold hankel
  simp only [Semiring.left_distrib, rs_add]

theorem hankel_one (a : Nat → R) (x : R) (n : Nat) :
    hankel a (fun i => x^i) n = (eval a n x)^2 := by
  unfold hankel eval
  have he : ∀ i, rs (fun j => a i*a j*x^(i+j)) n =
      (a i*x^i)*rs (fun j => a j*x^j) n := by
    intro i
    rw [← rs_mul_left]
    apply rs_congr; intro j _
    rw [Semiring.pow_add]; grind
  simp only [he, rs_mul_right, Semiring.pow_two]

def squares (roots : List R) (a : Nat → R) (n : Nat) : R :=
  match roots with
  | [] => 0
  | x::xs => (eval a n x)^2 + squares xs a n

theorem hankel_squares (roots : List R) (a : Nat → R) (n : Nat) :
    hankel a (power roots) n = squares roots a n := by
  induction roots with
  | nil => simp [hankel,power,squares,Semiring.mul_zero,rs_zero]
  | cons x xs ih =>
    change hankel a (fun i => x^i + power xs i) n = _
    rw [hankel_add, hankel_one, ih]; rfl

open Std in
theorem squares_nonneg [LE R] [LT R] [LawfulOrderLT R] [IsLinearOrder R]
    [OrderedRing R] (roots : List R) (a : Nat → R) (n : Nat) :
    0 ≤ squares roots a n := by
  induction roots with
  | nil => exact le_refl _
  | cons x xs ih =>
    change 0 ≤ (eval a n x)^2 + squares xs a n
    have h := OrderedRing.sq_nonneg (a := eval a n x)
    have hh := OrderedAdd.add_le_add h ih
    simpa [Semiring.add_zero] using hh

open Std in
theorem hankel_nonneg [LE R] [LT R] [LawfulOrderLT R] [IsLinearOrder R]
    [OrderedRing R] (roots : List R) (a : Nat → R) (n : Nat) :
    0 ≤ hankel a (power roots) n := by
  rw [hankel_squares]
  exact squares_nonneg roots a n

/-- Integer-to-ring casts commute with the finite sums used by the certificate. -/
theorem cast_rs (f : Nat → Int) (n : Nat) :
    ((rs f n : Int) : R) = rs (fun i => ((f i : Int) : R)) n := by
  induction n with
  | zero => exact Ring.intCast_zero
  | succ n ih => simp only [rs, Ring.intCast_add, ih]

theorem coeff_scale (roots : List R) (a : R) (k : Nat) :
    coeff (roots.map (fun x => a*x)) k = a^k*coeff roots k := by
  induction roots generalizing k with
  | nil => cases k <;> simp [coeff,Semiring.pow_zero,Semiring.mul_zero,Semiring.one_mul]
  | cons x xs ih =>
    cases k with
    | zero => simp [coeff_zero,Semiring.pow_zero,Semiring.one_mul]
    | succ k => simp only [List.map_cons, coeff, ih, Semiring.pow_succ]; grind

#print axioms rs_congr
#print axioms coeff_cons
#print axioms conv_update
#print axioms geom_step
#print axioms newton
#print axioms newton_rec
#print axioms hankel_nonneg
#print axioms cast_rs
#print axioms coeff_scale
end Newton29
open Lean.Grind Newton29

/-! Independent finite certificate for A2's rank-two independence polytope.
    Uses the first 19 descending coefficients only. No native_decide. -/
namespace Hankel29
set_option maxRecDepth 1000000
set_option maxHeartbeats 0

def choose (n k : Nat) : Nat :=
  if k > n then 0 else
    (List.range (min k (n-k))).foldl (fun u i => u * (n-i) / (i+1)) 1

/-- The coefficient of z^(564-k), counting omissions from the first two
classes. Slack bit e is present iff e=1. -/
def tail (k : Nat) : Nat :=
  let j := 564-k
  ((List.range 2).flatMap fun e =>
    (List.range (min 3 k + 1)).flatMap fun i =>
      (List.range (min 561 (k-i) + 1)).map fun l =>
        if 3-i+e <= j && 561-l+e <= j && e+564-i-l <= 2*j then
          choose 3 i * choose 561 l * choose 600 (2*j-(e+564-i-l))
        else 0).sum

/-- Compute Newton sums for roots of the monic integer polynomial whose roots
are -H times the roots of the original h* polynomial. -/
def signedCoeff (hs : List Nat) (i : Nat) : Int :=
  (-1 : Int)^i * Int.ofNat (hs[i]?.getD 0) * (Int.ofNat (hs[0]?.getD 0))^(i-1)

def nextMoment (hs : List Nat) (ms : List Int) : Int :=
  let k := ms.length;
  - (Int.ofNat k) * signedCoeff hs k -
    (((List.range (k-1)).map fun i =>
      signedCoeff hs (i+1) * (ms[k-i-1]?.getD 0)).sum)

def moments (hs : List Nat) : List Int :=
  (List.range 18).foldl (fun ms _ => ms ++ [nextMoment hs ms]) [564]

def z : List Int := [0,-20,1200,-22050,173974,-657448,1116551,-343920,-1170359,1000000]

def numerator (hs : List Nat) : Int :=
  let ms := moments hs
  let D := 1000 * Int.ofNat (hs[0]?.getD 0)
  ((List.range 10).flatMap fun i => (List.range 10).map fun l =>
    (z[i]?.getD 0) * (z[l]?.getD 0) * (ms[i+l]?.getD 0) * D^(18-i-l)).sum

def hs : List Nat := (List.range 19).map tail

theorem top : tail 0 = 154278020159555327732501953305232285288099477163116660878900 := by decide

theorem exact_negative : numerator hs < 0 := by decide

#print axioms top
#print axioms exact_negative

def M (k : Nat) : Int := ((moments hs)[k]?).getD 0

def B (i : Nat) : Int := (z[i]?.getD 0) * (1000 * Int.ofNat (hs[0]?.getD 0))^(9-i)

def cert : Int := hankel B M 10

theorem base_moment : M 0 = 564 := by decide

theorem moment_recurrence : ∀ k : Fin 18,
    M (k.val+1) = -(Int.ofNat (k.val+1))*signedCoeff hs (k.val+1) -
      rs (fun i => signedCoeff hs (i+1)*M (k.val-i)) k.val := by decide

theorem cert_negative : cert < 0 := by decide

open Std
variable {R : Type u} [CommRing R]
attribute [local instance] Semiring.natCast Ring.intCast

theorem moment_match (roots : List R) (hlen : roots.length = 564)
    (hc : ∀ i, 1 ≤ i → i ≤ 18 → coeff roots i = ((signedCoeff hs i : Int) : R))
    (k : Nat) (hk : k ≤ 18) : power roots k = ((M k : Int) : R) := by
  induction k using Nat.strongRecOn with
  | ind k ih =>
    cases k with
    | zero => rw [power_zero,hlen,base_moment,Ring.intCast_ofNat]; exact (Semiring.ofNat_eq_natCast (α := R) 564).symm
    | succ k =>
      have hsum : rs (fun i => coeff roots (i+1)*power roots (k-i)) k =
          rs (fun i => ((signedCoeff hs (i+1) : Int) : R) * ((M (k-i) : Int) : R)) k := by
        apply rs_congr
        intro i hi
        rw [hc _ (by omega) (by omega), ih _ (by omega) (by omega)]
      rw [newton_rec, hc _ (by omega) hk, hsum]
      have h := congrArg (fun x : Int => (x:R)) (moment_recurrence ⟨k,by omega⟩)
      simp only [Ring.intCast_sub,Ring.intCast_neg,Ring.intCast_mul, Int.ofNat_eq_natCast, Ring.intCast_natCast,
        cast_rs] at h
      rw [h]

theorem cast_cert : (cert : R) = hankel (fun i => ((B i : Int) : R)) (fun k => ((M k : Int) : R)) 10 := by
  unfold cert hankel
  rw [cast_rs]
  apply rs_congr; intro i _
  rw [cast_rs]
  apply rs_congr; intro j _
  simp only [Ring.intCast_mul]

theorem no_scaled_factorization [LE R] [LT R] [LawfulOrderLT R] [IsLinearOrder R]
    [OrderedRing R] (roots : List R) (hlen : roots.length = 564)
    (hc : ∀ i, 1 ≤ i → i ≤ 18 → coeff roots i = ((signedCoeff hs i : Int) : R)) : False := by
  have hmatch : hankel (fun i => ((B i : Int) : R)) (power roots) 10 = (cert : R) := by
    rw [cast_cert]
    unfold hankel
    apply rs_congr; intro i hi
    apply rs_congr; intro j hj
    rw [moment_match roots hlen hc _ (by omega)]
  have h := hankel_nonneg roots (fun i => ((B i : Int) : R)) 10
  rw [hmatch] at h
  exact (Preorder.not_ge_of_lt (OrderedRing.neg_intCast_of_neg (R := R) cert cert_negative)) h

/-- The actual monic factorization of h* would imply these first 18 coefficient
relations. No list in any linearly ordered commutative ring can satisfy them. -/
theorem no_factorization [LE R] [LT R] [LawfulOrderLT R] [IsLinearOrder R]
    [OrderedRing R] (roots : List R) (hlen : roots.length = 564)
    (hc : ∀ i, 1 ≤ i → i ≤ 18 → ((hs[0]?.getD 0 : Nat) : R)*coeff roots i =
        ((hs[i]?.getD 0 : Nat) : R)) : False := by
  let H : R := ((hs[0]?.getD 0 : Nat) : R)
  apply no_scaled_factorization (roots.map fun x => (-H)*x)
  · simpa only [List.length_map] using hlen
  · intro i hi hb
    rw [coeff_scale]
    cases i with
    | zero => omega
    | succ i =>
      have h := hc (i+1) (by omega) hb
      unfold signedCoeff
      simp only [Ring.intCast_mul,Ring.intCast_pow,Ring.intCast_neg,Ring.intCast_one,
        Int.ofNat_eq_natCast,Ring.intCast_natCast,Nat.add_sub_cancel]
      change (-H)^(i+1)*coeff roots (i+1) = (-1:R)^(i+1)*((hs[i+1]?.getD 0 : Nat):R)*H^i
      have he : -H = (-1:R)*H := by grind
      rw [he,CommSemiring.mul_pow,Semiring.pow_succ H]
      change H * coeff roots (i+1) = _ at h
      grind

#print axioms base_moment
#print axioms moment_recurrence
#print axioms cert_negative
#print axioms moment_match
#print axioms no_scaled_factorization
#print axioms no_factorization
end Hankel29
