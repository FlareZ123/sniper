import Std
namespace PartialPacking54

def overlap : List Nat → List Nat → Nat
  | x :: xs, y :: ys => min x y + overlap xs ys
  | _, _ => 0

def dominates : List Nat → List Nat → Bool
  | [], [] => true
  | x :: xs, y :: ys => (x ≤ y) && dominates xs ys
  | _, _ => false

theorem common_anchor_mass (w u v : List Nat)
    (hu : dominates w u = true) (hv : dominates w v = true) :
    w.sum ≤ overlap u v := by
  induction w generalizing u v with
  | nil => simp
  | cons x xs ih =>
    cases u with
    | nil => simp [dominates] at hu
    | cons y ys =>
      cases v with
      | nil => simp [dominates] at hv
      | cons z zs =>
        simp [dominates, Bool.and_eq_true] at hu hv
        have hx : x ≤ min y z := Nat.le_min.mpr ⟨hu.1, hv.1⟩
        have ht := ih ys zs hu.2 hv.2
        simp [overlap]
        omega

theorem shared_baseline (p u v : List Nat)
    (hu : p.length = u.length) (hv : p.length = v.length) :
    overlap (List.zipWith (· + ·) p u) (List.zipWith (· + ·) p v) =
      p.sum + overlap u v := by
  induction p generalizing u v with
  | nil => cases u <;> cases v <;> simp_all [overlap]
  | cons x xs ih =>
    cases u with
    | nil => simp at hu
    | cons y ys =>
      cases v with
      | nil => simp at hv
      | cons z zs =>
        simp at hu hv
        have ht := ih ys zs hu hv
        simp [overlap, ht, Nat.add_min_add_left]
        omega

def hits (w : List Nat) (rows : List (List Nat)) : Nat :=
  (rows.map (fun h => if dominates w h then 1 else 0)).sum

theorem hits_zero (w : List Nat) (rows : List (List Nat))
    (h : ∀ v ∈ rows, dominates w v = false) : hits w rows = 0 := by
  induction rows with
  | nil => simp [hits]
  | cons a as ih =>
    have ha := h a (by simp)
    have hb : ∀ v ∈ as, dominates w v = false := by
      intro v hv
      exact h v (by simp [hv])
    simp [hits, ha] at ih ⊢
    exact ih hb

theorem hits_le_one (w : List Nat) (rows : List (List Nat)) (r : Nat)
    (hw : r < w.sum)
    (hp : rows.Pairwise (fun u v => overlap u v ≤ r)) : hits w rows ≤ 1 := by
  induction rows with
  | nil => simp [hits]
  | cons h hs ih =>
    rw [List.pairwise_cons] at hp
    have ht := ih hp.2
    by_cases hh : dominates w h = true
    · have hnot : ∀ v ∈ hs, dominates w v = false := by
        intro v hv
        cases hdom : dominates w v with
        | false => rfl
        | true => have hh2 := common_anchor_mass w h v hh hdom
                  have hr := hp.1 v hv
                  omega
      have hz : hits w hs = 0 := hits_zero w hs hnot
      simp [hits, hh] at hz ⊢
      omega
    · have hfalse : dominates w h = false := by cases hdom : dominates w h <;> simp_all
      simp [hits, hfalse] at ht ⊢
      exact ht


def score (anchors : List (List Nat × Nat)) (h : List Nat) : Nat :=
  (anchors.map (fun p => if dominates p.1 h then p.2 else 0)).sum

def totalWeight (anchors : List (List Nat × Nat)) : Nat :=
  (anchors.map Prod.snd).sum

theorem sum_map_add_nat {α : Type} (l : List α) (f g : α → Nat) :
    (l.map (fun x => f x + g x)).sum = (l.map f).sum + (l.map g).sum := by
  induction l with
  | nil => simp
  | cons a as ih => simp [ih]; omega

theorem sum_map_mul_hit (w : List Nat) (c : Nat) (rows : List (List Nat)) :
    (rows.map (fun h => if dominates w h then c else 0)).sum = c * hits w rows := by
  induction rows with
  | nil => simp [hits]
  | cons a as ih =>
    have hh : hits w (a :: as) = (if dominates w a then 1 else 0) + hits w as := by
      simp [hits]
    rw [hh]
    simp only [List.map_cons, List.sum_cons, ih, Nat.mul_add]
    by_cases h : dominates w a = true
    · simp [h]
    · have h' : dominates w a = false := by cases hd : dominates w a <;> simp_all
      simp [h']

theorem weighted_total_bound (anchors : List (List Nat × Nat)) (rows : List (List Nat))
    (r : Nat) (ha : ∀ p ∈ anchors, r < p.1.sum)
    (hp : rows.Pairwise (fun u v => overlap u v ≤ r)) :
    (rows.map (score anchors)).sum ≤ totalWeight anchors := by
  induction anchors with
  | nil =>
    unfold totalWeight
    simp only [List.map_nil, List.sum_nil]
    induction rows with
    | nil => simp
    | cons a as hi => simp [score] at hi ⊢; exact hi (by
        exact (List.pairwise_cons.mp hp).2)
  | cons p ps ih =>
    have hpw := ha p (by simp)
    have hps : ∀ q ∈ ps, r < q.1.sum := by
      intro q hq
      exact ha q (by simp [hq])
    have hb := ih hps
    have hcount := hits_le_one p.1 rows r hpw hp
    have hmul : p.2 * hits p.1 rows ≤ p.2 := by
      simpa using Nat.mul_le_mul_left p.2 hcount
    have heq : score (p :: ps) = (fun h => (if dominates p.1 h then p.2 else 0) + score ps h) := by
      funext h
      simp [score]
    rw [heq, sum_map_add_nat, sum_map_mul_hit]
    simp [totalWeight] at hb ⊢
    omega

theorem weighted_lower_bound (anchors : List (List Nat × Nat)) (rows : List (List Nat))
    (L : Nat) (h : ∀ row ∈ rows, L ≤ score anchors row) :
    L * rows.length ≤ (rows.map (score anchors)).sum := by
  induction rows with
  | nil => simp
  | cons a as ih =>
    have ha := h a (by simp)
    have hh : ∀ row ∈ as, L ≤ score anchors row := by
      intro row hr
      exact h row (by simp [hr])
    have ht := ih hh
    simp [Nat.mul_add]
    omega

theorem cover_contradiction (anchors : List (List Nat × Nat)) (rows : List (List Nat))
    (r L N : Nat) (ha : ∀ p ∈ anchors, r < p.1.sum)
    (hp : rows.Pairwise (fun u v => overlap u v ≤ r))
    (hc : ∀ row ∈ rows, L ≤ score anchors row) (hn : N ≤ rows.length)
    (hstrict : totalWeight anchors < L * N) : False := by
  have hu := weighted_total_bound anchors rows r ha hp
  have hl := weighted_lower_bound anchors rows L hc
  have hn' := Nat.mul_le_mul_left L hn
  omega

#print axioms common_anchor_mass
#print axioms shared_baseline
#print axioms hits_le_one
#print axioms weighted_total_bound
#print axioms weighted_lower_bound
#print axioms cover_contradiction
end PartialPacking54
