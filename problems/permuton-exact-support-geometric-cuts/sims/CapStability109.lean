import Std

namespace CapStability109

structure Arc where
  src : Nat
  dst : Nat
  mass : Nat
  red : Nat

def total (es : List Arc) (f : Arc → Nat) : Nat := (es.map f).sum

def pos (e : Arc) := if e.red = 0 then 0 else e.mass
def short (k : Nat) (e : Arc) :=
  if e.red = 0 ∧ e.dst - e.src < k then e.mass else 0
def long (k : Nat) (e : Arc) :=
  if e.red = 0 ∧ k ≤ e.dst - e.src then e.mass else 0
def forward (e : Arc) := (e.dst - e.src) * e.mass
def backward (e : Arc) := (e.src - e.dst) * e.mass
def gain (e : Arc) := e.red * e.mass
def countShort (k : Nat) (e : Arc) : Nat :=
  if e.red = 0 ∧ e.dst - e.src < k then 1 else 0

theorem total_le {es : List Arc} {f g : Arc → Nat}
    (h : ∀ e ∈ es, f e ≤ g e) : total es f ≤ total es g := by
  induction es with
  | nil => simp [total]
  | cons a t ih =>
    have ha := h a (by simp)
    have ht := ih (fun e he => h e (by simp [he]))
    simp [total] at *
    omega

theorem total_mul (es : List Arc) (f : Arc → Nat) (k : Nat) :
    total es (fun e => k * f e) = k * total es f := by
  induction es with
  | nil => simp [total]
  | cons a t ih => simp [total, Nat.mul_add] at *; rw [ih]

theorem total_add (es : List Arc) (f g : Arc → Nat) :
    total es (fun e => f e + g e) = total es f + total es g := by
  induction es with
  | nil => simp [total]
  | cons a t ih => simp [total] at *; omega

theorem total_congr {es : List Arc} {f g : Arc → Nat}
    (h : ∀ e ∈ es, f e = g e) : total es f = total es g := by
  apply Nat.le_antisymm
  · exact total_le (fun e he => Nat.le_of_eq (h e he))
  · exact total_le (fun e he => Nat.le_of_eq (h e he).symm)

theorem arc_split (k : Nat) (e : Arc) : e.mass = pos e + short k e + long k e := by
  unfold pos short long
  by_cases h : e.red = 0
  · simp [h]; by_cases hs : e.dst - e.src < k
    · simp [hs, show ¬ k ≤ e.dst - e.src by omega]
    · simp [hs, show k ≤ e.dst - e.src by omega]
  · simp [h]

theorem pos_le_gain (e : Arc) : pos e ≤ gain e := by
  unfold pos gain
  split
  · omega
  · rename_i h
    have H := Nat.mul_le_mul_right e.mass (show 1 ≤ e.red by omega)
    simpa using H

theorem short_le (k C : Nat) (e : Arc) (h : e.mass ≤ C) :
    short k e ≤ C * countShort k e := by
  unfold short countShort
  split <;> simp_all

theorem long_forward (k : Nat) (e : Arc) : k * long k e ≤ forward e := by
  unfold long forward
  split
  · rename_i h
    exact Nat.mul_le_mul_right e.mass h.2
  · simp

theorem backward_pos (N : Nat) (e : Arc) (h : e.src ≤ N)
    (hz : e.red = 0 → e.src < e.dst) : backward e ≤ N * pos e := by
  unfold backward pos
  split
  · rename_i he
    have hl := hz he
    simp [show e.src - e.dst = 0 by omega]
  · exact Nat.mul_le_mul_right e.mass (by omega)

/-- Integer-scaled threshold estimate for a balanced rank moment. The graph-theoretic
    existence of integer reduced costs and a zero-arc topological order is analytic. -/
theorem rank_threshold (es : List Arc) (N C k : Nat)
    (hsrc : ∀ e ∈ es, e.src ≤ N)
    (hz : ∀ e ∈ es, e.red = 0 → e.src < e.dst)
    (hcap : ∀ e ∈ es, e.mass ≤ C)
    (hcount : total es (countShort k) ≤ N * k)
    (hbal : total es forward = total es backward) :
    k * total es (fun e => e.mass) ≤
      k * total es gain + k * (C * (N * k)) + N * total es gain := by
  have hp : total es pos ≤ total es gain := total_le (fun e _ => pos_le_gain e)
  have hs : total es (short k) ≤ C * total es (countShort k) := by
    rw [← total_mul]
    exact total_le (fun e he => short_le k C e (hcap e he))
  have hs' : total es (short k) ≤ C * (N * k) :=
    Nat.le_trans hs (Nat.mul_le_mul_left C hcount)
  have hl : k * total es (long k) ≤ total es forward := by
    rw [← total_mul]
    exact total_le (fun e _ => long_forward k e)
  have hb : total es backward ≤ N * total es pos := by
    rw [← total_mul]
    exact total_le (fun e he => backward_pos N e (hsrc e he) (hz e he))
  have hl' : k * total es (long k) ≤ N * total es gain :=
    Nat.le_trans hl (hbal ▸ Nat.le_trans hb (Nat.mul_le_mul_left N hp))
  have hsplit : total es (fun e => e.mass) = total es pos + total es (short k) + total es (long k) := by
    rw [← total_add, ← total_add]
    exact total_congr (fun e _ => arc_split k e)
  rw [hsplit, Nat.mul_add, Nat.mul_add]
  have hp' := Nat.mul_le_mul_left k hp
  have hs'' := Nat.mul_le_mul_left k hs'
  omega

#print axioms arc_split
#print axioms pos_le_gain
#print axioms short_le
#print axioms long_forward
#print axioms backward_pos
#print axioms rank_threshold
end CapStability109
