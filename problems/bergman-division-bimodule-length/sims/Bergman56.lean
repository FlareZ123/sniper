import Std

/-! Core checks for the graph-preserving restriction/quotient proof.
The projective geometry, additive-map realization and composition-length
exact sequences are the explicit mathematical interfaces in the manuscript. -/
namespace Bergman56

universe u v w

def contained {A : Type u} (P Q : A → Prop) : Prop := ∀ a, P a → Q a
def disjointFamily {I : Type v} {A : Type u} (U : I → A → Prop) : Prop :=
  ∀ i j a, U i a → U j a → i = j

/-- Mutual containments on the eligible direction families force exact matching. -/
theorem mutual_matching {A : Type u} {I : Type v} {J : Type w}
    (U : I → A → Prop) (V : J → A → Prop)
    (nu : ∀ i, ∃ a, U i a) (nv : ∀ j, ∃ a, V j a)
    (du : disjointFamily U) (dv : disjointFamily V)
    (uv : ∀ i, ∃ j, contained (V j) (U i))
    (vu : ∀ j, ∃ i, contained (U i) (V j)) :
    (∀ i, ∃ j, (∀ a, U i a ↔ V j a) ∧
      ∀ j', (∀ a, U i a ↔ V j' a) → j' = j) ∧
    (∀ j, ∃ i, (∀ a, U i a ↔ V j a) ∧
      ∀ i', (∀ a, U i' a ↔ V j a) → i' = i) := by
  have forward : ∀ i, ∃ j, ∀ a, U i a ↔ V j a := by
    intro i
    obtain ⟨j, hji⟩ := uv i
    obtain ⟨i', hij⟩ := vu j
    obtain ⟨a, ha⟩ := nu i'
    have he : i' = i := du i' i a ha (hji a (hij a ha))
    subst i'
    exact ⟨j, fun a => ⟨hij a, hji a⟩⟩
  constructor
  · intro i
    obtain ⟨j, h⟩ := forward i
    refine ⟨j, h, ?_⟩
    intro j' h'
    obtain ⟨a, ha⟩ := nu i
    exact dv j' j a ((h' a).mp ha) ((h a).mp ha)
  · intro j
    obtain ⟨i, hij⟩ := vu j
    obtain ⟨j', h⟩ := forward i
    obtain ⟨a, ha⟩ := nu i
    have he : j' = j := dv j' j a ((h a).mp ha) (hij a ha)
    subst j'
    refine ⟨i, h, ?_⟩
    intro i' h'
    obtain ⟨a, ha⟩ := nv j
    exact du i' i a ((h' a).mpr ha) ((h a).mpr ha)

/-- Of two distinct lifts, at least one avoids a single forbidden direction. -/
theorem two_lifts {I : Type u} (x y bad : I) (h : x ≠ y) :
    x ≠ bad ∨ y ≠ bad := by
  classical
  by_cases hx : x = bad
  · right
    intro hy
    exact h (hx.trans hy.symm)
  · exact Or.inl hx

/-- Of three distinct pencil members, one avoids both point-incidence obstructions. -/
theorem three_avoid {I : Type u} (x y z : I) (P Q : I → Prop)
    (xy : x ≠ y) (xz : x ≠ z) (yz : y ≠ z)
    (pu : ∀ a b, P a → P b → a = b)
    (qu : ∀ a b, Q a → Q b → a = b) :
    (¬P x ∧ ¬Q x) ∨ (¬P y ∧ ¬Q y) ∨ (¬P z ∧ ¬Q z) := by
  classical
  by_cases px : P x <;> by_cases qx : Q x
  · exact Or.inr (Or.inl ⟨fun py => xy (pu x y px py), fun qy => xy (qu x y qx qy)⟩)
  · by_cases qy : Q y
    · exact Or.inr (Or.inr ⟨fun pz => xz (pu x z px pz), fun qz => yz (qu y z qy qz)⟩)
    · exact Or.inr (Or.inl ⟨fun py => xy (pu x y px py), qy⟩)
  · by_cases py : P y
    · exact Or.inr (Or.inr ⟨fun pz => yz (pu y z py pz), fun qz => xz (qu x z qx qz)⟩)
    · exact Or.inr (Or.inl ⟨py, fun qy => xy (qu x y qx qy)⟩)
  · exact Or.inl ⟨px, qx⟩

theorem partition_length {A : Type u} (xs : List A) (p : A → Bool) :
    (xs.filter p).length + (xs.filter (fun x => !(p x))).length = xs.length := by
  induction xs with
  | nil => simp
  | cons x xs ih =>
    cases hp : p x <;> simp [hp] at * <;> omega

/-- Finite weighted pigeonhole, with no counting oracle. -/
theorem color_cap_bound {A : Type u} {B : Type v} [DecidableEq B]
    (xs : List A) (cs : List B) (f : A → B) (cap : B → Nat)
    (cover : ∀ x ∈ xs, f x ∈ cs)
    (caps : ∀ c ∈ cs, (xs.filter (fun x => decide (f x = c))).length ≤ cap c) :
    xs.length ≤ (cs.map cap).sum := by
  induction cs generalizing xs with
  | nil =>
    cases xs with
    | nil => simp
    | cons x xs => exact False.elim (by simpa using cover x (by simp))
  | cons c cs ih =>
    let p : A → Bool := fun x => decide (f x = c)
    let rest := xs.filter (fun x => !(p x))
    have hr : ∀ x ∈ rest, f x ∈ cs := by
      intro x hx
      have hx' := List.mem_filter.mp hx
      have hc := cover x hx'.1
      have hne : f x ≠ c := by simpa [p] using hx'.2
      exact (List.mem_cons.mp hc).resolve_left hne
    have hc : ∀ a ∈ cs, (rest.filter (fun x => decide (f x = a))).length ≤ cap a := by
      intro a ha
      have hswap : rest.filter (fun x => decide (f x = a)) =
          (xs.filter (fun x => decide (f x = a))).filter (fun x => !(p x)) := by
        simp [rest, List.filter_filter, Bool.and_comm]
      rw [hswap]
      exact Nat.le_trans (List.length_filter_le _ _) (caps a (by simp [ha]))
    have hrest := ih rest hr hc
    have hfirst := caps c (by simp)
    have hpart := partition_length xs p
    change (xs.filter p).length ≤ cap c at hfirst
    change (xs.filter p).length + rest.length = xs.length at hpart
    simp only [List.map_cons, List.sum_cons]
    omega

/-- Each color can host one forbidden point or, when big, eligible points only.
Exceeding the one/two capacity forces three eligible points in the same big color. -/
theorem triple_matched {A : Type u} {B : Type v} [DecidableEq B]
    (xs : List A) (cs : List B) (f : A → B) (big : B → Bool) (eligible : A → Prop)
    (nodup : xs.Nodup) (cover : ∀ x ∈ xs, f x ∈ cs)
    (pair : ∀ x ∈ xs, ∀ y ∈ xs, f x = f y → x ≠ y →
      eligible x ∧ eligible y ∧ big (f x) = true)
    (many : (cs.map (fun c => if big c then 2 else 1)).sum < xs.length) :
    ∃ c ∈ cs, ∃ x ∈ xs, ∃ y ∈ xs, ∃ z ∈ xs,
      f x = c ∧ f y = c ∧ f z = c ∧ x ≠ y ∧ x ≠ z ∧ y ≠ z ∧
      eligible x ∧ eligible y ∧ eligible z ∧ big c = true := by
  classical
  let cap : B → Nat := fun c => if big c then 2 else 1
  have over : ∃ c ∈ cs, cap c < (xs.filter (fun x => decide (f x = c))).length := by
    apply Classical.byContradiction
    intro hn
    have hcap : ∀ c ∈ cs, (xs.filter (fun x => decide (f x = c))).length ≤ cap c := by
      intro c hc
      apply Classical.byContradiction
      intro h
      exact hn ⟨c, hc, by omega⟩
    have hb := color_cap_bound xs cs f cap cover hcap
    change (cs.map cap).sum < xs.length at many
    omega
  obtain ⟨c, hc, hover⟩ := over
  let ys := xs.filter (fun x => decide (f x = c))
  have hnd : ys.Nodup := (List.filter_sublist (p := fun x => decide (f x = c))).nodup nodup
  have hf : ∀ x ∈ ys, x ∈ xs ∧ f x = c := by
    intro x hx
    have h := List.mem_filter.mp hx
    exact ⟨h.1, by simpa using h.2⟩
  change cap c < ys.length at hover
  have hcpos : 1 ≤ cap c := by simp [cap]; split <;> omega
  cases hys : ys with
  | nil => simp [hys] at hover
  | cons x tail =>
    cases ht : tail with
    | nil => simp [hys, ht] at hover; omega
    | cons y tail' =>
      have hx : x ∈ ys := by simp [hys, ht]
      have hy : y ∈ ys := by simp [hys, ht]
      have hxy : x ≠ y := by
        rw [hys, ht] at hnd
        intro he
        exact (List.nodup_cons.mp hnd).1 (by simp [he])
      obtain ⟨hx0, hfx⟩ := hf x hx
      obtain ⟨hy0, hfy⟩ := hf y hy
      obtain ⟨ex, ey, hb⟩ := pair x hx0 y hy0 (hfx.trans hfy.symm) hxy
      rw [hfx] at hb
      have hc2 : cap c = 2 := by simp [cap, hb]
      cases hz : tail' with
      | nil => simp [hys, ht, hz, hc2] at hover
      | cons z zs =>
        have hz0 : z ∈ ys := by simp [hys, ht, hz]
        obtain ⟨hz1, hfz⟩ := hf z hz0
        have nd : (x :: y :: z :: zs).Nodup := by simpa [hys, ht, hz] using hnd
        have hxz : x ≠ z := by
          intro he
          exact (List.nodup_cons.mp nd).1 (by simp [he])
        have hyz : y ≠ z := by
          intro he
          exact (List.nodup_cons.mp (List.nodup_cons.mp nd).2).1 (by simp [he])
        have ez := (pair x hx0 z hz1 (hfx.trans hfz.symm) hxz).2.1
        exact ⟨c, hc, x, hx0, y, hy0, z, hz1, hfx, hfy, hfz, hxy, hxz, hyz, ex, ey, ez, hb⟩

/-- Graph-preserving reductions of one or two dimensions pay their kernel budget. -/
theorem dimension_budget {State : Type u} (rank edges len : State → Nat)
    (base : ∀ s, rank s = 0 → edges s ≤ len s)
    (step : ∀ s, 0 < rank s → ∃ t r, 0 < r ∧ rank t + r = rank s ∧
      edges t = edges s ∧ len t + r ≤ len s) :
    ∀ s, rank s + edges s ≤ len s := by
  have aux : ∀ k s, rank s ≤ k → rank s + edges s ≤ len s := by
    intro k
    induction k with
    | zero =>
      intro s hs
      have hr : rank s = 0 := by omega
      have hb := base s hr
      omega
    | succ k ih =>
      intro s hs
      by_cases h : rank s = 0
      · have hb := base s h
        omega
      · obtain ⟨t, r, hr, hdim, he, hl⟩ := step s (by omega)
        have ht : rank t ≤ k := by omega
        have hi := ih t ht
        omega
  intro s
  exact aux (rank s) s (Nat.le_refl _)

/-- Capacity sum equals degree plus the number of large opposite vertices. -/
theorem capacity_sum {B : Type v} (cs : List B) (big : B → Bool) :
    (cs.map (fun c => if big c then 2 else 1)).sum =
      cs.length + (cs.filter big).length := by
  induction cs with
  | nil => simp
  | cons c cs ih =>
    cases h : big c <;> simp [h, ih] <;> omega

#print axioms mutual_matching
#print axioms two_lifts
#print axioms three_avoid
#print axioms partition_length
#print axioms color_cap_bound
#print axioms triple_matched
#print axioms dimension_budget
#print axioms capacity_sum
end Bergman56
