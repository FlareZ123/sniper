import Std
namespace MatricialCore82

def AddClosed (S : Nat → Prop) := ∀ a b, S a → S b → S (a+b)

theorem add_multiples {S : Nat → Prop} (hc : AddClosed S) {m a : Nat} (hm : S m) (ha : S a) (k : Nat) : S (a+m*k) := by
  induction k with
  | zero => simpa using ha
  | succ k ih => simpa [Nat.mul_succ, Nat.add_assoc] using hc (a+m*k) m ih hm

theorem same_residue_diff {m a b : Nat} (hab : a ≤ b) (hr : a % m = b % m) :
    ∃ k, b = a+m*k := by
  refine ⟨b/m-a/m, ?_⟩
  have hd : a/m ≤ b/m := Nat.div_le_div_right hab
  have ha := Nat.mod_add_div a m
  have hb := Nat.mod_add_div b m
  rw [Nat.mul_sub_left_distrib]
  have hmul := Nat.mul_le_mul_left m hd
  omega

theorem same_residue_up {S : Nat → Prop} (hc : AddClosed S) {m a b : Nat}
    (hm : S m) (hab : a ≤ b) (hr : a % m = b % m) (ha : S a) : S b := by
  obtain ⟨k, hk⟩ := same_residue_diff hab hr
  rw [hk]
  exact add_multiples hc hm ha k

theorem gap_residue_absent {S : Nat → Prop} (hc : AddClosed S) {m g s : Nat}
    (hm : S m) (hg : ¬ S g) (hs : S s) (hsg : s ≤ g) : s % m ≠ g % m := by
  intro h
  exact hg (same_residue_up hc hm hsg h hs)

-- If every non-gap residue already occurs, then all m-1 predecessors occur.
theorem full_residue_run {S : Nat → Prop} (hc : AddClosed S) {m g : Nat}
    (hm : S m) (hmpos : 0 < m)
    (hall : ∀ r, r < m → r ≠ g % m → ∃ s, s < g ∧ S s ∧ s % m = r) :
    ∀ i, 0 < i → i < m → i ≤ g ∧ S (g-i) := by
  intro i hi him
  have hig : i ≤ g := by
    by_cases h : i ≤ g
    · exact h
    · exfalso
      have hgm : g < m := by omega
      obtain ⟨s, hs, _, hr⟩ := hall i him (by rw [Nat.mod_eq_of_lt hgm]; omega)
      rw [Nat.mod_eq_of_lt (by omega : s < m)] at hr
      omega
  have hne : (g-i)%m ≠ g%m := by
    intro h
    obtain ⟨k,hk⟩ := same_residue_diff (by omega : g-i ≤ g) h
    cases k with
    | zero => simp at hk; omega
    | succ k => rw [Nat.mul_succ] at hk; omega
  obtain ⟨s, hsg, hs, hr⟩ := hall ((g-i)%m) (Nat.mod_lt _ hmpos) hne
  have hsi : s ≤ g-i := by
    by_cases h : s ≤ g-i
    · exact h
    · exfalso
      obtain ⟨k,hk⟩ := same_residue_diff (by omega : g-i ≤ s) hr.symm
      cases k with
      | zero => simp at hk; omega
      | succ k => rw [Nat.mul_succ] at hk; omega
  exact ⟨hig, same_residue_up hc hm hsi hr hs⟩

-- A run before any gap forces the same run before every later gap.
theorem run_at_later_gap {S : Nat → Prop} (hc : AddClosed S) {m g F : Nat}
    (hm : S m) (hmpos : 0 < m) (hgm : m-1 ≤ g) (hgF : g ≤ F)
    (hrun : ∀ i, 0 < i → i < m → S (g-i)) (hF : ¬ S F) :
    ∀ i, 0 < i → i < m → S (F-i) := by
  have hdecomp := Nat.mod_add_div (F-g) m
  have hrlt : (F-g)%m < m := Nat.mod_lt _ hmpos
  have hrzero : (F-g)%m = 0 := by
    by_cases h : (F-g)%m = 0
    · exact h
    · exfalso
      let i := m-(F-g)%m
      have hip : 0 < i := by dsimp [i]; omega
      have him : i < m := by dsimp [i]; omega
      have hig : i ≤ g := by omega
      have heq : F = (g-i)+m*((F-g)/m+1) := by
        rw [Nat.mul_add, Nat.mul_one]
        dsimp [i] at *
        omega
      apply hF
      rw [heq]
      exact add_multiples hc hm (hrun i hip him) ((F-g)/m+1)
  intro i hip him
  have hig : i ≤ g := by omega
  have heq : F-i = (g-i)+m*((F-g)/m) := by omega
  rw [heq]
  exact add_multiples hc hm (hrun i hip him) ((F-g)/m)

-- Arithmetic identity used in the dimension-two branch (T(a,b) has multiples of a or n≥b).
def T (a b n : Nat) : Prop := n % a = 0 ∨ b ≤ n

theorem even_branch_intersection (n F a : Nat) :
    (F+1 ≤ n ∨ n%4=0 ∨ (n%4=2 ∧ a≤n)) ↔ T 4 (min a (F+1)) n ∧ T 2 (F+1) n := by
  simp [T]
  omega

-- The coefficient of X in the remainder of X^(n+1) for the quadratic with roots p,pz.
def geom (z : Int) : Nat → Int
  | 0 => 0
  | n+1 => 1+z*geom z n

theorem geom_recur (z : Int) (n : Nat) :
    geom z (n+2) = (1+z)*geom z (n+1)-z*geom z n := by
  simp only [geom]
  grind

def scaled (p z : Int) : Nat → Int
  | 0 => 0
  | n+1 => p^n * geom z (n+1)

theorem quadratic_recurrence (p z : Int) (n : Nat) :
    scaled p z (n+2) = p*(1+z)*scaled p z (n+1)-p^2*z*scaled p z n := by
  cases n with
  | zero => simp [scaled, geom]; grind
  | succ n =>
    simp only [scaled, Int.pow_succ]
    rw [geom_recur z (n+1)]
    grind

#print axioms add_multiples
#print axioms same_residue_up
#print axioms gap_residue_absent
#print axioms full_residue_run
#print axioms run_at_later_gap
#print axioms even_branch_intersection
#print axioms quadratic_recurrence
end MatricialCore82
