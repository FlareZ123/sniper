import P4Shapes8
set_option maxHeartbeats 0
set_option maxRecDepth 10000
namespace P4Shapes8

def forcedCap (ps : List Nat) (src e : E) : Nat := if e = src then 0 else capUsed ps e
def checkForced (n h : Nat) (ps : List Nat) (src dst : E) : Bool :=
  decide ps.Nodup && ps.all (fun p => (paths n).contains p && inHost p h) &&
  ids.all (fun e => ids.all (fun g => (e == src && g != dst) || decide ((hitList ps e g).length ≤ forcedCap ps src e))) &&
  decide ((ids.map (forcedCap ps src)).sum < ps.length)
theorem forced_obstruction (n h : Nat) (ps : List Nat) (src dst : E)
    (hc : checkForced n h ps src dst = true) (f : E → E) (hf : f src = dst) : ¬ Avoids n h f := by
  simp only [checkForced, Bool.and_eq_true, decide_eq_true_eq, List.all_eq_true, List.contains_iff_mem, Bool.or_eq_true, beq_iff_eq, bne_iff_ne] at hc
  obtain ⟨⟨⟨hn, hv⟩, hl⟩, hs⟩ := hc
  intro ha
  have sub : ps ⊆ ids.flatMap (fun e => hitList ps e (f e)) := by
    intro p hp
    obtain ⟨e, hne, h1, h2⟩ := ha p (hv p hp).1 (hv p hp).2
    apply List.mem_flatMap.mpr
    refine ⟨e, List.mem_finRange e, ?_⟩
    simp [hitList, Ne.symm hne, hp, h1, h2]
  have hle : ∀ e ∈ ids, (hitList ps e (f e)).length ≤ forcedCap ps src e := by
    intro e he
    rcases hl e he (f e) (List.mem_finRange (f e)) with ⟨hes,hne⟩ | hh
    · subst e
      exact False.elim (hne hf)
    · exact hh
  have hlen := hn.length_le_of_subset sub
  have hcap := sum_le ids ps f (forcedCap ps src) hle
  omega

def crossSame : List Nat := [532,1156,1568,2084,8832,10256,16432,18560,25600]
def crossDiff : List Nat := [140,280,532,2688,4480,6152,8960,10244,12304]

theorem cross_same_no (f : E → E) (hf : f 2 = 3) : ¬ Avoids 7 32700 f :=
  forced_obstruction 7 32700 crossSame 2 3 (by decide) f hf
theorem cross_diff_no (f : E → E) (hf : f 2 = 8) : ¬ Avoids 7 32700 f :=
  forced_obstruction 7 32700 crossDiff 2 8 (by decide) f hf

-- Once every image stays in its own three-edge star, covering all three
-- unordered pairs forces one of the two cyclic permutations.
def triangleHits (a b c : Fin 3) : Prop :=
  a ≠ 0 ∧ b ≠ 1 ∧ c ≠ 2 ∧
  (a = 1 ∨ b = 0) ∧ (a = 2 ∨ c = 0) ∧ (b = 2 ∨ c = 1)
theorem triangle_cycle : ∀ a b c : Fin 3, triangleHits a b c →
    (a = 1 ∧ b = 2 ∧ c = 0) ∨ (a = 2 ∧ b = 0 ∧ c = 1) := by
  unfold triangleHits
  decide

#print axioms forced_obstruction
#print axioms cross_same_no
#print axioms cross_diff_no
#print axioms triangle_cycle
end P4Shapes8
