import Std

namespace TemporalTree

structure Job where
  p : Nat
  d : Nat
  D : Nat
  deriving Repr

def start (M S q : Nat) : Nat := 1 + M*S + q

def threshold (M B p d : Nat) : Nat :=
  if p ≤ d then 1 + M*(d-p) + B else 0

def hard (M B : Nat) (j : Job) : Nat := threshold M B j.p j.D

def soft (M B : Nat) (j : Job) : Nat := threshold M B j.p j.d

def bit (b : Bool) : Nat := if b then 1 else 0

def late (S : Nat) (j : Job) : Nat := if S+j.p ≤ j.d then 0 else 1

theorem threshold_iff (M B S q p d : Nat) (hM : B < M) (hq : q ≤ B) :
    start M S q ≤ threshold M B p d ↔ S + p ≤ d := by
  unfold threshold start
  split
  next hpd =>
    constructor
    · intro h
      by_cases hn : S+p ≤ d
      · exact hn
      · have hs : d-p+1 ≤ S := by omega
        have hm := Nat.mul_le_mul_left M hs
        rw [Nat.mul_add, Nat.mul_one] at hm
        omega
    · intro h
      have hs : S ≤ d-p := by omega
      have hm := Nat.mul_le_mul_left M hs
      omega
  next hpd => omega

theorem threshold_sound (M B S q p d : Nat) (hM : B < M) :
    start M S q ≤ threshold M B p d → S + p ≤ d := by
  intro h
  have h0 : start M S 0 ≤ threshold M B p d := by unfold start at *; omega
  exact (threshold_iff M B S 0 p d hM (Nat.zero_le B)).mp h0

-- A decreasing temporal-order scan at a job vertex has f=a-1 forced unit
-- neighbors, one optional unit neighbor, and the parent of input load x.
-- Once the forced jobs are first, the only two positions for the parent
-- produce exactly these two response modes. The separate graph proof
-- establishes that forced-prefix property for arbitrary incident orders.
def response (a T H x y : Nat) : Prop :=
  x ≤ H ∧ ((y = a ∧ x ≤ T) ∨ y = a+1)

def localModes (a T H x y : Nat) : Prop :=
  a+x ≤ a+H ∧ ((y=a ∧ a+x ≤ a+T) ∨ (y=a+1 ∧ a ≤ a+T))

theorem local_response (a T H x y : Nat) : localModes a T H x y ↔ response a T H x y := by
  unfold localModes response
  omega

def deadlineOK : Nat → List Job → Prop
  | _, [] => True
  | S, j::js => S+j.p ≤ j.D ∧ deadlineOK (S+j.p) js

def lateCount : Nat → List Job → Nat
  | _, [] => 0
  | S, j::js => late S j + lateCount (S+j.p) js

-- q is the already accrued optional-job penalty, S is the unscaled
-- processing sum, and the final q is constrained by B.
def scaledOK (M B : Nat) : Nat → Nat → List Job → List Bool → Prop
  | _, q, [], [] => q ≤ B
  | S, q, j::js, b::bs =>
      start M S q ≤ hard M B j ∧
      (b = false → start M S q ≤ soft M B j) ∧
      scaledOK M B (S+j.p) (q+bit b) js bs
  | _, _, _, _ => False

theorem scaled_sound (M B : Nat) (hM : B < M) (js : List Job) :
    ∀ S q bs, scaledOK M B S q js bs →
      deadlineOK S js ∧ q + lateCount S js ≤ B := by
  induction js with
  | nil =>
    intro S q bs h
    cases bs with
    | nil => simpa [scaledOK,deadlineOK,lateCount] using h
    | cons b bs => simp [scaledOK] at h
  | cons j js ih =>
    intro S q bs h
    cases bs with
    | nil => simp [scaledOK] at h
    | cons b bs =>
      rcases h with ⟨hd,hsoft,hrest⟩
      have hr := ih (S+j.p) (q+bit b) bs hrest
      have hdeadline := threshold_sound M B S q j.p j.D hM hd
      have hb : late S j ≤ bit b := by
        cases b with
        | false =>
          have he := threshold_sound M B S q j.p j.d hM (hsoft rfl)
          simp [late,bit,he]
        | true => simp [late,bit]; split <;> omega
      constructor
      · exact ⟨hdeadline,hr.1⟩
      · simp only [lateCount]; omega

theorem scaled_complete (M B : Nat) (hM : B < M) (js : List Job) :
    ∀ S q, deadlineOK S js → q+lateCount S js ≤ B →
      ∃ bs, scaledOK M B S q js bs := by
  induction js with
  | nil =>
    intro S q hd hq
    exact ⟨[], by simpa [scaledOK,lateCount] using hq⟩
  | cons j js ih =>
    intro S q hd hbudget
    rcases hd with ⟨hd,hr⟩
    simp only [lateCount] at hbudget
    have hq : q ≤ B := by omega
    have hhard : start M S q ≤ hard M B j := (threshold_iff M B S q j.p j.D hM hq).mpr hd
    by_cases he : S+j.p ≤ j.d
    · have hsoft : start M S q ≤ soft M B j := (threshold_iff M B S q j.p j.d hM hq).mpr he
      have hb : late S j = 0 := by simp [late,he]
      obtain ⟨bs,hbs⟩ := ih (S+j.p) q hr (by omega)
      exact ⟨false::bs, ⟨hhard, fun _ => hsoft, by simpa [bit] using hbs⟩⟩
    · have hb : late S j = 1 := by simp [late,he]
      obtain ⟨bs,hbs⟩ := ih (S+j.p) (q+1) hr (by omega)
      exact ⟨true::bs, ⟨hhard, by simp, by simpa [bit] using hbs⟩⟩

theorem scaled_equiv (M B : Nat) (hM : B < M) (js : List Job) :
    (deadlineOK 0 js ∧ lateCount 0 js ≤ B) ↔ ∃ bs, scaledOK M B 0 0 js bs := by
  constructor
  · rintro ⟨hd,hb⟩
    exact scaled_complete M B hM js 0 0 hd (by simpa using hb)
  · rintro ⟨bs,hb⟩
    simpa using scaled_sound M B hM js 0 0 bs hb

#print axioms threshold_iff
#print axioms local_response
#print axioms scaled_equiv
end TemporalTree
