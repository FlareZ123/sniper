import Std

namespace TwoPortPalette54

abbrev Color := Fin 3
abbrev Kind := Fin 3
abbrev Profile := Color → Int

def unit (a i : Color) : Int := if i = a then 1 else 0
def pair (a b : Color) : Profile := fun i => unit a i + unit b i
-- The three port-color pairs are {red,background}, {blue,background},
-- and {red,blue}; every other incidence is background.
def port (k : Kind) (b : Bool) : Color :=
  if k = 0 then (if b then 2 else 0)
  else if k = 1 then (if b then 2 else 1)
  else (if b then 1 else 0)

def third (k : Kind) : Color := if k = 0 then 1 else if k = 1 then 0 else 2

def root (k : Kind) (n : Nat) : Profile := fun i =>
  pair (port k false) (port k true) i + (n : Int) * unit 2 i

def MarkerDiff (P Q : Profile) : Prop :=
  ∃ i : Color, i ≠ 2 ∧ (P i - Q i = 1 ∨ P i - Q i = -1)

def UnitDiff (P Q : Profile) : Prop := ∃ i : Color, P i - Q i = 1 ∨ P i - Q i = -1

def Primitive (P Q : Profile) : Prop :=
  ∀ p : Nat, 2 ≤ p → ¬ ∀ i : Color, (p : Int) ∣ P i - Q i

theorem unit_primitive {P Q : Profile} (h : UnitDiff P Q) : Primitive P Q := by
  intro p hp hdiv
  obtain ⟨i,hi⟩ := h
  have hd := hdiv i
  have hone : (p : Int) ∣ (1 : Int) := by
    rcases hi with h | h
    · simpa only [h] using hd
    · rw [h] at hd
      exact Int.dvd_neg.mp hd
  have hpos : (0 : Int) ≤ p := by omega
  have := Int.eq_one_of_dvd_one hpos hone
  omega

theorem marker_unit {P Q : Profile} (h : MarkerDiff P Q) : UnitDiff P Q := by
  obtain ⟨i,_,hi⟩ := h
  exact ⟨i,hi⟩

theorem ports_distinct : ∀ k : Kind, port k false ≠ port k true := by decide

theorem port_third : ∀ k : Kind, ∀ b : Bool, port k b ≠ third k := by decide

theorem port_switch : ∀ k : Kind, ∀ b : Bool, port k b ≠ port k (!b) := by decide

theorem root_markers (k : Kind) (n : Nat) (i : Color) (hi : i ≠ 2) :
    root k n i = pair (port k false) (port k true) i := by
  simp [root,unit,hi]

theorem root_diff (k l : Kind) (n m : Nat) (h : k ≠ l) : MarkerDiff (root k n) (root l m) := by
  have hh : ∀ k l : Kind, k ≠ l → MarkerDiff (pair (port k false) (port k true)) (pair (port l false) (port l true)) := by unfold MarkerDiff; decide
  obtain ⟨i,hi,hu⟩ := hh k l h
  exact ⟨i,hi,by simpa only [root_markers k n i hi,root_markers l m i hi] using hu⟩

theorem direct_same_gap (k : Kind) (n m : Nat) (h : n + 1 = m ∨ m + 1 = n) : UnitDiff (root k n) (root k m) := by
  refine ⟨2,?_⟩
  simp [root,unit]
  omega

theorem root_lift (k : Kind) (n : Nat) (Q : Profile)
    (h : MarkerDiff (pair (port k false) (port k true)) Q) : MarkerDiff (root k n) Q := by
  obtain ⟨i,hi,hu⟩ := h
  exact ⟨i,hi,by simpa only [root_markers k n i hi] using hu⟩

theorem same_port_near (k : Kind) (n : Nat) (b : Bool) :
    MarkerDiff (root k n) (pair (port k b) (port k b)) := by
  apply root_lift
  exact (by unfold MarkerDiff; decide : ∀ k : Kind, ∀ b : Bool, MarkerDiff (pair (port k false) (port k true)) (pair (port k b) (port k b))) k b

theorem opposite_port_degree (k : Kind) (n : Nat) (b : Bool) :
    ∀ i : Color, root k n i - pair (port k b) (port k (!b)) i = (n : Int) * unit 2 i := by
  intro i
  have hc : ∀ k : Kind, ∀ b : Bool, ∀ i : Color, pair (port k false) (port k true) i = pair (port k b) (port k (!b)) i := by decide
  unfold root
  rw [hc k b i]
  omega

theorem opposite_port_iff (k : Kind) (n : Nat) (b : Bool) :
    Primitive (root k n) (pair (port k b) (port k (!b))) ↔ n = 1 := by
  constructor
  · intro h
    by_cases hn : n = 1
    · exact hn
    · exfalso
      by_cases hz : n = 0
      · apply h 2 (by omega)
        intro i
        rw [opposite_port_degree, hz]
        simp
      · have h2 : 2 ≤ n := by omega
        apply h n h2
        intro i
        rw [opposite_port_degree]
        exact ⟨unit 2 i, rfl⟩
  · intro h
    apply unit_primitive
    refine ⟨2,Or.inl ?_⟩
    rw [opposite_port_degree,h]
    decide

theorem third_port_near (k : Kind) (n : Nat) (b : Bool) :
    MarkerDiff (root k n) (pair (port k b) (third k)) := by
  apply root_lift
  exact (by unfold MarkerDiff; decide : ∀ k : Kind, ∀ b : Bool, MarkerDiff (pair (port k false) (port k true)) (pair (port k b) (third k))) k b

theorem bg_bg_near (k : Kind) (n : Nat) : MarkerDiff (root k n) (pair 2 2) := by
  apply root_lift
  exact (by unfold MarkerDiff; decide : ∀ k : Kind, MarkerDiff (pair (port k false) (port k true)) (pair 2 2)) k

theorem bg_leaf_near (k : Kind) (n : Nat) : MarkerDiff (root k n) (unit 2) := by
  apply root_lift
  exact (by unfold MarkerDiff; decide : ∀ k : Kind, MarkerDiff (pair (port k false) (port k true)) (unit 2)) k

-- Two allowed inward colors at each support port, or at a background port.
-- This is the exact hypothesis of the prior kernel-checked long_path lemma.
def HasTwo (A : Color → Prop) : Prop := ∀ x : Color, ∃ y : Color, A y ∧ y ≠ x

theorem port_boundary_two (k : Kind) (n : Nat) (b : Bool) :
    HasTwo (fun c => UnitDiff (root k n) (pair (port k b) c)) := by
  intro x
  by_cases hx : x = port k b
  · exact ⟨third k, marker_unit (third_port_near k n b), by rw [hx]; exact Ne.symm (port_third k b)⟩
  · exact ⟨port k b, marker_unit (same_port_near k n b), Ne.symm hx⟩

theorem bg_boundary_two (k : Kind) (n : Nat) :
    HasTwo (fun c => UnitDiff (root k n) (pair 2 c)) := by
  have hh : ∀ k : Kind, HasTwo (fun c => MarkerDiff (pair (port k false) (port k true)) (pair 2 c)) := by unfold HasTwo MarkerDiff; decide
  intro x
  obtain ⟨y,hy,hne⟩ := hh k x
  exact ⟨y,marker_unit (root_lift k n _ hy),hne⟩

-- An outgoing bit is complemented at the next hub. A same-endpoint
-- path therefore flips the outgoing bit; an opposite-endpoint path preserves it.
def next (same state : Bool) : Bool := if same then !state else state

def walk (state : Bool) : List Bool → Bool
  | [] => state
  | a :: as => walk (next a state) as

def flips : List Bool → Nat
  | [] => 0
  | a :: as => (if a then 1 else 0) + flips as

theorem walk_formula (state : Bool) (xs : List Bool) :
    walk state xs = if flips xs % 2 = 0 then state else !state := by
  induction xs generalizing state with
  | nil => simp [walk,flips]
  | cons a as ih =>
    cases a with
    | false => simpa [walk,next,flips] using ih state
    | true =>
      simp only [walk,next,flips,ite_true]
      rw [ih (!state)]
      by_cases h : flips as % 2 = 0
      · have ho : (1 + flips as) % 2 ≠ 0 := by omega
        simp [h,ho]
      · have he : (1 + flips as) % 2 = 0 := by omega
        simp [h,he]

theorem cycle_iff (state : Bool) (xs : List Bool) :
    walk state xs = state ↔ flips xs % 2 = 0 := by
  rw [walk_formula]
  by_cases h : flips xs % 2 = 0
  · simp [h]
  · cases state <;> simp [h]

theorem append_walk (state : Bool) (xs ys : List Bool) :
    walk state (xs ++ ys) = walk (walk state xs) ys := by
  induction xs generalizing state with
  | nil => rfl
  | cons a as ih => simp [walk, ih]

theorem flexible_cycle (state : Bool) (pre post : List Bool) :
    ∃ choice : Bool, walk state (pre ++ choice :: post) = state := by
  simp only [append_walk, walk]
  generalize ht : walk state pre = t
  by_cases h : flips post % 2 = 0
  · simp only [walk_formula, h, ite_true]
    cases state <;> cases t <;> decide
  · simp only [walk_formula, h, ite_false]
    cases state <;> cases t <;> decide

-- Literal count vectors: both chosen ports are used once, in either order,
-- and every unselected/direct incidence is background.
def counts (cs : List Color) : Profile := fun i => (cs.map fun c => unit c i).sum

theorem counts_ports (k : Kind) (n : Nat) (b : Bool) :
    counts (port k b :: port k (!b) :: List.replicate n 2) = root k n := by
  funext i
  have hp : ∀ k : Kind, ∀ b : Bool, ∀ i : Color, pair (port k false) (port k true) i = pair (port k b) (port k (!b)) i := by decide
  have h := hp k b i
  unfold pair at h
  simp [counts,root,pair,List.map_replicate]
  omega

#print axioms unit_primitive
#print axioms root_diff
#print axioms direct_same_gap
#print axioms same_port_near
#print axioms opposite_port_iff
#print axioms third_port_near
#print axioms bg_leaf_near
#print axioms port_boundary_two
#print axioms bg_boundary_two
#print axioms cycle_iff
#print axioms flexible_cycle
#print axioms counts_ports

end TwoPortPalette54
