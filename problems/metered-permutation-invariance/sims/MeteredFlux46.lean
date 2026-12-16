import Std

namespace MeteredFlux46

abbrev Car := Nat × Nat

def prefBelow (x : Nat) (cs : List Car) : Nat :=
  (cs.filter (fun c => c.1 <= x)).length

def outBelow (x : Nat) (cs : List Car) : Nat :=
  (cs.filter (fun c => c.2 <= x)).length

def crossing (x : Nat) (cs : List Car) : Nat :=
  (cs.filter (fun c => c.1 <= x && x < c.2)).length

def prefInterval (a b : Nat) (cs : List Car) : Nat :=
  (cs.filter (fun c => a < c.1 && c.1 <= b)).length

def outInterval (a b : Nat) (cs : List Car) : Nat :=
  (cs.filter (fun c => a < c.2 && c.2 <= b)).length

def Valid (cs : List Car) : Prop := ∀ c ∈ cs, c.1 <= c.2

theorem prefix_mass (x : Nat) (cs : List Car) (hv : Valid cs) :
    prefBelow x cs = outBelow x cs + crossing x cs := by
  induction cs with
  | nil => rfl
  | cons c cs ih =>
    have hc : c.1 <= c.2 := hv c (by simp)
    have ht : Valid cs := fun u hu => hv u (by simp [hu])
    specialize ih ht
    simp only [prefBelow, outBelow, crossing, List.filter_cons] at ih ⊢
    split <;> split <;> split <;> simp_all <;> omega

theorem pref_partition (a b : Nat) (cs : List Car) (hab : a <= b) :
    prefBelow b cs = prefBelow a cs + prefInterval a b cs := by
  induction cs with
  | nil => rfl
  | cons c cs ih =>
    simp only [prefBelow, prefInterval, List.filter_cons] at ih ⊢
    split <;> split <;> split <;> simp_all <;> omega

theorem out_partition (a b : Nat) (cs : List Car) (hab : a <= b) :
    outBelow b cs = outBelow a cs + outInterval a b cs := by
  induction cs with
  | nil => rfl
  | cons c cs ih =>
    simp only [outBelow, outInterval, List.filter_cons] at ih ⊢
    split <;> split <;> split <;> simp_all <;> omega

/-- Exact discrete conservation of cut flux. No stochastic assumption. -/
theorem flux_conservation (a b : Nat) (cs : List Car) (hab : a <= b)
    (hv : Valid cs) :
    crossing b cs + outInterval a b cs = crossing a cs + prefInterval a b cs := by
  have h1 := prefix_mass a cs hv
  have h2 := prefix_mass b cs hv
  have h3 := pref_partition a b cs hab
  have h4 := out_partition a b cs hab
  omega

theorem crossing_append (x : Nat) (cs ds : List Car) :
    crossing x (cs ++ ds) = crossing x cs + crossing x ds := by
  simp [crossing, List.filter_append]

/-- No additional crossing of a vacant cut by a no-departure arrival. -/
theorem new_no_cross (x : Nat) (cs : List Car)
    (h : ∀ c ∈ cs, c.1 <= x → c.2 <= x) : crossing x cs = 0 := by
  induction cs with
  | nil => rfl
  | cons c cs ih =>
    have h1 := h c (by simp)
    have h2 : ∀ u ∈ cs, u.1 <= x → u.2 <= x := fun u hu => h u (by simp [hu])
    specialize ih h2
    simp only [crossing, List.filter_cons] at ih ⊢
    split <;> simp_all <;> omega

/-- If every possible new crossing is excluded at a cut, its auxiliary flux
    equals the previous flux, even if some old cars crossed the cut. -/
theorem vacant_cut_flux (x : Nat) (old new : List Car)
    (h : ∀ c ∈ new, c.1 <= x → c.2 <= x) :
    crossing x (old ++ new) = crossing x old := by
  rw [crossing_append, new_no_cross x new h, Nat.add_zero]

/-- Additive flux bound on an occupied interval. The density slack is
    encoded as the weaker pref count <= occupied count + F. -/
theorem occupied_run_flux (a b : Nat) (old new : List Car)
    (hab : a <= b) (hv : Valid (old ++ new))
    (hnew : ∀ c ∈ new, c.1 <= a → c.2 <= a)
    (hcount : prefInterval a b (old ++ new) <= outInterval a b (old ++ new) + F)
    (hold : crossing a old <= J) :
    crossing b (old ++ new) <= J + F := by
  have hc := flux_conservation a b (old ++ new) hab hv
  have ha := vacant_cut_flux a old new hnew
  omega

/-- The length of a filled run is bounded by the previous cut flux and
    interval-demand slack, after clearing denominators of rho < 1. -/
theorem occupied_run_length (a b : Nat) (cs : List Car)
    (hab : a <= b) (hv : Valid cs)
    (hfilled : outInterval a b cs = b-a)
    (hprev : crossing a cs <= J)
    (hdens : P * prefInterval a b cs <= R * (b-a) + P * F)
    (hslack : R <= P) :
    (P-R)*(b-a) <= P*(J+F) := by
  have hc := flux_conservation a b cs hab hv
  have hbase : b-a <= J + prefInterval a b cs := by omega
  have hmul := Nat.mul_le_mul_left P hbase
  rw [Nat.mul_add] at hmul
  have hsplit : P * (b-a) = (P-R)*(b-a) + R*(b-a) := by
    rw [← Nat.add_mul]; congr 1; omega
  rw [hsplit] at hmul
  rw [Nat.mul_add]
  omega

/-- A trace of high-hole counts during a chunk. A high preference consumes
    one high hole, a high release provides at most one; no assumption on
    where low preferences park. Each step is represented by (p,r), bits. -/
def BudgetTrace : Nat → List (Bool × Bool) → Nat → Prop
  | h, [], f => f <= h
  | h, (p,r)::xs, f => ∃ h',
      (if p then 1 else 0) <= h ∧
      h' + (if p then 1 else 0) <= h + (if r then 1 else 0) ∧
      BudgetTrace h' xs f

def highPrefs (xs : List (Bool × Bool)) : Nat :=
  (xs.filter Prod.fst).length

def highReleases (xs : List (Bool × Bool)) : Nat :=
  (xs.filter Prod.snd).length

theorem chunk_budget (h f : Nat) (xs : List (Bool × Bool))
    (ht : BudgetTrace h xs f) :
    f + highPrefs xs <= h + highReleases xs := by
  induction xs generalizing h with
  | nil => simpa [BudgetTrace, highPrefs, highReleases] using ht
  | cons c xs ih =>
    rcases c with ⟨p,r⟩
    rcases ht with ⟨h', hp, hr, ht'⟩
    have hu := ih h' ht'
    unfold highPrefs highReleases at hu ⊢
    cases p <;> cases r <;> simp at hp hr ⊢ <;> omega

/-- If the chunk's internal releases are all low and high preferences
    exceed the initial number of high holes, a successful trace cannot exist. -/
theorem chunk_obstruction (h f : Nat) (xs : List (Bool × Bool))
    (hp : h < highPrefs xs) (hr : highReleases xs = 0) :
    ¬ BudgetTrace h xs f := by
  intro ht
  have hb := chunk_budget h f xs ht
  omega

#print axioms prefix_mass
#print axioms pref_partition
#print axioms out_partition
#print axioms flux_conservation
#print axioms vacant_cut_flux
#print axioms occupied_run_flux
#print axioms occupied_run_length
#print axioms chunk_budget
#print axioms chunk_obstruction

end MeteredFlux46
