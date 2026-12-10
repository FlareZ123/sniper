
import Std
namespace FKMReview104

-- Literal 3x3 grid: cell x is (x/3, x%3), 0<=x<9.
def precedes (y x : Nat) : Prop :=
  y < 9 ∧ y ≠ x ∧ y / 3 ≤ x / 3 ∧ y % 3 ≤ x % 3

def ready (pre : List Nat) (x : Nat) : Prop :=
  x < 9 ∧ x ∉ pre ∧ ∀ y, precedes y x → y ∈ pre

def readyB (pre : List Nat) (x : Nat) : Bool :=
  x < 9 && !pre.contains x &&
    (List.range 9).all (fun y =>
      !(y != x && y / 3 <= x / 3 && y % 3 <= x % 3) || pre.contains y)

theorem readyB_iff (pre : List Nat) (x : Nat) :
    readyB pre x = true ↔ ready pre x := by
  simp [readyB, ready, precedes]
  grind

def validFrom (pre : List Nat) : List Nat → Prop
  | [] => True
  | x :: xs => ready pre x ∧ validFrom (x :: pre) xs

def exts : Nat → List Nat → List (List Nat)
  | 0, _ => [[]]
  | k+1, pre =>
    ((List.range 9).filter (readyB pre)).flatMap
      (fun x => (exts k (x :: pre)).map (fun xs => x :: xs))

theorem mem_exts_iff (k : Nat) (pre l : List Nat) :
    l ∈ exts k pre ↔ l.length = k ∧ validFrom pre l := by
  induction k generalizing pre l with
  | zero =>
    cases l <;> simp [exts, validFrom]
  | succ k ih =>
    cases l with
    | nil => simp [exts, List.mem_flatMap, validFrom]
    | cons x xs =>
      simp only [exts, List.mem_flatMap, List.mem_filter, List.mem_range,
        List.mem_map, List.cons.injEq, List.length_cons, Nat.succ.injEq,
        validFrom]
      constructor
      · rintro ⟨y, ⟨hy, hr⟩, z, hz, hxy, hzs⟩
        subst y
        subst z
        have h := (ih (x::pre) xs).1 hz
        exact ⟨h.1, (readyB_iff pre x).1 hr, h.2⟩
      · rintro ⟨hk, hr, hv⟩
        exact ⟨x, ⟨hr.1, (readyB_iff pre x).2 hr⟩,
          xs, (ih (x::pre) xs).2 ⟨hk,hv⟩, rfl,rfl⟩

def descents : List Nat → Nat
  | a::b::xs => (if b < a then 1 else 0) + descents (b::xs)
  | _ => 0

def evalDesc (t : Int) (l : List Nat) : Int :=
  (List.range l.length).foldr (fun (j : Nat) (z : Int) => (t + (j : Int) - (descents l : Int))*z) 1

def gridF (t : Int) : Int := ((exts 9 []).map (evalDesc t)).sum

def evalWord (t : Int) (w : List Nat) : Int :=
  w.foldr (fun (a : Nat) (z : Int) => (t + (a : Int)) * z) 1

def magnitude (A : Nat) (w : List Nat) : Int :=
  w.foldr (fun (a : Nat) (z : Int) => ((A : Int)+1-(a : Int))*z) 1

theorem magnitude_pos (A : Nat) (w : List Nat) (h : ∀ a ∈ w, a ≤ A) :
    0 < magnitude A w := by
  induction w with
  | nil => simp [magnitude]
  | cons a w ih =>
    have ha := h a (by simp)
    have hw : ∀ b ∈ w, b ≤ A := by intro b hb; exact h b (by simp [hb])
    have hpos : (0 : Int) < (A : Int)+1-(a : Int) := by omega
    exact Int.mul_pos hpos (ih hw)

theorem word_eval (A : Nat) (w : List Nat) :
    evalWord (-(A : Int)-1) w = (-1 : Int)^w.length * magnitude A w := by
  induction w with
  | nil => simp [magnitude, evalWord]
  | cons a w ih =>
    simp only [evalWord, List.foldr_cons, List.length_cons, Int.pow_succ, magnitude] at *
    have ha : -(A : Int)-1+(a : Int) = -((A : Int)+1-(a : Int)) := by omega
    rw [ha, ih]
    grind

theorem sum_word_eval (A n : Nat) (W : List (List Nat))
    (h : ∀ w ∈ W, w.length = n) :
    (W.map (evalWord (-(A : Int)-1))).sum =
      (-1 : Int)^n * (W.map (magnitude A)).sum := by
  induction W with
  | nil => simp
  | cons w W ih =>
    have hw := h w (by simp)
    have hW : ∀ v ∈ W, v.length = n := by
      intro v hv; exact h v (by simp [hv])
    simp only [List.map_cons, List.sum_cons]
    rw [word_eval, hw, ih hW, Int.mul_add]

theorem sum_mag_pos (A : Nat) (W : List (List Nat))
    (hne : W ≠ []) (h : ∀ w ∈ W, ∀ a ∈ w, a ≤ A) :
    0 < (W.map (magnitude A)).sum := by
  induction W with
  | nil => contradiction
  | cons w W ih =>
    have hw := h w (by simp)
    have hW : ∀ v ∈ W, ∀ a ∈ v, a ≤ A := by
      intro v hv; exact h v (by simp [hv])
    have hpos := magnitude_pos A w hw
    simp only [List.map_cons, List.sum_cons]
    by_cases hn : W = []
    · subst W; simpa
    · have ht := ih hn hW
      omega

theorem all_shift_sum_nonzero (A n : Nat) (W : List (List Nat))
    (hne : W ≠ []) (h : ∀ w ∈ W, w.length = n ∧ ∀ a ∈ w, a ≤ A) :
    (W.map (evalWord (-(A : Int)-1))).sum ≠ 0 := by
  rw [sum_word_eval A n W (fun w hw => (h w hw).1)]
  have hp := sum_mag_pos A W hne (fun w hw => (h w hw).2)
  exact Int.mul_ne_zero (Int.pow_ne_zero (by decide)) (by omega)

set_option maxHeartbeats 0 in
theorem grid_ext_count : (exts 9 []).length = 42 := by decide

set_option maxHeartbeats 0 in
theorem grid_ext_no_duplicates : (exts 9 []).Nodup := by decide

set_option maxHeartbeats 0 in
theorem grid_zero : gridF (-4) = 0 := by decide

set_option maxHeartbeats 0 in
theorem grid_one : gridF 1 = 362880 := by decide

theorem grid_disproof :
    ¬ ∃ W : List (List Nat),
      (∀ w ∈ W, w.length = 9 ∧ ∀ a ∈ w, a ≤ 3) ∧
      ∀ t : Int, gridF t = (W.map (evalWord t)).sum := by
  rintro ⟨W,h,he⟩
  have hne : W ≠ [] := by
    intro hn
    subst W
    have h1 := he 1
    rw [grid_one] at h1
    simp at h1
  have hn := all_shift_sum_nonzero 3 9 W hne h
  have hz := he (-4)
  rw [grid_zero] at hz
  exact hn hz.symm


-- Low-degree necessary inequality. The recurrences are the first three
-- coefficients of the product of factors (t+a), in increasing degree.
def c0 (w : List Nat) : Nat := w.foldr (· * ·) 1
def c1 : List Nat → Nat
  | [] => 0
  | a::w => c0 w + a * c1 w
def c2 : List Nat → Nat
  | [] => 0
  | a::w => c1 w + a * c2 w

theorem first_bound (A : Nat) (w : List Nat) (h : ∀ a ∈ w, a ≤ A) :
    w.length * c0 w ≤ A * c1 w := by
  induction w with
  | nil => simp [c0,c1]
  | cons a w ih =>
    have ha := h a (by simp)
    have hw : ∀ b ∈ w, b ≤ A := by intro b hb; exact h b (by simp [hb])
    have h1 := Nat.mul_le_mul_right (c0 w) ha
    have h2 := Nat.mul_le_mul_left a (ih hw)
    change (w.length+1)*(a*c0 w) ≤ A*(c0 w+a*c1 w)
    calc
      (w.length+1)*(a*c0 w) = a*c0 w+a*(w.length*c0 w) := by grind
      _ ≤ A*c0 w+a*(A*c1 w) := Nat.add_le_add h1 h2
      _ = A*(c0 w+a*c1 w) := by grind

theorem second_bound (A : Nat) (w : List Nat) (h : ∀ a ∈ w, a ≤ A)
    (hz : c0 w = 0) : (w.length-1) * c1 w ≤ A * c2 w := by
  induction w with
  | nil => simp [c0] at hz
  | cons a w ih =>
    have ha := h a (by simp)
    have hw : ∀ b ∈ w, b ≤ A := by intro b hb; exact h b (by simp [hb])
    change a * c0 w = 0 at hz
    rcases Nat.mul_eq_zero.mp hz with hzero | htail
    · subst a
      simp only [c1,c2,List.length_cons,Nat.add_sub_cancel,Nat.zero_mul,Nat.add_zero]
      exact first_bound A w hw
    · have hlen : 0 < w.length := by
        cases w <;> simp [c0] at htail ⊢
      have hlen' : w.length = (w.length-1)+1 := by omega
      have h1 := Nat.mul_le_mul_right (c1 w) ha
      have h2 := Nat.mul_le_mul_left a (ih hw htail)
      simp only [c1,c2,List.length_cons,Nat.add_sub_cancel,htail,Nat.zero_add]
      calc
        w.length*(a*c1 w) = a*c1 w+a*((w.length-1)*c1 w) := by
          calc
            w.length*(a*c1 w) = ((w.length-1)+1)*(a*c1 w) :=
              congrArg (fun q => q*(a*c1 w)) hlen'
            _ = a*c1 w+a*((w.length-1)*c1 w) := by grind
        _ ≤ A*c1 w+a*(A*c2 w) := Nat.add_le_add h1 h2
        _ = A*(c1 w+a*c2 w) := by grind

theorem second_bound_sum (A n : Nat) (W : List (List Nat))
    (h : ∀ w ∈ W, w.length = n ∧ c0 w = 0 ∧ ∀ a ∈ w, a ≤ A) :
    (n-1)*(W.map c1).sum ≤ A*(W.map c2).sum := by
  induction W with
  | nil => simp
  | cons w W ih =>
    have hw := h w (by simp)
    have hW : ∀ v ∈ W, v.length = n ∧ c0 v = 0 ∧ ∀ a ∈ v, a ≤ A := by
      intro v hv; exact h v (by simp [hv])
    have h1 := second_bound A w hw.2.2 hw.2.1
    rw [hw.1] at h1
    have h2 := ih hW
    simp only [List.map_cons,List.sum_cons,Nat.mul_add]
    exact Nat.add_le_add h1 h2

-- Three-shift carry identity, valid also for A>2. Dividing a multiplicity
-- by A with nonnegative remainder realizes the carrying step.
theorem carry (t A : Int) :
    A*(t+1) = (A-1)*t + (t+A) := by grind

theorem carry_product (t A : Int) (a b c : Nat) :
    A*(t^a*(t+1)^(b+1)*(t+A)^c) =
    (A-1)*(t^(a+1)*(t+1)^b*(t+A)^c) +
      t^a*(t+1)^b*(t+A)^(c+1) := by
  rw [Int.pow_succ (t+1), Int.pow_succ t, Int.pow_succ (t+A)]
  grind

-- Corrected Z4 formula and negative z^2 coefficient for Z8 are separate exact identities.
def z4 (t : Int) : Int := 5*t^4+10*t^3+7*t^2+2*t
theorem z4_decomposition (t : Int) :
    z4 t = 2*t^3*(t+1) + t^2*(t+1)^2 + 2*t*(t+1)^3 := by
  unfold z4
  -- Nonlinear ring normalization.
  grind

#print axioms mem_exts_iff
#print axioms grid_ext_count
#print axioms grid_ext_no_duplicates
#print axioms grid_disproof
#print axioms z4_decomposition
#print axioms second_bound_sum
#print axioms carry_product
end FKMReview104
