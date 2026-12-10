import Std

namespace EulerianWitness16
set_option maxHeartbeats 0
set_option maxRecDepth 10000
set_option maxSynthPendingDepth 100
abbrev V := Fin 15

def vertices : List V := List.finRange 15

def nbr (v : V) : List V :=
  match v.val with
  | 0 => [1,8,9,10]
  | 1 => [0,2]
  | 2 => [1,3]
  | 3 => [2,4,11,12]
  | 4 => [3,5]
  | 5 => [4,6]
  | 6 => [5,7,13,14]
  | 7 => [6,8]
  | 8 => [7,0]
  | 9 => [0,10]
  | 10 => [0,9]
  | 11 => [3,12]
  | 12 => [3,11]
  | 13 => [6,14]
  | _ => [6,13]

def Adj (v w : V) : Prop := w ∈ nbr v
instance (v w : V) : Decidable (Adj v w) := inferInstanceAs (Decidable (w ∈ nbr v))

theorem simple_graph : (∀ v, ¬ Adj v v) ∧ (∀ v w, Adj v w → Adj w v) := by decide

theorem even_degree : ∀ v, (nbr v).Nodup ∧ (nbr v).length % 2 = 0 := by decide

theorem degree_bound : ∀ v, (nbr v).length ≤ 4 := by decide

-- No clique of order four: any triangle has no fourth common neighbor.
theorem no_K4 : ∀ a b c d : V,
    Adj a b → Adj a c → Adj a d → Adj b c → Adj b d → ¬ Adj c d := by
  have h : vertices.all (fun a => vertices.all (fun b => vertices.all (fun c =>
      (nbr a).all (fun d => decide (Adj a b → Adj a c → Adj b c → Adj b d → ¬ Adj c d))))) = true := by decide
  intro a b c d hab hac had hbc hbd
  have h1 := List.all_eq_true.mp h a (List.mem_finRange a)
  have h2 := List.all_eq_true.mp h1 b (List.mem_finRange b)
  have h3 := List.all_eq_true.mp h2 c (List.mem_finRange c)
  have h4 := List.all_eq_true.mp h3 d had
  exact (of_decide_eq_true h4) hab hac hbc hbd

-- Every edge can be drawn as a straight chord of a convex 15-gon in
-- this cyclic order. For disjoint edges their endpoints do not alternate.
def pos (v : V) : Nat :=
  match v.val with
  | 0 => 0 | 1 => 3 | 2 => 4 | 3 => 5 | 4 => 8
  | 5 => 9 | 6 => 10 | 7 => 13 | 8 => 14 | 9 => 1
  | 10 => 2 | 11 => 6 | 12 => 7 | 13 => 11 | _ => 12

theorem pos_injective : ∀ a b : V, pos a = pos b → a = b := by decide
theorem pos_bound : ∀ v : V, pos v < 15 := by decide

def between (a b x : V) : Prop := min (pos a) (pos b) < pos x ∧ pos x < max (pos a) (pos b)
instance (a b x : V) : Decidable (between a b x) := inferInstanceAs (Decidable (_ ∧ _))

theorem outerplanar_order : ∀ a b c d : V,
    Adj a b → Adj c d → a ≠ c → a ≠ d → b ≠ c → b ≠ d →
    (between a b c ↔ between a b d) := by
  have h : vertices.all (fun a => (nbr a).all (fun b => vertices.all (fun c =>
      (nbr c).all (fun d => decide (a ≠ c → a ≠ d → b ≠ c → b ≠ d →
      (between a b c ↔ between a b d)))))) = true := by decide
  intro a b c d hab hcd hac had hbc hbd
  have h1 := List.all_eq_true.mp h a (List.mem_finRange a)
  have h2 := List.all_eq_true.mp h1 b hab
  have h3 := List.all_eq_true.mp h2 c (List.mem_finRange c)
  have h4 := List.all_eq_true.mp h3 d hcd
  exact (of_decide_eq_true h4) hac had hbc hbd

inductive Within : Nat → V → V → Prop where
  | refl (r : Nat) (v : V) : Within r v v
  | step {r : Nat} {x y z : V} : Adj x y → Within r y z → Within (r+1) x z

def reach : Nat → V → V → Bool
  | 0, x, y => x == y
  | r+1, x, y => (x == y) || (nbr x).any (fun w => reach r w y)

theorem reach_iff (r : Nat) (x y : V) : reach r x y = true ↔ Within r x y := by
  induction r generalizing x y with
  | zero =>
    constructor
    · intro h
      have he : x=y := by simpa [reach] using h
      subst y; exact Within.refl 0 x
    · intro h
      cases h
      simp [reach]
  | succ r ih =>
    constructor
    · intro h
      simp only [reach, Bool.or_eq_true, beq_iff_eq, List.any_eq_true] at h
      rcases h with e | ⟨w,hw,hwy⟩
      · subst y; exact Within.refl _ x
      · exact Within.step hw ((ih _ _).mp hwy)
    · intro h
      cases h with
      | refl => simp [reach]
      | step hw hwy =>
        simp only [reach,Bool.or_eq_true,beq_iff_eq,List.any_eq_true]
        exact Or.inr ⟨_,hw,(ih _ _).mpr hwy⟩

theorem within_mono {r s : Nat} {x y : V} (h : r ≤ s) (g : Within r x y) : Within s x y := by
  induction g generalizing s with
  | refl => exact Within.refl _ _
  | step he _ ih =>
    cases s with
    | zero => omega
    | succ s => exact Within.step he (ih (by omega))

-- Reachable from a fixed hub and symmetric adjacency imply connectedness.
theorem connected_from_zero : ∀ v : V, Within 6 0 v := by
  intro v
  apply (reach_iff 6 0 v).mp
  have h : ∀ v : V, reach 6 0 v = true := by decide
  exact h v

def hub (v : V) : Prop := v=0 ∨ v=3 ∨ v=6
instance (v : V) : Decidable (hub v) := inferInstanceAs (Decidable (v=0 ∨ v=3 ∨ v=6))

theorem hub_count : (vertices.filter (fun v => decide (hub v))).length = 3 := by decide

-- The three hubs are a restrained dominating set, hence they also yield
-- Roman weight 6 and double Roman weight 9.
theorem restrained : ∀ v : V, ¬ hub v →
    (∃ h : V, hub h ∧ Adj h v) ∧ (∃ w : V, ¬ hub w ∧ Adj v w) := by decide

def roman (v : V) : Nat := if hub v then 2 else 0
def doubleRoman (v : V) : Nat := if hub v then 3 else 0

theorem roman_weight : (vertices.map roman).sum = 6 := by decide
theorem double_weight : (vertices.map doubleRoman).sum = 9 := by decide
theorem roman_valid : ∀ v, roman v ≤ 2 ∧ (roman v = 0 → ∃ w, Adj v w ∧ roman w = 2) := by decide
theorem double_valid : ∀ v, doubleRoman v ≤ 3 ∧
    (doubleRoman v = 0 → (∃ w, Adj v w ∧ doubleRoman w = 3) ∨
      ∃ w z, w ≠ z ∧ Adj v w ∧ Adj v z ∧ doubleRoman w = 2 ∧ doubleRoman z = 2) ∧
    (doubleRoman v = 1 → ∃ w, Adj v w ∧ 2 ≤ doubleRoman w) := by decide

-- Explicit private pairs. For any two positive-radius centers (radii 2 and 1),
-- at least one of the three private pairs is completely missed.
def privateLeft (i : Fin 3) : V := if i=0 then 9 else if i=1 then 11 else 13
def privateRight (i : Fin 3) : V := if i=0 then 10 else if i=1 then 12 else 14

theorem distinct_private : ∀ i, privateLeft i ≠ privateRight i := by decide

theorem two_missed : ∀ x y : V, ∃ i : Fin 3,
    reach 2 x (privateLeft i) = false ∧ reach 1 y (privateLeft i) = false ∧
    reach 2 x (privateRight i) = false ∧ reach 1 y (privateRight i) = false := by decide

def Cover (k : Nat) : Prop := ∃ c : Fin k → V, ∀ v : V, ∃ i : Fin k, Within i.val (c i) v

theorem fin3_cases : ∀ j : Fin 3, j=0 ∨ j=1 ∨ j=2 := by decide

theorem no_three : ¬ Cover 3 := by
  rintro ⟨c,hc⟩
  obtain ⟨i,hl2,hl1,hr2,hr1⟩ := two_missed (c 2) (c 1)
  have only0 (v : V) (h2 : reach 2 (c 2) v = false) (h1 : reach 1 (c 1) v = false) : v=c 0 := by
    obtain ⟨j,hj⟩ := hc v
    have hcases := fin3_cases j
    rcases hcases with rfl | rfl | rfl
    · cases hj; rfl
    · have h := (reach_iff 1 (c 1) v).mpr hj
      rw [h1] at h; contradiction
    · have h := (reach_iff 2 (c 2) v).mpr hj
      rw [h2] at h; contradiction
  exact distinct_private i ((only0 _ hl2 hl1).trans (only0 _ hr2 hr1).symm)

theorem cover_mono {j k : Nat} (h : j ≤ k) (hc : Cover j) : Cover k := by
  obtain ⟨c,hc⟩ := hc
  refine ⟨fun i => if hi : i.val < j then c ⟨i.val,hi⟩ else 0,?_⟩
  intro v
  obtain ⟨i,hi⟩ := hc v
  let t : Fin k := ⟨i.val,by omega⟩
  refine ⟨t,?_⟩
  change Within t.val (if ht : t.val < j then c ⟨t.val,ht⟩ else 0) v
  have ht : t.val < j := i.isLt
  rw [dite_eq_left ht]
  exact hi

theorem lower_four : ∀ k, Cover k → 4 ≤ k := by
  intro k hk
  by_cases h : 4 ≤ k
  · exact h
  · exact False.elim (no_three (cover_mono (by omega) hk))

def centers4 (i : Fin 4) : V := if i=1 then 0 else if i=2 then 3 else if i=3 then 6 else 0

theorem four_cover : Cover 4 := by
  refine ⟨centers4,?_⟩
  have h : ∀ v : V, ∃ i : Fin 4, reach i.val (centers4 i) v = true := by decide
  intro v
  obtain ⟨i,hi⟩ := h v
  exact ⟨i,(reach_iff _ _ _).mp hi⟩

theorem exact_burning : Cover 4 ∧ (∀ k, Cover k → 4 ≤ k) := ⟨four_cover,lower_four⟩

-- Literal numerical failures of the three inequality families.
theorem violated_bounds : 2*4 > 3+4 ∧ 3*4-5 > 6 ∧ 4*4-6 > 9 := by decide

#print axioms simple_graph
#print axioms even_degree
#print axioms no_K4
#print axioms pos_injective
#print axioms pos_bound
#print axioms outerplanar_order
#print axioms hub_count
#print axioms connected_from_zero
#print axioms restrained
#print axioms roman_valid
#print axioms double_valid
#print axioms roman_weight
#print axioms double_weight
#print axioms exact_burning
#print axioms violated_bounds
end EulerianWitness16
