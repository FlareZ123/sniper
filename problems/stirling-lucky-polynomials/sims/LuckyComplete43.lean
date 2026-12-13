
import LuckyStirling43
import LuckyParking43
set_option linter.unusedSimpArgs false
namespace LuckyComplete43
open LuckyStirling43 LuckyParking43

def assignedCount : List Car → Nat
  | [] => 0
  | c::cs => (if c.slot=none then 0 else 1)+assignedCount cs

def eligibleCount (s : Nat) (xs : List Car) : Nat := eligiblePrefs s (xs.map Car.pref)

def OpenEligible (s : Nat) (xs : List Car) : Prop :=
  ∃ c∈xs, c.slot=none ∧ c.pref≤s

theorem eligible_no_open (s : Nat) (xs : List Car)
    (hn : ¬ OpenEligible s xs) : eligibleCount s xs≤assignedCount xs := by
  induction xs with
  | nil => simp [eligibleCount,eligiblePrefs,assignedCount]
  | cons c cs ih =>
    have ht : ¬ OpenEligible s cs := by
      intro ⟨d,hd,hs,hp⟩
      exact hn ⟨d,by simp [hd],hs,hp⟩
    have hc : ¬ (c.slot=none ∧ c.pref≤s) := by
      intro ⟨hs,hp⟩
      exact hn ⟨c,by simp,hs,hp⟩
    have hh := ih ht
    simp only [eligibleCount,eligiblePrefs,List.map_cons,List.filter_cons] at hh ⊢
    by_cases h : c.pref≤s
    · have hslot : c.slot≠none := fun he => hc ⟨he,h⟩
      simp [h,hslot,assignedCount]
      omega
    · simp [h,assignedCount]
      split <;> omega

theorem fill_count_le (s : Nat) (xs : List Car) :
    assignedCount (fill s xs)≤assignedCount xs+1 := by
  induction xs with
  | nil => simp [fill,assignedCount]
  | cons c cs ih =>
    by_cases hc : c.slot=none ∧ c.pref≤s
    · simp [fill,hc,hc.1,assignedCount]
      omega
    · simp [fill,hc,assignedCount]
      omega

theorem fill_count_eq (s : Nat) (xs : List Car)
    (ho : OpenEligible s xs) : assignedCount (fill s xs)=assignedCount xs+1 := by
  induction xs with
  | nil => simp [OpenEligible] at ho
  | cons c cs ih =>
    by_cases hc : c.slot=none ∧ c.pref≤s
    · simp [fill,hc,hc.1,assignedCount]
      omega
    · have ht : OpenEligible s cs := by
        obtain ⟨d,hd,hs,hp⟩ := ho
        simp only [List.mem_cons] at hd
        rcases hd with he|hm
        · subst d
          exact False.elim (hc ⟨hs,hp⟩)
        · exact ⟨d,hm,hs,hp⟩
      simp [fill,hc,assignedCount,ih ht]
      omega

@[simp] theorem initial_count (w : List Nat) : assignedCount (initial w)=0 := by
  induction w with
  | nil => rfl
  | cons p w ih => simp [initial,assignedCount] at *; exact ih

theorem run_count_le (s : Nat) (w : List Nat) :
    assignedCount (run s (initial w))≤s := by
  induction s with
  | zero => simp [run]
  | succ s ih =>
    have he := fill_count_le (s+1) (run s (initial w))
    simp only [run] at *
    omega

theorem run_count_eq {n : Nat} {w : List Nat} (h : Stirling n w)
    (s : Nat) (hs : s≤2*n) : assignedCount (run s (initial w))=s := by
  induction s with
  | zero => simp [run]
  | succ s ih =>
    have he := ih (by omega)
    have hcnt : eligibleCount (s+1) (run s (initial w))=2*min n (s+1) := by
      simp [eligibleCount,eligible_count h]
    have hgt : s<2*min n (s+1) := by
      by_cases hle : n≤s+1
      · rw [Nat.min_eq_left hle]; omega
      · rw [Nat.min_eq_right (by omega : s+1≤n)]; omega
    have ho : OpenEligible (s+1) (run s (initial w)) := by
      classical
      by_cases ho : OpenEligible (s+1) (run s (initial w))
      · exact ho
      · have hh := eligible_no_open _ _ ho
        omega
    simpa [run,he] using fill_count_eq (s+1) (run s (initial w)) ho

theorem assigned_le_length (xs : List Car) : assignedCount xs≤xs.length := by
  induction xs with
  | nil => simp [assignedCount]
  | cons c cs ih =>
    simp [assignedCount]
    split <;> omega

theorem count_complete (xs : List Car) (he : assignedCount xs=xs.length) :
    ∀ c∈xs,c.slot≠none := by
  induction xs with
  | nil => simp
  | cons c cs ih =>
    have hle := assigned_le_length cs
    have hc : c.slot≠none := by
      intro hn
      simp [assignedCount,hn] at he
      omega
    simp [assignedCount,hc] at he
    have ht : assignedCount cs=cs.length := by omega
    intro d hd
    simp only [List.mem_cons] at hd
    rcases hd with h|h
    · subst d; exact hc
    · exact ih ht d h

theorem run_complete {n : Nat} {w : List Nat} (h : Stirling n w) :
    ∀ c∈run (2*n) (initial w), c.slot≠none := by
  apply count_complete
  have he := run_count_eq h (2*n) (by omega)
  have hw := stirling_length h
  have hl : (run (2*n) (initial w)).length=w.length := by
    simpa only [List.length_map] using congrArg List.length (show (run (2*n) (initial w)).map Car.pref=w from by simp)
  omega

theorem literal_parking_exists {n : Nat} {w : List Nat} (h : Stirling n w) :
    Chronological [] (run (2*n) (initial w)) := by
  exact chronological_of_complete
    (run_greedy _ _ (fun p hp => (stirling_bounds h p hp).1)) (run_complete h)

theorem literal_parking_unique {n : Nat} {w : List Nat} (h : Stirling n w)
    (xs : List Car) (hp : xs.map Car.pref=w) (hc : Chronological [] xs) :
    xs=run (2*n) (initial w) := by
  exact chronological_unique [] xs _ (by simpa using hp) hc (literal_parking_exists h)

#print axioms literal_stirling_iff
#print axioms literal_parking_exists
#print axioms literal_parking_unique
end LuckyComplete43
