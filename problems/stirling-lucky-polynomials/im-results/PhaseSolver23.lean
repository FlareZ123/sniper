import Std

/- Finite-domain inequalities with holes in the domains. This is the
   polynomial propagation core of the lucky-mask phase criterion. -/
namespace PhaseSolver23
abbrev Assignment (n : Nat) := Fin n → Nat
abbrev Domains (n : Nat) := Fin n → List Nat
abbrev Edges (n : Nat) := List (Fin n × Fin n)

def Dom (D : Domains n) (p : Assignment n) : Prop := ∀ i,p i∈D i
def Below (p q : Assignment n) : Prop := ∀ i,p i≤q i
def Feasible (D : Domains n) (E : Edges n) (p : Assignment n) : Prop :=
  Dom D p ∧ ∀ e∈E,p e.1≤p e.2

def minAbove (xs : List Nat) (a : Nat) : Option Nat :=
  (xs.filter (fun x => decide (a≤x))).min?

theorem minAbove_spec (xs : List Nat) (a b : Nat) :
    minAbove xs a=some b ↔ b∈xs ∧ a≤b ∧ ∀ c∈xs,a≤c → b≤c := by
  rw [minAbove,List.min?_eq_some_iff]
  simp only [List.mem_filter,decide_eq_true_eq]
  grind

theorem minAbove_exists (xs : List Nat) (a b : Nat) (hb : b∈xs) (h : a≤b) :
    ∃ c,minAbove xs a=some c := by
  cases H : minAbove xs a with
  | some c => exact ⟨c,rfl⟩
  | none =>
    unfold minAbove at H
    have H' := List.min?_eq_none_iff.mp H
    have hm : b∈xs.filter (fun x => decide (a≤x)) := List.mem_filter.mpr ⟨hb,by simp [h]⟩
    rw [H'] at hm
    simp at hm

def bad (E : Edges n) (p : Assignment n) : Option (Fin n × Fin n) :=
  E.find? (fun e => decide (p e.2 < p e.1))

theorem bad_none (E : Edges n) (p : Assignment n) :
    bad E p=none ↔ ∀ e∈E,p e.1≤p e.2 := by
  rw [bad,List.find?_eq_none]
  simp

theorem bad_some (E : Edges n) (p : Assignment n) (e : Fin n × Fin n)
    (h : bad E p=some e) : e∈E ∧ p e.2<p e.1 := by
  unfold bad at h
  obtain ⟨hh,as,bs,rfl,_⟩ := List.find?_eq_some_iff_append.mp h
  exact ⟨by simp,by simpa using hh⟩

def update (p : Assignment n) (j : Fin n) (b : Nat) : Assignment n :=
  fun i => if i=j then b else p i

theorem update_dom (D : Domains n) (p : Assignment n) (j : Fin n) (b : Nat)
    (hp : Dom D p) (hb : b∈D j) : Dom D (update p j b) := by
  intro i
  by_cases h : i=j
  · subst i; simpa [update] using hb
  · simpa [update,h] using hp i

theorem update_inc (p : Assignment n) (j : Fin n) (b : Nat) (h : p j≤b) :
    Below p (update p j b) := by
  intro i
  by_cases hi : i=j
  · subst i; simpa [update] using h
  · simp [update,hi]

theorem update_below (p q : Assignment n) (j : Fin n) (b : Nat)
    (hpq : Below p q) (hb : b≤q j) : Below (update p j b) q := by
  intro i
  by_cases h : i=j
  · subst i; simpa [update] using hb
  · simpa [update,h] using hpq i

def score (p : Assignment n) : Nat := ((List.finRange n).map p).sum

theorem sum_map_bound (l : List A) (p : A → Nat) (d : Nat) (h : ∀ i∈l,p i≤d) :
    (l.map p).sum≤l.length*d := by
  induction l with
  | nil => simp
  | cons a l ih =>
    have ha := h a (by simp)
    have hl := ih (fun i hi => h i (by simp [hi]))
    simp [Nat.succ_mul] at *
    omega

theorem score_bound (D : Domains n) (p : Assignment n) (d : Nat)
    (hD : ∀ i b,b∈D i → b≤d) (hp : Dom D p) : score p≤n*d := by
  unfold score
  simpa using sum_map_bound (List.finRange n) p d (fun i _ => hD i (p i) (hp i))

theorem sum_map_mono (l : List A) (p q : A → Nat) (h : ∀ i∈l,p i≤q i) :
    (l.map p).sum≤(l.map q).sum := by
  induction l with
  | nil => simp
  | cons a l ih =>
    have ha := h a (by simp)
    have hl := ih (fun i hi => h i (by simp [hi]))
    simp at *
    omega

theorem sum_map_strict (l : List A) (p q : A → Nat) (h : ∀ i∈l,p i≤q i)
    (j : A) (hj : j∈l) (hs : p j<q j) : (l.map p).sum<(l.map q).sum := by
  induction l with
  | nil => simp at hj
  | cons a l ih =>
    have ha := h a (by simp)
    have hl : ∀ i∈l,p i≤q i := fun i hi => h i (by simp [hi])
    rcases List.mem_cons.mp hj with he | hm
    · subst j
      have H := sum_map_mono l p q hl
      simp at *
      omega
    · have H := ih hl hm
      simp at *
      omega

theorem score_update_strict (p : Assignment n) (j : Fin n) (b : Nat) (h : p j<b) :
    score p<score (update p j b) := by
  unfold score
  apply sum_map_strict _ _ _ (fun i _ => update_inc p j b (Nat.le_of_lt h) i) j (List.mem_finRange j)
  simpa [update] using h

/-- Each iteration either returns the fixed point, fails because an
    allowed domain has no sufficiently large value, or raises one
    coordinate to its least permissible value. Fuel is n*d+1. -/
def solveFuel (D : Domains n) (E : Edges n) : Nat → Assignment n → Option (Assignment n)
  | 0,_ => none
  | fuel+1,p =>
    match bad E p with
    | none => some p
    | some (i,j) =>
      match minAbove (D j) (p i) with
      | none => none
      | some b => solveFuel D E fuel (update p j b)

theorem solveFuel_sound (D : Domains n) (E : Edges n) (fuel : Nat)
    (p r : Assignment n) (hp : Dom D p) (h : solveFuel D E fuel p=some r) :
    Feasible D E r ∧ Below p r := by
  induction fuel generalizing p r with
  | zero => simp [solveFuel] at h
  | succ fuel ih =>
    cases H : bad E p with
    | none =>
      simp [solveFuel,H] at h
      subst r
      exact ⟨⟨hp,(bad_none _ _).mp H⟩,fun _ => Nat.le_refl _⟩
    | some e =>
      obtain ⟨i,j⟩ := e
      have hj := (bad_some E p (i,j) H).2
      cases Hb : minAbove (D j) (p i) with
      | none => simp [solveFuel,H,Hb] at h
      | some b =>
        have H' := (minAbove_spec _ _ _).mp Hb
        obtain ⟨hf,hle⟩ := ih (update p j b) r (update_dom D p j b hp H'.1) (by simpa [solveFuel,H,Hb] using h)
        exact ⟨hf,fun a => Nat.le_trans (update_inc p j b (Nat.le_trans (Nat.le_of_lt hj) H'.2.1) a) (hle a)⟩

theorem solveFuel_complete (D : Domains n) (E : Edges n) (d fuel : Nat)
    (p q : Assignment n) (hD : ∀ i b,b∈D i → b≤d)
    (hp : Dom D p) (hq : Feasible D E q) (hle : Below p q)
    (hbudget : n*d < score p+fuel) :
    ∃ r,solveFuel D E fuel p=some r ∧ Below r q := by
  induction fuel generalizing p with
  | zero => have H := score_bound D p d hD hp; omega
  | succ fuel ih =>
    cases H : bad E p with
    | none => exact ⟨p,by simp [solveFuel,H],hle⟩
    | some e =>
      obtain ⟨i,j⟩ := e
      obtain ⟨he,hij⟩ := bad_some E p (i,j) H
      have hb : p i≤q j := Nat.le_trans (hle i) (hq.2 (i,j) he)
      obtain ⟨b,Hb⟩ := minAbove_exists (D j) (p i) (q j) (hq.1 j) hb
      obtain ⟨hm,hmin,hleast⟩ := (minAbove_spec _ _ _).mp Hb
      have hinc : p j<b := Nat.lt_of_lt_of_le hij hmin
      have hscore := score_update_strict p j b hinc
      obtain ⟨r,hr,hbelow⟩ := ih (update p j b) (update_dom D p j b hp hm)
        (update_below p q j b hle (hleast _ (hq.1 j) hb)) (by omega)
      exact ⟨r,by simpa [solveFuel,H,Hb] using hr,hbelow⟩

def init (D : Domains n) : Assignment n := fun i => (D i).min?.getD 0

def nonemptyDomains (D : Domains n) : Bool :=
  (List.finRange n).all (fun i => !(D i).isEmpty)

theorem nonempty_iff (D : Domains n) : nonemptyDomains D=true ↔ ∀ i,D i≠[] := by
  simp [nonemptyDomains,List.all_eq_true]

theorem init_dom (D : Domains n) (h : nonemptyDomains D=true) : Dom D (init D) := by
  intro i
  cases H : (D i).min? with
  | none => exact False.elim ((nonempty_iff D).mp h i (List.min?_eq_none_iff.mp H))
  | some b => simpa [init,H] using (List.min?_eq_some_iff.mp H).1

theorem init_below (D : Domains n) (q : Assignment n) (hq : Dom D q) : Below (init D) q := by
  intro i
  cases H : (D i).min? with
  | none => simp [init,H]
  | some b => simpa [init,H] using (List.min?_eq_some_iff.mp H).2 (q i) (hq i)

def solve (D : Domains n) (E : Edges n) (d : Nat) : Option (Assignment n) :=
  if nonemptyDomains D then solveFuel D E (n*d+1) (init D) else none

/-- A returned vector is feasible. -/
theorem solve_sound (D : Domains n) (E : Edges n) (d : Nat) (r : Assignment n)
    (h : solve D E d=some r) : Feasible D E r := by
  unfold solve at h
  split at h
  · rename_i hD
    exact (solveFuel_sound _ _ _ _ _ (init_dom D hD) h).1
  · simp at h

/-- If a feasible vector exists, propagation succeeds and its output is
    coordinatewise no larger than any given feasible vector. -/
theorem solve_complete_least (D : Domains n) (E : Edges n) (d : Nat)
    (hD : ∀ i b,b∈D i → b≤d) (q : Assignment n) (hq : Feasible D E q) :
    ∃ r,solve D E d=some r ∧ Feasible D E r ∧ Below r q := by
  have hn : nonemptyDomains D=true := (nonempty_iff D).mpr (fun i h => by have hm := hq.1 i; rw [h] at hm; simp at hm)
  obtain ⟨r,hr,hle⟩ := solveFuel_complete D E d (n*d+1) (init D) q hD (init_dom D hn) hq
    (init_below D q hq.1) (by omega)
  have hs : solve D E d=some r := by simpa [solve,hn] using hr
  exact ⟨r,hs,solve_sound D E d r hs,hle⟩

theorem solve_none_iff (D : Domains n) (E : Edges n) (d : Nat)
    (hD : ∀ i b,b∈D i → b≤d) :
    solve D E d=none ↔ ¬∃ r,Feasible D E r := by
  constructor
  · rintro h ⟨q,hq⟩
    obtain ⟨r,hr,_,_⟩ := solve_complete_least D E d hD q hq
    rw [h] at hr; simp at hr
  · intro h
    cases H : solve D E d with
    | none => rfl
    | some r => exact False.elim (h ⟨r,solve_sound _ _ _ _ H⟩)

#print axioms minAbove_spec
#print axioms score_update_strict
#print axioms solveFuel_sound
#print axioms solveFuel_complete
#print axioms solve_sound
#print axioms solve_complete_least
#print axioms solve_none_iff
end PhaseSolver23
