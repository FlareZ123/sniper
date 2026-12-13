import Std
namespace LuckyCumulative53
def U (C : Nat -> Nat) (g x : Nat) : Nat :=
  if x <= g then C x - 1
  else if x = g+1 then C g
  else C (x-2)+1
def valid (C : Nat -> Nat) : Prop :=
  C 0 = 0 /\ (forall x, C x <= C (x+1)) /\
  (forall x, C (x+1) <= C x + 1)
def indicator (b : Prop) [Decidable b] : Nat := if b then 1 else 0
theorem mono_index (C : Nat -> Nat) (h : valid C) (x y : Nat)
    (hxy : x <= y) : C x <= C y := by
  obtain ⟨_, hm, _⟩ := h
  induction y with
  | zero =>
    have hx : x = 0 := by omega
    simp [hx]
  | succ y ih =>
    by_cases he : x = y+1
    · simp [he]
    · exact Nat.le_trans (ih (by omega)) (hm y)
theorem U_order (C D : Nat -> Nat) (h : forall x, C x <= D x) (g x : Nat) :
    U C g x <= U D g x := by
  unfold U
  split
  · have hh := h x; omega
  · split
    · exact h g
    · have hh := h (x-2); omega
theorem U_gap_adjacent (C : Nat -> Nat) (h : valid C) (g x : Nat) :
    U C (g+1) x <= U C g x := by
  obtain ⟨_, hm, hu⟩ := h
  unfold U
  by_cases hx : x <= g
  · simp [hx, show x <= g+1 by omega]
  · by_cases he : x = g+1
    · subst x
      simp [show ¬g+1 <= g by omega]
      have := hu g
      omega
    · by_cases he2 : x = g+2
      · subst x
        simp [show ¬g+2 <= g+1 by omega, show ¬g+2 <= g by omega,
          show g+2-2 = g by omega]
        exact hu g
      · have hb : ¬ x <= g+1 := by omega
        have hc : x ≠ g+1+1 := by omega
        simp [hx,he,hb,hc]
theorem U_gap_order (C : Nat -> Nat) (h : valid C) (a b x : Nat) (hab : a <= b) :
    U C b x <= U C a x := by
  induction b with
  | zero =>
    have ha : a = 0 := by omega
    simp [ha]
  | succ b ih =>
    by_cases he : a = b+1
    · simp [he]
    · exact Nat.le_trans (U_gap_adjacent C h b x) (ih (by omega))
theorem U_valid (C : Nat -> Nat) (h : valid C) (g : Nat) : valid (U C g) := by
  obtain ⟨h0, hm, hu⟩ := h
  refine ⟨by simp [U,h0], ?_, ?_⟩
  · intro x
    unfold U
    by_cases hx : x < g
    · simp [show x <= g by omega, show x+1 <= g by omega]
      have := hm x; omega
    · by_cases he : x = g
      · subst x
        simp [show ¬g+1 <= g by omega]
      · by_cases he2 : x = g+1
        · subst x
          simp [show ¬g+1 <= g by omega, show ¬g+1+1 <= g by omega,
            show g+1+1-2 = g by omega]
        · have hb : ¬x <= g := by omega
          have hc : ¬x+1 <= g := by omega
          simp [hb,hc,he2,he]
          have hh := hm (x-2)
          have heq : x-1 = (x-2)+1 := by omega
          rw [heq]
          omega
  · intro x
    unfold U
    by_cases hx : x < g
    · simp [show x <= g by omega, show x+1 <= g by omega]
      have := hu x; omega
    · by_cases he : x = g
      · subst x
        simp [show ¬g+1 <= g by omega]
        omega
      · by_cases he2 : x = g+1
        · subst x
          simp [show ¬g+1 <= g by omega, show ¬g+1+1 <= g by omega,
            show g+1+1-2 = g by omega]
        · have hb : ¬x <= g := by omega
          have hc : ¬x+1 <= g := by omega
          simp [hb,hc,he2,he]
          have hh := hu (x-2)
          have heq : x-1 = (x-2)+1 := by omega
          rw [heq]
          omega
def luck (C : Nat -> Nat) (g : Nat) := indicator (C g = 0)
theorem luck_order (C D : Nat -> Nat) (h : forall x, C x <= D x) (g : Nat) :
    luck D g <= luck C g := by
  have hh := h g
  unfold luck indicator
  split <;> split <;> omega
def totalLuck (C : Nat -> Nat) : List Nat -> Nat
  | [] => 0
  | g::gs => luck C g + totalLuck (U C g) gs
theorem suffix_luck_order (C D : Nat -> Nat) (h : forall x, C x <= D x)
    (gs : List Nat) : totalLuck D gs <= totalLuck C gs := by
  induction gs generalizing C D with
  | nil => simp [totalLuck]
  | cons g gs ih =>
    simp only [totalLuck]
    have h1 := luck_order C D h g
    have h2 := ih (U C g) (U D g) (fun x => U_order C D h g x)
    omega
theorem flip_cumulative (C : Nat -> Nat) (h : valid C) (a b : Nat)
    (hab : a <= b) (ha : C a = 0) (hb : 0 < C b) (gs : List Nat) :
    totalLuck C (a::gs) <= totalLuck C (b::gs) + 1 := by
  have ht := suffix_luck_order (U C b) (U C a)
    (fun x => U_gap_order C h a b x hab) gs
  simp only [totalLuck, luck, indicator, ha, ite_true, Nat.ne_of_gt hb, ite_false]
  omega
theorem prefix_budget (C : Nat -> Nat) (h : valid C) (g p : Nat) :
    U C g p + indicator (0 < C p) <= C p + 2 * indicator (g < p) := by
  unfold U indicator
  by_cases hg : p <= g
  · simp [hg, show ¬g < p by omega]
    split <;> omega
  · have hg' : g < p := by omega
    simp only [hg,ite_false,hg',ite_true]
    split
    · have hm := mono_index C h g p (by omega)
      split <;> omega
    · have hm := mono_index C h (p-2) p (by omega)
      split <;> omega
def busy (C : Nat -> Nat) (p : Nat) : List Nat -> Nat
  | [] => 0
  | g::gs => indicator (0 < C p) + busy (U C g) p gs
def early (p : Nat) : List Nat -> Nat
  | [] => 0
  | g::gs => indicator (g < p) + early p gs
theorem busy_budget (C : Nat -> Nat) (h : valid C) (p : Nat) (gs : List Nat) :
    busy C p gs <= C p + 2 * early p gs := by
  induction gs generalizing C with
  | nil => simp [busy,early]
  | cons g gs ih =>
    simp only [busy,early]
    have hp := prefix_budget C h g p
    have ht := ih (U C g) (U_valid C h g)
    omega
theorem cumulative_to_adjacent (F old next : Nat) (hold : old <= F)
    (hpos : 0 < old) (hexpand : 3*F <= F+next) : old < next := by omega
#print axioms U_gap_order
#print axioms U_valid
#print axioms flip_cumulative
#print axioms prefix_budget
#print axioms busy_budget
#print axioms cumulative_to_adjacent
end LuckyCumulative53
