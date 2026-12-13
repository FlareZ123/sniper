import Std
namespace Signed39
set_option maxHeartbeats 0
set_option maxRecDepth 10000

def treeRhs (f : Nat → Nat) (n : Nat) : Nat :=
  ((List.range n).map (fun j => f j * f (n-1-j))).sum + (if n % 2 = 1 then f ((n-1)/2) else 0)
def divisorSum (t : Nat → Nat) (n : Nat) : Nat :=
  ((List.range n).map (fun j => if n % (j+1) = 0 then (j+1)*t (j+1) else 0)).sum
def forestRhs (f d : Nat → Nat) (n : Nat) : Nat :=
  ((List.range n).map (fun j => f (n-1-j) * d (j+1))).sum

def RecAt (f t d : Nat → Nat) (n : Nat) : Prop :=
  2*t n = treeRhs f n ∧ d n = divisorSum t n ∧ n*f n = forestRhs f d n
instance (f t d : Nat → Nat) (n : Nat) : Decidable (RecAt f t d n) :=
  inferInstanceAs (Decidable (_ = _ ∧ _ = _ ∧ _ = _))

theorem recurrence_unique (f t d g u e : Nat → Nat) (N : Nat)
    (hf0 : f 0 = g 0) (ht0 : t 0 = u 0) (hd0 : d 0 = e 0)
    (hf : ∀ n, 0<n → n≤N → RecAt f t d n)
    (hg : ∀ n, 0<n → n≤N → RecAt g u e n) :
    ∀ n, n≤N → f n = g n ∧ t n = u n ∧ d n = e n := by
  intro n
  induction n using Nat.strongRecOn with
  | ind n ih =>
    intro hn
    by_cases hz : n=0
    · subst n; exact ⟨hf0,ht0,hd0⟩
    have hp : 0<n := by omega
    have Hf := hf n hp hn
    have Hg := hg n hp hn
    have hfsmall (i : Nat) (hi : i<n) : f i=g i := (ih i hi (by omega)).1
    have htsmall (i : Nat) (hi : i<n) : t i=u i := (ih i hi (by omega)).2.1
    have hdsmall (i : Nat) (hi : i<n) : d i=e i := (ih i hi (by omega)).2.2
    have htr : treeRhs f n = treeRhs g n := by
      unfold treeRhs
      have hm : (List.range n).map (fun j => f j * f (n-1-j)) =
          (List.range n).map (fun j => g j * g (n-1-j)) := by
        apply List.map_congr_left
        intro j hj
        have hj' := List.mem_range.mp hj
        rw [hfsmall j hj', hfsmall (n-1-j) (by omega)]
      rw [hm, hfsmall ((n-1)/2) (by omega)]
    have ht : t n = u n := Nat.eq_of_mul_eq_mul_left (by decide : 0<2) (Hf.1.trans (htr.trans Hg.1.symm))
    have htle (i : Nat) (hi : i≤n) : t i=u i := by
      by_cases h : i=n
      · subst i; exact ht
      · exact htsmall i (by omega)
    have hdiv : divisorSum t n = divisorSum u n := by
      unfold divisorSum
      congr 1
      apply List.map_congr_left
      intro j hj
      have hj' := List.mem_range.mp hj
      rw [htle (j+1) (by omega)]
    have hd : d n = e n := Hf.2.1.trans (hdiv.trans Hg.2.1.symm)
    have hdle (i : Nat) (hi : i≤n) : d i=e i := by
      by_cases h : i=n
      · subst i; exact hd
      · exact hdsmall i (by omega)
    have hfr : forestRhs f d n = forestRhs g e n := by
      unfold forestRhs
      congr 1
      apply List.map_congr_left
      intro j hj
      have hj' := List.mem_range.mp hj
      rw [hfsmall (n-1-j) (by omega), hdle (j+1) (by omega)]
    exact ⟨Nat.eq_of_mul_eq_mul_left hp (Hf.2.2.trans (hfr.trans Hg.2.2.symm)), ht, hd⟩

#print axioms recurrence_unique
end Signed39
