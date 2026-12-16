import Std

namespace PanovaStar60

-- Actual lists of length m over the labels 0,...,t-1.
def words (t : Nat) : Nat → List (List Nat)
  | 0 => [[]]
  | m+1 => (List.range t).flatMap (fun a => (words t m).map (fun w => a :: w))

theorem mem_words (t m : Nat) (w : List Nat) :
    w ∈ words t m ↔ w.length = m ∧ ∀ a ∈ w, a < t := by
  induction m generalizing w with
  | zero =>
    cases w <;> simp [words]
  | succ m ih =>
    cases w with
    | nil => simp [words, List.mem_flatMap, List.mem_map]
    | cons a w =>
      simp [words, List.mem_flatMap, List.mem_map, ih, List.mem_range, List.mem_cons]
      grind

theorem nodup_words (t m : Nat) : (words t m).Nodup := by
  induction m with
  | zero => simp [words]
  | succ m ih =>
    rw [words, List.Nodup, List.pairwise_flatMap]
    constructor
    · intro a _
      exact List.Pairwise.map (fun w => a :: w) (by intro x y h he; exact h (List.cons.inj he).2) ih
    · refine List.Pairwise.imp (l := List.range t) ?_ List.nodup_range
      intro a b hab x hx y hy he
      rcases List.mem_map.mp hx with ⟨u, _, rfl⟩
      rcases List.mem_map.mp hy with ⟨v, _, rfl⟩
      exact hab (List.cons.inj he).1

private theorem const_sum (l : List Nat) (c : Nat) : (l.map (fun _ => c)).sum = l.length*c := by
  induction l with
  | nil => simp
  | cons a l ih => simp [ih, Nat.add_mul, Nat.add_comm]

theorem length_words (t m : Nat) : (words t m).length = t^m := by
  induction m with
  | zero => simp [words]
  | succ m ih =>
    simp [words, List.length_flatMap, List.length_map, ih, const_sum, Nat.pow_succ, Nat.mul_comm]

-- Root and ordered leaves, shifted by one when the root label is positive.
def shiftAssignment (p : Nat × List Nat) : Nat × List Nat :=
  (p.1+1, p.2.map Nat.succ)

def starAssignments (m : Nat) : Nat → List (Nat × List Nat)
  | 0 => []
  | t+1 => ((words (t+1) m).map (fun w => (0,w))) ++ (starAssignments m t).map shiftAssignment

def valid (m t : Nat) (p : Nat × List Nat) : Prop :=
  p.1 < t ∧ p.2.length = m ∧ ∀ a ∈ p.2, p.1 ≤ a ∧ a < t

private theorem map_succ_inj (u v : List Nat) : u.map Nat.succ = v.map Nat.succ → u = v := by
  induction u generalizing v with
  | nil => cases v <;> simp
  | cons a u ih =>
    cases v with
    | nil => simp
    | cons b v => simp; intro h1 h2; exact ⟨h1, ih v h2⟩

private theorem shift_inj (p q : Nat × List Nat) : shiftAssignment p = shiftAssignment q → p = q := by
  rcases p with ⟨r,u⟩
  rcases q with ⟨s,v⟩
  simp [shiftAssignment]
  intro h1 h2
  exact ⟨h1, map_succ_inj u v h2⟩

private theorem valid_shift (m t : Nat) (p : Nat × List Nat) : valid m (t+1) (shiftAssignment p) ↔ valid m t p := by
  rcases p with ⟨r,w⟩
  simp [valid, shiftAssignment, List.mem_map]

theorem nodup_star (m t : Nat) : (starAssignments m t).Nodup := by
  induction t with
  | zero => simp [starAssignments]
  | succ t ih =>
    rw [starAssignments, List.nodup_append]
    refine ⟨?_, ?_, ?_⟩
    · exact List.Pairwise.map (fun w => ((0 : Nat),w)) (by intro u v huv he; exact huv (congrArg Prod.snd he)) (nodup_words (t+1) m)
    · exact List.Pairwise.map shiftAssignment (by intro u v huv he; exact huv (shift_inj u v he)) ih
    · intro a ha b hb he
      rcases List.mem_map.mp ha with ⟨u, _, rfl⟩
      rcases List.mem_map.mp hb with ⟨v, _, rfl⟩
      have := congrArg Prod.fst he
      simp [shiftAssignment] at this

private theorem unshift_word (w : List Nat) (h : ∀ a ∈ w, 0 < a) : (w.map Nat.pred).map Nat.succ = w := by
  induction w with
  | nil => simp
  | cons a w ih =>
    have ha := h a (List.mem_cons_self)
    have hw : ∀ b ∈ w, 0 < b := fun b hb => h b (List.mem_cons.mpr (Or.inr hb))
    simp [ih hw]
    omega

theorem mem_star (m t : Nat) (p : Nat × List Nat) : p ∈ starAssignments m t ↔ valid m t p := by
  induction t generalizing p with
  | zero => simp [starAssignments, valid]
  | succ t ih =>
    constructor
    · intro h
      rw [starAssignments, List.mem_append] at h
      rcases h with h | h
      · rcases List.mem_map.mp h with ⟨w, hw, rfl⟩
        have h := (mem_words (t+1) m w).mp hw
        exact ⟨Nat.zero_lt_succ _, h.1, fun a ha => ⟨Nat.zero_le _, h.2 a ha⟩⟩
      · rcases List.mem_map.mp h with ⟨q, hq, rfl⟩
        exact (valid_shift m t q).mpr ((ih q).mp hq)
    · intro h
      rcases p with ⟨r,w⟩
      rw [starAssignments, List.mem_append]
      cases r with
      | zero =>
        left
        apply List.mem_map.mpr
        exact ⟨w, (mem_words (t+1) m w).mpr ⟨h.2.1, fun a ha => (h.2.2 a ha).2⟩, rfl⟩
      | succ r =>
        right
        let q : Nat × List Nat := (r,w.map Nat.pred)
        have hq : shiftAssignment q = (r+1,w) := by
          unfold shiftAssignment q
          congr 1
          exact unshift_word w (fun a ha => by have := (h.2.2 a ha).1; omega)
        exact List.mem_map.mpr ⟨q, (ih q).mpr ((valid_shift m t q).mp (hq ▸ h)), hq⟩

-- Exact enumeration recurrence, not a finite sampled check.
def starCount (m t : Nat) : Nat := (starAssignments m t).length

theorem starCount_zero (m : Nat) : starCount m 0 = 0 := rfl

theorem starCount_succ (m t : Nat) : starCount m (t+1) = starCount m t + (t+1)^m := by
  simp [starCount, starAssignments, length_words, Nat.add_comm]

-- A rational polynomial extending the exact counts of the 15-element star.
def numerator (x : Rat) : Rat :=
  6*x^15+45*x^14+105*x^13-273*x^11+715*x^9-1287*x^7+1365*x^5-691*x^3+105*x

def orderPoly (x : Rat) : Rat := numerator x / 90

theorem numerator_diff (x : Rat) : numerator (x+1) - numerator x = 90*(x+1)^14 := by
  unfold numerator
  grind

theorem orderPoly_succ (x : Rat) : orderPoly (x+1) = orderPoly x + (x+1)^14 := by
  unfold orderPoly
  have h := numerator_diff x
  grind

theorem orderPoly_agrees (t : Nat) : orderPoly (t : Rat) = (starCount 14 t : Rat) := by
  induction t with
  | zero =>
    rw [starCount_zero]
    change orderPoly 0 = 0
    grind [orderPoly, numerator]
  | succ t ih =>
    rw [starCount_succ, Rat.natCast_add, Rat.natCast_add, Rat.natCast_pow, Rat.natCast_add]
    rw [show ((1 : Nat) : Rat) = 1 from rfl, orderPoly_succ, ih]

def normalized (x : Rat) : Rat := orderPoly x / x^15

theorem explicit_violation : (1 : Rat) ≤ 101/100 ∧ normalized 1 < normalized (101/100) := by grind [normalized, orderPoly, numerator]

-- The exact source monotonicity on [1,infinity) is refuted already on Q.
theorem not_monotone : ¬ (∀ x y : Rat, 1 ≤ x → x ≤ y → normalized y ≤ normalized x) := by
  intro h
  have hbad := h 1 (101/100) (by grind) explicit_violation.1
  have hv := explicit_violation.2
  grind

#print axioms mem_words
#print axioms nodup_words
#print axioms length_words
#print axioms mem_star
#print axioms nodup_star
#print axioms starCount_succ
#print axioms numerator_diff
#print axioms orderPoly_agrees
#print axioms explicit_violation
#print axioms not_monotone

end PanovaStar60
