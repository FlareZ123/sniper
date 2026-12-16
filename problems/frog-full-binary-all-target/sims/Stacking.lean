import Std

namespace Sniper.Frog

/-- Heap labels are positive: root 1, children 2*u and 2*u+1.
    Repeatedly halve the larger label until the labels agree. -/
def distanceAux : Nat → Nat → Nat → Nat
  | 0, _, _ => 0
  | fuel+1, u, v =>
    if u = v then 0 else if u < v then distanceAux fuel u (v / 2) + 1
    else distanceAux fuel (u / 2) v + 1

def distance (u v : Nat) : Nat := distanceAux (u+v) u v

abbrev State := Nat → Nat
abbrev Hop := Nat × Nat

def start (n : Nat) : State := fun u => if 0 < u ∧ u ≤ n then 1 else 0

def update (s : State) (u v : Nat) : State :=
  fun w => if w = u then 0 else if w = v then s v + s u else s w

/-- The state must be occupied at BOTH endpoints, and the complete source
    pile moves. No extra cups can appear outside the heap. -/
def Legal (n : Nat) (s : State) (u v : Nat) : Prop :=
  0 < u ∧ u ≤ n ∧ 0 < v ∧ v ≤ n ∧ u ≠ v ∧
  0 < s u ∧ 0 < s v ∧ s u = distance u v

instance (n : Nat) (s : State) (u v : Nat) : Decidable (Legal n s u v) :=
  inferInstanceAs (Decidable (0 < u ∧ u ≤ n ∧ 0 < v ∧ v ≤ n ∧ u ≠ v ∧
  0 < s u ∧ 0 < s v ∧ s u = distance u v))

inductive Run (n : Nat) : State → State → Prop where
  | nil (s : State) : Run n s s
  | cons {s t : State} {u v : Nat} : Legal n s u v →
      Run n (update s u v) t → Run n s t

/-- An executable witness verifier, using precisely the legal-move rules. -/
def replay (n : Nat) (s : State) : List Hop → Option State
  | [] => some s
  | (u,v)::rest => if Legal n s u v then replay n (update s u v) rest else none

theorem replay_sound {n : Nat} {s t : State} {moves : List Hop}
    (ok : replay n s moves = some t) : Run n s t := by
  induction moves generalizing s with
  | nil =>
    simp [replay] at ok
    subst t
    exact .nil s
  | cons m rest ih =>
    rcases m with ⟨u,v⟩
    by_cases h : Legal n s u v
    · exact .cons h (ih (by simpa [replay,h] using ok))
    · simp [replay,h] at ok

def finish (n r : Nat) (s : State) : Bool :=
  (List.range (n+1)).all (fun u => s u == (if u = r then n else 0))

def check (n r : Nat) (moves : List Hop) : Bool :=
  if 0 < r ∧ r ≤ n then
    match replay n (start n) moves with
    | none => false
    | some s => finish n r s
  else false

theorem finish_sound {n r : Nat} {s : State} (h : finish n r s = true) :
    ∀ u, u ≤ n → s u = (if u = r then n else 0) := by
  intro u hu
  have p := List.all_eq_true.mp h u (List.mem_range.mpr (by omega))
  exact beq_iff_eq.mp p

theorem check_sound {n r : Nat} {moves : List Hop} (h : check n r moves = true) :
    ∃ s, Run n (start n) s ∧ ∀ u, u ≤ n → s u = (if u = r then n else 0) := by
  by_cases hr : 0 < r ∧ r ≤ n
  · simp only [check,hr] at h
    cases e : replay n (start n) moves with
    | none => simp [e] at h
    | some s =>
      exact ⟨s,replay_sound e,finish_sound (by simpa [e] using h)⟩
  · simp [check,hr] at h

/-- No move can re-occupy an empty site. -/
theorem empty_stays_empty {n : Nat} {s : State} {u v w : Nat}
    (h : Legal n s u v) (hw : s w = 0) : update s u v w = 0 := by
  have hwu : w ≠ u := by
    intro eq
    subst w
    have hp := h.2.2.2.2.2.1
    omega
  have hwv : w ≠ v := by
    intro eq
    subst w
    have hp := h.2.2.2.2.2.2.1
    omega
  simp [update,hwu,hwv,hw]

/-- Extra mass on the target is inert if no move uses the target as source. -/
def extra (s : State) (r k : Nat) : State := fun u => s u + if u = r then k else 0

theorem legal_extra {n : Nat} {s : State} {u v r k : Nat}
    (h : Legal n s u v) (hur : u ≠ r) : Legal n (extra s r k) u v := by
  rcases h with ⟨hu,hun,hv,hvn,huv,hsu,hsv,hd⟩
  exact ⟨hu,hun,hv,hvn,huv,by simpa [extra,hur] using hsu,
    by simp [extra]; omega,by simpa [extra,hur] using hd⟩

theorem update_extra {s : State} {u v r k : Nat} (_huv : u ≠ v) (hur : u ≠ r) :
    update (extra s r k) u v = extra (update s u v) r k := by
  funext w
  by_cases hwu : w = u
  · subst w; simp [update,extra,hur]
  · by_cases hwv : w = v
    · subst w; simp [update,extra,hwu,hur,Nat.add_assoc,Nat.add_comm]
    · simp [update,extra,hwu,hwv]

theorem run_preserves_empty {n : Nat} {s t : State} {r : Nat}
    (run : Run n s t) (h : s r = 0) : t r = 0 := by
  induction run with
  | nil => exact h
  | cons legal tail ih => exact ih (empty_stays_empty legal h)

theorem run_extra {n : Nat} {s t : State} {r k : Nat}
    (run : Run n s t) (h : 0 < t r) : Run n (extra s r k) (extra t r k) := by
  induction run with
  | nil => exact .nil _
  | @cons s t u v legal tail ih =>
    have hur : u ≠ r := by
      intro eq
      subst r
      have z : update s u v u = 0 := by simp [update]
      have zt := run_preserves_empty tail z
      omega
    apply Run.cons (legal_extra (k := k) legal hur)
    rw [update_extra (by exact legal.2.2.2.2.1) hur]
    exact ih h

theorem replicate_sum (n a : Nat) : (List.replicate n a).sum = n*a := by
  induction n with
  | zero => simp
  | succ n ih => simp [List.replicate_succ, ih, Nat.succ_mul, Nat.add_comm]

/-- Every integer at least a is a sum of integers in [a,2*a-1]. -/
theorem chunk_split (a m : Nat) (ha : 0 < a) (hm : a ≤ m) :
    ∃ chunks : List Nat, chunks.sum = m ∧ ∀ c ∈ chunks, a ≤ c ∧ c < 2*a := by
  have hq : 1 ≤ m / a := (Nat.le_div_iff_mul_le ha).2 (by simpa using hm)
  have hr := Nat.mod_lt m ha
  have hd := Nat.mod_add_div m a
  let q := m/a
  let r := m%a
  refine ⟨List.replicate (q-1) a ++ [a+r], ?_, ?_⟩
  · simp [List.sum_append]
    have hq' : 1 ≤ q := hq
    have hmul := Nat.mul_sub_left_distrib a q 1
    have heq : a * (q-1) + a = a*q := by
      have z := Nat.mul_le_mul_left a hq'
      simp only [Nat.mul_one] at z hmul
      omega
    rw [Nat.mul_comm (q-1) a]
    change a*(q-1)+(a+r)=m
    have hdiv : r+a*q=m := hd
    omega
  · intro c hc
    simp only [List.mem_append,List.mem_replicate,List.mem_singleton] at hc
    have hr' : r<a := hr
    rcases hc with ⟨_,rfl⟩|rfl <;> omega



set_option maxRecDepth 10000
set_option maxHeartbeats 0

def h4d0 : List Hop := [
  (4,8), (17,8), (8,1), (7,14), (29,14), (14,1), (18,9), (19,9),
  (9,16), (16,1), (2,5), (5,20), (10,20), (20,1), (22,11), (23,11),
  (11,21), (21,1), (26,13), (27,13), (13,24), (24,1), (3,6), (6,25),
  (12,25), (25,1), (30,15), (31,15), (15,28), (28,1)]
theorem h4d0_legal : check 31 1 h4d0 = true := by decide
theorem h4d0_solved : ∃ s, Run 31 (start 31) s ∧ ∀ u, u ≤ 31 → s u = (if u = 1 then 31 else 0) := check_sound h4d0_legal

def h4d1 : List Hop := [
  (4,2), (5,2), (7,14), (14,15), (31,15), (15,2), (8,16), (16,17),
  (17,2), (10,20), (20,21), (21,2), (11,22), (22,23), (23,2), (6,12),
  (24,12), (12,27), (27,25), (25,2), (18,9), (19,9), (9,1), (1,28),
  (28,2), (26,13), (13,3), (3,30), (30,29), (29,2)]
theorem h4d1_legal : check 31 2 h4d1 = true := by decide
theorem h4d1_solved : ∃ s, Run 31 (start 31) s ∧ ∀ u, u ≤ 31 → s u = (if u = 2 then 31 else 0) := check_sound h4d1_legal

def h4d2 : List Hop := [
  (20,10), (21,10), (10,4), (22,11), (23,11), (11,4), (5,2), (8,16),
  (16,17), (17,2), (2,24), (24,4), (18,9), (19,9), (9,1), (1,26),
  (13,26), (26,4), (31,15), (15,14), (28,14), (29,14), (14,27), (27,4),
  (7,3), (3,12), (6,12), (25,12), (12,30), (30,4)]
theorem h4d2_legal : check 31 4 h4d2 = true := by decide
theorem h4d2_solved : ∃ s, Run 31 (start 31) s ∧ ∀ u, u ≤ 31 → s u = (if u = 4 then 31 else 0) := check_sound h4d2_legal

def h4d3 : List Hop := [
  (21,10), (10,11), (22,11), (11,8), (18,9), (19,9), (9,16), (16,5),
  (5,12), (12,8), (17,8), (1,2), (4,2), (2,23), (23,20), (20,8),
  (3,6), (6,24), (24,13), (26,13), (13,28), (28,27), (27,8), (7,14),
  (15,30), (30,31), (31,14), (14,25), (25,29), (29,8)]
theorem h4d3_legal : check 31 8 h4d3 = true := by decide
theorem h4d3_solved : ∃ s, Run 31 (start 31) s ∧ ∀ u, u ≤ 31 → s u = (if u = 8 then 31 else 0) := check_sound h4d3_legal

def h4d4 : List Hop := [
  (7,3), (14,28), (28,29), (29,3), (3,21), (21,16), (6,12), (24,12),
  (25,12), (12,15), (15,27), (13,26), (26,27), (27,16), (1,2), (2,10),
  (5,10), (10,9), (18,9), (19,9), (9,30), (30,16), (17,8), (22,11),
  (23,11), (11,4), (4,20), (20,8), (8,31), (31,16)]
theorem h4d4_legal : check 31 16 h4d4 = true := by decide
theorem h4d4_solved : ∃ s, Run 31 (start 31) s ∧ ∀ u, u ≤ 31 → s u = (if u = 16 then 31 else 0) := check_sound h4d4_legal

def h5d0 : List Hop := [
  (34,17), (17,16), (33,16), (16,1), (24,48), (48,12), (12,27), (27,1),
  (14,28), (56,28), (57,28), (28,1), (9,18), (18,4), (4,32), (32,35),
  (35,1), (38,19), (39,19), (19,8), (8,36), (36,1), (60,30), (30,7),
  (7,2), (2,37), (37,1), (10,21), (42,21), (21,41), (41,43), (43,1),
  (40,20), (20,5), (5,45), (22,45), (45,1), (11,23), (47,23), (23,44),
  (44,46), (46,1), (51,25), (25,6), (6,50), (50,49), (49,1), (13,26),
  (52,26), (26,55), (55,53), (53,1), (58,29), (59,29), (29,3), (3,54),
  (54,1), (15,31), (63,31), (31,61), (61,62), (62,1)]
theorem h5d0_legal : check 63 1 h5d0 = true := by decide
theorem h5d0_solved : ∃ s, Run 63 (start 63) s ∧ ∀ u, u ≤ 63 → s u = (if u = 1 then 63 else 0) := check_sound h5d0_legal

def h5d1 : List Hop := [
  (62,31), (63,31), (31,14), (14,2), (9,18), (36,18), (18,2), (11,22),
  (44,22), (22,2), (8,16), (16,4), (4,32), (32,2), (34,17), (35,17),
  (17,33), (33,2), (38,19), (39,19), (19,37), (37,2), (46,23), (47,23),
  (23,45), (45,2), (12,25), (50,25), (51,25), (25,26), (26,49), (49,2),
  (3,7), (15,7), (60,30), (30,7), (7,52), (52,2), (10,21), (42,21),
  (43,21), (21,1), (1,53), (53,2), (27,55), (55,13), (13,24), (48,24),
  (24,54), (54,2), (20,41), (41,40), (40,5), (5,6), (6,56), (56,2),
  (57,28), (28,29), (58,29), (59,29), (29,61), (61,2)]
theorem h5d1_legal : check 63 2 h5d1 = true := by decide
theorem h5d1_solved : ∃ s, Run 63 (start 63) s ∧ ∀ u, u ≤ 63 → s u = (if u = 2 then 63 else 0) := check_sound h5d1_legal

def h5d2 : List Hop := [
  (2,4), (8,4), (9,4), (52,26), (26,6), (6,54), (54,53), (53,25),
  (25,4), (48,24), (49,24), (24,13), (13,51), (51,27), (27,4), (7,3),
  (3,15), (15,28), (56,28), (57,28), (28,4), (16,32), (32,33), (33,4),
  (17,34), (34,35), (35,4), (18,36), (36,37), (37,4), (19,38), (38,39),
  (39,4), (42,21), (43,21), (21,11), (11,40), (40,4), (44,22), (22,5),
  (5,41), (20,41), (41,4), (46,23), (47,23), (23,10), (10,45), (45,4),
  (14,29), (58,29), (59,29), (29,1), (1,55), (55,50), (50,4), (63,31),
  (31,30), (60,30), (61,30), (30,12), (12,62), (62,4)]
theorem h5d2_legal : check 63 4 h5d2 = true := by decide
theorem h5d2_solved : ∃ s, Run 63 (start 63) s ∧ ∀ u, u ≤ 63 → s u = (if u = 4 then 63 else 0) := check_sound h5d2_legal

def h5d3 : List Hop := [
  (3,1), (1,7), (59,29), (29,7), (7,8), (46,23), (47,23), (23,10),
  (10,8), (12,25), (50,25), (51,25), (25,26), (26,15), (15,8), (42,21),
  (21,20), (40,20), (41,20), (20,8), (36,18), (37,18), (18,39), (39,8),
  (35,17), (17,4), (38,19), (19,4), (4,43), (43,8), (44,22), (45,22),
  (22,2), (2,13), (13,31), (62,31), (31,48), (48,8), (14,28), (56,28),
  (28,58), (58,57), (57,30), (60,30), (30,52), (52,8), (49,24), (55,27),
  (27,6), (6,54), (54,53), (53,24), (24,61), (61,8), (11,5), (32,16),
  (33,16), (16,9), (9,34), (34,5), (5,63), (63,8)]
theorem h5d3_legal : check 63 8 h5d3 = true := by decide
theorem h5d3_solved : ∃ s, Run 63 (start 63) s ∧ ∀ u, u ≤ 63 → s u = (if u = 8 then 63 else 0) := check_sound h5d3_legal

def h5d4 : List Hop := [
  (52,26), (53,26), (26,12), (12,14), (29,58), (58,14), (14,16), (37,18),
  (18,19), (38,19), (19,16), (34,17), (35,17), (17,32), (32,9), (9,20),
  (20,16), (48,24), (49,24), (24,50), (50,13), (13,30), (60,30), (61,30),
  (30,16), (15,31), (57,28), (28,7), (7,59), (59,56), (56,31), (63,31),
  (31,16), (33,16), (2,4), (8,4), (4,39), (39,36), (36,16), (5,10),
  (10,40), (40,21), (42,21), (21,44), (44,43), (43,16), (11,22), (23,46),
  (46,47), (47,22), (22,41), (41,45), (45,16), (25,51), (3,1), (1,6),
  (6,55), (27,54), (54,55), (55,51), (51,62), (62,16)]
theorem h5d4_legal : check 63 16 h5d4 = true := by decide
theorem h5d4_solved : ∃ s, Run 63 (start 63) s ∧ ∀ u, u ≤ 63 → s u = (if u = 16 then 63 else 0) := check_sound h5d4_legal

def h5d5 : List Hop := [
  (1,3), (7,3), (52,26), (53,26), (26,3), (3,32), (6,13), (48,24),
  (49,24), (24,13), (50,25), (51,25), (25,13), (13,32), (54,27), (55,27),
  (27,12), (12,14), (15,31), (63,31), (31,14), (14,32), (11,5), (22,44),
  (44,45), (45,5), (5,37), (37,32), (10,20), (40,20), (41,20), (20,23),
  (23,43), (21,42), (42,43), (43,32), (2,4), (4,18), (9,18), (18,17),
  (34,17), (35,17), (17,46), (46,32), (33,16), (38,19), (39,19), (19,8),
  (8,36), (36,16), (16,47), (47,32), (60,30), (61,30), (30,62), (58,29),
  (59,29), (29,57), (28,56), (56,57), (57,62), (62,32)]
theorem h5d5_legal : check 63 32 h5d5 = true := by decide
theorem h5d5_solved : ∃ s, Run 63 (start 63) s ∧ ∀ u, u ≤ 63 → s u = (if u = 32 then 63 else 0) := check_sound h5d5_legal

#print axioms check_sound
#print axioms run_extra
#print axioms chunk_split
#print axioms h4d0_solved
#print axioms h4d1_solved
#print axioms h4d2_solved
#print axioms h4d3_solved
#print axioms h4d4_solved
#print axioms h5d0_solved
#print axioms h5d1_solved
#print axioms h5d2_solved
#print axioms h5d3_solved
#print axioms h5d4_solved
#print axioms h5d5_solved

end Sniper.Frog
