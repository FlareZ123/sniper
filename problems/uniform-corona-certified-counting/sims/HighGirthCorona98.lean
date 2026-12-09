import Std

namespace HighGirthCorona98

-- A Boolean tight-set system, with eligibility standing for M-degree two.
def Tight {V : Type} (eligible : V → Prop) (M U : V → V → Prop)
    (x : V → Bool) : Prop :=
  (∀ v, x v = true → eligible v) ∧
  (∀ v w, M v w → ¬ (x v = true ∧ x w = true)) ∧
  (∀ v w, U v w → x v = true ∨ x w = true)

def setBit {V : Type} [DecidableEq V] (x : V → Bool) (v : V) (b : Bool) : V → Bool :=
  fun w => if w = v then b else x w

theorem drop_noU {V : Type} [DecidableEq V] {E : V → Prop}
    {M U : V → V → Prop} {x : V → Bool} {v : V}
    (h : Tight E M U x) (noU : ∀ w, ¬ U v w ∧ ¬ U w v) :
    Tight E M U (setBit x v false) := by
  rcases h with ⟨he, hm, hu⟩
  refine ⟨?_, ?_, ?_⟩
  · intro w hw
    by_cases hwv : w = v
    · simp [setBit, hwv] at hw
    · exact he w (by simpa [setBit, hwv] using hw)
  · intro a b hab hboth
    apply hm a b hab
    constructor
    · by_cases hav : a = v
      · simp [setBit, hav] at hboth
      · simpa [setBit, hav] using hboth.1
    · by_cases hbv : b = v
      · simp [setBit, hbv] at hboth
      · simpa [setBit, hbv] using hboth.2
  · intro a b hab
    have hav : a ≠ v := by
      intro h; subst a; exact (noU b).1 hab
    have hbv : b ≠ v := by
      intro h; subst b; exact (noU a).2 hab
    simpa [setBit, hav, hbv] using hu a b hab

theorem add_noMselected {V : Type} [DecidableEq V] {E : V → Prop}
    {M U : V → V → Prop} {x : V → Bool} {v : V}
    (h : Tight E M U x) (hev : E v) (loop : ¬ M v v)
    (noM : ∀ w, (M v w ∨ M w v) → x w = false) :
    Tight E M U (setBit x v true) := by
  rcases h with ⟨he, hm, hu⟩
  refine ⟨?_, ?_, ?_⟩
  · intro w hw
    by_cases hwv : w = v
    · subst w; exact hev
    · exact he w (by simpa [setBit, hwv] using hw)
  · intro a b hab hboth
    by_cases hav : a = v
    · subst a
      by_cases hbv : b = v
      · subst b; exact loop hab
      · have hb := noM b (Or.inl hab)
        simp [setBit, hbv, hb] at hboth
    · by_cases hbv : b = v
      · subst b
        have ha := noM a (Or.inr hab)
        simp [setBit, hav, ha] at hboth
      · exact hm a b hab (by simpa [setBit, hav, hbv] using hboth)
  · intro a b hab
    by_cases hav : a = v
    · simp [setBit, hav]
    · by_cases hbv : b = v
      · simp [setBit, hbv]
      · simpa [setBit, hav, hbv] using hu a b hab

theorem unique_noU_false {V : Type} [DecidableEq V] {E : V → Prop}
    {M U : V → V → Prop} {x : V → Bool} {v : V}
    (h : Tight E M U x) (unique : ∀ y, Tight E M U y → y = x)
    (noU : ∀ w, ¬ U v w ∧ ¬ U w v) : x v = false := by
  have eq := unique (setBit x v false) (drop_noU h noU)
  have hv := congrFun eq v
  simpa [setBit] using hv.symm

theorem unique_degreeTwo_false {V : Type} [DecidableEq V] {E : V → Prop}
    {M U : V → V → Prop} {x : V → Bool} {v : V}
    (h : Tight E M U x) (unique : ∀ y, Tight E M U y → y = x)
    (degreeTwo : E v → ∀ w, ¬ U v w ∧ ¬ U w v) : x v = false := by
  cases hv : x v
  · rfl
  · have hf := unique_noU_false h unique (degreeTwo (h.1 v hv))
    simp [hv] at hf

theorem unique_no_degreeTwo_middle {V : Type} [DecidableEq V] {E : V → Prop}
    {M U : V → V → Prop} {x : V → Bool} {v : V}
    (h : Tight E M U x) (unique : ∀ y, Tight E M U y → y = x)
    (eligible : E v) (loop : ¬ M v v)
    (middle : E v → ∀ w, ¬ U v w ∧ ¬ U w v)
    (neighbors : ∀ w, (M v w ∨ M w v) → E w → ∀ t, ¬ U w t ∧ ¬ U t w) : False := by
  have hv := unique_degreeTwo_false h unique middle
  have hn : ∀ w, (M v w ∨ M w v) → x w = false := by
    intro w hw
    exact unique_degreeTwo_false h unique (neighbors w hw)
  have eq := unique (setBit x v true) (add_noMselected h eligible loop hn)
  have heq := congrFun eq v
  simp [setBit, hv] at heq

-- Each edge between two degree-two vertices must be M, since a U-edge
-- with two ineligible endpoints cannot be covered in a tight assignment.
theorem noU_two_ineligible {V : Type} {E : V → Prop} {M U : V → V → Prop}
    {x : V → Bool} {v w : V} (h : Tight E M U x)
    (hv : ¬ E v) (hw : ¬ E w) : ¬ U v w := by
  intro hu
  rcases h.2.2 v w hu with a | b
  · exact hv (h.1 v a)
  · exact hw (h.1 w b)

-- The exact dodecahedral two-colouring. Vertices 0..9 are outer;
-- 10..19 are inner, with inner edges of step two and ten spokes.
def edges : List (Nat × Nat) :=
  (List.range 10).map (fun i => (i, (i+1)%10)) ++
  (List.range 10).map (fun i => (10+i, 10+(i+2)%10)) ++
  (List.range 10).map (fun i => (i, 10+i))
def color (i : Nat) : Bool := [0,2,5,6,9,11,13,14,17,18].contains i
def monochrome : List (Nat × Nat) := edges.filter (fun e => color e.1 == color e.2)

theorem dodeca_mono_exact : monochrome = [(3,4),(5,6),(7,8),(9,0),(10,12),(11,13)] := by decide

theorem dodeca_mono_matching : (monochrome.flatMap (fun e => [e.1,e.2])).Nodup := by decide

theorem dodeca_mono_port : color 0 = true ∧ color 9 = true ∧ color 1 = false := by decide

-- Scalar length consequences: a cycle has at least five edges; its
-- monochromatic edges form a matching and its number of cut edges is even.
theorem length_at_least_fourteen (l same : Nat) (hl : 5 ≤ l)
    (hm : 2*same ≤ l) (hp : (l-same)%2 = 0) : 14 ≤ 3*l-same := by omega

theorem bipartite_round_down (g : Nat) (hg : g ≤ 15) (he : g%2 = 0) : g ≤ 14 := by omega

-- Free M-path enumeration: all Boolean strings with no adjacent ones.
def words : Nat → Bool → List (List Bool)
  | 0, _ => [[]]
  | n+1, true => (words n false).map (false :: ·)
  | n+1, false => (words n false).map (false :: ·) ++ (words n true).map (true :: ·)

def fib : Nat → Nat
  | 0 => 0
  | 1 => 1
  | n+2 => fib (n+1) + fib n

theorem path_count (n : Nat) :
    (words n false).length = fib (n+2) ∧ (words n true).length = fib (n+1) := by
  induction n with
  | zero => decide
  | succ n ih =>
    rcases ih with ⟨h0,h1⟩
    constructor
    · simp [words, h0, h1, fib]
    · simp [words, h0]

#print axioms drop_noU
#print axioms add_noMselected
#print axioms unique_degreeTwo_false
#print axioms unique_no_degreeTwo_middle
#print axioms noU_two_ineligible
#print axioms dodeca_mono_exact
#print axioms dodeca_mono_matching
#print axioms dodeca_mono_port
#print axioms length_at_least_fourteen
#print axioms bipartite_round_down
#print axioms path_count
end HighGirthCorona98
