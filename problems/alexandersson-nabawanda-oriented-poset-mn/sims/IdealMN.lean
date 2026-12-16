import Lean

namespace IdealMN

/-- Alternating subset sum, with subsets enumerated by list positions. -/
def alt {A : Type} : List A → (List A → Int) → Int
  | [], f => f []
  | a :: xs, f => alt xs f - alt xs (fun s => f (a :: s))

theorem alt_congr {A : Type} (xs : List A) (f g : List A → Int)
    (h : ∀ s, (∀ a ∈ s, a ∈ xs) → f s = g s) : alt xs f = alt xs g := by
  induction xs generalizing f g with
  | nil => exact h [] (by simp)
  | cons a xs ih =>
    simp only [alt]
    rw [ih f g (by intro s hs; exact h s (by intro b hb; simp [hs b hb]))]
    congr 1
    apply ih
    intro s hs
    apply h
    intro b hb
    simp only [List.mem_cons] at hb ⊢
    rcases hb with rfl | hb
    · exact Or.inl rfl
    · exact Or.inr (hs b hb)

theorem alt_zero {A : Type} (xs : List A) : alt xs (fun _ => 0) = 0 := by
  induction xs with
  | nil => rfl
  | cons a xs ih => simp [alt, ih]

theorem alt_sub {A : Type} (xs : List A) (f g : List A → Int) :
    alt xs (fun s => f s - g s) = alt xs f - alt xs g := by
  induction xs generalizing f g with
  | nil => rfl
  | cons a xs ih =>
    simp only [alt, ih]
    omega

theorem alt_comm {A B : Type} (xs : List A) (ys : List B)
    (f : List A → List B → Int) :
    alt xs (fun s => alt ys (f s)) = alt ys (fun t => alt xs (fun s => f s t)) := by
  induction xs generalizing f with
  | nil => rfl
  | cons a xs ih =>
    simp only [alt, ih]
    rw [alt_sub]

/-- When a least element is first in the ambient list, every later chain may
    be paired with the same chain prefixed by it. -/
def chain {A : Type} (lt : A → A → Bool) : List A → Bool
  | [] => true
  | a :: xs => xs.all (lt a) && chain lt xs

theorem chain_min_cancel {A : Type} (lt : A → A → Bool) (a : A) (xs : List A)
    (h : ∀ b ∈ xs, lt a b = true) :
    alt (a :: xs) (fun s => if chain lt s then 1 else 0) = 0 := by
  simp only [alt]
  have he : alt xs (fun s => if chain lt s then 1 else 0) =
      alt xs (fun s => if chain lt (a :: s) then 1 else 0) := by
    apply alt_congr
    intro s hs
    have hall : s.all (lt a) = true := by
      apply List.all_eq_true.mpr
      intro b hb
      exact h b (hs b hb)
    simp [chain, hall]
  rw [he]
  omega

/-- Inclusion-exclusion over optional edges leaves exactly the case where
    not a single edge is allowed. -/
theorem alt_allowed {A : Type} (xs : List A) (ok : A → Bool) :
    alt xs (fun s => if s.all ok then 1 else 0) =
      if xs.any ok then 0 else 1 := by
  induction xs with
  | nil => rfl
  | cons a xs ih =>
    simp only [alt, List.all_cons, List.any_cons]
    by_cases h : ok a = true
    · simp [h]
    · have hfalse : ok a = false := by
        cases hh : ok a <;> simp_all
      simpa only [hfalse, Bool.false_and, Bool.false_or, Bool.false_eq_true, ite_false, alt_zero, Int.sub_zero] using ih

/-- Alternating sums over subsets satisfying a pointwise filter reduce to
    the alternating sum on the filtered ambient list. -/
theorem alt_filter {A : Type} (xs : List A) (p : A → Bool) (f : List A → Int) :
    alt xs (fun s => if s.all p then f s else 0) = alt (xs.filter p) f := by
  induction xs generalizing f with
  | nil => rfl
  | cons a xs ih =>
    simp only [alt, List.all_cons]
    by_cases h : p a = true
    · simp only [h, Bool.true_and, List.filter_cons, ite_eq_left, alt, ih]
    · have hfalse : p a = false := by cases hh : p a <;> simp_all
      simp only [hfalse, Bool.false_and, Bool.false_eq_true, ite_false,
        List.filter_cons, alt_zero, Int.sub_zero, ih]

/-- The abstract cut/edge cancellation: a proper closed-cut family has a
    least element whenever it is nonempty. The alternating reachability
    count is exactly the signed chain count separating every optional edge. -/
theorem cut_edge_swap {A B : Type} (cuts : List A) (edges : List B)
    (lt : A → A → Bool) (ok : A → B → Bool) (full : List B → Bool)
    (h : ∀ t, (∀ e ∈ t, e ∈ edges) →
      (if full t then (cuts.filter (fun a => t.all (ok a))).isEmpty = true
       else ∃ a xs, cuts.filter (fun a => t.all (ok a)) = a :: xs ∧
          ∀ b ∈ xs, lt a b = true)) :
    alt edges (fun t => if full t then 1 else 0) =
      alt cuts (fun c => if chain lt c && !(edges.any (fun e => c.all (fun a => ok a e)))
                       then 1 else 0) := by
  let F : List B → List A → Int := fun t c =>
    if chain lt c && c.all (fun a => t.all (ok a)) then 1 else 0
  calc
    _ = alt edges (fun t => alt cuts (F t)) := by
      apply alt_congr
      intro t ht
      have he : alt cuts (F t) =
          alt (cuts.filter (fun a => t.all (ok a))) (fun c => if chain lt c then 1 else 0) := by
        unfold F
        rw [← alt_filter]
        apply alt_congr
        intro c _
        cases hc : chain lt c <;> cases ht' : c.all (fun a => t.all (ok a)) <;> simp [hc, ht']
      rw [he]
      have hh := h t ht
      by_cases hf : full t = true
      · simp only [hf, ite_eq_left] at hh ⊢
        have hnil := List.isEmpty_iff.mp hh
        simp [hnil, alt, chain]
      · have hf' : full t = false := by cases hh' : full t <;> simp_all
        simp only [hf', Bool.false_eq_true, ite_false] at hh ⊢
        obtain ⟨a, xs, hfilter, hmin⟩ := hh
        rw [hfilter, chain_min_cancel lt a xs hmin]
    _ = alt cuts (fun c => alt edges (fun t => F t c)) := alt_comm edges cuts F
    _ = _ := by
      apply alt_congr
      intro c _
      have he : ∀ t : List B, c.all (fun a => t.all (ok a)) = t.all (fun e => c.all (fun a => ok a e)) := by
        intro t
        apply Bool.eq_iff_iff.mpr
        simp only [List.all_eq_true]
        exact ⟨fun h e he a ha => h a ha e he, fun h a ha e he => h e he a ha⟩
      by_cases hc : chain lt c = true
      · unfold F
        simp only [hc, Bool.true_and, he]
        rw [alt_allowed]
        cases hh : edges.any (fun e => c.all (fun a => ok a e)) <;> simp [hh]
      · have hc' : chain lt c = false := by cases hh : chain lt c <;> simp_all
        simp [F, hc', alt_zero]

/-- Weighted finite sum and a zeta sum restricted by a list of required marks. -/
def total {B : Type} (xs : List B) (w : B → Int) : Int := (xs.map w).sum

def requireIE {A B : Type} (req : List A) (has : B → A → Bool)
    (xs : List B) (w : B → Int) : Int :=
  match req with
  | [] => total xs w
  | a :: as => requireIE as has xs w - requireIE as has (xs.filter (fun j => !(has j a))) w

theorem total_split {A : Type} (xs : List A) (p : A → Bool) (w : A → Int) :
    total xs w = total (xs.filter p) w + total (xs.filter (fun j => !p j)) w := by
  induction xs with
  | nil => simp [total]
  | cons a xs ih =>
    cases h : p a <;> simp [total, h] at * <;> omega

theorem filter_inter {A : Type} (xs : List A) (p q : A → Bool) :
    (xs.filter p).filter q = xs.filter (fun a => p a && q a) := by
  induction xs with
  | nil => rfl
  | cons a xs ih => cases hp : p a <;> cases hq : q a <;> simp [hp, hq, ih]

theorem requireIE_eq {A B : Type} (req : List A) (has : B → A → Bool)
    (xs : List B) (w : B → Int) :
    requireIE req has xs w = total (xs.filter (fun j => req.all (has j))) w := by
  induction req generalizing xs with
  | nil =>
    simp only [requireIE, List.all_nil]
    have he : xs.filter (fun _ => true) = xs := by
      induction xs with
      | nil => rfl
      | cons a xs ih => simp [ih]
    rw [he]
  | cons a as ih =>
    simp only [requireIE, ih, List.all_cons]
    rw [filter_inter]
    have he : (xs.filter (fun j => as.all (has j))).filter (fun j => !(has j a)) =
        xs.filter (fun j => !(has j a) && as.all (has j)) := by
      rw [filter_inter]
      congr 1
      funext j
      exact Bool.and_comm _ _
    rw [← he]
    have he2 : (xs.filter (fun j => as.all (has j))).filter (fun j => has j a) =
        xs.filter (fun j => has j a && as.all (has j)) := by
      rw [filter_inter]
      congr 1
      funext j
      exact Bool.and_comm _ _
    rw [← he2]
    have hs := total_split (xs.filter (fun j => as.all (has j))) (fun j => has j a) w
    omega

/-- The recursive interval computation expands into the alternating sum
    of zeta sums indexed by subsets of omitted generators. -/
theorem requireIE_alt {A B : Type} (req : List A) (has : B → A → Bool)
    (xs : List B) (w : B → Int) :
    requireIE req has xs w = alt req (fun s => total (xs.filter (fun j => s.all (fun a => !(has j a)))) w) := by
  induction req generalizing xs with
  | nil =>
    simp only [requireIE, alt, List.all_nil]
    have he : xs.filter (fun _ => true) = xs := by
      induction xs with
      | nil => rfl
      | cons a xs ih => simp [ih]
    rw [he]
  | cons a as ih =>
    simp only [requireIE, alt, ih, List.all_cons]
    congr 1
    apply alt_congr
    intro s _
    rw [filter_inter]

/-- For nested ideals J⊆I, the final block I\J is free of strict
    pairs iff every marked predecessor whose upper end is in I lies in J. -/
theorem final_block_iff {A : Type} (le strict : A → A → Prop) (I J : A → Prop)
    (hStrict : ∀ a b, strict a b → le a b)
    (hI : ∀ a b, le a b → I b → I a)
    (hJ : ∀ a b, le a b → J b → J a) :
    (∀ a b, strict a b → I a → I b → ¬J a → ¬J b → False) ↔
    (∀ a b, strict a b → I b → J a) := by
  classical
  constructor
  · intro h a b hab hb
    apply Classical.byContradiction
    intro hn
    have ha := hI a b (hStrict a b hab) hb
    have hnb : ¬J b := fun hj => hn (hJ a b (hStrict a b hab) hj)
    exact h a b hab ha hb hn hnb
  · intro h a b hab _ hb hna _
    exact hna (h a b hab hb)

/-- Maximal generators of a finite ideal suffice for containment, assuming
    each point of the ideal lies below one of the supplied generators. -/
theorem generator_test {A : Type} (le : A → A → Prop) (D J : A → Prop)
    (M : List A) (hM : ∀ m ∈ M, D m)
    (hgen : ∀ a, D a → ∃ m ∈ M, le a m)
    (hJ : ∀ a b, le a b → J b → J a) :
    (∀ a, D a → J a) ↔ (∀ m ∈ M, J m) := by
  constructor
  · intro h m hm
    exact h m (hM m hm)
  · intro h a ha
    obtain ⟨m, hm, ham⟩ := hgen a ha
    exact hJ a m ham (h m hm)

/-- Removing the principal upset of the omitted root converts the condition
    r∉J into an upper bound on the ideal J. -/
theorem root_exclusion {A : Type} (le : A → A → Prop) (I J : A → Prop) (r : A)
    (hrefl : le r r) (hJI : ∀ a, J a → I a)
    (hJ : ∀ a b, le a b → J b → J a) :
    (¬ J r) ↔ ∀ a, J a → I a ∧ ¬ le r a := by
  constructor
  · intro h a ha
    exact ⟨hJI a ha, fun hr => h (hJ r a hr ha)⟩
  · intro h hr
    exact (h r hr).2 hrefl

#print axioms alt_congr
#print axioms alt_comm
#print axioms chain_min_cancel
#print axioms alt_allowed
#print axioms alt_filter
#print axioms cut_edge_swap
#print axioms requireIE_eq
#print axioms requireIE_alt
#print axioms final_block_iff
#print axioms generator_test
#print axioms root_exclusion
end IdealMN
