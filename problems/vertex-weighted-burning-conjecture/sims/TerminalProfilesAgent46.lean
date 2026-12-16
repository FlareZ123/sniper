import Lean

namespace TerminalProfilesAgent46

def threshold (a b : Nat) : Nat := min (a + 3*b) (2*(a+b)+1)

theorem threshold_left (a b : Nat) : threshold a b ≤ a + 3*b :=
  Nat.min_le_left _ _

theorem threshold_right (a b : Nat) : threshold a b ≤ 2*(a+b)+1 :=
  Nat.min_le_right _ _

-- If d extra savings are needed, the light matching/triple lemma provides
-- enough savings, and at most d nontrivial balls need be selected.
theorem light_savings (a b n h l S d s : Nat)
    (hn : n = h+l) (hm : n+h ≤ S) (ht : S ≤ threshold a b)
    (hd : n = a+b+d) (hs : l ≤ 2*s) : d ≤ s := by
  have hr := threshold_right a b
  omega

theorem selected_balls (a b n d : Nat) (hd : n = a+b+d)
    (hn : n ≤ a+2*b) : d ≤ b := by omega

-- b consecutive triples; at most h vertices are lost inside the triples.
theorem long_case (a b n h S loss : Nat)
    (hn : 3*b ≤ n) (hm : n+h ≤ S) (ht : S ≤ threshold a b)
    (hl : loss ≤ h) : n-3*b+loss ≤ a := by
  have hl' := threshold_left a b
  omega

-- b blocks of two or three vertices, with no suffix outside the blocks.
theorem short_case (a b n h S loss : Nat)
    (hn : a+2*b < n) (hm : n+h ≤ S) (ht : S ≤ threshold a b)
    (hl : loss ≤ h) : loss ≤ a := by
  have hr := threshold_right a b
  omega

theorem pair_triple_counts (b n : Nat) (h1 : 2*b ≤ n) (h2 : n ≤ 3*b) :
    (3*b-n)+(n-2*b)=b ∧ 2*(3*b-n)+3*(n-2*b)=n := by omega

theorem odd_triple_savings (l t s : Nat) (ht : t ≤ 3) (hl : t ≤ l)
    (hs : l-t ≤ 2*s) : l ≤ 2*(s+2) := by omega

theorem odd_light_only_savings (l s : Nat) (hs : l ≤ 2*s+3) :
    l ≤ 2*(s+2) := by omega

-- A greedy group consumes at least its threshold unless it finishes the
-- whole path; hence a positive remaining suffix after all groups contradicts
-- the total-capacity inequality.
inductive Dominates : List Nat → List Nat → Prop where
  | nil : Dominates [] []
  | cons {c u : Nat} {cs us : List Nat} : c ≤ u → Dominates cs us → Dominates (c::cs) (u::us)

theorem sum_capacity (caps used : List Nat) (h : Dominates caps used) :
    caps.sum ≤ used.sum := by
  induction h with
  | nil => simp
  | cons h ht ih => simp only [List.sum_cons]; omega

theorem no_suffix (caps used : List Nat) (h : Dominates caps used)
    (remaining : Nat) (hp : used.sum+remaining ≤ caps.sum) : remaining=0 := by
  have hh := sum_capacity caps used h
  omega

#print axioms light_savings
#print axioms selected_balls
#print axioms long_case
#print axioms short_case
#print axioms pair_triple_counts
#print axioms odd_triple_savings
#print axioms odd_light_only_savings
#print axioms no_suffix
end TerminalProfilesAgent46
