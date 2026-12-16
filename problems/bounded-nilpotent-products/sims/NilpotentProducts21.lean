import Std

set_option maxRecDepth 20000
set_option maxHeartbeats 0

namespace NilpotentProducts21

-- Independent concrete certificate, using a recursive Pascal coefficient
-- recurrence rather than A72's factorial quotient.
def C (n : Nat) : Nat → Nat
  | 0 => 1
  | k+1 => C n k * (n-k) / (k+1)

def convolution (p : Nat) (a b : Nat → Nat) (i : Nat) : Nat :=
  ((List.range (i+1)).foldl (fun s j => s + a j * b (i-j)) 0) % p

def h : Nat → Nat := fun i => if i ≤ 41 then (C 41 i * 3^(41-i)) % 729 else 0
def c : Nat → Nat := fun i => if i = 0 then 27 else 0
def x : Nat → Nat := fun i => if i = 41 then 1 else 0

theorem c_square : ∀ i : Fin 81, convolution 729 c c i.val = 0 := by decide
theorem x_square : ∀ i : Fin 81, convolution 729 x x i.val = 0 := by decide
theorem h_square : ∀ i : Fin 81, convolution 729 h h i.val = 0 := by decide
theorem three_product : convolution 729 (convolution 729 c x) h 80 = 243 := by decide
theorem distinct_c_x : c 0 ≠ x 0 := by decide
theorem distinct_h_x : h 40 ≠ x 40 := by decide
theorem distinct_h_c : h 41 ≠ c 41 := by decide

-- The fixed-prime mixed characteristic construction needs valuation slack,
-- not a unit binomial coefficient. Here v denotes that binomial valuation.
theorem valuation_slack (d ell B j v : Nat) (hd : 1 ≤ d)
    (hB : ell*(j+v) < B) : (d-1)*B+ell*(j+v) < d*B := by
  have h : (d-1)*B+B = d*B := by
    calc
      (d-1)*B+B = (d-1)*B+1*B := by simp
      _ = ((d-1)+1)*B := by rw [Nat.add_mul]
      _ = d*B := by congr 1; omega
  omega

-- If p^u >= d, a nonzero division remainder yields digit capacity.
-- q = d*b+s, 1<=s<d; t=d*ell-1.  No primality is needed here.
theorem high_digit_capacity (d ell b s : Nat)
    (hs : 1 ≤ s) :
    (d*ell-1)*b ≤ ell*(d*b+s-1) := by
  have h1 : (d*ell-1)*b ≤ (d*ell)*b :=
    Nat.mul_le_mul_right b (Nat.sub_le ..)
  have h2 : d*b ≤ d*b+s-1 := by omega
  have h3 := Nat.mul_le_mul_left ell h2
  have e : (d*ell)*b = ell*(d*b) := by ac_rfl
  rw [e] at h1
  exact Nat.le_trans h1 h3

-- Low-digit sufficient bound: multiplying the ceiling estimate by d
-- avoids rational numbers.  This is the only estimate needed for small p^u.
theorem low_digit_capacity (d ell t a q : Nat) (hd : 0 < d)
    (he : 1 ≤ ell) (ht : t+1=d*ell)
    (ha : d*a ≤ q+d-1) (hq : t*(d-1)+d*ell ≤ q) :
    t*a ≤ ell*(q-1) := by
  have hd1 : d*(t*a) ≤ t*(q+d-1) := by
    have h := Nat.mul_le_mul_left t ha
    simpa [Nat.mul_left_comm, Nat.mul_comm, Nat.mul_assoc] using h
  have hq1 : 0 < q := by
    have hde : 0 < d*ell := Nat.mul_pos hd (by omega)
    omega
  have hdsub : d-1+1=d := by omega
  have hqsub : q-1+1=q := by omega
  have e1 : t*(q+d-1) = t*q+t*(d-1) := by
    have h : q+d-1 = q+(d-1) := by omega
    rw [h, Nat.mul_add]
  have e2 : d*(ell*(q-1))+d*ell = (d*ell)*q := by
    calc
      d*(ell*(q-1))+d*ell = (d*ell)*(q-1)+(d*ell)*1 := by rw [Nat.mul_assoc, Nat.mul_one]
      _ = (d*ell)*(q-1+1) := by rw [Nat.mul_add]
      _ = (d*ell)*q := by rw [hqsub]
  have e3 : (d*ell)*q = t*q+q := by rw [← ht, Nat.add_mul, Nat.one_mul]
  apply Nat.le_of_mul_le_mul_left _ hd
  omega

-- If a = (q+r)/d and q = p^u(d*b+s), with s<d and r<p^u,
-- then floor(a/p^u)=b.  Stated as a quotient interval to avoid division by zero.
theorem digit_floor_interval (d u a b s r : Nat) (hd : 0 < d) (_hu : 0 < u)
    (hs : s < d) (hr : r < u) (ha : d*a = u*(d*b+s)+r) :
    u*b ≤ a ∧ a < u*(b+1) := by
  have e1 : d*(u*b) = u*(d*b) := by ac_rfl
  have e2 : u*(d*b+s)+r = u*(d*b)+u*s+r := by rw [Nat.mul_add]
  have e3 : d*(u*(b+1)) = u*(d*b)+u*d := by
    rw [Nat.mul_add, Nat.mul_one, Nat.mul_add]
    ac_rfl
  have hlow : d*(u*b) ≤ d*a := by omega
  have hs1 : s+1 ≤ d := by omega
  have hm := Nat.mul_le_mul_left u hs1
  rw [Nat.mul_add, Nat.mul_one] at hm
  have hhigh : d*a < d*(u*(b+1)) := by omega
  exact ⟨Nat.le_of_mul_le_mul_left hlow hd, Nat.lt_of_mul_lt_mul_left hhigh⟩

-- Concrete fixed-prime mixed characteristic parameters p=2,d=3,ell=1.
-- E=9, M=512, a=171, j=2.  Binomial coefficient is odd and
-- 2^6*2^2*3^2*C(171,2) mod 512 = 256.
theorem binary_cubic_parameters : 3*171 = 512+1 ∧ C 171 2 % 2 = 1 ∧
    (2^6*2^2*3^2*C 171 2) % 512 = 256 := by decide

-- A smaller independent witness for the old original in residue characteristic 2:
-- 8, X^3, 8+4 X^2-X^4 in (Z/64Z)[X]/(X^6).
def smallC : Nat → Nat := fun i => if i = 0 then 8 else 0
def smallX : Nat → Nat := fun i => if i = 3 then 1 else 0
def smallH : Nat → Nat := fun i => if i = 0 then 8 else if i = 2 then 4 else if i = 4 then 63 else 0

theorem binary_small_witness :
    (∀ i : Fin 6, convolution 64 smallC smallC i.val = 0) ∧
    (∀ i : Fin 6, convolution 64 smallX smallX i.val = 0) ∧
    (∀ i : Fin 6, convolution 64 smallH smallH i.val = 0) ∧
    convolution 64 (convolution 64 smallC smallX) smallH 5 = 32 ∧
    smallC 0 ≠ smallX 0 ∧ smallH 2 ≠ smallC 2 ∧ smallH 2 ≠ smallX 2 := by decide

-- A literal instance of the new reciprocal truncated-root construction.
-- These are the coefficients of (1+8T)^(1/2), truncated at degree 8,
-- reduced modulo 256. The identity U^2=1+8T holds through degree 16.
def rootU : Nat → Nat := fun i => ([1,4,248,32,96,128,0,0,0] : List Nat)[i]?.getD 0

theorem root_identity : ∀ i : Fin 17,
    convolution 256 rootU rootU i.val = (if i.val = 0 then 1 else if i.val = 1 then 8 else 0) := by decide

def rootG : Nat → Nat := fun i => if i ≤ 8 then rootU (8-i) else 0
def rootX : Nat → Nat := fun i => if i = 8 then 1 else 0
def rootC : Nat → Nat := fun i => if i = 0 then 16 else 0

theorem binary_root_witness :
    (∀ i : Fin 15, convolution 256 rootC rootC i.val = 0) ∧
    (∀ i : Fin 15, convolution 256 rootX rootX i.val = 0) ∧
    (∀ i : Fin 15, convolution 256 rootG rootG i.val = 0) ∧
    convolution 256 (convolution 256 rootC rootX) rootG 14 = 128 ∧
    rootC 0 ≠ rootX 0 ∧ rootG 7 ≠ rootC 7 ∧ rootG 7 ≠ rootX 7 := by decide

#print axioms c_square
#print axioms x_square
#print axioms h_square
#print axioms three_product
#print axioms distinct_c_x
#print axioms distinct_h_x
#print axioms distinct_h_c
#print axioms valuation_slack
#print axioms high_digit_capacity
#print axioms low_digit_capacity
#print axioms digit_floor_interval
#print axioms binary_cubic_parameters
#print axioms binary_small_witness
#print axioms root_identity
#print axioms binary_root_witness

end NilpotentProducts21
