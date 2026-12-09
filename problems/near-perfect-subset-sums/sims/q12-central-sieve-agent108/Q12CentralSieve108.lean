import Std

namespace Q12CentralSieve108

-- h is one plus the highest digit d with 2*d >= p (or zero if none).
-- v counts outgoing carries in doubling, and out is the final carry.
structure Stats where
  h : Nat
  v : Nat
  out : Bool
  deriving Repr, DecidableEq

def bit (b : Bool) : Nat := if b then 1 else 0

def next (p d : Nat) (c : Bool) : Bool := decide (p <= 2*d + bit c)

def extend (p d : Nat) (c : Bool) (s : Stats) : Stats :=
  ⟨if s.h > 0 then s.h+1 else if 2*d >= p then 1 else 0,
    bit (next p d c) + s.v, s.out⟩

-- Leading zeroes after exhaustion of x contribute no new carries, for p>=2.
def run (p : Nat) : Nat → Nat → Bool → Stats
  | 0, _, c => ⟨0,0,c⟩
  | n+1, x, c =>
    if x == 0 then ⟨0,0,false⟩ else
      extend p (x%p) c (run p n (x/p) (next p (x%p) c))

@[simp] theorem bit_false : bit false = 0 := rfl
@[simp] theorem bit_true : bit true = 1 := rfl

theorem bit_le_one (b : Bool) : bit b <= 1 := by cases b <;> decide

theorem next_zero (p : Nat) (hp : 2 <= p) (c : Bool) : next p 0 c = false := by
  cases c <;> simp [next,bit] <;> omega

theorem run_succ (p n x : Nat) (hp : 2 <= p) (c : Bool) :
    run p (n+1) x c = extend p (x%p) c (run p n (x/p) (next p (x%p) c)) := by
  by_cases hx : x = 0
  · subst x
    rw [Nat.zero_mod,Nat.zero_div,next_zero _ hp]
    cases n <;> simp [run,extend,next_zero _ hp,show ¬ p <= 0 by omega]
  · simp [run,hx]

-- The high digit statistic does not depend on the carry at entry.
theorem run_h_indep (p n x : Nat) (hp : 2 <= p) (a b : Bool) :
    (run p n x a).h = (run p n x b).h := by
  induction n generalizing x a b with
  | zero => rfl
  | succ n ih =>
    rw [run_succ p n x hp,run_succ p n x hp]
    simp only [extend]
    rw [ih (x/p) (next p (x%p) a) (next p (x%p) b)]

-- More incoming carry can only increase the outgoing carries.
theorem next_mono (p d : Nat) (a b : Bool) (hab : bit a <= bit b) :
    bit (next p d a) <= bit (next p d b) := by
  unfold next
  by_cases h : p <= 2*d + bit a
  · have hh : p <= 2*d + bit b := by omega
    simp [h,hh]
  · simp [h]

theorem run_mono (p n x : Nat) (hp : 2 <= p) (a b : Bool) (hab : bit a <= bit b) :
    (run p n x a).v <= (run p n x b).v := by
  induction n generalizing x a b with
  | zero => simp [run]
  | succ n ih =>
    rw [run_succ p n x hp,run_succ p n x hp]
    simp only [extend]
    have he := next_mono p (x%p) a b hab
    exact Nat.add_le_add he (ih (x/p) _ _ he)

theorem run_bound (p n x : Nat) (hp : 2 <= p) (c : Bool) : (run p n x c).v <= n := by
  induction n generalizing x c with
  | zero => simp [run]
  | succ n ih =>
    rw [run_succ p n x hp]
    simp only [extend]
    have h1 := bit_le_one (next p (x%p) c)
    have h2 := ih (x/p) (next p (x%p) c)
    omega

-- Exact concatenation of the low a digits and the next b digits.
def join (a : Nat) (A B : Stats) : Stats :=
  ⟨if B.h=0 then A.h else a+B.h,A.v+B.v,B.out⟩

theorem extend_join (p d a : Nat) (c : Bool) (A B : Stats) :
    extend p d c (join a A B) = join (a+1) (extend p d c A) B := by
  cases A with
  | mk ah av ao =>
    cases B with
    | mk bh bv bo =>
      simp only [extend,join]
      by_cases hh : bh=0
      · simp [hh,Nat.add_assoc]
      · have hb : 0 < bh := by omega
        have hab : 0 < a+bh := by omega
        simp [hh,hab,Nat.add_assoc,Nat.add_left_comm,Nat.add_comm]

theorem run_split (p a b x : Nat) (hp : 2 <= p) (c : Bool) :
    run p (a+b) x c =
      join a (run p a x c) (run p b (x/p^a) (run p a x c).out) := by
  induction a generalizing x c with
  | zero =>
    simp only [Nat.zero_add,Nat.pow_zero,Nat.div_one,run,join]
    cases h : run p b x c with
    | mk hh vv oo => simp
  | succ a ih =>
    rw [Nat.succ_add,run_succ p (a+b) x hp,ih (x/p) (next p (x%p) c),extend_join]
    rw [run_succ p a x hp]
    simp only [extend]
    rw [Nat.div_div_eq_div_mul,Nat.pow_succ,Nat.mul_comm p]

theorem run_high_bound (p a b x : Nat) (hp : 2 <= p) (c : Bool) :
    (run p a x c).h <= (run p (a+b) x c).h := by
  rw [run_split p a b x hp]
  -- highest digit index plus one cannot exceed the number of digits.
  have hb : ∀ n y d, (run p n y d).h <= n := by
    intro n
    induction n with
    | zero => intro y d; simp [run]
    | succ n ih =>
      intro y d
      rw [run_succ p n y hp]
      simp only [extend]
      have H := ih (y/p) (next p (y%p) d)
      split <;> (try split) <;> omega
  have ha := hb a x c
  simp only [join]
  split <;> omega

-- Any cut is legal. The high block uses the maximally favorable incoming bit.
-- At least ell minus its carry count positions are lost in the low block.
theorem sound_high (p n k ell x : Nat) (hp : 2 <= p) (hk : k <= n) (hl : ell <= k)
    (hH : 0 < (run p (n-k) (x/p^k) true).h)
    (hbad : (run p (n-k) (x/p^k) true).h + ell >
      (run p ell x false).v + (run p (n-k) (x/p^k) true).v) :
    (run p n x false).h > (run p n x false).v := by
  let A := run p k x false
  let B := run p (n-k) (x/p^k) A.out
  let C := run p (n-k) (x/p^k) true
  have he : run p n x false = join k A B := by
    have H := run_split p k (n-k) x hp false
    rwa [Nat.add_sub_of_le hk] at H
  have hh : B.h=C.h := run_h_indep _ _ _ hp _ _
  have hv : B.v <= C.v := run_mono _ _ _ hp _ _ (bit_le_one A.out)
  have hA : A.v <= (run p ell x false).v + (k-ell) := by
    have H := run_split p ell (k-ell) x hp false
    rw [Nat.add_sub_of_le hl] at H
    dsimp [A]
    rw [H]
    simp only [join]
    have H2 := run_bound p (k-ell) (x/p^ell) hp (run p ell x false).out
    omega
  change 0<C.h at hH
  change C.h+ell>(run p ell x false).v+C.v at hbad
  rw [he]
  simp only [join]
  rw [ite_eq_right (by omega : B.h ≠ 0)]
  omega

theorem sound_high_digit (p n k x : Nat) (hp : 2 <= p) (hk : k <= n)
    (hH : 0 < (run p (n-k) (x/p^k) true).h) : 0 < (run p n x false).h := by
  have H := run_split p k (n-k) x hp false
  rw [Nat.add_sub_of_le hk] at H
  rw [H]
  simp only [join]
  rw [run_h_indep p (n-k) (x/p^k) hp _ true]
  split <;> omega

-- Computing just the lower n digits of the integer or of its residue is equivalent.
theorem run_mod (p n x : Nat) (hp : 2 <= p) (c : Bool) :
    run p n (x % p^n) c = run p n x c := by
  induction n generalizing x c with
  | zero => rfl
  | succ n ih =>
    rw [run_succ _ _ _ hp,run_succ _ _ _ hp]
    have hd : p ∣ p^(n+1) := ⟨p^n,by rw [Nat.pow_succ,Nat.mul_comm]⟩
    rw [Nat.mod_mod_of_dvd _ hd]
    rw [Nat.pow_succ,Nat.mul_comm (p^n) p,Nat.mod_mul_right_div_self]
    rw [ih]

-- All the arithmetic below concerns the forced central binary shape.
def shape (L j : Nat) : Nat := 2^L+2^j-1

def fuel (L : Nat) : Nat := L+2

def cut (L : Nat) : Nat := L*63/100-24

def cutLow (L : Nat) : Nat := min 24 (cut L)

def tEnd (L : Nat) : Nat := L-50

theorem cut_le (L : Nat) : cut L <= fuel L := by unfold cut fuel; omega

theorem cutLow_le (L : Nat) : cutLow L <= cut L := Nat.min_le_right _ _

def top (L j : Nat) : Stats := run 3 (fuel L-cut L) (shape L j / 3^cut L) true

def bottom (L j : Nat) : Stats := run 3 (cutLow L) (shape L j % 3^cutLow L) false

def full (L j p : Nat) : Stats := run p (fuel L) (shape L j) false

def primePass (L j p : Nat) : Bool :=
  let S := full L j p
  decide (S.h <= S.v)

def exactTest (L j : Nat) : Bool :=
  let S := full L j 3
  decide (S.h <= S.v) && (L%2 != j%2 || S.h == 0) &&
    ([5,7,11,13].all (primePass L j))

-- First try only a high block; a low block tightens the carry bound if needed.
def slowTest (L j : Nat) : Bool :=
  let H := top L j
  if H.h > H.v then false else
  if L%2 == j%2 && H.h > 0 then false else
  let A := bottom L j
  if L%2 == j%2 && A.h > 0 then false else
  if H.h > 0 && H.h+cutLow L > A.v+H.v then false else
  exactTest L j

theorem top_bad (L j : Nat) (h : (top L j).h > (top L j).v) :
    (full L j 3).h > (full L j 3).v := by
  unfold top at h
  unfold full
  apply sound_high 3 (fuel L) (cut L) 0 (shape L j) (by decide) (cut_le L) (by omega)
  · omega
  · simpa [run] using h

theorem top_pos (L j : Nat) (h : (top L j).h > 0) : (full L j 3).h > 0 := by
  exact sound_high_digit 3 (fuel L) (cut L) (shape L j) (by decide) (cut_le L) h

theorem bottom_pos (L j : Nat) (h : (bottom L j).h > 0) : (full L j 3).h > 0 := by
  unfold bottom at h
  rw [run_mod _ _ _ (by decide)] at h
  unfold full
  have H := run_high_bound 3 (cutLow L) (fuel L-cutLow L) (shape L j) (by decide) false
  rw [Nat.add_sub_of_le (Nat.le_trans (cutLow_le L) (cut_le L))] at H
  omega

theorem both_bad (L j : Nat) (h1 : (top L j).h > 0)
    (h2 : (top L j).h+cutLow L > (bottom L j).v+(top L j).v) :
    (full L j 3).h > (full L j 3).v := by
  unfold top bottom at *
  rw [run_mod _ _ _ (by decide)] at h2
  exact sound_high 3 (fuel L) (cut L) (cutLow L) (shape L j) (by decide) (cut_le L) (cutLow_le L) h1 h2

theorem exact_necessary (L j : Nat) (h : exactTest L j = true) :
    (full L j 3).h <= (full L j 3).v ∧ (L%2=j%2 → (full L j 3).h=0) := by
  unfold exactTest at h
  simp only [Bool.and_eq_true,decide_eq_true_eq,Bool.or_eq_true,ne_eq,bne_iff_ne,beq_iff_eq] at h
  exact ⟨h.1.1,fun e => h.1.2.resolve_left (by simp [e])⟩

theorem slow_sound (L j : Nat) (h : exactTest L j = true) : slowTest L j = true := by
  obtain ⟨hv,hpar⟩ := exact_necessary L j h
  unfold slowTest
  dsimp only
  split
  · next H => have hh := top_bad L j H; omega
  · split
    · next H =>
      simp only [Bool.and_eq_true,beq_iff_eq,decide_eq_true_eq] at H
      have hh := top_pos L j H.2
      have hzero := hpar H.1
      omega
    · split
      · next H =>
        simp only [Bool.and_eq_true,beq_iff_eq,decide_eq_true_eq] at H
        have hh := bottom_pos L j H.2
        have hzero := hpar H.1
        omega
      · split
        · next H =>
          simp only [Bool.and_eq_true,decide_eq_true_eq] at H
          have hh := both_bad L j H.1 H.2
          omega
        · exact h

-- All j in the lower interval share their high block when the two endpoints do.
theorem shape_mono (L j k : Nat) (h : j <= k) : shape L j <= shape L k := by
  unfold shape
  exact Nat.sub_le_sub_right (Nat.add_le_add_left (Nat.pow_le_pow_right (by decide : 2>0) h) _) _

-- Try several short top-block widths. A cut is checked exactly, never
-- inferred from a floating-point estimate of the number of digits.
def cutAt (L width : Nat) : Nat := L*63/100-width

theorem cutAt_le (L width : Nat) : cutAt L width <= fuel L := by unfold cutAt fuel; omega

def topAt (L j width : Nat) : Stats := run 3 (fuel L-cutAt L width) (shape L j / 3^cutAt L width) true

def widths : List (Nat × Nat) := [(2,7),(4,11),(6,15),(8,19),(10,22),(12,26),(16,34),(24,50),(32,64)]

theorem topAt_bad (L j w : Nat) (h : (topAt L j w).h > (topAt L j w).v) :
    (full L j 3).h > (full L j 3).v := by
  unfold topAt at h
  unfold full
  apply sound_high 3 (fuel L) (cutAt L w) 0 (shape L j) (by decide) (cutAt_le L w) (by omega)
  · omega
  · simpa [run] using h

theorem topAt_pos (L j w : Nat) (h : (topAt L j w).h > 0) : (full L j 3).h > 0 := by
  exact sound_high_digit 3 (fuel L) (cutAt L w) (shape L j) (by decide) (cutAt_le L w) h

def quickReject (L j w : Nat) : Bool :=
  let H := topAt L j w
  (H.h>H.v) || (L%2==j%2 && H.h>0)

theorem quickReject_sound (L j w : Nat) (h : exactTest L j = true) : quickReject L j w = false := by
  obtain ⟨hv,hpar⟩ := exact_necessary L j h
  cases hh : quickReject L j w
  · rfl
  · unfold quickReject at hh
    simp only [Bool.or_eq_true,Bool.and_eq_true,beq_iff_eq,decide_eq_true_eq] at hh
    rcases hh with hbad | ⟨he,hpos⟩
    · have h' := topAt_bad L j w hbad; omega
    · have h' := topAt_pos L j w hpos
      have hz := hpar he
      omega

def fastTest (L j : Nat) : Bool :=
  if widths.any (fun w => quickReject L j w.1) then false else slowTest L j

theorem fast_sound (L j : Nat) (h : exactTest L j = true) : fastTest L j = true := by
  unfold fastTest
  have hh : widths.any (fun w => quickReject L j w.1) = false := by
    simp only [List.any_eq_false]
    intro w _
    rw [quickReject_sound L j w.1 h]
    decide
  rw [hh]
  exact slow_sound L j h

def prefixRejectAt (L w gap : Nat) : Bool :=
  let x := shape L 0 / 3^cutAt L w
  let y := shape L (L-gap) / 3^cutAt L w
  let H := topAt L 0 w
  (x==y) && (H.h>H.v)

theorem prefix_sound (L w gap j : Nat) (hj : j<=L-gap) (H : prefixRejectAt L w gap = true) :
    exactTest L j = false := by
  unfold prefixRejectAt at H
  simp only [Bool.and_eq_true,beq_iff_eq,decide_eq_true_eq] at H
  have H1 := Nat.div_le_div_right (c:=3^cutAt L w) (shape_mono L 0 j (by omega))
  have H2 := Nat.div_le_div_right (c:=3^cutAt L w) (shape_mono L j (L-gap) hj)
  rw [← H.1] at H2
  have he := Nat.le_antisymm H2 H1
  have ht : topAt L j w = topAt L 0 w := by unfold topAt; rw [he]
  have hh : (topAt L j w).h > (topAt L j w).v := by rw [ht]; exact H.2
  have hh' := topAt_bad L j w hh
  cases h : exactTest L j
  · rfl
  · have hh'' := (exact_necessary L j h).1; omega

-- A successful endpoint certificate skips every j from 0 through L-gap.
def firstAux (L : Nat) : List (Nat × Nat) → Nat
  | [] => 0
  | (w,gap)::rest => if prefixRejectAt L w gap then L-gap+1 else firstAux L rest

def firstJ (L : Nat) : Nat := firstAux L widths

theorem firstAux_sound (L j : Nat) (ls : List (Nat × Nat)) (hn : exactTest L j = true) : firstAux L ls <= j := by
  induction ls with
  | nil => simp [firstAux]
  | cons wg rest ih =>
    rcases wg with ⟨w,gap⟩
    simp only [firstAux]
    split
    · next H =>
      by_cases hb : L-gap+1<=j
      · exact hb
      · have he := prefix_sound L w gap j (by omega) H
        rw [hn] at he
        contradiction
    · exact ih

def known : List Nat := [2,3,4,5,8,9,11,23,32,39]

def checkL (L : Nat) : Bool :=
  let start := firstJ L
  (List.range (L+1-start)).all (fun i =>
    let j := start+i
    !fastTest L j || known.contains (shape L j))

theorem checkL_sound (L j : Nat) (hj : j<=L) (hc : checkL L = true)
    (hn : exactTest L j = true) : shape L j ∈ known := by
  have hstart : firstJ L <= j := firstAux_sound L j widths hn
  have hmem : j-firstJ L ∈ List.range (L+1-firstJ L) := by simp; omega
  unfold checkL at hc
  have h := List.all_eq_true.mp hc (j-firstJ L) hmem
  have he : firstJ L+(j-firstJ L)=j := by omega
  dsimp only at h
  rw [he] at h
  rw [fast_sound L j hn] at h
  simp at h
  exact h

-- Exact block certificates will be added below.
def checkBlock (start len : Nat) : Bool := (List.range len).all (fun i => checkL (start+i))

end Q12CentralSieve108
