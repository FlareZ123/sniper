import Std

namespace HighGirth35

def sq (n : Nat) := n*n

def parity (n : Nat) := n % 2

def cost (ns : List Nat) := (ns.map sq).sum

def oddCount (ns : List Nat) := (ns.map parity).sum

theorem square_parity (n : Nat) : parity n <= sq n := by
  unfold parity sq
  cases n with
  | zero => decide
  | succ k =>
    have h : 1 <= (k+1)*(k+1) := Nat.mul_pos (by omega) (by omega)
    have hm := Nat.mod_lt (k+1) (by decide : 0 < 2)
    omega

theorem square_eq_parity (n : Nat) : sq n = parity n ↔ n <= 1 := by
  constructor
  · intro h
    by_cases hn : n <= 1
    · exact hn
    · have h1 : 2 <= n := by omega
      have h2 : 2*n <= n*n := Nat.mul_le_mul_right n h1
      have hm := Nat.mod_lt n (by decide : 0 < 2)
      unfold sq parity at h
      omega
  · intro h
    have hh : n=0 ∨ n=1 := by omega
    rcases hh with hh|hh <;> subst n <;> decide

theorem cost_ge (ns : List Nat) : oddCount ns <= cost ns := by
  induction ns with
  | nil => decide
  | cons n ns ih =>
    simp only [cost, oddCount, List.map_cons, List.sum_cons] at *
    have h := square_parity n
    omega

theorem cost_eq (ns : List Nat) : cost ns = oddCount ns ↔ ∀ n ∈ ns, n <= 1 := by
  induction ns with
  | nil => simp [cost, oddCount]
  | cons n ns ih =>
    have h := square_parity n
    have htail := cost_ge ns
    have he := square_eq_parity n
    simp only [cost, oddCount, List.map_cons, List.sum_cons] at *
    constructor
    · intro heq
      have hn : sq n = parity n := by omega
      have ht : (ns.map sq).sum = (ns.map parity).sum := by omega
      have hN := he.mp hn
      have hT := ih.mp ht
      intro x hx
      simp only [List.mem_cons] at hx
      rcases hx with hx|hx
      · subst x; exact hN
      · exact hT x hx
    · intro all
      have hn := he.mpr (all n (by simp))
      have ht := ih.mpr (fun x hx => all x (by simp [hx]))
      omega

-- This captures the exact integer norm/parity argument for reversal.
-- The list entries are absolute values of forward and backward Laplacians.
theorem reversal (xs ys : List Nat) (hx : ∀ n ∈ xs, n <= 1)
    (hnorm : cost xs = cost ys) (hpar : oddCount xs = oddCount ys) :
    ∀ n ∈ ys, n <= 1 := by
  apply (cost_eq ys).mp
  rw [← hnorm, ← hpar]
  exact (cost_eq xs).mpr hx

-- Top/bottom and the adjacent-level cardinality injection.
theorem nonbinary_threshold (d g top bottom nearTop : Nat)
    (ht : g <= top) (hb : g <= bottom) (hm : g <= nearTop)
    (hdisj : top + bottom + nearTop <= d) : 3*g <= d := by omega

theorem four_levels_threshold (d g top bottom nearTop nearBottom : Nat)
    (ht : g <= top) (hb : g <= bottom) (hm : g <= nearTop) (hn : g <= nearBottom)
    (hdisj : top + bottom + nearTop + nearBottom <= d) : 4*g <= d := by omega

theorem equality_sizes (d g top bottom mid : Nat)
    (_hg : 0 < g) (ht : g <= top) (hb : g <= bottom) (hm : g <= mid)
    (hdisj : top + bottom + mid <= d) (heq : d = 3*g) :
    top = g ∧ bottom = g ∧ mid = g ∧ top+bottom+mid=d := by omega

-- The three-level defect count bound from the two boundary matchings.
theorem sparse_defect (g s top bottom mid wt wb et eb em : Nat)
    (ht : g <= top) (hb : g <= bottom) (_hm : g <= mid)
    (hwt : g <= wt) (hwb : g <= wb)
    (hd : top+bottom+mid=3*g+s)
    (het : et+wt <= top) (heb : eb+wb <= bottom)
    (hem : em+wt+wb <= 2*mid) : et+eb+em <= 2*s := by omega

-- At d=3g a nonbinary potential's normalized eigenvector has period six.
theorem six_cycle (u v x2 x3 x4 x5 x6 x7 : Int)
    (h2 : u+x2=v) (h3 : v+x3=x2) (h4 : x2+x4=x3)
    (h5 : x3+x5=x4) (h6 : x4+x6=x5) (h7 : x5+x7=x6) :
    x2=v-u ∧ x3= -u ∧ x4= -v ∧ x5=u-v ∧ x6=u ∧ x7=v := by omega

-- Complete possible initial pairs of a nonzero ternary eigenvector.
theorem six_patterns (u v : Int) (hu : -1<=u ∧ u<=1) (hv : -1<=v ∧ v<=1)
    (hd : -1<=v-u ∧ v-u<=1) (hn : u≠0 ∨ v≠0) :
    (u=1 ∧ v=1) ∨ (u=1 ∧ v=0) ∨ (u=0 ∧ v= -1) ∨
    (u= -1 ∧ v= -1) ∨ (u= -1 ∧ v=0) ∨ (u=0 ∧ v=1) := by omega

-- Classify the wrap parameter from the two t=1 tests when m>3.
theorem wrap_parameter (m k l : Nat) (hm : 3<m)
    (hk : 1<=k ∧ k<=3) (hl : 1<=l ∧ l<=3)
    (hmod : (k+l)%m = 6%m) : (k=3 ∧ l=3) ∨ (m=4 ∧ k=1 ∧ l=1) := by
  by_cases hm6 : m<=6
  · have hmCases : m=4 ∨ m=5 ∨ m=6 := by omega
    rcases hmCases with rfl|rfl|rfl <;> omega
  · have hm' : 6<m := by omega
    have h1 : k+l<m := by omega
    rw [Nat.mod_eq_of_lt h1, Nat.mod_eq_of_lt hm'] at hmod
    omega

#print axioms square_parity
#print axioms square_eq_parity
#print axioms cost_eq
#print axioms reversal
#print axioms nonbinary_threshold
#print axioms four_levels_threshold
#print axioms equality_sizes
#print axioms sparse_defect
#print axioms six_cycle
#print axioms six_patterns
#print axioms wrap_parameter

end HighGirth35
