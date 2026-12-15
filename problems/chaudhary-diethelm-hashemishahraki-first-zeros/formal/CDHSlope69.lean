import Std

/-! Rational interval semantics for the finite derivative series in the
2024 CDH first-zero conjectures. No axiom for special functions: the
analytic series, tail and pi/log/digamma input enclosures are external
lemmas in the manuscript. These theorems certify the finite rational
inequality for every permitted input, not only a Boolean computation. -/
namespace CDH69
set_option maxHeartbeats 2000000
structure Box where
  lo : Rat
  hi : Rat

def Holds (b : Box) (x : Rat) : Prop := b.lo ≤ x ∧ x ≤ b.hi

def point (x : Rat) : Box := ⟨x,x⟩
def plus (a b : Box) : Box := ⟨a.lo+b.lo,a.hi+b.hi⟩
def neg (a : Box) : Box := ⟨-a.hi,-a.lo⟩
def minus (a b : Box) : Box := plus a (neg b)

def mul (a b : Box) : Box :=
  ⟨min (min (a.lo*b.lo) (a.lo*b.hi)) (min (a.hi*b.lo) (a.hi*b.hi)),
   max (max (a.lo*b.lo) (a.lo*b.hi)) (max (a.hi*b.lo) (a.hi*b.hi))⟩

theorem point_sound (x : Rat) : Holds (point x) x := by
  exact ⟨Rat.le_refl,Rat.le_refl⟩

theorem plus_sound {a b : Box} {x y : Rat} (hx : Holds a x) (hy : Holds b y) :
    Holds (plus a b) (x+y) := by
  unfold Holds plus at *; dsimp at *; grind

theorem neg_sound {a : Box} {x : Rat} (hx : Holds a x) : Holds (neg a) (-x) := by
  unfold Holds neg at *; dsimp at *; grind

theorem minus_sound {a b : Box} {x y : Rat} (hx : Holds a x) (hy : Holds b y) :
    Holds (minus a b) (x-y) := by
  have h := plus_sound hx (neg_sound hy)
  unfold minus; simpa [Rat.sub_eq_add_neg] using h

theorem min_left (x y : Rat) : min x y ≤ x := by rw [Rat.min_def]; split <;> grind
theorem min_right (x y : Rat) : min x y ≤ y := by rw [Rat.min_def]; split <;> grind
theorem left_max (x y : Rat) : x ≤ max x y := by rw [Rat.max_def]; split <;> grind
theorem right_max (x y : Rat) : y ≤ max x y := by rw [Rat.max_def]; split <;> grind

theorem mul_interval (l x h y : Rat) (hl : l ≤ x) (hh : x ≤ h) :
    (l*y ≤ x*y ∧ x*y ≤ h*y) ∨ (h*y ≤ x*y ∧ x*y ≤ l*y) := by
  by_cases hy : 0 ≤ y
  · exact Or.inl ⟨Rat.mul_le_mul_of_nonneg_right hl hy,Rat.mul_le_mul_of_nonneg_right hh hy⟩
  · have hy' : 0 ≤ -y := by grind
    have h1 := Rat.mul_le_mul_of_nonneg_right hl hy'
    have h2 := Rat.mul_le_mul_of_nonneg_right hh hy'
    have e1 : l*(-y)=-(l*y) := by grind
    have e2 : x*(-y)=-(x*y) := by grind
    have e3 : h*(-y)=-(h*y) := by grind
    rw [e1,e2] at h1; rw [e2,e3] at h2
    exact Or.inr ⟨by grind,by grind⟩

theorem mul_sound {a b : Box} {x y : Rat} (hx : Holds a x) (hy : Holds b y) :
    Holds (mul a b) (x*y) := by
  unfold Holds at hx hy ⊢
  unfold mul; dsimp
  have h1 := mul_interval a.lo x a.hi b.lo hx.1 hx.2
  have h2 := mul_interval a.lo x a.hi b.hi hx.1 hx.2
  have h3 := mul_interval b.lo y b.hi x hy.1 hy.2
  have c1 : b.lo*x=x*b.lo := by grind
  have c2 : b.hi*x=x*b.hi := by grind
  have c3 : y*x=x*y := by grind
  rw [c1,c2,c3] at h3
  -- All four corners are bounded by the nested min/max.
  have l1 := Rat.le_trans (min_left (min (a.lo*b.lo) (a.lo*b.hi)) (min (a.hi*b.lo) (a.hi*b.hi))) (min_left (a.lo*b.lo) (a.lo*b.hi))
  have l2 := Rat.le_trans (min_left (min (a.lo*b.lo) (a.lo*b.hi)) (min (a.hi*b.lo) (a.hi*b.hi))) (min_right (a.lo*b.lo) (a.lo*b.hi))
  have l3 := Rat.le_trans (min_right (min (a.lo*b.lo) (a.lo*b.hi)) (min (a.hi*b.lo) (a.hi*b.hi))) (min_left (a.hi*b.lo) (a.hi*b.hi))
  have l4 := Rat.le_trans (min_right (min (a.lo*b.lo) (a.lo*b.hi)) (min (a.hi*b.lo) (a.hi*b.hi))) (min_right (a.hi*b.lo) (a.hi*b.hi))
  have u1 := Rat.le_trans (left_max (a.lo*b.lo) (a.lo*b.hi)) (left_max (max (a.lo*b.lo) (a.lo*b.hi)) (max (a.hi*b.lo) (a.hi*b.hi)))
  have u2 := Rat.le_trans (right_max (a.lo*b.lo) (a.lo*b.hi)) (left_max (max (a.lo*b.lo) (a.lo*b.hi)) (max (a.hi*b.lo) (a.hi*b.hi)))
  have u3 := Rat.le_trans (left_max (a.hi*b.lo) (a.hi*b.hi)) (right_max (max (a.lo*b.lo) (a.lo*b.hi)) (max (a.hi*b.lo) (a.hi*b.hi)))
  have u4 := Rat.le_trans (right_max (a.hi*b.lo) (a.hi*b.hi)) (right_max (max (a.lo*b.lo) (a.lo*b.hi)) (max (a.hi*b.lo) (a.hi*b.hi)))
  rcases h1 with h1|h1 <;> rcases h2 with h2|h2 <;> rcases h3 with h3|h3 <;> exact ⟨by grind,by grind⟩

def powB (a : Box) (n : Nat) : Box := ⟨a.lo^n,a.hi^n⟩

theorem pow_mono_nonneg (x y : Rat) (hx : 0 ≤ x) (hxy : x ≤ y) (n : Nat) : x^n ≤ y^n := by
  have hy : 0 ≤ y := Rat.le_trans hx hxy
  induction n with
  | zero => simp [Rat.pow_zero]
  | succ n ih =>
    rw [Rat.pow_succ,Rat.pow_succ]
    have hp : 0 ≤ y^n := Rat.pow_nonneg hy
    exact Rat.le_trans (Rat.mul_le_mul_of_nonneg_right ih hx) (Rat.mul_le_mul_of_nonneg_left hxy hp)

theorem pow_sound {a : Box} {x : Rat} (h0 : 0 ≤ a.lo) (hx : Holds a x) (n : Nat) : Holds (powB a n) (x^n) :=
  ⟨pow_mono_nonneg a.lo x h0 hx.1 n, pow_mono_nonneg x a.hi (Rat.le_trans h0 hx.1) hx.2 n⟩

def fact : Nat → Nat
  | 0 => 1
  | n+1 => (n+1)*fact n

def harmonic : Nat → Rat
  | 0 => 0
  | n+1 => harmonic n + 1/(n+1 : Nat)

-- Digamma(n) = psi(2) + H_(n-1) - 1, for integer n>=1.
def psiVal (p : Rat) (n : Nat) : Rat := p + harmonic (n-1) - 1

def psiBox (p : Box) (n : Nat) : Box := minus (plus p (point (harmonic (n-1)))) (point 1)

theorem psi_sound {p : Box} {v : Rat} (h : Holds p v) (n : Nat) : Holds (psiBox p n) (psiVal v n) :=
  minus_sound (plus_sound h (point_sound _)) (point_sound _)

-- beta0 is 1 or 2, dbeta is 0 for fixed beta, 1 for beta=alpha.
def term (t l p : Rat) (beta0 dbeta k : Nat) : Rat :=
  let z := 2*k+beta0
  let a := (1 : Rat)/(fact (z-1) : Nat)
  let q := (k : Rat)*l - ((k+dbeta : Nat) : Rat)*psiVal p z
  let v := (t^(2*k)*a)*q
  if k%2=0 then v else -v

def termB (t l p : Box) (beta0 dbeta k : Nat) : Box :=
  let z := 2*k+beta0
  let a := point ((1 : Rat)/(fact (z-1) : Nat))
  let q := minus (mul (point (k : Rat)) l) (mul (point ((k+dbeta : Nat) : Rat)) (psiBox p z))
  let v := mul (mul (powB t (2*k)) a) q
  if k%2=0 then v else neg v

theorem term_sound {t l p : Box} {tv lv pv : Rat} (ht0 : 0 ≤ t.lo) (ht : Holds t tv) (hl : Holds l lv) (hp : Holds p pv)
    (beta0 dbeta k : Nat) : Holds (termB t l p beta0 dbeta k) (term tv lv pv beta0 dbeta k) := by
  unfold termB term
  have hq := minus_sound (mul_sound (point_sound (k : Rat)) hl)
      (mul_sound (point_sound ((k+dbeta : Nat) : Rat)) (psi_sound hp (2*k+beta0)))
  have hv := mul_sound (mul_sound (pow_sound ht0 ht (2*k)) (point_sound ((1 : Rat)/(fact (2*k+beta0-1) : Nat)))) hq
  split
  · exact hv
  · exact neg_sound hv

def sumTerms (t l p : Rat) (beta0 dbeta : Nat) : Nat → Rat
  | 0 => 0
  | n+1 => sumTerms t l p beta0 dbeta n + term t l p beta0 dbeta n

def sumB (t l p : Box) (beta0 dbeta : Nat) : Nat → Box
  | 0 => point 0
  | n+1 => plus (sumB t l p beta0 dbeta n) (termB t l p beta0 dbeta n)

theorem sum_sound {t l p : Box} {tv lv pv : Rat} (ht0 : 0 ≤ t.lo) (ht : Holds t tv) (hl : Holds l lv) (hp : Holds p pv)
    (beta0 dbeta n : Nat) : Holds (sumB t l p beta0 dbeta n) (sumTerms tv lv pv beta0 dbeta n) := by
  induction n with
  | zero => exact point_sound 0
  | succ n ih => exact plus_sound ih (term_sound ht0 ht hl hp beta0 dbeta n)

end CDH69

namespace CDH69
set_option maxRecDepth 100000
set_option maxHeartbeats 0

-- Outward decimal constants, independently checked by the rational code.
def T1 : Box := ⟨15707963267948966192313/10^22,15707963267948966192314/10^22⟩
def T2 : Box := ⟨31415926535897932384626/10^22,31415926535897932384627/10^22⟩
def L1 : Box := ⟨4515827052894548647261/10^22,4515827052894548647262/10^22⟩
def L2 : Box := ⟨11447298858494001741434/10^22,11447298858494001741435/10^22⟩
def P2 : Box := ⟨4227843350984671393934/10^22,4227843350984671393935/10^22⟩
def rem : Box := ⟨-1/10^20,1/10^20⟩

-- The remainder bounds for every t<=22/7 follow from the ratio test;
-- this checks the rational majorant (including the t factor if desired).
theorem tail_bound : (10*20^2 : Rat)*(22/7)^41/(fact 40 : Nat) < 1/10^20 := by decide +kernel

def slope1B : Box := neg (plus (sumB T1 L1 P2 1 0 20) rem)
def slope2B : Box := neg (mul T2 (plus (sumB T2 L2 P2 2 0 20) rem))
def slopeAB : Box := neg (mul T2 (plus (sumB T2 L2 P2 2 1 20) rem))

theorem slope1_lo : -1292915552370/10^13 < slope1B.lo := by decide +kernel
theorem slope1_hi : slope1B.hi < -1292915552369/10^13 := by decide +kernel
theorem slope2_lo : 10416858116364/10^13 < slope2B.lo := by decide +kernel
theorem slope2_hi : slope2B.hi < 10416858116365/10^13 := by decide +kernel
theorem slopeA_lo : -8102512403461/10^13 < slopeAB.lo := by decide +kernel
theorem slopeA_hi : slopeAB.hi < -8102512403460/10^13 := by decide +kernel

theorem lt_le {a b c : Rat} (h1 : a < b) (h2 : b ≤ c) : a < c := by
  rw [Rat.lt_iff_le_and_not_ge] at h1 ⊢
  exact ⟨Rat.le_trans h1.1 h2, fun h => h1.2 (Rat.le_trans h2 h)⟩

theorem le_lt {a b c : Rat} (h1 : a ≤ b) (h2 : b < c) : a < c := by
  rw [Rat.lt_iff_le_and_not_ge] at h2 ⊢
  exact ⟨Rat.le_trans h1 h2.1, fun h => h2.2 (Rat.le_trans h h1)⟩

-- Exact disproof conditional only on the analytical derivative identity,
-- certified tail and independently enclosed constants. The quantified t,l,p
-- are arbitrary rational representatives, not single midpoint values.
theorem slope2_enclosure (t l p r : Rat) (ht : Holds T2 t) (hl : Holds L2 l) (hp : Holds P2 p) (hr : Holds rem r) :
  10416858116364/10^13 < -(t*(sumTerms t l p 2 0 20+r)) ∧
  -(t*(sumTerms t l p 2 0 20+r)) < 10416858116365/10^13 := by
  have ht0 : 0 ≤ T2.lo := by decide +kernel
  have h : Holds slope2B (-(t*(sumTerms t l p 2 0 20+r))) :=
    neg_sound (mul_sound ht (plus_sound (sum_sound ht0 ht hl hp 2 0 20) hr))
  exact ⟨lt_le slope2_lo h.1,le_lt h.2 slope2_hi⟩

theorem slope2_not_one (t l p r : Rat) (ht : Holds T2 t) (hl : Holds L2 l) (hp : Holds P2 p) (hr : Holds rem r) :
  -(t*(sumTerms t l p 2 0 20+r)) ≠ 1 := by
  have h := (slope2_enclosure t l p r ht hl hp hr).1
  have h1 : (1 : Rat) < 10416858116364/10^13 := by decide +kernel
  grind

theorem slope1_enclosure (t l p r : Rat) (ht : Holds T1 t) (hl : Holds L1 l) (hp : Holds P2 p) (hr : Holds rem r) :
  -1292915552370/10^13 < -(sumTerms t l p 1 0 20+r) ∧
  -(sumTerms t l p 1 0 20+r) < -1292915552369/10^13 := by
  have ht0 : 0 ≤ T1.lo := by decide +kernel
  have h : Holds slope1B (-(sumTerms t l p 1 0 20+r)) :=
    neg_sound (plus_sound (sum_sound ht0 ht hl hp 1 0 20) hr)
  exact ⟨lt_le slope1_lo h.1,le_lt h.2 slope1_hi⟩

theorem slopeA_enclosure (t l p r : Rat) (ht : Holds T2 t) (hl : Holds L2 l) (hp : Holds P2 p) (hr : Holds rem r) :
  -8102512403461/10^13 < -(t*(sumTerms t l p 2 1 20+r)) ∧
  -(t*(sumTerms t l p 2 1 20+r)) < -8102512403460/10^13 := by
  have ht0 : 0 ≤ T2.lo := by decide +kernel
  have h : Holds slopeAB (-(t*(sumTerms t l p 2 1 20+r))) :=
    neg_sound (mul_sound ht (plus_sound (sum_sound ht0 ht hl hp 2 1 20) hr))
  exact ⟨lt_le slopeA_lo h.1,le_lt h.2 slopeA_hi⟩

#print axioms tail_bound
#print axioms slope2_enclosure
#print axioms slope2_not_one
#print axioms slope1_enclosure
#print axioms slopeA_enclosure
end CDH69
