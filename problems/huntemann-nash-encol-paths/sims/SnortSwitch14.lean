import Std

namespace SnortSwitch14

/-- Opposite endpoints force an adjacent colour switch on the arc. -/
theorem exists_switch (col : Nat → Bool) (i j : Nat)
    (hij : i < j) (hdiff : col i ≠ col j) :
    ∃ a : Nat, i ≤ a ∧ a < j ∧ col a ≠ col (a+1) := by
  induction j with
  | zero => omega
  | succ j ih =>
    by_cases h : col j = col (j+1)
    · have h' : col i ≠ col j := by
        intro e
        exact hdiff (e.trans h)
      have hij' : i < j := by
        by_cases e : i = j
        · subst i; exact False.elim (h' rfl)
        · omega
      obtain ⟨a, ha, hb, hc⟩ := ih hij' h'
      exact ⟨a,ha,by omega,hc⟩
    · exact ⟨j,by omega,by omega,h⟩

/-- The gap condition is sufficient: every opposite-colour pair along a
    monotone arc has distance exceeding k if every switch gap does. -/
theorem switches_suffice (p : Nat → Nat) (col : Nat → Bool) (k : Nat)
    (hm : ∀ i j, i ≤ j → p i ≤ p j)
    (hs : ∀ a, col a ≠ col (a+1) → k < p (a+1) - p a)
    (i j : Nat) (hij : i < j) (hd : col i ≠ col j) :
    k < p j - p i := by
  obtain ⟨a,ha,hb,hc⟩ := exists_switch col i j hij hd
  have h1 := hm i a ha
  have h2 := hm (a+1) j (by omega)
  have h3 := hs a hc
  omega

/-- Count switches while traversing a list from a specified initial colour. -/
def switches : Bool → List Bool → Nat
  | _, [] => 0
  | c, d::ds => (if c = d then 0 else 1) + switches d ds

def endColour : Bool → List Bool → Bool
  | c, [] => c
  | _, d::ds => endColour d ds

theorem parity_step (c d e : Bool) (n : Nat)
    (hn : n % 2 = (if d = e then 0 else 1)) :
    ((if c = d then 0 else 1) + n) % 2 = (if c = e then 0 else 1) := by
  cases c <;> cases d <;> cases e <;> simp_all <;> omega

theorem switch_parity (c : Bool) (ds : List Bool) :
    switches c ds % 2 = (if c = endColour c ds then 0 else 1) := by
  induction ds generalizing c with
  | nil => simp [switches,endColour]
  | cons d ds ih =>
    simp only [switches,endColour]
    exact parity_step c d (endColour d ds) (switches d ds) (ih d)

/-- A closed cyclic traversal has an even number of switches. -/
theorem closed_even (c : Bool) (ds : List Bool)
    (h : endColour c ds = c) : switches c ds % 2 = 0 := by
  rw [switch_parity, h]
  simp

end SnortSwitch14

#print axioms SnortSwitch14.exists_switch
#print axioms SnortSwitch14.switches_suffice
#print axioms SnortSwitch14.switch_parity
#print axioms SnortSwitch14.closed_even
