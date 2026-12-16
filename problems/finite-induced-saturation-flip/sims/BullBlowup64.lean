import Std

namespace BullBlowup64

inductive BullV | a | b | c | d | e deriving DecidableEq, Repr

def bullAdj : BullV -> BullV -> Bool
  | .a, .b => true | .b, .a => true
  | .a, .c => true | .c, .a => true
  | .b, .c => true | .c, .b => true
  | .a, .d => true | .d, .a => true
  | .b, .e => true | .e, .b => true
  | _, _ => false

def NoTrueTwins {V : Type} [DecidableEq V] (A : V -> V -> Bool) : Prop :=
  forall u v, u ≠ v -> A u v = true ->
    exists w, w ≠ u /\ w ≠ v /\ A u w ≠ A v w

theorem bull_no_true_twins : NoTrueTwins bullAdj := by
  intro u v huv hadj
  cases u <;> cases v <;> simp [bullAdj] at hadj
  all_goals
    first
    | exact ⟨.d, by decide, by decide, by decide⟩
    | exact ⟨.e, by decide, by decide, by decide⟩
    | exact ⟨.a, by decide, by decide, by decide⟩
    | exact ⟨.b, by decide, by decide, by decide⟩

inductive BullOrIso (t : Nat) | bull (v : BullV) | iso (i : Fin t) deriving DecidableEq, Repr

def bullOrIsoAdj {t : Nat} : BullOrIso t -> BullOrIso t -> Bool
  | .bull u, .bull v => bullAdj u v
  | _, _ => false

theorem bull_plus_isolates_no_true_twins {t : Nat} :
    NoTrueTwins (bullOrIsoAdj (t := t)) := by
  intro u v huv hadj
  cases u with
  | bull u =>
    cases v with
    | bull v =>
      have huv' : u ≠ v := by
        intro h
        apply huv
        cases h
        rfl
      have hadj' : bullAdj u v = true := by simpa [bullOrIsoAdj] using hadj
      obtain ⟨w, hwu, hwv, hdiff⟩ := bull_no_true_twins u v huv' hadj'
      exact ⟨.bull w, by simpa using hwu, by simpa using hwv, by simpa [bullOrIsoAdj] using hdiff⟩
    | iso i => simp [bullOrIsoAdj] at hadj
  | iso i =>
    cases v with
    | bull v => simp [bullOrIsoAdj] at hadj
    | iso j => simp [bullOrIsoAdj] at hadj

inductive BullPlusIsoV | a | b | c | d | e | iso deriving DecidableEq, Repr

def bullPlusIsoAdj : BullPlusIsoV -> BullPlusIsoV -> Bool
  | .a, .b => true | .b, .a => true
  | .a, .c => true | .c, .a => true
  | .b, .c => true | .c, .b => true
  | .a, .d => true | .d, .a => true
  | .b, .e => true | .e, .b => true
  | _, _ => false

theorem bull_plus_isolate_no_true_twins : NoTrueTwins bullPlusIsoAdj := by
  intro u v huv hadj
  cases u <;> cases v <;> simp [bullPlusIsoAdj] at hadj
  all_goals
    first
    | exact ⟨.d, by decide, by decide, by decide⟩
    | exact ⟨.e, by decide, by decide, by decide⟩
    | exact ⟨.a, by decide, by decide, by decide⟩
    | exact ⟨.b, by decide, by decide, by decide⟩

inductive BullPlus3IsoV | bull (v : BullV) | i0 | i1 | i2 deriving DecidableEq, Repr

def bullPlus3IsoAdj : BullPlus3IsoV -> BullPlus3IsoV -> Bool
  | .bull u, .bull v => bullAdj u v
  | _, _ => false

theorem bull_plus_three_isolates_no_true_twins : NoTrueTwins bullPlus3IsoAdj := by
  intro u v huv hadj
  cases u with
  | bull u =>
    cases v with
    | bull v =>
      have huv' : u ≠ v := by
        intro h
        apply huv
        cases h
        rfl
      have hadj' : bullAdj u v = true := by simpa [bullPlus3IsoAdj] using hadj
      obtain ⟨w, hwu, hwv, hdiff⟩ := bull_no_true_twins u v huv' hadj'
      exact ⟨.bull w, by simpa using hwu, by simpa using hwv, by simpa [bullPlus3IsoAdj] using hdiff⟩
    | i0 => simp [bullPlus3IsoAdj] at hadj
    | i1 => simp [bullPlus3IsoAdj] at hadj
    | i2 => simp [bullPlus3IsoAdj] at hadj
  | i0 => cases v <;> simp [bullPlus3IsoAdj] at hadj
  | i1 => cases v <;> simp [bullPlus3IsoAdj] at hadj
  | i2 => cases v <;> simp [bullPlus3IsoAdj] at hadj

def BlowAdj {n : Nat} (E : Fin n -> Fin n -> Bool)
    (x y : Fin n × Nat) : Bool :=
  if x.1 = y.1 then decide (x.2 ≠ y.2) else E x.1 y.1

def IsInducedEmbedding {V : Type} [DecidableEq V] {n : Nat}
    (T : V -> V -> Bool) (E : Fin n -> Fin n -> Bool)
    (f : V -> Fin n × Nat) : Prop :=
  Function.Injective f /\ forall i j, T i j = BlowAdj E (f i) (f j)

def IsInducedBaseEmbedding {V : Type} [DecidableEq V] {n : Nat}
    (T : V -> V -> Bool) (E : Fin n -> Fin n -> Bool)
    (g : V -> Fin n) : Prop :=
  Function.Injective g /\ forall i j, i ≠ j -> T i j = E (g i) (g j)

theorem clique_blowup_embedding_projects {V : Type} [DecidableEq V] {n : Nat}
    (T : V -> V -> Bool) (E : Fin n -> Fin n -> Bool)
    (hTwinFree : NoTrueTwins T) (f : V -> Fin n × Nat)
    (hEmb : IsInducedEmbedding T E f) :
    Function.Injective (fun i => (f i).1) := by
  intro i j hbase
  by_cases hij : i = j
  · exact hij
  · have hclone : (f i).2 ≠ (f j).2 := by
      intro heq
      apply hij
      apply hEmb.1
      exact Prod.ext hbase heq
    have hEdge : T i j = true := by
      calc
        T i j = BlowAdj E (f i) (f j) := hEmb.2 i j
        _ = true := by simp [BlowAdj, hbase, hclone]
    have hSameNeighborhood : forall w, w ≠ i -> w ≠ j -> T i w = T j w := by
      intro w hwi hwj
      by_cases hbaseW : (f w).1 = (f i).1
      · have hwiClone : (f i).2 ≠ (f w).2 := by
          intro heq
          apply hwi
          apply hEmb.1
          exact Prod.ext hbaseW heq.symm
        have hfjw : (f j).1 = (f w).1 := hbase.symm.trans hbaseW.symm
        have hwjClone : (f j).2 ≠ (f w).2 := by
          intro heq
          apply hwj
          apply hEmb.1
          exact Prod.ext hfjw.symm heq.symm
        have hbaseWi : (f i).1 = (f w).1 := hbaseW.symm
        have hLeft : T i w = true := by
          calc
            T i w = BlowAdj E (f i) (f w) := hEmb.2 i w
            _ = true := by simp [BlowAdj, hbaseWi, hwiClone]
        have hRight : T j w = true := by
          calc
            T j w = BlowAdj E (f j) (f w) := hEmb.2 j w
            _ = true := by simp [BlowAdj, hfjw, hwjClone]
        exact hLeft.trans hRight.symm
      · have hbaseW' : (f w).1 ≠ (f j).1 := by
          intro h
          apply hbaseW
          exact h.trans hbase.symm
        have hbaseWi : (f i).1 ≠ (f w).1 := by
          intro h
          apply hbaseW
          exact h.symm
        have hbaseWj : (f j).1 ≠ (f w).1 := by
          intro h
          apply hbaseW'
          exact h.symm
        have hE : E (f i).1 (f w).1 = E (f j).1 (f w).1 := by
          change (f i).1 = (f j).1 at hbase
          rw [hbase]
        calc
          T i w = BlowAdj E (f i) (f w) := hEmb.2 i w
          _ = E (f i).1 (f w).1 := by simp [BlowAdj, hbaseWi]
          _ = E (f j).1 (f w).1 := hE
          _ = BlowAdj E (f j) (f w) := by simp [BlowAdj, hbaseWj]
          _ = T j w := (hEmb.2 j w).symm
    obtain ⟨w, hwi, hwj, hdiff⟩ := hTwinFree i j hij hEdge
    exact False.elim (hdiff (hSameNeighborhood w hwi hwj))

theorem clique_blowup_embedding_projects_base {V : Type} [DecidableEq V] {n : Nat}
    (T : V -> V -> Bool) (E : Fin n -> Fin n -> Bool)
    (hTwinFree : NoTrueTwins T) (f : V -> Fin n × Nat)
    (hEmb : IsInducedEmbedding T E f) :
    IsInducedBaseEmbedding T E (fun i => (f i).1) := by
  have hinj := clique_blowup_embedding_projects T E hTwinFree f hEmb
  constructor
  · exact hinj
  · intro i j hij
    have hbase : (f i).1 ≠ (f j).1 := by
      intro h
      exact hij (hinj h)
    simpa [BlowAdj, hbase] using hEmb.2 i j

theorem bull_copy_projects_from_clique_blowup {n : Nat}
    (E : Fin n -> Fin n -> Bool) (f : BullV -> Fin n × Nat)
    (hEmb : IsInducedEmbedding bullAdj E f) :
    IsInducedBaseEmbedding bullAdj E (fun i => (f i).1) :=
  clique_blowup_embedding_projects_base bullAdj E bull_no_true_twins f hEmb

theorem bull_plus_isolate_copy_projects_from_clique_blowup {n : Nat}
    (E : Fin n -> Fin n -> Bool) (f : BullPlusIsoV -> Fin n × Nat)
    (hEmb : IsInducedEmbedding bullPlusIsoAdj E f) :
    IsInducedBaseEmbedding bullPlusIsoAdj E (fun i => (f i).1) :=
  clique_blowup_embedding_projects_base bullPlusIsoAdj E bull_plus_isolate_no_true_twins f hEmb

theorem bull_plus_isolates_copy_projects_from_clique_blowup {t n : Nat}
    (E : Fin n -> Fin n -> Bool) (f : BullOrIso t -> Fin n × Nat)
    (hEmb : IsInducedEmbedding (bullOrIsoAdj (t := t)) E f) :
    IsInducedBaseEmbedding (bullOrIsoAdj (t := t)) E (fun i => (f i).1) :=
  clique_blowup_embedding_projects_base (bullOrIsoAdj (t := t)) E
    (bull_plus_isolates_no_true_twins (t := t)) f hEmb

theorem bull_plus_three_isolates_copy_projects_from_clique_blowup {n : Nat}
    (E : Fin n -> Fin n -> Bool) (f : BullPlus3IsoV -> Fin n × Nat)
    (hEmb : IsInducedEmbedding bullPlus3IsoAdj E f) :
    IsInducedBaseEmbedding bullPlus3IsoAdj E (fun i => (f i).1) :=
  clique_blowup_embedding_projects_base bullPlus3IsoAdj E bull_plus_three_isolates_no_true_twins f hEmb

def BlowIndependent {V : Type} [DecidableEq V] {n : Nat}
    (E : Fin n -> Fin n -> Bool) (f : V -> Fin n × Nat) : Prop :=
  Function.Injective f /\ forall i j, i ≠ j -> BlowAdj E (f i) (f j) = false

def BaseIndependent {V : Type} [DecidableEq V] {n : Nat}
    (E : Fin n -> Fin n -> Bool) (g : V -> Fin n) : Prop :=
  Function.Injective g /\ forall i j, i ≠ j -> E (g i) (g j) = false

theorem clique_blowup_independent_projects {V : Type} [DecidableEq V] {n : Nat}
    (E : Fin n -> Fin n -> Bool) (f : V -> Fin n × Nat)
    (hInd : BlowIndependent E f) :
    Function.Injective (fun i => (f i).1) /\
      (forall i j, i ≠ j -> E (f i).1 (f j).1 = false) := by
  constructor
  · intro i j hbase
    by_cases hij : i = j
    · exact hij
    · have hclone : (f i).2 ≠ (f j).2 := by
        intro heq
        apply hij
        apply hInd.1
        exact Prod.ext hbase heq
      have h := hInd.2 i j hij
      simp [BlowAdj, hbase, hclone] at h
  · intro i j hij
    by_cases hbase : (f i).1 = (f j).1
    · have hclone : (f i).2 ≠ (f j).2 := by
        intro heq
        apply hij
        apply hInd.1
        exact Prod.ext hbase heq
      have h := hInd.2 i j hij
      simp [BlowAdj, hbase, hclone] at h
    · simpa [BlowAdj, hbase] using hInd.2 i j hij

theorem clique_blowup_independent_lifts {V : Type} [DecidableEq V] {n : Nat}
    (E : Fin n -> Fin n -> Bool) (g : V -> Fin n)
    (hInd : BaseIndependent E g) :
    BlowIndependent E (fun i => (g i, 0)) := by
  constructor
  · intro i j hEq
    have hbase : g i = g j := congrArg Prod.fst hEq
    exact hInd.1 hbase
  · intro i j hij
    have hbase : g i ≠ g j := by
      intro h
      exact hij (hInd.1 h)
    simpa [BlowAdj, hbase] using hInd.2 i j hij

#print axioms bull_no_true_twins
#print axioms bull_plus_isolates_no_true_twins
#print axioms bull_plus_isolate_no_true_twins
#print axioms bull_plus_three_isolates_no_true_twins
#print axioms clique_blowup_embedding_projects
#print axioms clique_blowup_embedding_projects_base
#print axioms bull_copy_projects_from_clique_blowup
#print axioms bull_plus_isolate_copy_projects_from_clique_blowup
#print axioms bull_plus_three_isolates_copy_projects_from_clique_blowup
#print axioms bull_plus_isolates_copy_projects_from_clique_blowup
#print axioms clique_blowup_independent_projects
#print axioms clique_blowup_independent_lifts

end BullBlowup64
