import Std

/-! Kernel-checked arithmetic and literal finite-set ingredients for the
multiplicity-two disjoint-long-hyperplane paving diameter theorem.
The unrestricted max-flow/min-cut and global graph decomposition are analytic
in the manuscript. This file does not claim an end-to-end formalization. -/
namespace DoubleOccurrencePaving28

-- Charge epsilon is one exactly when the retained donor row is monochromatic.
theorem colour_capacity (r b n : Nat) (hb : 1 ≤ b) (h : n + b ≤ r) :
    b - 1 ≤ r - 1 - n := by omega

theorem two_colours_fill (r b n m : Nat) (hr : 2 ≤ r) (_hb : b ≤ r)
    (h : n + m + b ≤ r) : b ≤ (r - 1 - n) + (r - 1 - m) := by omega

theorem one_available_mixed_fill (r b n : Nat) (h : n + b + 1 ≤ r) :
    b ≤ r - 1 - n := by omega

theorem mono_capacity_exact (r b n : Nat) (hb : 1 ≤ b) (h : n + b = r) :
    r - 1 - n = b - 1 := by omega

-- Cut deficiency bounds in Section 3, stated over integers to avoid truncated subtraction.
theorem mixed_no_excluded (r d s : Int) (hd : d ≤ r) (hs : s ≤ d) :
    s - d ≤ r-d := by omega

theorem mixed_one_excluded (r d s b : Int) (hs : s + b ≤ r) :
    s - (d-b) ≤ r-d := by omega

theorem mono_no_excluded (r d s Q : Int) (hd : d ≤ r) (hs : s ≤ d)
    (hq : Q ≤ 1) (hf : d < r ∨ s < d) : s - (d-Q) ≤ r-d := by omega

theorem mono_one_excluded (r d s b Q eps : Int) (hq : Q ≤ 1)
    (hs : s + b + 1 - eps ≤ r) : s - (d-Q-b+eps) ≤ r-d := by omega

-- Equality and classification of a failing cut when d=r and Q=2.
theorem no_excluded_big (r s : Int) (hs : s ≤ r-1) (hfail : r-2 < s) :
    s = r-1 := by omega

theorem excluded_all_retained (r b s : Int) (hs : s ≤ r-b) (hfail : r-b-1 < s) :
    s = r-b := by omega

theorem excluded_singleton_big (r b s : Int) (h : s = r-b) (hs : s=1) : b=r-1 := by omega

-- Two distinct donor charges consume complementary blocks.
theorem two_charges_cover (r n m : Nat) (hdisj : (r-n)+(r-m) ≤ r)
    (hcol : n+m ≤ r) : n+m=r := by omega

theorem three_charges_impossible (r a b c : Nat) (hr : 1 ≤ r)
    (hcol : a+b+c ≤ r) : ¬ ((r-a)+(r-b)+(r-c) ≤ r) := by omega

theorem size_pair (r a b : Nat) (hr : 3 ≤ r) (_ha : a=1 ∨ a=r-1)
    (hb : b=1 ∨ b=r-1) (hs : a+b=r) : (a=1 ∧ b=r-1) ∨ (a=r-1 ∧ b=1) := by omega

-- The literal multiplicity cap forbids a pivot label in two distinct donors.
theorem no_third_occurrence {α : Type} [DecidableEq α] (rows : List α)
    (a : α) (h : rows.count a ≤ 2) : ¬ (3 ≤ rows.count a) := by omega

-- A common-colour singleton rematching does not change the actual labels received.
def rematch (g : Nat → Nat) (u v : Nat) : Nat → Nat := fun x =>
  if x=u then g v else if x=v then g u else g x

theorem rematch_start (g : Nat → Nat) (u v : Nat) : rematch g u v u=g v := by simp [rematch]
theorem rematch_partner (g : Nat → Nat) (u v : Nat) (h : v≠u) :
    rematch g u v v=g u := by simp [rematch,h]
theorem rematch_other (g : Nat → Nat) (u v x : Nat) (hu : x≠u) (hv : x≠v) :
    rematch g u v x=g x := by simp [rematch,hu,hv]

def swapIndex (u v : Nat) : Nat → Nat := fun x => if x=u then v else if x=v then u else x

theorem swapIndex_involutive (u v x : Nat) : swapIndex u v (swapIndex u v x)=x := by
  by_cases he : u=v
  · subst v; by_cases h : x=u <;> simp [swapIndex,h]
  · by_cases hu : x=u
    · subst x; simp [swapIndex,Ne.symm he]
    · by_cases hv : x=v
      · subst x; simp [swapIndex,hu]
      · simp [swapIndex,hu,hv]

theorem rematch_factor (g : Nat → Nat) (u v x : Nat) :
    rematch g u v x=g (swapIndex u v x) := by
  unfold rematch swapIndex
  split <;> (try split) <;> rfl

theorem rematch_same_label (label : Nat → Nat) (u v x : Nat) (h : label u=label v) :
    label (swapIndex u v x)=label x := by
  by_cases hu : x=u
  · subst x; simp [swapIndex,h]
  · by_cases hv : x=v
    · subst x; simp [swapIndex,hu,h]
    · simp [swapIndex,hu,hv]

-- Local and global budget inequalities.
theorem local_budget (r d m : Nat) (h : d≤r) (hm : m≤d)
    (hgood : d≤m+(r-d)) : m+2*(d-m)≤r := by omega

theorem many_big_cycles_budget (r k c : Nat) (hr : 3≤r) (hc : 2≤c) (hck : c≤k) :
    k+(r-1)*(k-c)≤r*(k-1) := by
  have h : k-c+1≤k-1 := by omega
  have h1 := Nat.mul_le_mul_left (r-1) h
  rw [Nat.mul_add] at h1
  have h2 : r*(k-1)=(r-1)*(k-1)+(k-1) := by
    have he : r=r-1+1 := by omega
    calc
      r*(k-1)=(r-1+1)*(k-1) := congrArg (fun x => x*(k-1)) he
      _ = (r-1)*(k-1)+(k-1) := by rw [Nat.add_mul,Nat.one_mul]
  omega

theorem one_big_cycle_budget (r k : Nat) (hr : 1≤r) :
    (k-1)+(r-1)*(k-1)=r*(k-1) := by
  have he : r=r-1+1 := by omega
  calc
    (k-1)+(r-1)*(k-1)=(r-1+1)*(k-1) := by rw [Nat.add_mul,Nat.one_mul,Nat.add_comm]
    _=r*(k-1) := congrArg (fun x => x*(k-1)) he.symm

#print axioms colour_capacity
#print axioms two_colours_fill
#print axioms one_available_mixed_fill
#print axioms mono_capacity_exact
#print axioms mixed_no_excluded
#print axioms mixed_one_excluded
#print axioms mono_no_excluded
#print axioms mono_one_excluded
#print axioms no_excluded_big
#print axioms excluded_all_retained
#print axioms excluded_singleton_big
#print axioms two_charges_cover
#print axioms three_charges_impossible
#print axioms size_pair
#print axioms no_third_occurrence
#print axioms rematch_start
#print axioms rematch_partner
#print axioms rematch_other
#print axioms swapIndex_involutive
#print axioms rematch_factor
#print axioms rematch_same_label
#print axioms local_budget
#print axioms many_big_cycles_budget
#print axioms one_big_cycle_budget
end DoubleOccurrencePaving28
