import Std

namespace CutNormMesoscopic49

/-- Coordinatewise clipping of a row mean to the unit interval. -/
def clip (b : Rat) : Rat := if b < 0 then 0 else if 1 < b then 1 else b

/-- Positive part, written without relying on an external algebra library. -/
def posPart (x : Rat) : Rat := if 0 < x then x else 0

theorem clip_bounds (b : Rat) : 0 <= clip b /\ clip b <= 1 := by
  by_cases h0 : b < 0
  case pos => simp [clip, h0] <;> grind
  case neg =>
    by_cases h1 : 1 < b
    case pos => simp [clip, h0, h1] <;> grind
    case neg => simp [clip, h0, h1] <;> grind

theorem clip_positive_part (z b : Rat) (hz : z = 0 \/ z = 1) :
    posPart (z - clip b) <= posPart (z - b) := by
  rcases hz with rfl | rfl <;> unfold clip posPart <;> split <;> split <;> grind

theorem clip_negative_part (z b : Rat) (hz : z = 0 \/ z = 1) :
    posPart (clip b - z) <= posPart (b - z) := by
  rcases hz with rfl | rfl <;> unfold clip posPart <;> split <;> split <;> grind

def positiveMass : List Rat -> List Rat -> Rat
  | [], _ => 0
  | _, [] => 0
  | z :: zs, b :: bs => posPart (z - b) + positiveMass zs bs

def negativeMass : List Rat -> List Rat -> Rat
  | [], _ => 0
  | _, [] => 0
  | z :: zs, b :: bs => posPart (b - z) + negativeMass zs bs

theorem clip_positive_mass (zs bs : List Rat)
    (hz : forall z : Rat, List.Mem z zs -> z = 0 \/ z = 1) :
    positiveMass zs (bs.map clip) <= positiveMass zs bs := by
  induction zs generalizing bs with
  | nil => simp [positiveMass]
  | cons z zs ih =>
    cases bs with
    | nil => simp [positiveMass]
    | cons b bs =>
      have hz0 : z = 0 \/ z = 1 := hz z List.mem_cons_self
      have hzt : forall x : Rat, List.Mem x zs -> x = 0 \/ x = 1 := by
        intro x hx
        exact hz x (List.mem_cons_of_mem z hx)
      have h1 := clip_positive_part z b hz0
      have h2 := ih bs hzt
      simp [positiveMass] at *
      grind

theorem clip_negative_mass (zs bs : List Rat)
    (hz : forall z : Rat, List.Mem z zs -> z = 0 \/ z = 1) :
    negativeMass zs (bs.map clip) <= negativeMass zs bs := by
  induction zs generalizing bs with
  | nil => simp [negativeMass]
  | cons z zs ih =>
    cases bs with
    | nil => simp [negativeMass]
    | cons b bs =>
      have hz0 : z = 0 \/ z = 1 := hz z List.mem_cons_self
      have hzt : forall x : Rat, List.Mem x zs -> x = 0 \/ x = 1 := by
        intro x hx
        exact hz x (List.mem_cons_of_mem z hx)
      have h1 := clip_negative_part z b hz0
      have h2 := ih bs hzt
      simp [negativeMass] at *
      grind

theorem clip_row_cut_nonexpansive (zs bs : List Rat)
    (hz : forall z : Rat, List.Mem z zs -> z = 0 \/ z = 1) :
    max (positiveMass zs (bs.map clip)) (negativeMass zs (bs.map clip)) <=
    max (positiveMass zs bs) (negativeMass zs bs) := by
  have hp := clip_positive_mass zs bs hz
  have hn := clip_negative_mass zs bs hz
  grind

def countLE : List Rat -> Nat -> Nat
  | [], _ => 0
  | x :: xs, r => (if x <= (r : Rat) then 1 else 0) + countLE xs r

def countAnnulus : List Rat -> Nat -> Nat
  | [], _ => 0
  | x :: xs, r =>
      (if ((r - 1 : Nat) : Rat) < x /\ x <= (r : Rat) then 1 else 0) + countAnnulus xs r

theorem countLE_partition (xs : List Rat) (r : Nat) :
    countLE xs r = countLE xs (r - 1) + countAnnulus xs r := by
  induction xs with
  | nil => simp [countLE, countAnnulus]
  | cons x xs ih =>
    simp only [countLE, countAnnulus, ih]
    have hleNat : r - 1 <= r := Nat.sub_le r 1
    have hleRat : ((r - 1 : Nat) : Rat) <= (r : Rat) := by exact_mod_cast hleNat
    by_cases h0 : x <= ((r - 1 : Nat) : Rat)
    case pos =>
      have h1 : x <= (r : Rat) := by grind
      have hlt : Not (((r - 1 : Nat) : Rat) < x) := by grind
      simp [h0, h1, hlt, Nat.add_comm, Nat.add_left_comm]
    case neg =>
      by_cases h1 : x <= (r : Rat)
      case pos =>
        have hlt : ((r - 1 : Nat) : Rat) < x := by grind
        simp [h0, h1, hlt, Nat.add_assoc, Nat.add_comm, Nat.add_left_comm]
      case neg => simp [h0, h1, Nat.add_comm, Nat.add_left_comm]

theorem first_hit_two_new (xs : List Rat) (r : Nat)
    (hr : 3 <= r)
    (hnow : r - 1 <= countLE xs r)
    (hprev : countLE xs (r - 1) <= r - 3) :
    2 <= countAnnulus xs r := by
  have hp := countLE_partition xs r
  grind


/-- The elementary finite Markov bound used to discard high first-hit scales. -/
def countAbove : List Nat → Nat → Nat
  | [], _ => 0
  | x :: xs, r => (if r < x then 1 else 0) + countAbove xs r

theorem markov_countAbove (xs : List Nat) (r : Nat) :
    r * countAbove xs r ≤ xs.sum := by
  induction xs with
  | nil => simp [countAbove]
  | cons x xs ih =>
    change r * ((if r < x then 1 else 0) + countAbove xs r) ≤ x + xs.sum
    by_cases h : r < x
    · simp [h, Nat.mul_add]
      omega
    · simp [h, Nat.mul_add]
      omega

end CutNormMesoscopic49
