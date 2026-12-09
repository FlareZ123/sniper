import Std

namespace CrossPrefix3

-- A gap that pays for an entire list of smaller powers as well as a
-- remaining full leading power. All natural bases, all n, no analytic tools.
theorem power_gap_many (X Y n : Nat) (h : Y < X) :
    Y^(n+1) + X^n + n*Y^n <= X^(n+1) := by
  induction n with
  | zero => simp; omega
  | succ n ih =>
    have hp := Nat.pow_le_pow_left (Nat.le_of_lt h) n
    have h1 : Y^(n+1) + (n+1)*Y^n <= X^(n+1) := by
      rw [Nat.add_mul, Nat.one_mul]
      omega
    have h2 := Nat.mul_le_mul_right Y h1
    rw [Nat.add_mul, Nat.mul_assoc, <- Nat.pow_succ Y n, <- Nat.pow_succ Y (n+1)] at h2
    change Y^(n+1+1) + (n+1)*Y^(n+1) <= X^(n+1)*Y at h2
    change Y^(n+1+1) + X^(n+1) + (n+1)*Y^(n+1) <= X^(n+1+1)
    calc
      _ <= X^(n+1)*Y + X^(n+1) := by omega
      _ = X^(n+1)*(Y+1) := by rw [Nat.mul_add, Nat.mul_one]
      _ <= X^(n+1)*X := Nat.mul_le_mul_left _ (by omega)
      _ = X^(n+1+1) := (Nat.pow_succ X (n+1)).symm

-- Bernoulli doubling, proved from the preceding integer gap.
theorem power_doubling (b v : Nat) (hb : 0 < b) (hv : b <= v) :
    2*b^v <= (b+1)^v := by
  cases v with
  | zero => omega
  | succ n =>
    have hg := power_gap_many (b+1) b n (by omega)
    have hp := Nat.pow_le_pow_left (show b <= b+1 by omega) n
    have hq : b^(n+1) <= (n+1)*b^n := by
      rw [Nat.pow_succ, Nat.mul_comm (b^n) b]
      exact Nat.mul_le_mul_right _ hv
    rw [Nat.add_mul, Nat.one_mul] at hq
    omega

theorem amplified (b c v w : Nat) (hb : 0 < b) (hbc : b < c)
    (hv : b <= v) : 2^w * b^(v*w) <= c^(v*w) := by
  have h1 := power_doubling b v hb hv
  have h2 := Nat.pow_le_pow_left (show b+1 <= c by omega) v
  have h3 := Nat.pow_le_pow_left (Nat.le_trans h1 h2) w
  simpa only [Nat.mul_pow, <- Nat.pow_mul] using h3

theorem lt_pow_two (n : Nat) : n < 2^n := by
  induction n with
  | zero => decide
  | succ n ih => rw [Nat.pow_succ]; omega

def psum (f : Nat -> Nat) : Nat -> Nat
  | 0 => 0
  | n+1 => psum f n + f (n+1)

theorem prefix_le_mul (f : Nat -> Nat) (n M : Nat)
    (h : forall i, 0 < i -> i <= n -> f i <= M) : psum f n <= n*M := by
  induction n with
  | zero => simp [psum]
  | succ n ih =>
    simp only [psum, Nat.succ_mul]
    exact Nat.add_le_add (ih (fun i hi hin => h i hi (by omega))) (h (n+1) (by omega) (by omega))

theorem prefix_split (f : Nat -> Nat) (n : Nat) (hn : 0 < n) :
    psum f n = psum f (n-1) + f n := by
  cases n with
  | zero => omega
  | succ n => simp [psum]

def StrictPos (f : Nat -> Nat) : Prop :=
  And (forall i, 0 < i -> 0 < f i) (forall i j, 0 < i -> i < j -> f i < f j)

theorem f_ge (f : Nat -> Nat) (hf : StrictPos f) (n : Nat) : n <= f n := by
  induction n with
  | zero => omega
  | succ n ih =>
    by_cases h : n = 0
    case pos => subst n; exact hf.1 1 (by decide)
    case neg => have hh := hf.2 n (n+1) (by omega) (by omega); omega

theorem f_mono_pos (f : Nat -> Nat) (hf : StrictPos f) {i j : Nat}
    (hi : 0 < i) (hij : i <= j) : f i <= f j := by
  by_cases h : i = j
  case pos => subst j; omega
  case neg => exact Nat.le_of_lt (hf.2 i j hi (by omega))

theorem sub_mul_order {v w : Nat} (hv : 0 < v) (hw : v <= w) :
    (v-1)*w <= v*(w-1) := by
  have h1 := congrArg (fun x : Nat => x*w) (show v-1+1=v by omega)
  have h2 := congrArg (fun x : Nat => v*x) (show w-1+1=w by omega)
  simp only [Nat.add_mul, Nat.one_mul] at h1
  simp only [Nat.mul_add, Nat.mul_one] at h2
  omega

-- Strong no-carry statement. The two maximal terms are the only
-- comparisons needed for both entire psum sums.
theorem prefix_margin (f : Nat -> Nat) (hf : StrictPos f)
    (a b c : Nat) (ha : 0 < a) (hb : 0 < b) (hc : 0 < c)
    (hleft : a^(f a*f b) < c^(f a*f c))
    (hright : b^(f b*f c) < c^(f a*f c)) :
    And (psum (fun i => i^(f i*f b)) a + psum (fun j => j^(f j*f c)) b < c^(f a*f c))
      (psum (fun i => i^(f i*f b)) a + psum (fun j => j^(f j*f c)) b +
        (if f b < f a then (2^(f c)-b)*b^(f b*f c) else (2^(f b)-a)*a^(f a*f b)) <= c^(f a*f c)) := by
  let u := f a
  let v := f b
  let w := f c
  change a^(u*v) < c^(u*w) at hleft
  change b^(v*w) < c^(u*w) at hright
  change And (psum (fun i => i^(f i*v)) a + psum (fun j => j^(f j*w)) b < c^(u*w))
    (psum (fun i => i^(f i*v)) a + psum (fun j => j^(f j*w)) b +
      (if v < u then (2^w-b)*b^(v*w) else (2^v-a)*a^(u*v)) <= c^(u*w))
  have hu : 0 < u := hf.1 a ha
  have hv : 0 < v := hf.1 b hb
  have hw : 0 < w := hf.1 c hc
  have hau : a <= u := f_ge f hf a
  have hbv : b <= v := f_ge f hf b
  have hcw : c <= w := f_ge f hf c
  have lroot : a^v < c^w := by
    apply (Nat.pow_lt_pow_iff_left (n := u) (by omega)).mp
    simpa only [<- Nat.pow_mul, Nat.mul_comm v u, Nat.mul_comm w u] using hleft
  have rroot : b^v < c^u := by
    apply (Nat.pow_lt_pow_iff_left (n := w) (by omega)).mp
    simpa only [<- Nat.pow_mul] using hright
  have bc : b < c := by
    by_cases h : b < c
    case pos => exact h
    case neg =>
      have hcb : c <= b := by omega
      by_cases hca : c <= a
      case pos =>
        have hcv : w <= v := f_mono_pos f hf hc hcb
        have h1 := Nat.pow_le_pow_left hca w
        have h2 := Nat.pow_le_pow_right ha hcv
        omega
      case neg =>
        have hab : a <= b := by omega
        have huv : u <= v := f_mono_pos f hf ha hab
        have h1 := Nat.pow_le_pow_left hcb u
        have h2 := Nat.pow_le_pow_right hb huv
        omega
  have vw : v < w := hf.2 b c hb bc
  have hAsplit := prefix_split (fun i => i^(f i*v)) a ha
  have hBsplit := prefix_split (fun j => j^(f j*w)) b hb
  change psum (fun i => i^(f i*v)) a = psum (fun i => i^(f i*v)) (a-1) + a^(u*v) at hAsplit
  change psum (fun j => j^(f j*w)) b = psum (fun j => j^(f j*w)) (b-1) + b^(v*w) at hBsplit
  by_cases huv : v < u
  case pos =>
    have hApre : psum (fun i => i^(f i*v)) (a-1) <= (a-1)*(a^v)^(u-1) := by
      apply prefix_le_mul
      intro i hi hin
      have hfi : f i < u := hf.2 i a hi (by omega)
      have h1 := Nat.pow_le_pow_left (show i <= a by omega) (f i*v)
      have h2 := Nat.pow_le_pow_right ha (Nat.mul_le_mul_right v (show f i <= u-1 by omega))
      rw [<- Nat.pow_mul, Nat.mul_comm v (u-1)]
      exact Nat.le_trans h1 h2
    have hAcount := Nat.mul_le_mul_right ((a^v)^(u-1)) (show a-1 <= u-1 by omega)
    have hGap := power_gap_many (c^w) (a^v) (u-1) lroot
    have hu1 : u-1+1 = u := by omega
    rw [hu1] at hGap
    have hAA : (a^v)^u = a^(u*v) := by rw [<- Nat.pow_mul, Nat.mul_comm v u]
    have hCC : (c^w)^u = c^(u*w) := by rw [<- Nat.pow_mul, Nat.mul_comm w u]
    rw [hAA, hCC] at hGap
    have hB : psum (fun j => j^(f j*w)) b <= b*b^(v*w) := by
      apply prefix_le_mul
      intro j hj hjb
      have hjv : f j <= v := f_mono_pos f hf hj hjb
      exact Nat.le_trans (Nat.pow_le_pow_left hjb (f j*w)) (Nat.pow_le_pow_right hb (Nat.mul_le_mul_right w hjv))
    have hamp := amplified b c v w hb bc hbv
    have hlt : b < 2^w := by have ht := lt_pow_two w; omega
    have hbpow : 0 < b^(v*w) := Nat.pow_pos hb
    have hprod := Nat.mul_lt_mul_of_pos_right hlt hbpow
    have hcomp : c^(v*w) <= (c^w)^(u-1) := by
      rw [<- Nat.pow_mul, Nat.mul_comm w (u-1)]
      exact Nat.pow_le_pow_right hc (Nat.mul_le_mul_right w (by omega))
    have hm := congrArg (fun x : Nat => x*b^(v*w)) (Nat.sub_add_cancel (Nat.le_of_lt hlt))
    simp only [Nat.add_mul] at hm
    simp only [ite_eq_left huv]
    constructor <;> omega
  case neg =>
    have hab : a <= b := by
      by_cases hh : a <= b
      case pos => exact hh
      case neg => have h := hf.2 b a hb (by omega); omega
    have ac : a < c := by omega
    have hBpre : psum (fun j => j^(f j*w)) (b-1) <= (b-1)*(b^v)^(w-1) := by
      apply prefix_le_mul
      intro j hj hjn
      have hjv : f j < v := hf.2 j b hj (by omega)
      have h1 := Nat.pow_le_pow_left (show j <= b by omega) (f j*w)
      have h2 := Nat.pow_le_pow_right hb (Nat.mul_le_mul_right w (show f j <= v-1 by omega))
      have h3 := Nat.pow_le_pow_right hb (sub_mul_order hv (Nat.le_of_lt vw))
      rw [<- Nat.pow_mul]
      exact Nat.le_trans h1 (Nat.le_trans h2 h3)
    have hBcount := Nat.mul_le_mul_right ((b^v)^(w-1)) (show b-1 <= w-1 by omega)
    have hGap := power_gap_many (c^u) (b^v) (w-1) rroot
    have hw1 : w-1+1 = w := by omega
    rw [hw1] at hGap
    have hBB : (b^v)^w = b^(v*w) := (Nat.pow_mul b v w).symm
    have hCC : (c^u)^w = c^(u*w) := (Nat.pow_mul c u w).symm
    rw [hBB, hCC] at hGap
    have hA : psum (fun i => i^(f i*v)) a <= a*a^(u*v) := by
      apply prefix_le_mul
      intro i hi hia
      have hiu : f i <= u := f_mono_pos f hf hi hia
      exact Nat.le_trans (Nat.pow_le_pow_left hia (f i*v)) (Nat.pow_le_pow_right ha (Nat.mul_le_mul_right v hiu))
    have hamp := amplified a c u v ha ac hau
    have hlt : a < 2^v := by have ht := lt_pow_two v; omega
    have hapow : 0 < a^(u*v) := Nat.pow_pos ha
    have hprod := Nat.mul_lt_mul_of_pos_right hlt hapow
    have hcomp : c^(u*v) <= (c^u)^(w-1) := by
      rw [<- Nat.pow_mul]
      exact Nat.pow_le_pow_right hc (Nat.mul_le_mul_left u (by omega))
    have hm := congrArg (fun x : Nat => x*a^(u*v)) (Nat.sub_add_cancel (Nat.le_of_lt hlt))
    simp only [Nat.add_mul] at hm
    simp only [ite_eq_right huv]
    constructor <;> omega

theorem prefix_lt (f : Nat -> Nat) (hf : StrictPos f)
    (a b c : Nat) (ha : 0 < a) (hb : 0 < b) (hc : 0 < c)
    (hleft : a^(f a*f b) < c^(f a*f c))
    (hright : b^(f b*f c) < c^(f a*f c)) :
    psum (fun i => i^(f i*f b)) a + psum (fun j => j^(f j*f c)) b < c^(f a*f c) :=
  (prefix_margin f hf a b c ha hb hc hleft hright).1

theorem prefix_sign (f : Nat -> Nat) (hf : StrictPos f)
    (a b c : Nat) (ha : 0 < a) (hb : 0 < b) (hc : 0 < c) :
    Iff (psum (fun i => i^(f i*f b)) a + psum (fun j => j^(f j*f c)) b < c^(f a*f c))
      (And (a^(f a*f b) < c^(f a*f c)) (b^(f b*f c) < c^(f a*f c))) := by
  constructor
  case mp =>
    intro h
    have hA := prefix_split (fun i => i^(f i*f b)) a ha
    have hB := prefix_split (fun j => j^(f j*f c)) b hb
    constructor <;> omega
  case mpr =>
    intro h
    exact prefix_lt f hf a b c ha hb hc h.1 h.2

theorem original_sign (a b c : Nat) (ha : 0 < a) (hb : 0 < b) (hc : 0 < c) :
    Iff (a^(a*b) + b^(b*c) < c^(a*c)) (And (a^(a*b) < c^(a*c)) (b^(b*c) < c^(a*c))) := by
  constructor
  case mp => intro h; constructor <;> omega
  case mpr =>
    intro h
    have hf : StrictPos (fun n => n) := by constructor <;> intros <;> assumption
    have hP := prefix_lt (fun n => n) hf a b c ha hb hc h.1 h.2
    have hA := prefix_split (fun i => i^(i*b)) a ha
    have hB := prefix_split (fun j => j^(j*c)) b hb
    change psum (fun i => i^(i*b)) a + psum (fun j => j^(j*c)) b < c^(a*c) at hP
    omega

theorem prefix_no_solution (f : Nat -> Nat) (hf : StrictPos f)
    (a b c : Nat) (ha : 0 < a) (hb : 0 < b) (hc : 0 < c) :
    Not (psum (fun i => i^(f i*f b)) a + psum (fun j => j^(f j*f c)) b = c^(f a*f c)) := by
  intro eq
  have hA := prefix_split (fun i => i^(f i*f b)) a ha
  have hB := prefix_split (fun j => j^(f j*f c)) b hb
  have hAp : 0 < a^(f a*f b) := Nat.pow_pos ha
  have hBp : 0 < b^(f b*f c) := Nat.pow_pos hb
  have hl : a^(f a*f b) < c^(f a*f c) := by omega
  have hr : b^(f b*f c) < c^(f a*f c) := by omega
  have h := prefix_lt f hf a b c ha hb hc hl hr
  omega

-- The full interval envelope includes all subcollections that retain the
-- maximal terms, and all integer perturbations between those endpoints.
theorem envelope_no_solution (f : Nat -> Nat) (hf : StrictPos f)
    (a b c X Y : Nat) (ha : 0 < a) (hb : 0 < b) (hc : 0 < c)
    (hAl : a^(f a*f b) <= X) (hAu : X <= psum (fun i => i^(f i*f b)) a)
    (hBl : b^(f b*f c) <= Y) (hBu : Y <= psum (fun j => j^(f j*f c)) b) :
    Not (X+Y = c^(f a*f c)) := by
  intro eq
  have hAp : 0 < a^(f a*f b) := Nat.pow_pos ha
  have hBp : 0 < b^(f b*f c) := Nat.pow_pos hb
  have h := prefix_lt f hf a b c ha hb hc (by omega) (by omega)
  omega

theorem original_no_solution (a b c : Nat) (ha : 0 < a) (hb : 0 < b) (hc : 0 < c) :
    Not (a^(a*b) + b^(b*c) = c^(a*c)) := by
  intro eq
  have hAp : 0 < a^(a*b) := Nat.pow_pos ha
  have hBp : 0 < b^(b*c) := Nat.pow_pos hb
  have h := (original_sign a b c ha hb hc).2 (by constructor <;> omega)
  omega

#print axioms power_gap_many
#print axioms power_doubling
#print axioms amplified
#print axioms prefix_le_mul
#print axioms prefix_margin
#print axioms prefix_lt
#print axioms prefix_sign
#print axioms original_sign
#print axioms prefix_no_solution
#print axioms envelope_no_solution
#print axioms original_no_solution
end CrossPrefix3
