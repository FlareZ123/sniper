import Std

abbrev V2 := Prod Nat Nat

def vadd (p q : V2) : V2 := (p.1 + q.1, p.2 + q.2)

def run : List Bool -> V2 -> V2 -> Prod V2 V2
  | [], p, q => (p, q)
  | true :: w, p, q => run w (vadd p q) q
  | false :: w, p, q => run w p (vadd p q)

def Pos (p : V2) : Prop := And (0 < p.1) (0 < p.2)

theorem vadd_pos_left {p q : V2} (hp : Pos p) : Pos (vadd p q) := by
  constructor
  · exact Nat.add_pos_left hp.1 q.1
  · exact Nat.add_pos_left hp.2 q.2

theorem run_pos (w : List Bool) (p q : V2) (hp : Pos p) (hq : Pos q) :
    And (Pos (run w p q).1) (Pos (run w p q).2) := by
  induction w generalizing p q with
  | nil => simpa [run] using And.intro hp hq
  | cons a w ih =>
      cases a with
      | true => exact ih (vadd p q) q (vadd_pos_left hp) hq
      | false => exact ih p (vadd p q) hp (vadd_pos_left hp)

theorem run_pos_when_p_axis (w : List Bool) (p q : V2)
    (hp1 : 0 < p.1) (hp2 : p.2 = 0) (hq : Pos q)
    (hhas : List.contains w true = true) :
    And (Pos (run w p q).1) (Pos (run w p q).2) := by
  induction w generalizing p q with
  | nil => simp at hhas
  | cons a w ih =>
      cases a with
      | false =>
          have hhas' : List.contains w true = true := by simpa using hhas
          have hq' : Pos (vadd p q) := by
            constructor
            · exact Nat.add_pos_left hp1 q.1
            · simpa [vadd, hp2] using hq.2
          exact ih p (vadd p q) hp1 hp2 hq' hhas'
      | true =>
          have hpq : Pos (vadd p q) := by
            constructor
            · exact Nat.add_pos_left hp1 q.1
            · exact Nat.add_pos_right p.2 hq.2
          exact run_pos w (vadd p q) q hpq hq

theorem run_pos_when_q_axis (w : List Bool) (p q : V2)
    (hp : Pos p) (hq1 : 0 < q.2) (hq2 : q.1 = 0)
    (hhas : List.contains w false = true) :
    And (Pos (run w p q).1) (Pos (run w p q).2) := by
  induction w generalizing p q with
  | nil => simp at hhas
  | cons a w ih =>
      cases a with
      | true =>
          have hhas' : List.contains w false = true := by simpa using hhas
          have hp' : Pos (vadd p q) := by
            constructor
            · simpa [vadd, hq2] using hp.1
            · exact Nat.add_pos_left hp.2 q.2
          exact ih (vadd p q) q hp' hq1 hq2 hhas'
      | false =>
          have hq' : Pos (vadd p q) := vadd_pos_left hp
          exact run_pos w p (vadd p q) hp hq'

theorem nonstar_final_parents_positive (w : List Bool)
    (ha : List.contains w true = true) (hb : List.contains w false = true) :
    And (Pos (run w (1, 0) (0, 1)).1) (Pos (run w (1, 0) (0, 1)).2) := by
  cases w with
  | nil => simp at ha
  | cons a w =>
      cases a with
      | true =>
          have hp : Pos (vadd (1, 0) (0, 1)) := by
            constructor <;> decide
          exact run_pos_when_q_axis w (vadd (1, 0) (0, 1)) (0, 1)
            hp (by decide) rfl (by simpa using hb)
      | false =>
          have hq : Pos (vadd (1, 0) (0, 1)) := by
            constructor <;> decide
          exact run_pos_when_p_axis w (1, 0) (vadd (1, 0) (0, 1))
            (by decide) rfl hq (by simpa using ha)

theorem run_append (u v : List Bool) (p q : V2) :
    run (u ++ v) p q = run v (run u p q).1 (run u p q).2 := by
  induction u generalizing p q with
  | nil => rfl
  | cons a u ih =>
      cases a <;> simp [run, ih]

theorem run_false_replicate_preserves_p (n : Nat) (p q : V2) :
    (run (List.replicate n false) p q).1 = p := by
  induction n generalizing p q with
  | zero => rfl
  | succ n ih =>
      rw [List.replicate_succ]
      exact ih p (vadd p q)

theorem retained_parent_positive_b_suffix (pre : List Bool) (m : Nat)
    (ha : List.contains (pre ++ List.replicate m false) true = true)
    (hb : List.contains (pre ++ List.replicate m false) false = true) :
    Pos (run pre (1, 0) (0, 1)).1 := by
  have h := nonstar_final_parents_positive (pre ++ List.replicate m false) ha hb
  have hkeep : (run (pre ++ List.replicate m false) (1, 0) (0, 1)).1 =
      (run pre (1, 0) (0, 1)).1 := by
    rw [run_append]
    exact run_false_replicate_preserves_p m (run pre (1, 0) (0, 1)).1
      (run pre (1, 0) (0, 1)).2
  rw [hkeep] at h
  exact h.1

theorem run_true_replicate_preserves_q (n : Nat) (p q : V2) :
    (run (List.replicate n true) p q).2 = q := by
  induction n generalizing p q with
  | zero => rfl
  | succ n ih =>
      rw [List.replicate_succ]
      exact ih (vadd p q) q

theorem retained_parent_positive_a_suffix (pre : List Bool) (m : Nat)
    (ha : List.contains (pre ++ List.replicate m true) true = true)
    (hb : List.contains (pre ++ List.replicate m true) false = true) :
    Pos (run pre (1, 0) (0, 1)).2 := by
  have h := nonstar_final_parents_positive (pre ++ List.replicate m true) ha hb
  have hkeep : (run (pre ++ List.replicate m true) (1, 0) (0, 1)).2 =
      (run pre (1, 0) (0, 1)).2 := by
    rw [run_append]
    exact run_true_replicate_preserves_q m (run pre (1, 0) (0, 1)).1
      (run pre (1, 0) (0, 1)).2
  rw [hkeep] at h
  exact h.2

theorem m3_coefficient_positive_for_any_incoming_Q (p1 q1 : Nat) (hp1 : 0 < p1) :
    (q1 + 3 * p1) ^ 4 > q1 ^ 4 := by
  have hbase : q1 < q1 + 3 * p1 :=
    Nat.lt_add_of_pos_right (Nat.mul_pos (by decide : 0 < 3) hp1)
  exact Nat.pow_lt_pow_left hbase (by decide : 4 ≠ 0)

#print axioms nonstar_final_parents_positive
#print axioms retained_parent_positive_b_suffix
#print axioms retained_parent_positive_a_suffix
#print axioms m3_coefficient_positive_for_any_incoming_Q
