import Std
namespace ClawSplit115

-- Literal graph semantics: standard domination includes the vertices in S.
def Dominates {V : Type} (adj : V → V → Prop) (s : V → Prop) : Prop :=
  ∀ v, ¬ s v → ∃ w, adj v w ∧ s w

def Good {V : Type} (adj : V → V → Prop) (three : V → Prop) (c : V → Bool) : Prop :=
  (∀ v, ∃ w, adj v w ∧ c w ≠ c v) ∧
  (∀ v, three v → ∃ w, adj v w ∧ c w = c v)

theorem literal_source {V : Type} (adj : V → V → Prop) (three : V → Prop) (c : V → Bool) :
  Good adj three c ↔
    Dominates adj (fun v => c v = true) ∧
    Dominates adj (fun v => c v = false) ∧
    (∀ v, three v → ∃ w, adj v w ∧ c w = c v) := by
  constructor
  · rintro ⟨hop,hsame⟩
    refine ⟨?_,?_,hsame⟩
    · intro v hv
      obtain ⟨w,ha,hne⟩ := hop v
      refine ⟨w,ha,?_⟩
      cases hcv : c v <;> cases hcw : c w <;> simp_all
    · intro v hv
      obtain ⟨w,ha,hne⟩ := hop v
      refine ⟨w,ha,?_⟩
      cases hcv : c v <;> cases hcw : c w <;> simp_all
  · rintro ⟨ht,hf,hsame⟩
    refine ⟨?_,hsame⟩
    intro v
    cases hv : c v
    · obtain ⟨w,ha,hw⟩ := ht v (by simp [hv])
      exact ⟨w,ha,by simp [hw]⟩
    · obtain ⟨w,ha,hw⟩ := hf v (by simp [hv])
      exact ⟨w,ha,by simp [hw]⟩

-- A path has no monochromatic triple centered at an interior vertex.
def GoodPath (n : Nat) (c : Nat → Bool) : Prop :=
  ∀ i, 0 < i → i < n → (c (i-1) ≠ c i ∨ c (i+1) ≠ c i)

def Double (n : Nat) : Prop := ∃ c : Nat → Bool,
  GoodPath n c ∧ c 0 = c 1 ∧ c (n-1) = c n

def alt (a : Bool) (i : Nat) : Bool := if i % 2 = 0 then a else !a

theorem alt_adj (a : Bool) (i : Nat) : alt a (i+1) ≠ alt a i := by
  by_cases h : i % 2 = 0
  · have hh : (i+1)%2 ≠ 0 := by omega
    simp [alt,h,hh]
  · have hh : (i+1)%2 = 0 := by omega
    simp [alt,h,hh]

theorem double_two_impossible : ¬ Double 2 := by
  rintro ⟨c,h,h0,h1⟩
  have t := h 1 (by decide) (by decide)
  simp at h1 t
  exact t.elim (fun h => h h0) (fun h => h h1.symm)

theorem double_long (n : Nat) (hn : 3 ≤ n) : Double n := by
  refine ⟨fun i => if i = 0 then false else if i = n then alt false (n-2) else alt false (i-1), ?_, ?_, ?_⟩
  · intro i hi hin
    by_cases h : i = 1
    · subst i
      right
      simp [alt,show 1 ≠ n by omega,show 2 ≠ n by omega]
    · left
      have h1 : i-1 ≠ 0 := by omega
      have h2 : i-1 ≠ n := by omega
      have h3 : i ≠ 0 := by omega
      have h4 : i ≠ n := by omega
      have he : i-1-1+1 = i-1 := by omega
      simpa [h1,h2,h3,h4,he] using Ne.symm (alt_adj false (i-1-1))
  · simp [alt,show 1 ≠ n by omega]
  · have h1 : n-1 ≠ 0 := by omega
    have h2 : n-1 ≠ n := by omega
    have h3 : n-1-1 = n-2 := by omega
    simp [h1,h2,h3,show n ≠ 0 by omega]

theorem double_iff (n : Nat) (hn : 1 ≤ n) : Double n ↔ n ≠ 2 := by
  constructor
  · intro h he
    subst n
    exact double_two_impossible h
  · intro h
    by_cases h1 : n = 1
    · subst n
      exact ⟨fun _ => false, (fun i hi hin => by omega),rfl,rfl⟩
    · exact double_long n (by omega)

def LeafDemand (n : Nat) : Prop := ∃ c : Nat → Bool,
  GoodPath n c ∧ c 0 = c 1 ∧ c (n-1) ≠ c n

theorem leaf_iff (n : Nat) (hn : 1 ≤ n) : LeafDemand n ↔ 2 ≤ n := by
  constructor
  · rintro ⟨c,_,h0,h1⟩
    by_cases h : 2 ≤ n
    · exact h
    · have he : n = 1 := by omega
      subst n
      exact False.elim (h1 h0)
  · intro h
    refine ⟨fun i => if i = 0 then false else alt false (i-1), ?_, ?_, ?_⟩
    · intro i hi hin
      by_cases he : i = 1
      · subst i
        right
        simp [alt]
      · left
        have h1 : i-1 ≠ 0 := by omega
        have h2 : i ≠ 0 := by omega
        have he' : i-1-1+1 = i-1 := by omega
        simpa [h1,h2,he'] using Ne.symm (alt_adj false (i-1-1))
    · simp [alt]
    · have h1 : n-1 ≠ 0 := by omega
      have h2 : n ≠ 0 := by omega
      have he : n-1-1+1 = n-1 := by omega
      simpa [h1,h2,he] using Ne.symm (alt_adj false (n-1-1))

-- Each split full triangle has to choose one of the eligible paths;
-- a twice-demanded length-two edge is forbidden.  Thus choices inject
-- into the edge set.  A tree with n vertices has n-1 such edges.
theorem fin_injection_bound {n m : Nat} (f : Fin n → Fin m)
    (hinj : ∀ a b, f a = f b → a = b) : n ≤ m := by
  have hn : ((List.finRange n).map f).Nodup := by
    rw [List.Nodup, List.pairwise_map]
    exact (List.nodup_finRange n).imp (fun h he => h (hinj _ _ he))
  have hs : (List.finRange n).map f ⊆ List.finRange m := by
    intro x _
    exact List.mem_finRange x
  simpa using hn.length_le_of_subset hs

theorem tree_deficit (n : Nat) (hn : 0 < n) :
    ¬ ∃ f : Fin n → Fin (n-1), ∀ a b, f a = f b → a = b := by
  rintro ⟨f,hi⟩
  have h := fin_injection_bound f hi
  omega

#print axioms literal_source
#print axioms alt_adj
#print axioms double_two_impossible
#print axioms double_long
#print axioms double_iff
#print axioms leaf_iff
#print axioms fin_injection_bound
#print axioms tree_deficit
end ClawSplit115
