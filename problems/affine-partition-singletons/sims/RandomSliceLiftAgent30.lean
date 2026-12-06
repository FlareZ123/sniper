import Std

namespace RandomSliceLift

-- Cross-multiplied probability bound: if Q >= q^2 then
-- (q-1) / (q*(Q-q)) <= 1 / Q.
theorem orbit_probability_bound (q Q : Nat) (hq : 3 <= q)
    (hQ : q*q <= Q) : (q-1)*Q <= q*(Q-q) := by
  have hqQ : q <= Q := by
    have h : q * 1 <= q*q := Nat.mul_le_mul_left q (by omega)
    omega
  have h1 : (q-1)*Q + Q = q*Q := by
    have h : q-1+1 = q := by omega
    calc
      (q-1)*Q + Q = (q-1+1)*Q := by rw [Nat.add_mul, Nat.one_mul]
      _ = q*Q := by rw [h]
  have h2 : q*(Q-q) + q*q = q*Q := by
    rw [← Nat.mul_add]; congr 1; omega
  omega

theorem strict_union_bound (q Q B : Nat) (hq : 3 <= q)
    (hQ : q*q <= Q) (hB : B < Q) : B*(q-1) < q*(Q-q) := by
  have h1 : B*(q-1) < Q*(q-1) := Nat.mul_lt_mul_of_pos_right hB (by omega)
  have h2 : Q*(q-1) <= q*(Q-q) := by
    rw [Nat.mul_comm Q (q-1)]
    exact orbit_probability_bound q Q hq hQ
  omega

theorem whole_or_empty (q B : Nat) (hq : 0 < q) (hB : B <= q)
    (hdiv : q ∣ B) : B = 0 ∨ B = q := by
  obtain ⟨k, hk⟩ := hdiv
  by_cases hk0 : k = 0
  · left; simp [hk, hk0]
  · have hk1 : k = 1 := by
      by_cases hn : k = 1
      · exact hn
      · have hk2 : 2 <= k := by omega
        have hh := Nat.mul_le_mul_left q hk2
        omega
    right; simp [hk, hk1]

-- Finite union counting, independently of any geometric representation.
theorem count_or_le {G : Type} (gs : List G) (f g : G → Bool) :
    gs.countP (fun x => f x || g x) ≤ gs.countP f + gs.countP g := by
  induction gs with
  | nil => simp
  | cons x xs ih =>
    simp only [List.countP_cons]
    cases hf : f x <;> cases hg : g x <;> simp [hf, hg] <;> omega

theorem union_count_le {G : Type} (gs : List G) (events : List (G → Bool)) :
    gs.countP (fun x => events.any (fun f => f x)) ≤
      (events.map (fun f => gs.countP f)).sum := by
  induction events with
  | nil => simp
  | cons e es ih =>
    simp only [List.any_cons, List.map_cons, List.sum_cons]
    have h := count_or_le gs e (fun x => es.any (fun f => f x))
    omega

theorem sum_uniform_bound {G : Type} (gs : List G) (events : List (G → Bool))
    (K : Nat) (h : ∀ f ∈ events, gs.countP f ≤ K) :
    (events.map (fun f => gs.countP f)).sum ≤ events.length * K := by
  induction events with
  | nil => simp
  | cons e es ih =>
    have h1 := h e (by simp)
    have h2 := ih (fun f hf => h f (List.mem_cons_of_mem _ hf))
    simp only [List.map_cons, List.sum_cons, List.length_cons, Nat.add_mul, Nat.one_mul]
    omega

theorem count_all_true {G : Type} (gs : List G) (f : G → Bool)
    (h : ∀ x ∈ gs, f x = true) : gs.countP f = gs.length := by
  induction gs with
  | nil => simp
  | cons x xs ih =>
    have hx := h x (by simp)
    have hxs := ih (fun y hy => h y (List.mem_cons_of_mem _ hy))
    simp [List.countP_cons, hx, hxs]

theorem finite_avoidance {G : Type} (gs : List G) (events : List (G → Bool))
    (K : Nat) (h : ∀ f ∈ events, gs.countP f ≤ K)
    (hstrict : events.length * K < gs.length) :
    ∃ x ∈ gs, events.any (fun f => f x) = false := by
  classical
  by_cases hex : ∃ x ∈ gs, events.any (fun f => f x) = false
  · exact hex
  · have hall : ∀ x ∈ gs, events.any (fun f => f x) = true := by
      intro x hx
      cases ha : events.any (fun f => f x)
      · exact False.elim (hex ⟨x, hx, ha⟩)
      · rfl
    have h1 := count_all_true gs (fun x => events.any (fun f => f x)) hall
    have h2 := union_count_le gs events
    have h3 := sum_uniform_bound gs events K h
    omega

#print axioms orbit_probability_bound
#print axioms strict_union_bound
#print axioms whole_or_empty
#print axioms finite_avoidance
end RandomSliceLift
