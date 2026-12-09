import Std

namespace DeadZoneLowerTail41

/-- The extra allowance has a reserve of r units. A suffix A-step spends one. -/
def bound (d q r x : Nat) : Nat := x + (d*x/q - r)

theorem bound_ge (d q r x : Nat) : x ≤ bound d q r x := by
  simp [bound]

theorem bound_mono (d q r x y : Nat) (h : x ≤ y) :
    bound d q r x ≤ bound d q r y := by
  have hd : d*x/q ≤ d*y/q := Nat.div_le_div_right (Nat.mul_le_mul_left d h)
  unfold bound
  omega

theorem bound_shift (d q r x : Nat) :
    bound d q r x + 1 ≤ bound d q r (x+1) := by
  have hd : d*x/q ≤ d*(x+1)/q := Nat.div_le_div_right (Nat.mul_le_mul_left d (by omega))
  unfold bound
  omega

theorem bound_spend (d q r x : Nat) :
    bound d q r x ≤ bound d q (r-1) x := by
  unfold bound
  omega

-- Initial flip: p*y >= q*(t+r) guarantees t is within the reserve bound.
theorem flip_bound (d q r t y : Nat) (hq : 0 < q)
    (h : q*(t+r) ≤ (q+d)*y) : t ≤ bound d q r y := by
  have hdiv := (Nat.le_div_iff_mul_le hq).2 (show (t+r)*q ≤ (q+d)*y by
    rw [Nat.mul_comm (t+r) q]; exact h)
  have he : (q+d)*y/q = y + d*y/q := by
    rw [Nat.add_mul, Nat.mul_add_div hq]
  rw [he] at hdiv
  unfold bound
  omega

-- The exact suffix Hall inequality, now for every positive rational scale.
theorem reserve_tail_capacity (d q r X Z a : Nat) (hq : 0 < q)
    (hr : 0 < r) (ha : a ≤ X) (hz : Z ≤ bound d q r X) :
    q*(Z+1 - bound d q (r-1) a) ≤ (q+d)*(X+1-a) := by
  have hmono : d*a/q ≤ d*X/q := Nat.div_le_div_right (Nat.mul_le_mul_left d ha)
  have hX : q*(d*X/q) ≤ d*X := by
    rw [Nat.mul_comm q (d*X/q)]; exact Nat.div_mul_le_self _ _
  have hA := Nat.mod_add_div (d*a) q
  have hmod := Nat.mod_lt (d*a) hq
  have hsplit : d*X = d*a + d*(X-a) := by
    rw [← Nat.mul_add]; congr 1; omega
  have hR : (q+d)*(X+1-a) = q*(X-a) + d*(X-a) + q + d := by
    have he : X+1-a = (X-a)+1 := by omega
    rw [he, Nat.mul_add, Nat.add_mul, Nat.mul_one]; omega
  rw [hR]
  by_cases hc : r ≤ d*a/q
  · have hh : Z+1 - bound d q (r-1) a ≤ (X-a)+(d*X/q-d*a/q) := by
      unfold bound at *
      omega
    have hmul := Nat.mul_le_mul_left q hh
    rw [Nat.mul_add, Nat.mul_sub_left_distrib q (d*X/q) (d*a/q)] at hmul
    omega
  · have hsmall : bound d q (r-1) a = a := by
      unfold bound; omega
    have hqa : d*a < r*q := (Nat.div_lt_iff_lt_mul hq).1 (by omega)
    have he : q*(d*X/q-r) ≤ d*(X-a) := by
      rw [Nat.mul_sub_left_distrib, Nat.mul_comm q r]
      omega
    have hh : Z+1 - a ≤ (X-a)+(d*X/q-r)+1 := by
      unfold bound at hz
      omega
    rw [hsmall]
    have hmul := Nat.mul_le_mul_left q hh
    rw [Nat.mul_add, Nat.mul_add, Nat.mul_one] at hmul
    omega

-- Generic greedy placement of disjoint rows of length q in columns of width p.
def finish (q : Nat) (low : Nat → Nat) : Nat → Nat
  | 0 => 0
  | y+1 => max (finish q low y) (low (y+1)) + q

theorem prefix_finish (q p : Nat) (low : Nat → Nat) (hqp : q ≤ p)
    (hl : ∀ t, low (t+1) ≤ p*t) (y : Nat) : finish q low y ≤ p*y := by
  induction y with
  | zero => simp [finish]
  | succ y ih =>
    simp only [finish, Nat.mul_succ]
    have hh := hl y
    omega

theorem suffix_finish (q N P : Nat) (low : Nat → Nat)
    (hzero : q*N ≤ P)
    (hl : ∀ t, 1 ≤ t → t ≤ N → low t + q*(N+1-t) ≤ P) :
    ∀ y, y ≤ N → finish q low y + q*(N-y) ≤ P := by
  intro y
  induction y with
  | zero => simp [finish, hzero]
  | succ y ih =>
    intro hy
    have hi := ih (by omega)
    have hj := hl (y+1) (by omega) hy
    have h1 : N-y = (N-(y+1))+1 := by omega
    have h2 : N+1-(y+1) = N-y := by omega
    rw [h2, h1, Nat.mul_add, Nat.mul_one] at hj
    rw [h1, Nat.mul_add, Nat.mul_one] at hi
    simp only [finish]
    omega

#print axioms bound_ge
#print axioms bound_mono
#print axioms bound_shift
#print axioms bound_spend
#print axioms flip_bound
#print axioms reserve_tail_capacity
#print axioms prefix_finish
#print axioms suffix_finish

-- All endpoint inequalities and monotonicity are exact natural-number tests.
structure Block where
  p : Nat
  q : Nat
  duration : Nat
  deriving Repr

def cert (bn bd period reserve : Nat) (num den h prevP prevQ : Nat) : List Block → Bool
  | [] => h == period
  | b::bs =>
    let n := num * b.p^b.duration
    let d := den * (b.p-b.q)^b.duration
    let i := h+b.duration
    (b.q > 0) && (b.p > b.q) && (b.duration > 0) &&
      (b.q ≤ reserve*(b.p-b.q)) &&
      ((prevQ == 0) || (b.p*prevQ ≤ prevP*b.q)) &&
      (n*b.p^i*bd^period ≤ d*b.q^i*bn^period) &&
      cert bn bd period reserve n d i b.p b.q bs

def blocks2 : List Block := [
  ⟨480,1,28⟩, ⟨671,10,14⟩, ⟨287,10,10⟩, ⟨86,5,9⟩,
  ⟨119,10,9⟩, ⟨227,25,9⟩, ⟨729,100,8⟩, ⟨152,25,8⟩,
  ⟨261,50,7⟩, ⟨457,100,8⟩, ⟨203,50,8⟩, ⟨183,50,8⟩,
  ⟨167,50,7⟩, ⟨153,50,8⟩, ⟨283,100,7⟩, ⟨66,25,7⟩,
  ⟨247,100,7⟩, ⟨58,25,8⟩, ⟨219,100,7⟩, ⟨207,100,7⟩,
  ⟨393,200,7⟩, ⟨1869,1000,7⟩, ⟨1783,1000,6⟩, ⟨213,125,7⟩,
  ⟨1631,1000,6⟩, ⟨391,250,6⟩, ⟨751,500,6⟩, ⟨289,200,6⟩,
  ⟨1391,1000,6⟩, ⟨1341,1000,5⟩, ⟨647,500,5⟩, ⟨5,4,5⟩]

def blocks15_8 : List Block := [
  ⟨1158,1,91⟩, ⟨144,1,38⟩, ⟨1461,25,29⟩, ⟨673,20,24⟩,
  ⟨114,5,23⟩, ⟨847,50,21⟩, ⟨267,20,20⟩, ⟨2193,200,19⟩,
  ⟨4637,500,19⟩, ⟨4011,500,19⟩, ⟨7061,1000,18⟩, ⟨788,125,18⟩,
  ⟨1423,250,18⟩, ⟨5189,1000,18⟩, ⟨596,125,18⟩, ⟨1103,250,17⟩,
  ⟨2053,500,18⟩, ⟨96,25,17⟩, ⟨451,125,17⟩, ⟨3403,1000,18⟩,
  ⟨3221,1000,17⟩, ⟨1529,500,17⟩, ⟨2911,1000,17⟩, ⟨2779,1000,17⟩,
  ⟨1329,500,16⟩, ⟨2547,1000,17⟩, ⟨1223,500,17⟩, ⟨2353,1000,16⟩,
  ⟨1133,500,17⟩, ⟨1093,500,16⟩, ⟨264,125,16⟩, ⟨1021,500,16⟩,
  ⟨19769,10000,16⟩, ⟨9579,5000,16⟩, ⟨2323,1250,15⟩, ⟨9021,5000,16⟩,
  ⟨1753,1000,15⟩, ⟨3409,2000,15⟩, ⟨8293,5000,15⟩, ⟨16149,10000,14⟩,
  ⟨7867,5000,14⟩, ⟨7669,5000,14⟩, ⟨187,125,14⟩, ⟨14599,10000,14⟩,
  ⟨7127,5000,13⟩, ⟨13923,10000,12⟩, ⟨6803,5000,13⟩, ⟨6651,5000,12⟩,
  ⟨1301,1000,11⟩, ⟨12729,10000,12⟩, ⟨623,500,10⟩, ⟨12201,10000,11⟩,
  ⟨11953,10000,10⟩, ⟨5857,5000,9⟩, ⟨5743,5000,9⟩, ⟨11267,10000,8⟩,
  ⟨11059,10000,7⟩, ⟨5431,5000,7⟩, ⟨26691,25000,6⟩, ⟨105039,100000,5⟩,
  ⟨103467,100000,5⟩, ⟨102083,100000,3⟩, ⟨1009529,1000000,3⟩, ⟨501001,500000,1⟩]

set_option maxRecDepth 10000 in
set_option exponentiation.threshold 5000 in
set_option maxHeartbeats 0 in
theorem schedule2_certificate : cert 2 1 256 4 1 1 0 0 0 blocks2 = true := by decide

set_option maxRecDepth 10000 in
set_option exponentiation.threshold 5000 in
set_option maxHeartbeats 0 in
theorem schedule15_8_certificate : cert 15 8 1024 500 1 1 0 0 0 blocks15_8 = true := by decide

#print axioms schedule2_certificate
#print axioms schedule15_8_certificate

end DeadZoneLowerTail41
