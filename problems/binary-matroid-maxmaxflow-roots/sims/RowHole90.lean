import Std

namespace RowHole90

/-- A row entry has a numerator factor p, a first-hit tail factor z,
    and a first-hit charge x.  The certificate uses P=product p and
    H=sum x_e product of subsequent z_f. -/
structure Entry where
  p : Rat
  z : Rat
  x : Rat
  deriving DecidableEq, Repr

def Good (e : Entry) : Prop := 1 <= e.p ∧ 1 <= e.z ∧ 0 <= e.x

def P : List Entry → Rat
  | [] => 1
  | e :: l => e.p * P l

def T : List Entry → Rat
  | [] => 1
  | e :: l => e.z * T l

def H : List Entry → Rat
  | [] => 0
  | e :: l => e.x * T l + H l

theorem P_ge_one (l : List Entry) (h : ∀ e ∈ l, Good e) : 1 <= P l := by
  induction l with
  | nil => simp [P]
  | cons e l ih =>
    have he := (h e (by simp)).1
    have hl := ih (fun f hf => h f (by simp [hf]))
    simp [P]
    calc
      1 = (1 : Rat) * 1 := by simp
      _ <= e.p * 1 := Rat.mul_le_mul_of_nonneg_right he (by decide)
      _ <= e.p * P l := Rat.mul_le_mul_of_nonneg_left hl (Rat.le_trans (by decide) he)

theorem T_ge_one (l : List Entry) (h : ∀ e ∈ l, Good e) : 1 <= T l := by
  induction l with
  | nil => simp [T]
  | cons e l ih =>
    have he := (h e (by simp)).2.1
    have hl := ih (fun f hf => h f (by simp [hf]))
    simp [T]
    calc
      1 = (1 : Rat) * 1 := by simp
      _ <= e.z * 1 := Rat.mul_le_mul_of_nonneg_right he (by decide)
      _ <= e.z * T l := Rat.mul_le_mul_of_nonneg_left hl (Rat.le_trans (by decide) he)

theorem H_nonneg (l : List Entry) (h : ∀ e ∈ l, Good e) : 0 <= H l := by
  induction l with
  | nil => simp [H]
  | cons e l ih =>
    have he := (h e (by simp)).2.2
    have hl : ∀ f ∈ l, Good f := fun f hf => h f (by simp [hf])
    have ht := Rat.le_trans (by decide : (0 : Rat) <= 1) (T_ge_one l hl)
    exact Rat.add_nonneg (Rat.mul_nonneg he ht) (ih hl)

/-- Deleting entries reduces all three nonnegative row certificates. -/
theorem sublist_bounds {a b : List Entry} (hs : a.Sublist b)
    (hb : ∀ e ∈ b, Good e) : P a <= P b ∧ T a <= T b ∧ H a <= H b := by
  induction hs with
  | slnil => simp [P,T,H]
  | @cons a b e hs ih =>
    have he := hb e (by simp)
    have hb' : ∀ f ∈ b, Good f := fun f hf => hb f (by simp [hf])
    obtain ⟨hp, ht, hh⟩ := ih hb'
    refine ⟨?_, ?_, ?_⟩
    · exact Rat.le_trans hp (by
        simp [P]
        calc
          P b = 1 * P b := by simp
          _ <= e.p * P b := Rat.mul_le_mul_of_nonneg_right he.1 (Rat.le_trans (by decide) (P_ge_one b hb')))
    · exact Rat.le_trans ht (by
        simp [T]
        calc
          T b = 1 * T b := by simp
          _ <= e.z * T b := Rat.mul_le_mul_of_nonneg_right he.2.1 (Rat.le_trans (by decide) (T_ge_one b hb')))
    · exact Rat.le_trans hh (by
        simp [H]
        have hprod := Rat.mul_nonneg he.2.2 (Rat.le_trans (by decide) (T_ge_one b hb'))
        have h0 := (Rat.add_le_add_right (a := 0) (b := e.x * T b) (c := H b)).mpr hprod
        rw [Rat.zero_add] at h0
        exact h0)
  | @cons_cons a b e hs ih =>
    have he := hb e (by simp)
    have hb' : ∀ f ∈ b, Good f := fun f hf => hb f (by simp [hf])
    obtain ⟨hp, ht, hh⟩ := ih hb'
    refine ⟨?_, ?_, ?_⟩
    · exact Rat.mul_le_mul_of_nonneg_left hp (Rat.le_trans (by decide) he.1)
    · exact Rat.mul_le_mul_of_nonneg_left ht (Rat.le_trans (by decide) he.2.1)
    · exact Rat.le_trans (Rat.add_le_add_right.mpr (Rat.mul_le_mul_of_nonneg_left ht he.2.2)) (Rat.add_le_add_left.mpr hh)

/-- The cross-multiplied row certificate is inherited by every sublist. -/
theorem certificate_hereditary {a b : List Entry} {c : Rat}
    (hs : a.Sublist b) (hb : ∀ e ∈ b, Good e) (hc : 0 <= c)
    (h : P b + c * H b <= c) : P a + c * H a <= c := by
  obtain ⟨hp, _, hh⟩ := sublist_bounds hs hb
  exact Rat.le_trans (Rat.le_trans (Rat.add_le_add_right.mpr hp) (Rat.add_le_add_left.mpr (Rat.mul_le_mul_of_nonneg_left hh hc))) h

/-- Pair-dependent first-hit tails permit an arbitrary fixed column order. -/
def pairTail (z : Entry → Entry → Rat) (e : Entry) : List Entry → Rat
  | [] => 1
  | f :: l => z e f * pairTail z e l

def pairH (z : Entry → Entry → Rat) : List Entry → Rat
  | [] => 0
  | e :: l => e.x * pairTail z e l + pairH z l

theorem pairTail_ge_one (z : Entry → Entry → Rat) (hz : ∀ e f, 1 <= z e f)
    (e : Entry) (l : List Entry) : 1 <= pairTail z e l := by
  induction l with
  | nil => simp [pairTail]
  | cons f l ih =>
    simp [pairTail]
    calc
      1 = (1 : Rat) * 1 := by simp
      _ <= z e f * 1 := Rat.mul_le_mul_of_nonneg_right (hz e f) (by decide)
      _ <= z e f * pairTail z e l := Rat.mul_le_mul_of_nonneg_left ih
        (Rat.le_trans (by decide) (hz e f))

theorem pairTail_sublist (z : Entry → Entry → Rat) (hz : ∀ e f, 1 <= z e f)
    (e : Entry) {a b : List Entry} (hs : a.Sublist b) : pairTail z e a <= pairTail z e b := by
  induction hs with
  | slnil => simp [pairTail]
  | @cons a b f hs ih =>
    exact Rat.le_trans ih (by
      simp [pairTail]
      calc
        pairTail z e b = 1 * pairTail z e b := by simp
        _ <= z e f * pairTail z e b := Rat.mul_le_mul_of_nonneg_right (hz e f)
          (Rat.le_trans (by decide) (pairTail_ge_one z hz e b)))
  | @cons_cons a b f hs ih =>
    exact Rat.mul_le_mul_of_nonneg_left ih (Rat.le_trans (by decide) (hz e f))

theorem pairH_sublist (z : Entry → Entry → Rat) (hz : ∀ e f, 1 <= z e f)
    {a b : List Entry} (hs : a.Sublist b) (hb : ∀ e ∈ b, 0 <= e.x) :
    pairH z a <= pairH z b := by
  induction hs with
  | slnil => simp [pairH]
  | @cons a b e hs ih =>
    have he := hb e (by simp)
    have hb' : ∀ f ∈ b, 0 <= f.x := fun f hf => hb f (by simp [hf])
    apply Rat.le_trans (ih hb')
    simp [pairH]
    have hp := Rat.mul_nonneg he (Rat.le_trans (by decide) (pairTail_ge_one z hz e b))
    have h0 := (Rat.add_le_add_right (a := 0) (b := e.x * pairTail z e b) (c := pairH z b)).mpr hp
    rw [Rat.zero_add] at h0
    exact h0
  | @cons_cons a b e hs ih =>
    have he := hb e (by simp)
    have hb' : ∀ f ∈ b, 0 <= f.x := fun f hf => hb f (by simp [hf])
    simp [pairH]
    exact Rat.le_trans
      (Rat.add_le_add_right.mpr (Rat.mul_le_mul_of_nonneg_left (pairTail_sublist z hz e hs) he))
      (Rat.add_le_add_left.mpr (ih hb'))

theorem pair_certificate_hereditary (z : Entry → Entry → Rat) (hz : ∀ e f, 1 <= z e f)
    {a b : List Entry} {c : Rat} (hs : a.Sublist b) (hb : ∀ e ∈ b, Good e)
    (hc : 0 <= c) (h : P b + c * pairH z b <= c) : P a + c * pairH z a <= c := by
  have hp := (sublist_bounds hs hb).1
  have hh := pairH_sublist z hz hs (fun e he => (hb e he).2.2)
  exact Rat.le_trans (Rat.le_trans (Rat.add_le_add_right.mpr hp)
    (Rat.add_le_add_left.mpr (Rat.mul_le_mul_of_nonneg_left hh hc))) h

/-- Exact integer certificate with q,c,d all specified in hundredths. -/
def countCert (k q c d : Nat) : Prop :=
  0 < q ∧ 100 <= d ∧ d <= c ∧
  100*d*(q+c)^k + 100*c*((q+d)^k - q^k) <= c*d*q^k ∧
  100*((q+c)^(k-1) + (q+d)^(k-1)) <= (d+100)*q^(k-1)

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem table_exact :
  countCert 3 1060 463 262 ∧
  countCert 4 1485 425 281 ∧
  countCert 5 1912 406 293 ∧
  countCert 6 2341 386 296 ∧
  countCert 7 2769 382 304 ∧
  countCert 8 3199 370 304 ∧
  countCert 9 3628 371 311 ∧
  countCert 10 4058 368 314 ∧
  countCert 12 4919 355 312 ∧
  countCert 16 6641 348 316 ∧
  countCert 20 8364 348 322 := by unfold countCert; decide

#print axioms P_ge_one
#print axioms T_ge_one
#print axioms H_nonneg
#print axioms sublist_bounds
#print axioms certificate_hereditary
#print axioms pairTail_ge_one
#print axioms pairTail_sublist
#print axioms pairH_sublist
#print axioms pair_certificate_hereditary
#print axioms table_exact

end RowHole90
