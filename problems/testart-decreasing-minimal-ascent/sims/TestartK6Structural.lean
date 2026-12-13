import Std.Tactic

/-!
A finite structural certificate for Testart k=6. This formalizes the
relaxed integer block inequalities, not the analytic reduction from
minimal ascent sequences and not the subsequent rank-word search.
The state parameter b counts blocks minus one; o is the total overlap,
T the sum of block sizes, and u the first block size. The constructor
adds a block on the left of an already valid suffix. The gap penalty
in the full inequalities is nonnegative, so omitting it is safe.
-/
namespace TestartK6Structural

structure State where
  overlap : Nat
  total : Nat
  first : Nat
  deriving DecidableEq, BEq, ReflBEq, LawfulBEq, Repr

inductive Profile : Nat → State → Prop where
  | last (t : Nat) (lo : 2 ≤ t) (hi : t ≤ 6) :
      Profile 0 ⟨0,t,t⟩
  | prepend (b : Nat) (s : State) (t r : Nat)
      (suffix : Profile b s) (lo : 2 ≤ t) (hi : t ≤ 6) (bit : r ≤ 1)
      (capacity : 2*t+r*(s.first-1)+2*(b+1) ≤ 12+s.overlap+r) :
      Profile (b+1) ⟨s.overlap+r,s.total+t,t⟩

def sizes : List Nat := [2,3,4,5,6]

def extend (b : Nat) (s : State) : List State :=
  ([0,1] : List Nat).flatMap fun r =>
    sizes.filterMap fun t =>
      if 2*t+r*(s.first-1)+2*(b+1) ≤ 12+s.overlap+r
      then some ⟨s.overlap+r,s.total+t,t⟩ else none

def states : Nat → List State
  | 0 => sizes.map fun t => ⟨0,t,t⟩
  | b+1 => ((states b).flatMap (extend b)).eraseDups

private theorem mem_sizes {t : Nat} (lo : 2 ≤ t) (hi : t ≤ 6) : t ∈ sizes := by
  simp [sizes]
  omega

theorem profile_mem {b : Nat} {s : State} (h : Profile b s) : s ∈ states b := by
  induction h with
  | last t lo hi =>
    exact List.mem_map.mpr ⟨t, mem_sizes lo hi, rfl⟩
  | prepend b s t r suffix lo hi bit capacity ih =>
    change (⟨s.overlap+r,s.total+t,t⟩ : State) ∈ ((states b).flatMap (extend b)).eraseDups
    rw [List.mem_eraseDups]
    apply List.mem_flatMap.mpr
    refine ⟨s, ih, ?_⟩
    unfold extend
    apply List.mem_flatMap.mpr
    refine ⟨r, ?_, ?_⟩
    · simp
      omega
    · apply List.mem_filterMap.mpr
      exact ⟨t, mem_sizes lo hi, by simp [capacity]⟩

theorem overlap_bound {b : Nat} {s : State} (h : Profile b s) : s.overlap ≤ b := by
  induction h with
  | last => simp
  | prepend b s t r suffix lo hi bit capacity ih =>
    change s.overlap+r ≤ b+1
    omega

def good (b : Nat) (s : State) : Bool :=
  decide (2*(b+1)+2 ≤ 10+s.overlap → 2*s.total+16 ≤ 48+2*(b+1))

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem finite_checks : (List.range 7).all (fun b => (states b).all (good b)) = true := by
  decide

/-! If E≥2, the relaxed inequalities alone imply n≤46. Here the
identity for n is written without truncated natural subtraction:
 n + 2B + E = 2T+16, where B=b+1. The other accounting identity is
 2B+E+S=10+O, so 2B+E≤10+O. -/
theorem large_deficit_bound {b E n : Nat} {s : State}
    (h : Profile b s) (extra : 2 ≤ E)
    (capacity : 2*(b+1)+E ≤ 10+s.overlap)
    (length_identity : n+2*(b+1)+E = 2*s.total+16) : n ≤ 46 := by
  have ho := overlap_bound h
  have hb : b < 7 := by omega
  have hmem : b ∈ List.range 7 := List.mem_range.mpr hb
  have hall := List.all_eq_true.mp finite_checks b hmem
  have hg := List.all_eq_true.mp hall s (profile_mem h)
  have hh : 2*(b+1)+2 ≤ 10+s.overlap → 2*s.total+16 ≤ 48+2*(b+1) := by
    exact of_decide_eq_true hg
  have bound := hh (by omega)
  omega

/-! The list predicate records every relaxed capacity inequality on
its actual suffix, including the exact overlap-list length. For a suffix
with B' blocks, the original one-based inequality at its first block is
  2*t + r*(u-1) + 2*(B'-1) <= 12 + sum(overlaps in that suffix).
The last block has r=0 and t<=6. -/
def RelaxedBlocks : List Nat → List Nat → Prop
  | [t], [] => 2 ≤ t ∧ t ≤ 6
  | t::u::ts, r::os =>
      2 ≤ t ∧ t ≤ 6 ∧ r ≤ 1 ∧
      2*t+r*(u-1)+2*(u::ts).length ≤ 12+(r::os).sum ∧
      RelaxedBlocks (u::ts) os
  | _, _ => False

theorem lists_to_profile (ts os : List Nat) (h : RelaxedBlocks ts os) :
    Profile (ts.length-1) ⟨os.sum,ts.sum,ts.headD 0⟩ := by
  induction ts generalizing os with
  | nil => simp [RelaxedBlocks] at h
  | cons t tail ih =>
    cases tail with
    | nil =>
      cases os with
      | nil =>
        exact Profile.last t h.1 h.2
      | cons r os => simp [RelaxedBlocks] at h
    | cons u tail =>
      cases os with
      | nil => simp [RelaxedBlocks] at h
      | cons r os =>
        simp only [RelaxedBlocks] at h
        rcases h with ⟨lo,hi,bit,cap,rest⟩
        have old := ih os rest
        have prev : Profile tail.length ⟨os.sum,(u::tail).sum,u⟩ := by
          simpa using old
        have cap' : 2*t+r*(u-1)+2*(tail.length+1) ≤ 12+os.sum+r := by
          simpa [List.sum_cons, Nat.add_comm, Nat.add_left_comm, Nat.add_assoc] using cap
        have next := Profile.prepend tail.length ⟨os.sum,(u::tail).sum,u⟩ t r prev lo hi bit cap'
        simpa [List.sum_cons, Nat.add_comm, Nat.add_left_comm, Nat.add_assoc] using next

/-- Direct block-list version, using the original accounting identities
p=2T-O+S, n=p+6, E=10-2B-S+O without truncated subtraction. -/
theorem block_list_large_deficit (ts os : List Nat) (E S n : Nat)
    (valid : RelaxedBlocks ts os) (extra : 2 ≤ E)
    (accounting : 2*ts.length+S+E = 10+os.sum)
    (length_identity : n+os.sum = 2*ts.sum+S+6) : n ≤ 46 := by
  have p := lists_to_profile ts os valid
  have hn : 0 < ts.length := by
    cases ts with
    | nil => simp [RelaxedBlocks] at valid
    | cons t ts => simp
  apply large_deficit_bound p extra
  · change 2*(ts.length-1+1)+E ≤ 10+os.sum
    omega
  · change n+2*(ts.length-1+1)+E = 2*ts.sum+16
    omega

#print axioms profile_mem
#print axioms overlap_bound
#print axioms finite_checks
#print axioms large_deficit_bound
#print axioms lists_to_profile
#print axioms block_list_large_deficit
end TestartK6Structural
