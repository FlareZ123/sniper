import PopulationMoment54

namespace AnchorMoment54
open PopulationMoment54

def maxMass (u v : List Nat) : Nat := (List.zipWith Nat.max u v).sum

def dominates (u x : List Nat) : Bool :=
  match u, x with
  | [], [] => true
  | a::as, b::bs => decide (a ≤ b) && dominates as bs
  | _, _ => false

theorem dominates_le (u x : List Nat) (h : dominates u x = true) : CoordLE u x := by
  induction u generalizing x with
  | nil => cases x <;> simp [dominates] at h <;> exact CoordLE.nil
  | cons a as ih =>
    cases x with
    | nil => simp [dominates] at h
    | cons b bs =>
      simp only [dominates, Bool.and_eq_true, decide_eq_true_eq] at h
      exact CoordLE.cons h.1 (ih bs h.2)

-- If both anchors occur in both rows, their coordinatewise maximum fits in
-- the coordinatewise minimum of the two rows.
theorem maxMass_le_overlap (u v x y : List Nat)
    (hux : CoordLE u x) (huy : CoordLE u y)
    (hvx : CoordLE v x) (hvy : CoordLE v y) :
    maxMass u v ≤ overlap x y := by
  induction hux generalizing v y with
  | nil =>
    cases huy
    cases hvx
    simp [maxMass, overlap]
  | @cons a b as bs hab ht ih =>
    cases huy with
    | @cons _ c _ cs hac hu =>
      cases hvx with
      | @cons d _ ds _ hdb hv =>
        cases hvy with
        | @cons _ _ _ _ hdc hw =>
          simp only [maxMass, overlap, List.zipWith_cons_cons, List.sum_cons]
          have hh : max a d ≤ min b c := by omega
          have hh' := ih _ _ hu hv hw
          exact Nat.add_le_add hh hh'

theorem countP_zero_of_false (xs : List α) (p : α → Bool)
    (h : ∀ x ∈ xs, p x = false) : xs.countP p = 0 := by
  induction xs with
  | nil => rfl
  | cons x xs ih =>
    have hx : p x = false := h x (by simp)
    have ht := ih (fun y hy => h y (by simp [hy]))
    simp [hx, ht]

theorem countP_at_most_one (xs : List α) (p : α → Bool)
    (hn : xs.Nodup)
    (h : ∀ x ∈ xs, ∀ y ∈ xs, p x = true → p y = true → x = y) :
    xs.countP p ≤ 1 := by
  induction xs with
  | nil => simp
  | cons x xs ih =>
    have hn' := List.nodup_cons.mp hn
    cases hx : p x with
    | false =>
      have ht := ih hn'.2 (fun y hy z hz => h y (by simp [hy]) z (by simp [hz]))
      simpa [hx] using ht
    | true =>
      have ht : xs.countP p = 0 := countP_zero_of_false xs p (by
        intro y hy
        cases hy' : p y with
        | false => rfl
        | true =>
          have e := h x (by simp) y (by simp [hy]) hx hy'
          exact False.elim (hn'.1 (e ▸ hy)))
      simp [hx, ht]

-- A family with maxMass(u,v)>R for distinct anchors cannot contribute more
-- than one common anchor to a row pair with overlap <=R.
theorem shared_anchor_at_most_one (anchors : List (List Nat))
    (hn : anchors.Nodup) (R : Nat)
    (hp : ∀ u ∈ anchors, ∀ v ∈ anchors, u ≠ v → R < maxMass u v)
    (x y : List Nat) (ho : overlap x y ≤ R) :
    anchors.countP (fun u => dominates u x && dominates u y) ≤ 1 := by
  apply countP_at_most_one _ _ hn
  intro u hu v hv h1 h2
  simp only [Bool.and_eq_true] at h1 h2
  by_cases he : u = v
  · exact he
  · have hmax := maxMass_le_overlap u v x y
      (dominates_le u x h1.1) (dominates_le u y h1.2)
      (dominates_le v x h2.1) (dominates_le v y h2.2)
    exact False.elim (Nat.not_lt_of_ge (Nat.le_trans hmax ho) (hp u hu v hv he))

theorem anchor_moment (rows anchors : List (List Nat)) (R : Nat)
    (hn : anchors.Nodup)
    (hp : ∀ u ∈ anchors, ∀ v ∈ anchors, u ≠ v → R < maxMass u v)
    (ho : ∀ q ∈ unorderedPairs rows, overlap q.1 q.2 ≤ R) :
    (anchors.map (fun u => chooseTwo (rows.countP (fun x => dominates u x)))).sum ≤
    chooseTwo rows.length := by
  have h := feature_moment rows anchors (fun x u => dominates u x) 1
    (fun q hq => shared_anchor_at_most_one anchors hn R hp q.1 q.2 (ho q hq))
  simpa using h

#print axioms dominates_le
#print axioms maxMass_le_overlap
#print axioms countP_at_most_one
#print axioms shared_anchor_at_most_one
#print axioms anchor_moment
end AnchorMoment54
