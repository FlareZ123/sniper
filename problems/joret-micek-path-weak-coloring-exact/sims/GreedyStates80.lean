import WeightedCaps80

namespace GreedyStates80
open PathWeakCapacity42 WeightedCaps80

/-- C(i) counts older spine endpoints at distance <=r from offset i. -/
abbrev State := Nat → Nat

def Antitone (C : State) : Prop := ∀ i j, i≤j → C j≤C i

def Better (C D : State) : Prop := ∀ i, C i≤D i

def next (r : Nat) (C : State) (L : Nat) : State :=
  fun i => (if L+i≤r then 1 else 0)+C (L+i)

def Good (h : Nat) (C : State) (L : Nat) : Prop :=
  0<L ∧ L≤2^h ∧ C L≤h ∧ load (fun i=>C (i+1)) (L-1)<2^h

instance (h : Nat) (C : State) (L : Nat) : Decidable (Good h C L) := by
  unfold Good
  infer_instance

theorem next_antitone (r : Nat) (C : State) (L : Nat) (hm : Antitone C) : Antitone (next r C L) := by
  intro i j hij
  have H := hm (L+i) (L+j) (by omega)
  simp only [next]
  split <;> split <;> omega

theorem next_better (r : Nat) (C D : State) (L M : Nat) (hcd : Better C D)
    (hc : Antitone C) (hml : M≤L) : Better (next r C L) (next r D M) := by
  intro i
  have H := hc (M+i) (L+i) (by omega)
  have H' := hcd (M+i)
  simp only [next]
  split <;> split <;> omega

theorem good_better {h : Nat} {C D : State} {L : Nat} (hcd : Better C D)
    (hd : Good h D L) : Good h C L := by
  obtain ⟨hl,hm,he,hs⟩ := hd
  have H := load_mono (fun i=>C (i+1)) (fun i=>D (i+1)) (L-1) (by intro i _; exact hcd (i+1))
  exact ⟨hl,hm,Nat.le_trans (hcd L) he,by omega⟩

/-- Exact executable choice of the largest feasible positive gap (0 if none). -/
def bestUpTo (h : Nat) (C : State) : Nat → Nat
  | 0 => 0
  | k+1 => if Good h C (k+1) then k+1 else bestUpTo h C k

theorem bestUpTo_le (h : Nat) (C : State) (k : Nat) : bestUpTo h C k≤k := by
  induction k with
  | zero => exact Nat.le_refl _
  | succ k ih =>
    simp only [bestUpTo]
    split <;> omega

theorem bestUpTo_good (h : Nat) (C : State) (k : Nat) (hp : 0<bestUpTo h C k) :
    Good h C (bestUpTo h C k) := by
  induction k with
  | zero => simp [bestUpTo] at hp
  | succ k ih =>
    by_cases H : Good h C (k+1)
    · simp [bestUpTo,H]
    · simp [bestUpTo,H] at hp ⊢
      exact ih hp

theorem bestUpTo_max (h : Nat) (C : State) (k L : Nat) (hk : L≤k) (hg : Good h C L) :
    L≤bestUpTo h C k := by
  induction k with
  | zero => have hp := hg.1; omega
  | succ k ih =>
    by_cases H : Good h C (k+1)
    · simp [bestUpTo,H,hk]
    · have hL : L≤k := by
        by_cases he : L=k+1
        · subst L; contradiction
        · omega
      simpa [bestUpTo,H] using ih hL

def best (h : Nat) (C : State) : Nat := bestUpTo h C (2^h)

theorem best_good {h : Nat} {C : State} (hp : 0<best h C) : Good h C (best h C) :=
  bestUpTo_good h C (2^h) hp

theorem best_max {h : Nat} {C : State} {L : Nat} (hg : Good h C L) : L≤best h C :=
  bestUpTo_max h C (2^h) L hg.2.1 hg

theorem best_better {h : Nat} {C D : State} (hcd : Better C D) : best h D≤best h C := by
  by_cases hp : 0<best h D
  · exact best_max (good_better hcd (best_good hp))
  · omega

/-- State and gap sequences from any initial state. Zero choices are absorbing
    in the gap sequence when started at the empty state, proved below. -/
def greedyState (r h : Nat) (C : State) : Nat → State
  | 0 => C
  | j+1 => next r (greedyState r h C j) (best h (greedyState r h C j))

def greedyGap (r h : Nat) (C : State) (j : Nat) : Nat := best h (greedyState r h C j)

def stateAt (r : Nat) (C : State) (g : Nat → Nat) : Nat → State
  | 0 => C
  | j+1 => next r (stateAt r C g j) (g j)

def Feasible (r h : Nat) (C : State) (g : Nat → Nat) (s : Nat) : Prop :=
  ∀ j, j<s → Good h (stateAt r C g j) (g j)

def empty : State := fun _=>0

def total (g : Nat→Nat) : Nat→Nat
  | 0 => 0
  | j+1 => total g j + g j

theorem total_mono_len (g : Nat→Nat) {a b : Nat} (hle : a≤b) : total g a≤total g b := by
  induction b with
  | zero => simp [show a=0 by omega]
  | succ b ih =>
    by_cases he : a=b+1
    · simp [he]
    · have H := ih (by omega)
      rw [total]
      omega

theorem total_mono (g d : Nat→Nat) (s : Nat) (H : ∀ j, j<s → g j≤d j) : total g s≤total d s := by
  induction s with
  | zero => simp [total]
  | succ s ih =>
    have Hl := ih (fun j hj=>H j (by omega))
    have Hg := H s (by omega)
    simp only [total]
    omega

theorem total_strict (g : Nat→Nat) {s i j : Nat} (hpos : ∀ k, k<s → 0<g k)
    (hij : i<j) (hj : j≤s) : total g i<total g j := by
  have H := total_mono_len g (show i≤j-1 by omega)
  have Hg := hpos (j-1) (by omega)
  have He : total g j=total g (j-1)+g (j-1) := by
    cases j with
    | zero => omega
    | succ k => simp [total]
  omega

theorem greedy_state_antitone (r h : Nat) (C : State) (hc : Antitone C) (j : Nat) :
    Antitone (greedyState r h C j) := by
  induction j with
  | zero => exact hc
  | succ j ih => exact next_antitone r _ _ ih

theorem greedy_stateAt (r h : Nat) (C : State) (j : Nat) :
    stateAt r C (greedyGap r h C) j=greedyState r h C j := by
  induction j with
  | zero => rfl
  | succ j ih => simp only [stateAt,greedyState,greedyGap,ih]

/-- Greedy dominance for an arbitrary feasible rival, by coupled states. -/
theorem greedy_dominates (r h : Nat) (C D : State) (g : Nat→Nat) (s : Nat)
    (hc : Antitone C) (hcd : Better C D) (hf : Feasible r h D g s) :
    (∀ j, j≤s → Better (greedyState r h C j) (stateAt r D g j)) ∧
    (∀ j, j<s → g j≤greedyGap r h C j) := by
  have H : ∀ j, j≤s → Better (greedyState r h C j) (stateAt r D g j) := by
    intro j
    induction j with
    | zero => intro _; exact hcd
    | succ j ih =>
      intro hj
      have H' := ih (by omega)
      have hg := good_better H' (hf j (by omega))
      exact next_better r _ _ _ _ H' (greedy_state_antitone r h C hc j) (best_max hg)
  refine ⟨H,?_⟩
  intro j hj
  exact best_max (good_better (H j (by omega)) (hf j hj))

theorem greedy_span_max (r h : Nat) (g : Nat→Nat) (s fuel : Nat) (hfs : s≤fuel)
    (hf : Feasible r h empty g s) : total g s≤total (greedyGap r h empty) fuel := by
  have H := (greedy_dominates r h empty empty g s (by intro i j _; exact Nat.le_refl _) (by intro i; exact Nat.le_refl _) hf).2
  exact Nat.le_trans (total_mono g _ s H) (total_mono_len _ hfs)

theorem greedy_state_worsens (r h j : Nat) :
    Better (greedyState r h empty j) (greedyState r h empty (j+1)) := by
  induction j with
  | zero => intro i; exact Nat.zero_le _
  | succ j ih =>
    exact next_better r _ _ _ _ ih (greedy_state_antitone r h empty (by intro i k _; exact Nat.le_refl _) j) (best_better ih)

theorem greedy_gap_nonincreasing_step (r h j : Nat) :
    greedyGap r h empty (j+1)≤greedyGap r h empty j :=
  best_better (greedy_state_worsens r h j)

theorem greedy_gap_nonincreasing (r h : Nat) {i j : Nat} (hij : i≤j) :
    greedyGap r h empty j≤greedyGap r h empty i := by
  induction j with
  | zero => simp [show i=0 by omega]
  | succ j ih =>
    by_cases he : i=j+1
    · simp [he]
    · exact Nat.le_trans (greedy_gap_nonincreasing_step r h j) (ih (by omega))

theorem greedy_feasible_of_positive (r h s : Nat) (hp : ∀ j, j<s → 0<greedyGap r h empty j) :
    Feasible r h empty (greedyGap r h empty) s := by
  intro j hj
  rw [greedy_stateAt]
  exact best_good (hp j hj)

/-- A fuel-limited sequence consists of a feasible positive prefix and zeros.
    Its length (sum of gaps) is exactly the length of that prefix. -/
theorem greedy_positive_prefix (r h fuel : Nat) :
    ∃ s, s≤fuel ∧ Feasible r h empty (greedyGap r h empty) s ∧
      total (greedyGap r h empty) s=total (greedyGap r h empty) fuel := by
  induction fuel with
  | zero => exact ⟨0,by omega,by intro j hj; omega,rfl⟩
  | succ fuel ih =>
    by_cases hp : 0<greedyGap r h empty fuel
    · refine ⟨fuel+1,by omega,greedy_feasible_of_positive r h _ ?_,rfl⟩
      intro j hj
      have H := greedy_gap_nonincreasing r h (show j≤fuel by omega)
      omega
    · obtain ⟨s,hs,hf,ht⟩ := ih
      refine ⟨s,by omega,hf,?_⟩
      rw [total,show greedyGap r h empty fuel=0 by omega,Nat.add_zero,ht]

/-- The finite fuel is sufficient once the literal spine step bound is applied. -/
def thresholdSpan (r h : Nat) : Nat := total (greedyGap r h empty) (2^h*r)

end GreedyStates80

#print axioms GreedyStates80.best_max
#print axioms GreedyStates80.greedy_dominates
#print axioms GreedyStates80.greedy_span_max
#print axioms GreedyStates80.greedy_positive_prefix
