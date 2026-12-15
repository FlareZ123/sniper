import Std
import Std.Tactic

namespace ChordalEulerianWitness112

abbrev V := Fin 13

def row : V → Nat :=
  fun v => ([30,29,43,39,3,5132,1920,1856,2752,2496,4320,768,1056] : List Nat)[v.val]!

def Adj (v w : V) : Prop := (row v).testBit w.val = true

instance (v w : V) : Decidable (Adj v w) := inferInstanceAs (Decidable ((row v).testBit w.val = true))

def degree (v : V) : Nat := ((List.finRange 13).filter fun w => decide (Adj v w)).length

def rank (v : V) : Nat :=
  ([1,2,3,4,0,5,9,10,7,8,11,6,12] : List Nat)[v.val]!

theorem simpleSymm : ∀ v w : V, Adj v w ↔ Adj w v := by decide
theorem noLoops : ∀ v : V, ¬ Adj v v := by decide
theorem evenDegree : ∀ v : V, degree v % 2 = 0 := by decide
theorem maxDegreeFour : ∀ v : V, degree v ≤ 4 := by decide
theorem rankInjective : ∀ v w : V, rank v = rank w → v = w := by decide
theorem perfectElimination : ∀ v u w : V, u ≠ w → rank v < rank u → rank v < rank w →
    Adj v u → Adj v w → Adj u w := by decide

def Closed {α : Type} (A : α → α → Prop) (O : α → Prop) : Prop :=
  ∀ v w, O v → A v w → (∀ u, A v u → u ≠ w → O u) → O w

def Initial {α : Type} (A : α → α → Prop) (S : α → Prop) (v : α) : Prop :=
  S v ∨ ∃ u, S u ∧ A u v

inductive Reaches {α : Type} (A : α → α → Prop) (S : α → Prop) : (α → Prop) → Prop where
  | init : Reaches A S (Initial A S)
  | force {O : α → Prop} (v w : α) :
    Reaches A S O → O v → A v w → (∀ u, A v u → u ≠ w → O u) →
    Reaches A S (fun x => O x ∨ x = w)

theorem closed_bound {α : Type} {A : α → α → Prop} {S O C : α → Prop}
    (hClosed : Closed A C) (hInit : ∀ x, Initial A S x → C x)
    (hReach : Reaches A S O) : ∀ x, O x → C x := by
  induction hReach with
  | init => exact hInit
  | force v w _ hv hadj hother ih =>
    intro x hx
    rcases hx with hx | hEq
    · exact ih x hx
    · rw [hEq]
      exact hClosed v w (ih v hv) hadj (fun u hu hne => ih u (hother u hu hne))

def singleton (s : V) : V → Prop := fun v => v = s
def pair : V → Prop := fun v => v = 0 ∨ v = 6

instance (s v : V) : Decidable (singleton s v) := inferInstanceAs (Decidable (v = s))
instance (v : V) : Decidable (pair v) := inferInstanceAs (Decidable (v = 0 ∨ v = 6))

instance (S : V → Prop) [DecidablePred S] (v : V) : Decidable (Initial Adj S v) :=
  inferInstanceAs (Decidable (S v ∨ ∃ u, S u ∧ Adj u v))

def mask (s : V) : Nat :=
  ([63,63,63,63,19,5164,4032,4032,4032,4032,5344,2816,5152] : List Nat)[s.val]!

def cover (s : V) (v : V) : Prop := (mask s).testBit v.val = true
instance (s v : V) : Decidable (cover s v) := inferInstanceAs (Decidable ((mask s).testBit v.val = true))

theorem singletonInside : ∀ s v : V, Initial Adj (singleton s) v → cover s v := by decide
theorem singletonClosed : ∀ s : V, Closed Adj (cover s) := by
  change ∀ s v w : V, cover s v → Adj v w → (∀ u, Adj v u → u ≠ w → cover s u) → cover s w
  decide
theorem singletonMisses : ∀ s : V, ∃ v : V, ¬ cover s v := by decide

theorem no_single_power : ∀ (s : V) (O : V → Prop), Reaches Adj (singleton s) O → ¬ ∀ v, O v := by
  intro s O hReach hFull
  obtain ⟨v,hv⟩ := singletonMisses s
  exact hv (closed_bound (singletonClosed s) (singletonInside s) hReach v (hFull v))

def O0 := Initial Adj pair
def O1 : V → Prop := fun v => O0 v ∨ v = 5
def O2 : V → Prop := fun v => O1 v ∨ v = 11
def O3 : V → Prop := fun v => O2 v ∨ v = 12

instance (v : V) : Decidable (O0 v) := inferInstanceAs (Decidable (Initial Adj pair v))
instance (v : V) : Decidable (O1 v) := inferInstanceAs (Decidable (O0 v ∨ v = 5))
instance (v : V) : Decidable (O2 v) := inferInstanceAs (Decidable (O1 v ∨ v = 11))
instance (v : V) : Decidable (O3 v) := inferInstanceAs (Decidable (O2 v ∨ v = 12))

theorem pair_reaches : Reaches Adj pair O3 := by
  have h0 : Reaches Adj pair O0 := Reaches.init
  have h1 : Reaches Adj pair O1 :=
    Reaches.force 2 5 h0 (by decide) (by decide) (by decide)
  have h2 : Reaches Adj pair O2 :=
    Reaches.force 8 11 h1 (by decide) (by decide) (by decide)
  exact Reaches.force 5 12 h2 (by decide) (by decide) (by decide)

theorem pair_full : ∀ v : V, O3 v := by decide

def Within : Nat → V → V → Prop
  | 0, u, v => u = v
  | r+1, u, v => Within r u v ∨ ∃ w, Adj u w ∧ Within r w v

def withinDecidable (r : Nat) (u v : V) : Decidable (Within r u v) :=
  match r with
  | 0 => inferInstanceAs (Decidable (u=v))
  | r+1 =>
      letI : ∀ w : V, Decidable (Within r w v) := fun w => withinDecidable r w v
      inferInstanceAs (Decidable (Within r u v ∨ ∃ w, Adj u w ∧ Within r w v))

instance (r : Nat) (u v : V) : Decidable (Within r u v) := withinDecidable r u v

theorem root_connected : ∀ v : V, Within 4 5 v := by decide
theorem burn_three : ∀ v : V, Within 2 5 v ∨ Within 1 8 v ∨ v = 4 := by decide
theorem no_burn_two : ∀ a b : V, ∃ v : V, ¬ Within 1 a v ∧ v ≠ b := by decide

def degreeSum (S : List V) := (S.map degree).sum

theorem degreeSumBound (S : List V) : degreeSum S ≤ 4 * S.length := by
  induction S with
  | nil => decide
  | cons v S ih =>
      have h := maxDegreeFour v
      simp only [degreeSum, List.map_cons, List.sum_cons, List.length_cons] at *
      omega

theorem no_three_degree_cover (S : List V) (h : S.length ≤ 3) : degreeSum S < 13 := by
  have hs := degreeSumBound S
  omega

theorem four_degree_cover : ([0,1,2,3] : List V).Nodup ∧ 13 ≤ degreeSum [0,1,2,3] := by decide

#print axioms simpleSymm
#print axioms noLoops
#print axioms evenDegree
#print axioms maxDegreeFour
#print axioms rankInjective
#print axioms perfectElimination
#print axioms closed_bound
#print axioms singletonInside
#print axioms singletonClosed
#print axioms singletonMisses
#print axioms no_single_power
#print axioms pair_reaches
#print axioms pair_full
#print axioms root_connected
#print axioms burn_three
#print axioms no_burn_two
#print axioms no_three_degree_cover
#print axioms four_degree_cover

end ChordalEulerianWitness112
