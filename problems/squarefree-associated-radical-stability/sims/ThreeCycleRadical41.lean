import AssociatedRadicals6

namespace ThreeCycleRadical41
open AssociatedRadicals6

abbrev W := Fin 3
abbrev Demand15 := W → Demand
abbrev Budget := W → Nat

def sum3 (f : Budget) : Nat := f 0 + f 1 + f 2

theorem fin3_cases (i : W) : i=0 ∨ i=1 ∨ i=2 := by
  have h : i.val=0 ∨ i.val=1 ∨ i.val=2 := by
    have := i.isLt
    omega
  rcases h with h | h | h
  · exact Or.inl (Fin.ext h)
  · exact Or.inr (Or.inl (Fin.ext h))
  · exact Or.inr (Or.inr (Fin.ext h))

theorem sum3_mono {f g : Budget} (h : ∀ i, f i≤g i) : sum3 f≤sum3 g := by
  have h0 := h 0; have h1 := h 1; have h2 := h 2
  unfold sum3
  omega

def min5 (b : Demand) : Nat := min (b 0) (min (b 1) (min (b 2) (min (b 3) (b 4))))

theorem min5_le (b : Demand) (v : V) : min5 b≤b v := by
  rcases fin5_cases v with h | h | h | h | h <;> subst v <;> unfold min5 <;> omega

theorem min5_attained (b : Demand) : ∃ v, b v=min5 b := by
  unfold min5
  have h : ∀ a b : Nat, min a b = a ∨ min a b = b := by omega
  rcases h (b 0) (min (b 1) (min (b 2) (min (b 3) (b 4)))) with h0 | h0
  · exact ⟨0,h0.symm⟩
  rw [h0]
  rcases h (b 1) (min (b 2) (min (b 3) (b 4))) with h1 | h1
  · exact ⟨1,h1.symm⟩
  rw [h1]
  rcases h (b 2) (min (b 3) (b 4)) with h2 | h2
  · exact ⟨2,h2.symm⟩
  rw [h2]
  rcases h (b 3) (b 4) with h3 | h3
  · exact ⟨3,h3.symm⟩
  · exact ⟨4,h3.symm⟩

theorem min_edge (b : Demand) : 2*min5 b≤edgeMax b := by
  have h0 := min5_le b 0
  have h1 := min5_le b (next 0)
  have he := edge_le_max b 0
  omega

theorem min_edge_rigid (b : Demand) (h : edgeMax b=2*min5 b) : ∀ v, b v=min5 b := by
  intro v
  have h0 := min5_le b v
  have h1 := min5_le b (next v)
  have he := edge_le_max b v
  omega

theorem next_ne (v : V) : next v ≠ v := by
  rcases fin5_cases v with h | h | h | h | h <;> subst v <;> decide

def singletonDemand (b : Demand) (v : V) : Demand := fun w => if w=v then b v else 0

theorem singleton_bound (b : Demand) (v : V) : Colorable (singletonDemand b v) (b v) := by
  have hz : singletonDemand b v (next v)=0 := by simp [singletonDemand,next_ne v]
  have hm : edgeMax (singletonDemand b v)≤b v := by
    obtain ⟨w,hw⟩ := max_attained (singletonDemand b v)
    rw [←hw]
    by_cases hwv : w=v
    · subst w
      simp [singletonDemand,next_ne v]
    · simp [singletonDemand,hwv]
      split <;> omega
  exact colorable_mono (zero_colorable (singletonDemand b v) (next v) hz) (fun _ => Nat.le_refl _) hm

def Join3 (b : Demand15) (s : Nat) : Prop :=
  ∃ cs : W → List Color, sum3 (fun i => (cs i).length)≤s ∧ ∀ i, Schedule (b i) (cs i)

def Edge3 (b : Demand15) (e : W → V) : Demand15 :=
  fun i v => if v=e i ∨ v=next (e i) then b i v else 0

def FullFullSingle (b : Demand15) (j : W) (v : V) : Demand15 :=
  fun i => if i=j then singletonDemand (b i) v else b i

def replaceVal (F : Budget) (j : W) (m : Nat) : Budget := fun i => if i=j then m else F i

def Shape3 (b : Demand15) (s : Nat) : Prop :=
  (∀ e : W → V, Join3 (Edge3 b e) s) ∧
  (∀ j : W, ∀ v : V, ¬Join3 (FullFullSingle b j v) s)

theorem sum3_replace (F : Budget) (j : W) (m : Nat) :
    sum3 (replaceVal F j m)+F j=sum3 F+m := by
  rcases fin3_cases j with h | h | h <;> subst j <;> simp [sum3,replaceVal] <;> omega

theorem join3_bounds {b : Demand15} {s : Nat} {F : Budget}
    (hc : ∀ i, Colorable (b i) (F i)) (hs : sum3 F≤s) : Join3 b s := by
  classical
  let cs : W → List Color := fun i => Classical.choose (hc i)
  have hcs : ∀ i, (cs i).length≤F i ∧ Schedule (b i) (cs i) := fun i => Classical.choose_spec (hc i)
  exact ⟨cs,Nat.le_trans (sum3_mono (fun i => (hcs i).1)) hs,fun i => (hcs i).2⟩

theorem positive3 {b : Demand15} {s : Nat}
    (h : ∀ e : W → V, Join3 (Edge3 b e) s) : sum3 (fun i => edgeMax (b i))≤s := by
  classical
  let e : W → V := fun i => Classical.choose (max_attained (b i))
  have he : ∀ i, b i (e i)+b i (next (e i))=edgeMax (b i) := fun i => Classical.choose_spec (max_attained (b i))
  obtain ⟨cs,hlen,hcs⟩ := h e
  apply Nat.le_trans (sum3_mono ?_) hlen
  intro i
  have hlocal := schedule_edge_bound (hcs i) (e i)
  simp [Edge3] at hlocal
  rw [←he i]
  exact hlocal

theorem negative3 {b : Demand15} {s : Nat} {j : W}
    (h : ∀ v : V, ¬ Join3 (FullFullSingle b j v) s) :
    s < sum3 (replaceVal (fun i => B (edgeMax (b i))) j (min5 (b j))) := by
  obtain ⟨v,hv⟩ := min5_attained (b j)
  apply Classical.byContradiction
  intro hn
  apply h v
  apply join3_bounds (F := replaceVal (fun i => B (edgeMax (b i))) j (min5 (b j))) _ (by omega)
  intro i
  by_cases hi : i=j
  · subst i
    simpa [FullFullSingle,replaceVal,hv] using singleton_bound (b j) v
  · simpa [FullFullSingle,replaceVal,hi] using cycle_bound (b i)

-- All three budgets saturate simultaneously. This is stronger than excluding
-- multiples of 12: it forces a common odd demand and s=6 times that demand.
theorem budget_rigidity (M F m : Budget) (s : Nat)
    (hp : sum3 M≤s) (hf : ∀ i, 4*F i≤5*M i+2) (hm : ∀ i, 2*m i≤M i)
    (hn : ∀ i, s<sum3 (replaceVal F i (m i))) :
    ∃ k : Nat, s=12*k+6 ∧ ∀ i, M i=2*(2*k+1) ∧ m i=2*k+1 := by
  have hneg : ∀ i, s+F i<sum3 F+m i := by
    intro i
    have h := hn i
    have h' := sum3_replace F i (m i)
    omega
  have h0 := hneg 0; have h1 := hneg 1; have h2 := hneg 2
  have f0 := hf 0; have f1 := hf 1; have f2 := hf 2
  have m0 := hm 0; have m1 := hm 1; have m2 := hm 2
  have heq : sum3 M=s := by unfold sum3 at *; omega
  have hs : ∀ i, 4*F i=5*M i+2 ∧ 2*m i=M i ∧ s+F i+1=sum3 F+m i := by
    intro i
    rcases fin3_cases i with h | h | h <;> subst i <;> unfold sum3 at * <;> omega
  have hS0 := hs 0; have hS1 := hs 1; have hS2 := hs 2
  have hd : m 0=m 1 ∧ m 0=m 2 ∧ m 0%2=1 ∧ s=6*m 0 := by
    unfold sum3 at *
    omega
  refine ⟨m 0/2,by omega,?_⟩
  intro i
  have hi := hs i
  rcases fin3_cases i with h | h | h <;> subst i <;> omega

theorem shape3_necessary (b : Demand15) (s : Nat) (h : Shape3 b s) :
    ∃ k : Nat, s=12*k+6 ∧ ∀ i v, b i v=2*k+1 := by
  obtain ⟨k,hs,hk⟩ := budget_rigidity (fun i => edgeMax (b i))
    (fun i => B (edgeMax (b i))) (fun i => min5 (b i)) s
    (positive3 h.1) (fun i => B_ineq (edgeMax (b i))) (fun i => min_edge (b i))
    (fun i => negative3 (h.2 i))
  refine ⟨k,hs,?_⟩
  intro i v
  have hi := hk i
  have hrig := min_edge_rigid (b i) (by omega : edgeMax (b i)=2*min5 (b i)) v
  omega

theorem shape3_uniform (k : Nat) : Shape3 (fun _ _ => 2*k+1) (12*k+6) := by
  constructor
  · intro e
    apply join3_bounds (F := fun _ => 2*(2*k+1))
    · intro i
      exact uniform_edge_colorable (2*k+1) (e i)
    · simp [sum3]; omega
  · intro j v h
    obtain ⟨cs,hlen,hcs⟩ := h
    have hb : ∀ i, i≠j → 5*k+3≤(cs i).length := by
      intro i hij
      have hm := schedule_mass_bound (hcs i)
      simp [FullFullSingle,hij,sum5] at hm
      omega
    have hj : 2*k+1≤(cs j).length := by
      have hv := (hcs j).2 v
      simp [FullFullSingle,singletonDemand] at hv
      have hc : countAt (cs j) v≤(cs j).length := List.countP_le_length
      omega
    have hp : ∀ i, replaceVal (fun _ => 5*k+3) j (2*k+1) i≤(cs i).length := by
      intro i
      by_cases hi : i=j
      · subst i; simpa [replaceVal] using hj
      · simpa [replaceVal,hi] using hb i hi
    have hsum := sum3_mono hp
    have ht := sum3_replace (fun _ => 5*k+3) j (2*k+1)
    have heq : sum3 (fun _ => 5*k+3)=15*k+9 := by simp [sum3]; omega
    omega

theorem shape3_iff (b : Demand15) (s : Nat) :
    Shape3 b s ↔ ∃ k : Nat, s=12*k+6 ∧ ∀ i v, b i v=2*k+1 := by
  constructor
  · exact shape3_necessary b s
  · rintro ⟨k,hs,hb⟩
    have he : b=(fun _ _ => 2*k+1) := by funext i v; exact hb i v
    rw [hs,he]
    exact shape3_uniform k

#print axioms budget_rigidity
#print axioms shape3_iff
end ThreeCycleRadical41
