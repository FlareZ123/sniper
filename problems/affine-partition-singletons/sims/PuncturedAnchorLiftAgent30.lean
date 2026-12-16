import Std

namespace PuncturedAnchorLift

-- N = q^d, Q = N/q, A = q^k with k <= d-2.
-- The line incidence (q-1)/(N-A) is at most 1/Q.
theorem line_incidence_bound (q Q A : Nat) (hq : 0 < q)
    (hA : A ≤ Q) : (q-1)*Q ≤ q*Q-A := by
  have h : (q-1)*Q+Q=q*Q := by
    calc
      (q-1)*Q + Q = (q-1+1)*Q := by rw [Nat.add_mul, Nat.one_mul]
      _ = q*Q := by congr 1; omega
  omega

-- Q = q^(d-k), R = q^(k-r); R*q <= Q because the
-- combined directions lie in a proper horizontal hyperplane.
-- At least q possible directions in the orbit, so at least q*(Q-R)
-- orbit flats. The q-1 other large blocks have incidence <= 1/Q.
theorem large_incidence_bound (q Q R D : Nat) (hq : 0 < q)
    (hR : R*q ≤ Q) (hD : q ≤ D) : (q-1)*Q ≤ D*(Q-R) := by
  have hRQ : R ≤ Q := by
    have h := Nat.mul_le_mul_left R (show 1 ≤ q by omega)
    simp at h
    omega
  have h1 : (q-1)*Q+Q=q*Q := by
    calc
      (q-1)*Q + Q = (q-1+1)*Q := by rw [Nat.add_mul, Nat.one_mul]
      _ = q*Q := by congr 1; omega
  have h2 : q*(Q-R)+q*R=q*Q := by
    rw [← Nat.mul_add]
    congr 1
    omega
  have h3 := Nat.mul_le_mul_right (Q-R) hD
  rw [Nat.mul_comm q R] at h2
  omega

-- Weighted exact union bound, using volume rather than number of blocks.
-- The bad event count for each prescribed flat is bounded in proportion
-- to its number of points, relative to the whole slice's cardinality V.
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

theorem weighted_sum_bound {G : Type} (gs : List G)
    (events : List (G → Bool)) (weight : (G → Bool) → Nat) (V : Nat)
    (h : ∀ f ∈ events, V * gs.countP f ≤ gs.length * weight f) :
    V * (events.map (fun f => gs.countP f)).sum ≤
      gs.length * (events.map weight).sum := by
  induction events with
  | nil => simp
  | cons e es ih =>
    have h1 := h e (by simp)
    have h2 := ih (fun f hf => h f (List.mem_cons_of_mem _ hf))
    simp only [List.map_cons, List.sum_cons, Nat.mul_add]
    omega

theorem count_all_true {G : Type} (gs : List G) (f : G → Bool)
    (h : ∀ x ∈ gs, f x = true) : gs.countP f = gs.length := by
  induction gs with
  | nil => simp
  | cons x xs ih =>
    have hx := h x (by simp)
    have hxs := ih (fun y hy => h y (List.mem_cons_of_mem _ hy))
    simp [List.countP_cons, hx, hxs]

theorem weighted_finite_avoidance {G : Type} (gs : List G)
    (events : List (G → Bool)) (weight : (G → Bool) → Nat) (V : Nat)
    (hG : 0 < gs.length)
    (h : ∀ f ∈ events, V * gs.countP f ≤ gs.length * weight f)
    (hvol : (events.map weight).sum < V) :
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
    have h3 := weighted_sum_bound gs events weight V h
    have h4 := Nat.mul_le_mul_left V h2
    rw [h1, Nat.mul_comm V gs.length] at h4
    have h5 := Nat.mul_lt_mul_of_pos_left hvol hG
    omega

#print axioms line_incidence_bound
#print axioms large_incidence_bound
#print axioms weighted_finite_avoidance
end PuncturedAnchorLift
