/-!
Boolean meet semilattice: exact row-overlap calculation.

The carrier BoolVec k is the set of k-bit Boolean vectors and meet is
coordinatewise conjunction.  The theorem boolCube_exact_max proves that
the maximum row-overlap over distinct rows is exactly 2^(k-1) for k >= 1.
The proof uses Lean core only.
-/
import Lean

inductive BoolVec : Nat → Type
| nil : BoolVec 0
| cons {n : Nat} : Bool → BoolVec n → BoolVec (Nat.succ n)
deriving DecidableEq, Repr

namespace BoolVec

def meet : {n : Nat} → BoolVec n → BoolVec n → BoolVec n
| _, .nil, .nil => .nil
| _, .cons a x, .cons b y => .cons (a && b) (meet x y)

def le : {n : Nat} → BoolVec n → BoolVec n → Bool
| _, .nil, .nil => true
| _, .cons a x, .cons b y => (!a || b) && le x y

def pop : {n : Nat} → BoolVec n → Nat
| _, .nil => 0
| _, .cons b v => (if b then 1 else 0) + pop v

def card : (n : Nat) → (BoolVec n → Bool) → Nat
| 0, p => if p .nil then 1 else 0
| Nat.succ n, p => card n (fun v => p (.cons false v)) + card n (fun v => p (.cons true v))

def fiberCount {n : Nat} (a z : BoolVec n) : Nat :=
  card n (fun x => decide (meet a x = z))

def sum : (n : Nat) → (BoolVec n → Nat) → Nat
| 0, f => f .nil
| Nat.succ n, f => sum n (fun z => f (.cons false z)) + sum n (fun z => f (.cons true z))

def rowOverlap {n : Nat} (a b : BoolVec n) : Nat :=
  sum n (fun z => min (fiberCount a z) (fiberCount b z))

def full : (n : Nat) → BoolVec n
| 0 => .nil
| Nat.succ n => .cons true (full n)

def coatom (n : Nat) : BoolVec (Nat.succ n) := .cons false (full n)

theorem card_false (n : Nat) : card n (fun _ => false) = 0 := by
  induction n with
  | zero => simp [card]
  | succ n ih => simp [card, ih]

theorem fiber_ff {n : Nat} (a z : BoolVec n) :
    fiberCount (.cons false a) (.cons false z) = fiberCount a z + fiberCount a z := by
  simp [fiberCount, card, meet]

theorem fiber_ft {n : Nat} (a z : BoolVec n) :
    fiberCount (.cons false a) (.cons true z) = 0 := by
  simp [fiberCount, card, meet, card_false]

theorem fiber_tf {n : Nat} (a z : BoolVec n) :
    fiberCount (.cons true a) (.cons false z) = fiberCount a z := by
  simp [fiberCount, card, meet, card_false]

theorem fiber_tt {n : Nat} (a z : BoolVec n) :
    fiberCount (.cons true a) (.cons true z) = fiberCount a z := by
  simp [fiberCount, card, meet, card_false]

theorem pop_le {n : Nat} (v : BoolVec n) : pop v ≤ n := by
  induction v with
  | nil => simp [pop]
  | @cons n b v ih => cases b <;> simp [pop] <;> omega

theorem meet_comm {n : Nat} (a b : BoolVec n) : meet a b = meet b a := by
  induction a with
  | nil => cases b; rfl
  | @cons n x a ih =>
      cases b with
      | cons y b => cases x <;> cases y <;> simp [meet, ih]

theorem meet_assoc {n : Nat} (a b c : BoolVec n) :
    meet (meet a b) c = meet a (meet b c) := by
  induction a with
  | nil => cases b; cases c; rfl
  | @cons n x a ih =>
      cases b with
      | cons y b =>
          cases c with
          | cons z c => cases x <;> cases y <;> cases z <;> simp [meet, ih]

theorem meet_self {n : Nat} (v : BoolVec n) : meet v v = v := by
  induction v with
  | nil => rfl
  | @cons n b v ih => cases b <;> simp [meet, ih]

theorem meet_medial {n : Nat} (a b c d : BoolVec n) :
    meet (meet a b) (meet c d) = meet (meet a c) (meet b d) := by
  induction a with
  | nil => cases b; cases c; cases d; rfl
  | @cons n x a ih =>
      cases b with
      | cons y b =>
          cases c with
          | cons z c =>
              cases d with
              | cons w d =>
                  cases x <;> cases y <;> cases z <;> cases w <;>
                    simp [meet, ih]

theorem pop_le_of_le {n : Nat} (x y : BoolVec n) (h : le x y = true) : pop x ≤ pop y := by
  induction x with
  | nil => cases y; simp [pop]
  | @cons n a x ih =>
      cases y with
      | cons b y =>
          cases a <;> cases b
          · simp [le] at h
            simpa [pop] using ih y h
          · simp [le] at h
            have hh := ih y h
            simp [pop]
            omega
          · simp [le] at h
          · simp [le] at h
            simpa [pop] using Nat.add_le_add_left (ih y h) 1

theorem le_pop_eq {n : Nat} (x y : BoolVec n)
    (h : le x y = true) (hp : pop x = pop y) : x = y := by
  induction x with
  | nil => cases y; rfl
  | @cons n a x ih =>
      cases y with
      | cons b y =>
          cases a <;> cases b
          · simp [le, pop] at h hp ⊢
            exact ih y h hp
          · simp [le, pop] at h hp ⊢
            have hle := pop_le_of_le x y h
            omega
          · simp [le] at h
          · simp [le, pop] at h hp ⊢
            have htail : pop x = pop y := by omega
            exact ih y h htail

theorem meet_le_left {n : Nat} (a b : BoolVec n) : le (meet a b) a = true := by
  induction a with
  | nil => cases b; simp [le, meet]
  | @cons n x a ih =>
      cases b with
      | cons y b => cases x <;> cases y <;> simp [le, meet, ih]

theorem meet_le_right {n : Nat} (a b : BoolVec n) : le (meet a b) b = true := by
  induction a with
  | nil => cases b; simp [le, meet]
  | @cons n x a ih =>
      cases b with
      | cons y b => cases x <;> cases y <;> simp [le, meet, ih]

theorem pop_meet_lt_max {n : Nat} (a b : BoolVec n) (h : a ≠ b) :
    pop (meet a b) < max (pop a) (pop b) := by
  have hla : pop (meet a b) ≤ pop a := pop_le_of_le (meet a b) a (meet_le_left a b)
  have hlb : pop (meet a b) ≤ pop b := pop_le_of_le (meet a b) b (meet_le_right a b)
  have hlt : pop (meet a b) ≠ max (pop a) (pop b) := by
    intro heq
    rcases Nat.le_total (pop a) (pop b) with hab | hba
    · have hpb : pop (meet a b) = pop b := by simpa [Nat.max_eq_right hab] using heq
      have hpa : pop a = pop b := by omega
      have ha : meet a b = a := le_pop_eq (meet a b) a (meet_le_left a b) (by omega)
      have hb : meet a b = b := le_pop_eq (meet a b) b (meet_le_right a b) hpb
      exact h (ha.symm.trans hb)
    · have hpa : pop (meet a b) = pop a := by simpa [Nat.max_eq_left hba] using heq
      have hpb : pop a = pop b := by omega
      have ha : meet a b = a := le_pop_eq (meet a b) a (meet_le_left a b) hpa
      have hb : meet a b = b := le_pop_eq (meet a b) b (meet_le_right a b) (by omega)
      exact h (ha.symm.trans hb)
  omega

theorem card_all (n : Nat) : card n (fun _ => true) = 2 ^ n := by
  induction n with
  | zero => simp [card]
  | succ n ih =>
      simp [card, ih]
      rw [show 2 ^ Nat.succ n = 2 ^ n * 2 by rw [Nat.pow_succ]]
      omega

theorem sum_zero (n : Nat) : sum n (fun _ => 0) = 0 := by
  induction n with
  | zero => simp [sum]
  | succ n ih => simp [sum, ih]

theorem sum_if_le {n : Nat} (c : BoolVec n) (t : Nat) :
    sum n (fun z => if le z c then t else 0) = t * 2 ^ pop c := by
  induction n with
  | zero =>
      cases c
      simp [sum, le, pop]
  | succ n ih =>
      cases c with
      | cons b c =>
          cases b
          · simp [sum, le, pop, ih, sum_zero]
          · simp [sum, le, pop, ih]
            have hpow : 2 ^ (1 + pop c) = 2 ^ pop c * 2 := by
              rw [show 1 + pop c = pop c + 1 by omega, Nat.pow_succ]
            rw [hpow]
            calc
              t * 2 ^ pop c + t * 2 ^ pop c = (t * 2 ^ pop c) * 2 := by omega
              _ = t * (2 ^ pop c * 2) := by simp [Nat.mul_assoc]

theorem sum_congr {n : Nat} {f g : BoolVec n → Nat}
    (h : ∀ z, f z = g z) : sum n f = sum n g := by
  induction n with
  | zero =>
      have h0 := h .nil
      simpa [sum] using h0
  | succ n ih =>
      simp [sum, ih (fun z => h (.cons false z)), ih (fun z => h (.cons true z))]

theorem le_meet_iff {n : Nat} (z a b : BoolVec n) :
    le z (meet a b) = (le z a && le z b) := by
  induction z with
  | nil => cases a; cases b; simp [le, meet]
  | @cons n z zs ih =>
      cases a with
      | cons a aa =>
          cases b with
          | cons b bb => cases z <;> cases a <;> cases b <;> simp [le, meet, ih]

theorem min_two_pow_sub (n a b : Nat) :
    min (2 ^ (n - a)) (2 ^ (n - b)) = 2 ^ (n - max a b) := by
  by_cases hab : a ≤ b
  · have hsub : n - b ≤ n - a := Nat.sub_le_sub_left hab n
    have hpow : 2 ^ (n - b) ≤ 2 ^ (n - a) := Nat.pow_le_pow_right (by decide : 2 > 0) hsub
    simp [Nat.max_eq_right hab, Nat.min_eq_right hpow]
  · have hba : b ≤ a := by omega
    have hsub : n - a ≤ n - b := Nat.sub_le_sub_left hba n
    have hpow : 2 ^ (n - a) ≤ 2 ^ (n - b) := Nat.pow_le_pow_right (by decide : 2 > 0) hsub
    simp [Nat.max_eq_left hba, Nat.min_eq_left hpow]

theorem fiberCount_eq {n : Nat} (a z : BoolVec n) :
    fiberCount a z = if le z a then 2 ^ (n - pop a) else 0 := by
  induction n with
  | zero =>
      cases a
      cases z
      simp [fiberCount, card, le, pop, meet]
  | succ n ih =>
      cases a with
      | cons ab av =>
        cases z with
        | cons zb zv =>
          cases ab <;> cases zb
          · rw [fiber_ff, ih]
            by_cases h : le zv av = true
            · simp [le, pop, h]
              have hp : pop av ≤ n := pop_le av
              have he : Nat.succ n - pop av = (n - pop av) + 1 := by omega
              rw [he, Nat.pow_succ]
              omega
            · simp [le, pop, h]
          · rw [fiber_ft]
            simp [le, pop]
          · rw [fiber_tf, ih]
            by_cases h : le zv av = true
            · simp [le, pop, h]
              have hp : pop av ≤ n := pop_le av
              have he : Nat.succ n - (1 + pop av) = n - pop av := by omega
              rw [he]
            · simp [le, pop, h]
          · rw [fiber_tt, ih]
            by_cases h : le zv av = true
            · simp [le, pop, h]
              have hp : pop av ≤ n := pop_le av
              have he : Nat.succ n - (1 + pop av) = n - pop av := by omega
              rw [he]
            · simp [le, pop, h]

theorem min_fiber_eq {n : Nat} (a b z : BoolVec n) :
    min (fiberCount a z) (fiberCount b z) =
      if le z (meet a b) then 2 ^ (n - max (pop a) (pop b)) else 0 := by
  rw [fiberCount_eq, fiberCount_eq, le_meet_iff]
  by_cases ha : le z a = true <;> by_cases hb : le z b = true
  · simp [ha, hb, min_two_pow_sub n (pop a) (pop b)]
  · simp [ha, hb]
  · simp [ha, hb]
  · simp [ha, hb]

theorem rowOverlap_eq {n : Nat} (a b : BoolVec n) :
    rowOverlap a b = 2 ^ (n - max (pop a) (pop b)) * 2 ^ pop (meet a b) := by
  unfold rowOverlap
  rw [sum_congr (fun z => min_fiber_eq a b z)]
  exact sum_if_le (meet a b) (2 ^ (n - max (pop a) (pop b)))

theorem pop_full (n : Nat) : pop (full n) = n := by
  induction n with
  | zero => rfl
  | succ n ih => simp [full, pop, ih]; omega

theorem full_ne_coatom (n : Nat) : full (Nat.succ n) ≠ coatom n := by
  intro h
  have hhead := congrArg (fun v => match v with | .cons b _ => b) h
  simp [full, coatom] at hhead

theorem rowOverlap_le_half {n : Nat} (a b : BoolVec (Nat.succ n)) (h : a ≠ b) :
    rowOverlap a b ≤ 2 ^ n := by
  rw [rowOverlap_eq]
  have hpA : pop a ≤ Nat.succ n := pop_le a
  have hpB : pop b ≤ Nat.succ n := pop_le b
  have hpM : pop (meet a b) < max (pop a) (pop b) := pop_meet_lt_max a b h
  have hexp : Nat.succ n - max (pop a) (pop b) + pop (meet a b) ≤ n := by omega
  rw [← Nat.pow_add]
  exact Nat.pow_le_pow_right (by decide : 2 > 0) hexp

theorem rowOverlap_coatom (n : Nat) :
    rowOverlap (full (Nat.succ n)) (coatom n) = 2 ^ n := by
  rw [rowOverlap_eq]
  simp [full, coatom, pop, meet, pop_full, meet_self, Nat.add_comm]

theorem boolCube_R_lt_cardinality (n : Nat) :
    rowOverlap (full (Nat.succ n)) (coatom n) < card (Nat.succ n) (fun _ => true) := by
  rw [rowOverlap_coatom, card_all, Nat.pow_succ]
  have hp : 0 < 2 ^ n := Nat.pow_pos (by decide)
  omega

theorem boolCube_exact_max (n : Nat) :
    (∀ a b : BoolVec (Nat.succ n), a ≠ b → rowOverlap a b ≤ 2 ^ n) ∧
    (∃ a b : BoolVec (Nat.succ n), a ≠ b ∧ rowOverlap a b = 2 ^ n) := by
  constructor
  · intro a b h
    exact rowOverlap_le_half a b h
  · exact ⟨full (Nat.succ n), coatom n, full_ne_coatom n, rowOverlap_coatom n⟩

end BoolVec

#print axioms BoolVec.boolCube_exact_max
#print axioms BoolVec.boolCube_R_lt_cardinality
