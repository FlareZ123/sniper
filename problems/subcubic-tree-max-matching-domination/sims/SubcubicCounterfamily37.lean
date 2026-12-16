import Std

namespace SubcubicCounterfamily37

/-! Finite simple graphs, explicit rooted tree and perfect matching.
The parameter r is the number of eight-vertex blocks minus two.
The number of branching blocks is r+2; the number of leaf blocks is r+4.
All statements below quantify over arbitrary r, not a bounded census. -/

abbrev Vertex (r : Nat) := Sum (Fin (r+2) × Fin 8) (Fin (r+4) × Fin 5)

def B {r : Nat} (i : Fin (r+2)) (v : Fin 8) : Vertex r := .inl (i,v)
def A {r : Nat} (i : Fin (r+4)) (v : Fin 5) : Vertex r := .inr (i,v)

def bPar (v : Fin 8) : Option (Fin 8) :=
  match v.val with
  | 0 => some 1 | 1 => some 2 | 2 => some 3 | 3 => none
  | 4 => some 1 | 5 => some 0 | 6 => some 5 | _ => some 0

def aPar (v : Fin 5) : Option (Fin 5) :=
  match v.val with
  | 0 => none | 1 => some 0 | 2 => some 1 | 3 => some 1 | _ => some 0

def bDepth (v : Fin 8) : Nat :=
  match v.val with
  | 0 => 3 | 1 => 2 | 2 => 1 | 3 => 0 | 4 => 3 | 5 => 4 | 6 => 5 | _ => 4

def aDepth (v : Fin 5) : Nat :=
  match v.val with
  | 0 => 0 | 1 => 1 | 2 => 2 | 3 => 2 | _ => 1

def bFirst (r : Nat) : Fin (r+2) := ⟨0, by omega⟩
def bLast (r : Nat) : Fin (r+2) := ⟨r+1, by omega⟩
def aLeft (r : Nat) : Fin (r+4) := ⟨r+2, by omega⟩
def aRight (r : Nat) : Fin (r+4) := ⟨r+3, by omega⟩
def aOfB {r : Nat} (i : Fin (r+2)) : Fin (r+4) := ⟨i.val, by omega⟩

def attach {r : Nat} (j : Fin (r+4)) : Vertex r :=
  if h : j.val < r+2 then B ⟨j.val,h⟩ 5
  else if j.val = r+2 then B (bFirst r) 3
  else B (bLast r) 3

def parent {r : Nat} : Vertex r → Option (Vertex r)
  | .inl (i,v) =>
    match bPar v with
    | some w => some (B i w)
    | none => if h : 0<i.val then some (B ⟨i.val-1, by omega⟩ 3) else none
  | .inr (i,v) =>
    match aPar v with
    | some w => some (A i w)
    | none => some (attach i)

def root (r : Nat) : Vertex r := B (bFirst r) 3

def height {r : Nat} : Vertex r → Nat
  | .inl (i,v) => 8*i.val + bDepth v
  | .inr (_,v) => 8*(r+2) + aDepth v

def TreeAdj {r : Nat} (v w : Vertex r) : Prop := parent v = some w ∨ parent w = some v

theorem tree_symm {r : Nat} (v w : Vertex r) : TreeAdj v w → TreeAdj w v := Or.symm

theorem bCases (v : Fin 8) : v=0 ∨ v=1 ∨ v=2 ∨ v=3 ∨ v=4 ∨ v=5 ∨ v=6 ∨ v=7 := by omega
theorem aCases (v : Fin 5) : v=0 ∨ v=1 ∨ v=2 ∨ v=3 ∨ v=4 := by omega

theorem bPar_depth : ∀ v w : Fin 8, bPar v=some w → bDepth w < bDepth v := by decide
theorem aPar_depth : ∀ v w : Fin 5, aPar v=some w → aDepth w < aDepth v := by decide
theorem bPar_none : ∀ v : Fin 8, bPar v=none ↔ v=3 := by decide
theorem aPar_none : ∀ v : Fin 5, aPar v=none ↔ v=0 := by decide
theorem bDepth_bound : ∀ v : Fin 8, bDepth v ≤ 5 := by decide

theorem attach_height {r : Nat} (i : Fin (r+4)) : height (attach i) < 8*(r+2) := by
  unfold attach
  split
  · change 8*i.val+4 < 8*(r+2)
    omega
  · split
    · change 0 < 8*(r+2)
      omega
    · change 8*(r+1) < 8*(r+2)
      omega

theorem parent_lower {r : Nat} {v w : Vertex r} (h : parent v=some w) : height w < height v := by
  cases v with
  | inl p =>
    rcases p with ⟨i,v⟩
    simp only [parent] at h
    split at h
    · rename_i u hu
      have hd := bPar_depth v u hu
      have hw : w=B i u := Option.some.inj h.symm
      subst w
      simp [height,B]
      omega
    · rename_i hv
      have hv' := (bPar_none v).mp hv
      subst v
      split at h
      · have hw := Option.some.inj h.symm
        subst w
        simp [height,B,bDepth]
        omega
      · contradiction
  | inr p =>
    rcases p with ⟨i,v⟩
    simp only [parent] at h
    split at h
    · rename_i u hu
      have hd := aPar_depth v u hu
      have hw : w=A i u := Option.some.inj h.symm
      subst w
      simp [height,A]
      omega
    · have hw := Option.some.inj h.symm
      subst w
      have ha := attach_height i
      change height (attach i) < 8*(r+2)+aDepth v
      omega

theorem parent_none_iff {r : Nat} (v : Vertex r) : parent v=none ↔ v=root r := by
  cases v with
  | inl p =>
    rcases p with ⟨i,v⟩
    simp only [parent,root,B,Sum.inl.injEq,Prod.mk.injEq]
    split
    · rename_i u hu
      have hn : v≠3 := by
        intro h
        subst v
        have hnone : bPar (3:Fin 8)=none := by decide
        rw [hnone] at hu
        contradiction
      simp [hn]
    · rename_i hv
      have hv' := (bPar_none v).mp hv
      subst v
      split
      · rename_i hi
        have hn : i≠bFirst r := by intro h; subst i; simp [bFirst] at hi
        simp [hn]
      · rename_i hi
        have he : i=bFirst r := by apply Fin.ext; change i.val=0; omega
        simp [he]
  | inr p =>
    rcases p with ⟨i,v⟩
    simp only [parent,root,B,reduceCtorEq]
    split <;> simp

theorem tree_loopless {r : Nat} (v : Vertex r) : ¬TreeAdj v v := by
  intro h
  have hh : parent v=some v := h.elim id id
  exact Nat.lt_irrefl _ (parent_lower hh)

/-- A finite undirected graph is connected when every vertex is reachable by
an edge walk. Cycle-freeness below uses injectively indexed simple cycles. -/
inductive Reach {α : Type} (adj : α → α → Prop) : α → α → Prop where
  | refl (a : α) : Reach adj a a
  | step {a b c} : Reach adj a b → adj b c → Reach adj a c

theorem reach_trans {α : Type} {adj : α → α → Prop} {a b c : α}
    (h : Reach adj a b) (h' : Reach adj b c) : Reach adj a c := by
  induction h' with
  | refl => exact h
  | step _ he ih => exact Reach.step ih he

theorem reach_symm {α : Type} {adj : α → α → Prop}
    (hs : ∀ a b, adj a b → adj b a) {a b : α} (h : Reach adj a b) : Reach adj b a := by
  induction h with
  | refl => exact Reach.refl _
  | step _ he ih => exact reach_trans (Reach.step (Reach.refl _) (hs _ _ he)) ih

theorem root_reach {r : Nat} (v : Vertex r) : Reach TreeAdj (root r) v := by
  cases hp : parent v with
  | none =>
    have he := (parent_none_iff v).mp hp
    subst v
    exact Reach.refl _
  | some w => exact Reach.step (root_reach w) (Or.inr hp)
termination_by height v
decreasing_by exact parent_lower hp

theorem tree_connected {r : Nat} (v w : Vertex r) : Reach TreeAdj v w :=
  reach_trans (reach_symm tree_symm (root_reach v)) (root_reach w)

def next {k : Nat} (hk : 3≤k) (i : Fin k) : Fin k :=
  ⟨if i.val+1<k then i.val+1 else 0, by split <;> omega⟩
def prev {k : Nat} (hk : 3≤k) (i : Fin k) : Fin k :=
  ⟨if 0<i.val then i.val-1 else k-1, by split <;> omega⟩

theorem next_prev {k : Nat} (hk : 3≤k) (i : Fin k) : next hk (prev hk i)=i := by
  apply Fin.ext
  simp [next,prev]
  split <;> split <;> omega

theorem prev_next_ne {k : Nat} (hk : 3≤k) (i : Fin k) : prev hk i≠next hk i := by
  intro h
  have hv := congrArg Fin.val h
  simp [next,prev] at hv
  split at hv <;> split at hv <;> omega

theorem fin_max {k : Nat} (hk : 0<k) (f : Fin k → Nat) : ∃ i, ∀ j, f j ≤ f i := by
  induction k with
  | zero => omega
  | succ k ih =>
    by_cases h : k=0
    · subst k
      refine ⟨0,?_⟩
      intro j
      have hj : j=0 := by omega
      rw [hj]
      exact Nat.le_refl _
    · obtain ⟨i,hi⟩ := ih (by omega) (fun j => f j.castSucc)
      by_cases hl : f (Fin.last k) ≤ f i.castSucc
      · refine ⟨i.castSucc,?_⟩
        intro j
        by_cases hj : j.val<k
        · let jj : Fin k := ⟨j.val,hj⟩
          have he : jj.castSucc=j := by apply Fin.ext; rfl
          simpa [he] using hi jj
        · have he : j=Fin.last k := by apply Fin.ext; simp; omega
          simpa [he] using hl
      · refine ⟨Fin.last k,?_⟩
        intro j
        by_cases hj : j.val<k
        · let jj : Fin k := ⟨j.val,hj⟩
          have he : jj.castSucc=j := by apply Fin.ext; rfl
          have hh := hi jj
          rw [he] at hh
          omega
        · have he : j=Fin.last k := by apply Fin.ext; simp; omega
          simp [he]

/-- A simple cycle of length >=3 is an injective cyclic sequence with all
successive vertices adjacent. This excludes every ordinary simple cycle. -/
def HasCycle {α : Type} (adj : α → α → Prop) : Prop :=
  ∃ (k : Nat) (hk : 3≤k) (c : Fin k → α),
    (∀ i j, c i=c j → i=j) ∧ ∀ i, adj (c i) (c (next hk i))

theorem tree_acyclic (r : Nat) : ¬HasCycle (TreeAdj (r:=r)) := by
  rintro ⟨k,hk,c,hinj,hedge⟩
  obtain ⟨i,hi⟩ := fin_max (by omega : 0<k) (fun j => height (c j))
  have he1 := hedge i
  have he2 := tree_symm _ _ (hedge (prev hk i))
  rw [next_prev] at he2
  have hp1 : parent (c i)=some (c (next hk i)) := by
    rcases he1 with h|h
    · exact h
    · have hh := parent_lower h
      have hh' := hi (next hk i)
      omega
  have hp2 : parent (c i)=some (c (prev hk i)) := by
    rcases he2 with h|h
    · exact h
    · have hh := parent_lower h
      have hh' := hi (prev hk i)
      omega
  have he := hinj _ _ (Option.some.inj (hp2.symm.trans hp1))
  exact prev_next_ne hk i he


/-! Actual neighbor-list certificate, not a mere degree-sum identity. -/
def bNbr (v : Fin 8) : List (Fin 8) :=
  match v.val with
  | 0 => [1,5,7] | 1 => [0,2,4] | 2 => [1,3] | 3 => [2]
  | 4 => [1] | 5 => [0,6] | 6 => [5] | _ => [0]
def aNbr (v : Fin 5) : List (Fin 5) :=
  match v.val with
  | 0 => [1,4] | 1 => [0,2,3] | 2 => [1] | 3 => [1] | _ => [0]

def leftNbr {r : Nat} (i : Fin (r+2)) : Vertex r :=
  if h : 0<i.val then B ⟨i.val-1, by omega⟩ 3 else A (aLeft r) 0
def rightNbr {r : Nat} (i : Fin (r+2)) : Vertex r :=
  if h : i.val+1<r+2 then B ⟨i.val+1,h⟩ 3 else A (aRight r) 0

def neighbors {r : Nat} : Vertex r → List (Vertex r)
  | .inl (i,v) => (bNbr v).map (B i) ++
      if v=3 then [leftNbr i,rightNbr i] else if v=5 then [A (aOfB i) 0] else []
  | .inr (i,v) => (aNbr v).map (A i) ++ if v=0 then [attach i] else []

theorem bPar_neighbors : ∀ v w : Fin 8, bPar v=some w → w∈bNbr v ∧ v∈bNbr w := by decide
theorem aPar_neighbors : ∀ v w : Fin 5, aPar v=some w → w∈aNbr v ∧ v∈aNbr w := by decide

theorem bNbr_parent : ∀ v w : Fin 8, w∈bNbr v → bPar v=some w ∨ bPar w=some v := by decide
theorem aNbr_parent : ∀ v w : Fin 5, w∈aNbr v → aPar v=some w ∨ aPar w=some v := by decide

theorem bNbr_length : ∀ v : Fin 8, (bNbr v).length + (if v=3 then 2 else if v=5 then 1 else 0) ≤ 3 := by decide
theorem aNbr_length : ∀ v : Fin 5, (aNbr v).length + (if v=0 then 1 else 0) ≤ 3 := by decide

theorem neighbors_length {r : Nat} (v : Vertex r) : (neighbors v).length≤3 := by
  cases v with
  | inl p =>
    rcases p with ⟨i,v⟩
    have h := bNbr_length v
    simp only [neighbors,List.length_append,List.length_map]
    by_cases h3 : v=3
    · subst v
      change 3≤3
      omega
    · by_cases h5 : v=5
      · subst v
        change 3≤3
        omega
      · simp only [ite_eq_right h3,ite_eq_right h5,List.length_nil,Nat.add_zero] at *
        exact h
  | inr p =>
    rcases p with ⟨i,v⟩
    have h := aNbr_length v
    simp only [neighbors,List.length_append,List.length_map]
    split <;> simp_all

theorem internal_b_mem {r : Nat} {i : Fin (r+2)} {v w : Fin 8} (h : w∈bNbr v) : B i w ∈ neighbors (B i v) := by
  simp only [B,neighbors,List.mem_append]
  left
  exact List.mem_map.mpr ⟨w,h,rfl⟩
theorem internal_a_mem {r : Nat} {i : Fin (r+4)} {v w : Fin 5} (h : w∈aNbr v) : A i w ∈ neighbors (A i v) := by
  simp only [A,neighbors,List.mem_append]
  left
  exact List.mem_map.mpr ⟨w,h,rfl⟩

theorem internal_b_edge {r : Nat} {i : Fin (r+2)} {v w : Fin 8} (h : w∈bNbr v) : TreeAdj (B i v) (B i w) := by
  rcases bNbr_parent v w h with hp|hp
  · left
    simp [B,parent,hp]
  · right
    simp [B,parent,hp]
theorem internal_a_edge {r : Nat} {i : Fin (r+4)} {v w : Fin 5} (h : w∈aNbr v) : TreeAdj (A i v) (A i w) := by
  rcases aNbr_parent v w h with hp|hp
  · left
    simp [A,parent,hp]
  · right
    simp [A,parent,hp]

theorem b3_left_mem {r : Nat} (i : Fin (r+2)) : leftNbr i∈neighbors (B i 3) := by
  change leftNbr i∈(bNbr 3).map (B i) ++ (if (3:Fin 8)=3 then _ else _)
  simp

theorem b3_right_mem {r : Nat} (i : Fin (r+2)) : rightNbr i∈neighbors (B i 3) := by
  change rightNbr i∈(bNbr 3).map (B i) ++ (if (3:Fin 8)=3 then _ else _)
  simp

theorem b5_leaf_mem {r : Nat} (i : Fin (r+2)) : A (aOfB i) 0∈neighbors (B i 5) := by
  change A (aOfB i) 0∈(bNbr 5).map (B i) ++ (if (5:Fin 8)=3 then _ else _)
  simp

theorem a0_attach_mem {r : Nat} (i : Fin (r+4)) : attach i∈neighbors (A i 0) := by
  change attach i∈(aNbr 0).map (A i) ++ (if (0:Fin 5)=0 then _ else _)
  simp

theorem bPred_succ {r : Nat} (i : Fin (r+2)) (h : 0<i.val) :
    rightNbr (⟨i.val-1,by omega⟩ : Fin (r+2)) = B i 3 := by
  unfold rightNbr
  have hi : i.val-1+1<r+2 := by omega
  rw [dite_eq_left hi]
  congr 1
  apply Fin.ext
  change i.val-1+1=i.val
  omega

theorem a0_attach_reverse {r : Nat} (i : Fin (r+4)) : A i 0∈neighbors (attach i) := by
  unfold attach
  split
  · rename_i h
    let j : Fin (r+2) := ⟨i.val,h⟩
    have he : aOfB j=i := by apply Fin.ext; rfl
    simpa [he] using b5_leaf_mem j
  · rename_i h
    split
    · rename_i hi
      have he : i=aLeft r := by apply Fin.ext; exact hi
      subst i
      have hleft : leftNbr (bFirst r)=A (aLeft r) 0 := by
        unfold leftNbr
        rw [dite_eq_right (show ¬ 0 < (bFirst r).val from by change ¬0<0; omega)]
      simpa [hleft] using b3_left_mem (bFirst r)
    · rename_i hi
      have he : i=aRight r := by apply Fin.ext; change i.val=r+3; omega
      subst i
      have hright : rightNbr (bLast r)=A (aRight r) 0 := by
        unfold rightNbr
        rw [dite_eq_right (show ¬ (bLast r).val+1<r+2 from by change ¬r+1+1<r+2; omega)]
      simpa [hright] using b3_right_mem (bLast r)

theorem parent_neighbors {r : Nat} {v w : Vertex r} (h : parent v=some w) :
    w∈neighbors v ∧ v∈neighbors w := by
  cases v with
  | inl p =>
    rcases p with ⟨i,v⟩
    simp only [parent] at h
    split at h
    · rename_i u hu
      have hw : w=B i u := Option.some.inj h.symm
      subst w
      have hn := bPar_neighbors v u hu
      exact ⟨internal_b_mem hn.1,internal_b_mem hn.2⟩
    · rename_i hv
      have hv' := (bPar_none v).mp hv
      subst v
      split at h
      · rename_i hi
        have hw : w=B ⟨i.val-1,by omega⟩ 3 := Option.some.inj h.symm
        subst w
        have hl : leftNbr i=B ⟨i.val-1,by omega⟩ 3 := dite_eq_left hi
        have hr := bPred_succ i hi
        constructor
        · have hm := b3_left_mem i
          rw [hl] at hm
          exact hm
        · have hm := b3_right_mem (⟨i.val-1,by omega⟩ : Fin (r+2))
          rw [hr] at hm
          exact hm
      · contradiction
  | inr p =>
    rcases p with ⟨i,v⟩
    simp only [parent] at h
    split at h
    · rename_i u hu
      have hw : w=A i u := Option.some.inj h.symm
      subst w
      have hn := aPar_neighbors v u hu
      exact ⟨internal_a_mem hn.1,internal_a_mem hn.2⟩
    · rename_i hv
      have hv' := (aPar_none v).mp hv
      subst v
      have hw := Option.some.inj h.symm
      subst w
      exact ⟨a0_attach_mem i,a0_attach_reverse i⟩

theorem tree_neighbor_list {r : Nat} {v w : Vertex r} (h : TreeAdj v w) : w∈neighbors v := by
  rcases h with hp|hp
  · exact (parent_neighbors hp).1
  · exact (parent_neighbors hp).2

/-- Every graph neighbor lies in a list of length at most three. -/
def Subcubic {α : Type} (adj : α → α → Prop) : Prop :=
  ∀ v, ∃ L : List α, L.length≤3 ∧ ∀ w, adj v w → w∈L

theorem tree_subcubic (r : Nat) : Subcubic (TreeAdj (r:=r)) :=
  fun v => ⟨neighbors v,neighbors_length v,fun _ h => tree_neighbor_list h⟩


/-! A perfect matching, explicitly an involution without fixed points. -/
def bMatch (v : Fin 8) : Fin 8 :=
  match v.val with
  | 0 => 2 | 1 => 5 | 2 => 0 | 3 => 6
  | 4 => 7 | 5 => 1 | 6 => 3 | _ => 4

def aMatch (v : Fin 5) : Option (Fin 5) :=
  match v.val with
  | 0 => some 2 | 1 => none | 2 => some 0 | 3 => some 4 | _ => some 3

def aMateIndex {r : Nat} (he : r%2=0) (i : Fin (r+4)) : Fin (r+4) :=
  ⟨if i.val%2=0 then i.val+1 else i.val-1, by
    split <;> omega⟩

theorem aMate_ne {r : Nat} (he : r%2=0) (i : Fin (r+4)) : aMateIndex he i≠i := by
  intro h
  have hh := congrArg Fin.val h
  simp only [aMateIndex] at hh
  split at hh <;> omega

theorem aMate_inv {r : Nat} (he : r%2=0) (i : Fin (r+4)) : aMateIndex he (aMateIndex he i)=i := by
  apply Fin.ext
  simp only [aMateIndex]
  split <;> split <;> omega

def partner {r : Nat} (he : r%2=0) : Vertex r → Vertex r
  | .inl (i,v) => B i (bMatch v)
  | .inr (i,v) => match aMatch v with
    | some w => A i w
    | none => A (aMateIndex he i) 1

theorem bMatch_inv : ∀ v, bMatch (bMatch v)=v := by decide
theorem bMatch_ne : ∀ v, bMatch v≠v := by decide
theorem aMatch_none : ∀ v, aMatch v=none ↔ v=1 := by decide
theorem aMatch_inv : ∀ v w, aMatch v=some w → aMatch w=some v := by decide
theorem aMatch_ne : ∀ v w, aMatch v=some w → v≠w := by decide

theorem partner_inv {r : Nat} (he : r%2=0) (v : Vertex r) : partner he (partner he v)=v := by
  cases v with
  | inl p =>
    rcases p with ⟨i,v⟩
    simp [partner,B,bMatch_inv]
  | inr p =>
    rcases p with ⟨i,v⟩
    cases h : aMatch v with
    | some w => simp [partner,h,A,aMatch_inv v w h]
    | none =>
      have hh := (aMatch_none v).mp h
      subst v
      simp [partner,A,aMatch,aMate_inv]

theorem partner_ne {r : Nat} (he : r%2=0) (v : Vertex r) : partner he v≠v := by
  cases v with
  | inl p =>
    rcases p with ⟨i,v⟩
    simp [partner,B,bMatch_ne]
  | inr p =>
    rcases p with ⟨i,v⟩
    simp only [partner]
    split
    · rename_i w hw
      have hh := aMatch_ne v w hw
      simp [A,Ne.symm hh]
    · rename_i hv
      have hh := (aMatch_none v).mp hv
      subst v
      simp [A,aMate_ne]

def MatchAdj {r : Nat} (he : r%2=0) (v w : Vertex r) : Prop := partner he v=w

theorem match_symm {r : Nat} (he : r%2=0) {v w : Vertex r} (h : MatchAdj he v w) : MatchAdj he w v := by
  unfold MatchAdj at *
  rw [← h,partner_inv]

theorem bMatch_notPar : ∀ v, bPar v≠some (bMatch v) := by decide
theorem aMatch_notPar : ∀ v w, aMatch v=some w → aPar v≠some w := by decide

theorem parent_notPartner {r : Nat} (he : r%2=0) (v : Vertex r) : parent v≠some (partner he v) := by
  cases v with
  | inl p =>
    rcases p with ⟨i,v⟩
    simp only [parent,partner]
    split
    · rename_i w hw
      have hn := bMatch_notPar v
      intro h
      have hh := Option.some.inj h
      have hw' : w=bMatch v := by simpa [B] using hh
      exact hn (hw.trans (congrArg some hw'))
    · rename_i hv
      split
      · rename_i hi
        intro h
        have hh := Option.some.inj h
        have hidx : (⟨i.val-1,by omega⟩ : Fin (r+2))=i := by
          have heq := Sum.inl.inj hh
          exact congrArg Prod.fst heq
        have hh' := congrArg Fin.val hidx
        change i.val-1=i.val at hh'
        omega
      · simp
  | inr p =>
    rcases p with ⟨i,v⟩
    simp only [parent,partner]
    split
    · rename_i w hw
      split
      · rename_i u hu
        have hn := aMatch_notPar v u hu
        intro h
        have hh := Option.some.inj h
        have hw' : w=u := by simpa [A] using hh
        exact hn (hw.trans (congrArg some hw'))
      · rename_i hv
        intro h
        have hh := Sum.inr.inj (Option.some.inj h)
        have hidx : i=aMateIndex he i := congrArg Prod.fst hh
        exact aMate_ne he i hidx.symm
    · rename_i hv
      have hh := (aPar_none v).mp hv
      subst v
      unfold attach
      split <;> try split <;> simp [A,B,aMatch]

theorem match_disjoint {r : Nat} (he : r%2=0) {v w : Vertex r} (h : MatchAdj he v w) : ¬ TreeAdj v w := by
  unfold MatchAdj at h
  subst w
  intro ht
  rcases ht with ht|ht
  · exact parent_notPartner he v ht
  · have hn := parent_notPartner he (partner he v)
    rw [partner_inv] at hn
    exact hn ht

theorem matching_perfect {r : Nat} (he : r%2=0) (v : Vertex r) :
    ∃ w, w≠v ∧ MatchAdj he v w ∧ ¬TreeAdj v w ∧ ∀ z, MatchAdj he v z → z=w :=
  ⟨partner he v,partner_ne he v,rfl,match_disjoint he rfl,fun _ h => h.symm⟩


/-! Domination is quantified over every vertex of the actual augmented graph. -/
def HAdj {r : Nat} (he : r%2=0) (v w : Vertex r) : Prop := TreeAdj v w ∨ MatchAdj he v w

def Dominates {α : Type} (adj : α → α → Prop) (D : List α) : Prop :=
  ∀ v, ∃ d ∈ D, v=d ∨ adj v d

def bClosed (v : Fin 8) : List (Fin 8) := v :: bMatch v :: bNbr v
def aClosed (v : Fin 5) : List (Fin 5) := v :: ((aMatch v).toList ++ aNbr v)
def bProt (v : Fin 8) : Prop := v≠3 ∧ v≠5
def aProt (v : Fin 5) : Prop := v≠0 ∧ v≠1
instance (v : Fin 8) : Decidable (bProt v) := by unfold bProt; infer_instance
instance (v : Fin 5) : Decidable (aProt v) := by unfold aProt; infer_instance

theorem b_no_two : ∀ d e : Fin 8, ∃ p : Fin 8, bProt p ∧ d∉bClosed p ∧ e∉bClosed p := by decide
theorem a_no_one : ∀ d : Fin 5, ∃ p : Fin 5, aProt p ∧ d∉aClosed p := by decide
theorem b_upper : ∀ p : Fin 8, ∃ d : Fin 8, d∈([0,1,3]:List (Fin 8)) ∧ d∈bClosed p := by decide
theorem a_upper : ∀ p : Fin 5, ∃ d : Fin 5, d∈([0,1]:List (Fin 5)) ∧ d∈aClosed p := by decide

theorem b_local_lower (D : List (Fin 8)) (h : ∀ p, bProt p → ∃ d∈D, d∈bClosed p) : 3≤D.length := by
  cases D with
  | nil =>
    obtain ⟨p,hp,_,_⟩ := b_no_two 0 0
    obtain ⟨d,hd,_⟩ := h p hp
    simp at hd
  | cons d D =>
    cases D with
    | nil =>
      obtain ⟨p,hp,hpd,_⟩ := b_no_two d d
      obtain ⟨e,he,hpe⟩ := h p hp
      have he' : e=d := by simpa using he
      exact False.elim (hpd (he' ▸ hpe))
    | cons e D =>
      cases D with
      | nil =>
        obtain ⟨p,hp,hpd,hpe⟩ := b_no_two d e
        obtain ⟨f,hf,hpf⟩ := h p hp
        simp only [List.mem_cons,List.not_mem_nil,or_false] at hf
        rcases hf with hfd|hfe
        · exact False.elim (hpd (hfd ▸ hpf))
        · exact False.elim (hpe (hfe ▸ hpf))
      | cons f D => simp

theorem a_local_lower (D : List (Fin 5)) (h : ∀ p, aProt p → ∃ d∈D, d∈aClosed p) : 2≤D.length := by
  cases D with
  | nil =>
    obtain ⟨p,hp,_⟩ := a_no_one 0
    obtain ⟨d,hd,_⟩ := h p hp
    simp at hd
  | cons d D =>
    cases D with
    | nil =>
      obtain ⟨p,hp,hpd⟩ := a_no_one d
      obtain ⟨e,he,hpe⟩ := h p hp
      have he' : e=d := by simpa using he
      exact False.elim (hpd (he' ▸ hpe))
    | cons e D => simp

theorem b_closed_sound {r : Nat} (he : r%2=0) (i : Fin (r+2)) {p d : Fin 8} (h : d∈bClosed p) :
    B i p=B i d ∨ HAdj he (B i p) (B i d) := by
  simp only [bClosed,List.mem_cons] at h
  rcases h with h|h|h
  · left; rw [h]
  · right; right; exact congrArg (B i) h.symm
  · exact Or.inr (Or.inl (internal_b_edge h))

theorem a_closed_sound {r : Nat} (he : r%2=0) (i : Fin (r+4)) {p d : Fin 5} (h : d∈aClosed p) :
    A i p=A i d ∨ HAdj he (A i p) (A i d) := by
  simp only [aClosed,List.mem_cons,List.mem_append] at h
  rcases h with h|h|h
  · left; rw [h]
  · right; right
    have hm : aMatch p=some d := by
      cases hm : aMatch p <;> simp_all
    simp [MatchAdj,partner,A,hm]
  · exact Or.inr (Or.inl (internal_a_edge h))

theorem b_protected_closed {r : Nat} (he : r%2=0) (i : Fin (r+2)) {p : Fin 8} (hp : bProt p)
    {w : Vertex r} (h : B i p=w ∨ HAdj he (B i p) w) : ∃ d∈bClosed p, w=B i d := by
  rcases h with h|h|h
  · exact ⟨p,by simp [bClosed],h.symm⟩
  · have hn := tree_neighbor_list h
    change w∈(bNbr p).map (B i) ++ (if p=3 then _ else _) at hn
    simp only [ite_eq_right hp.1,ite_eq_right hp.2,List.append_nil] at hn
    obtain ⟨d,hd,hwd⟩ := List.mem_map.mp hn
    exact ⟨d,by simp [bClosed,hd],hwd.symm⟩
  · exact ⟨bMatch p,by simp [bClosed],h.symm⟩

theorem a_protected_closed {r : Nat} (he : r%2=0) (i : Fin (r+4)) {p : Fin 5} (hp : aProt p)
    {w : Vertex r} (h : A i p=w ∨ HAdj he (A i p) w) : ∃ d∈aClosed p, w=A i d := by
  rcases h with h|h|h
  · exact ⟨p,by simp [aClosed],h.symm⟩
  · have hn := tree_neighbor_list h
    change w∈(aNbr p).map (A i) ++ (if p=0 then _ else _) at hn
    simp only [ite_eq_right hp.1,List.append_nil] at hn
    obtain ⟨d,hd,hwd⟩ := List.mem_map.mp hn
    exact ⟨d,by simp [aClosed,hd],hwd.symm⟩
  · cases hm : aMatch p with
    | none => exact False.elim (hp.2 ((aMatch_none p).mp hm))
    | some d =>
      refine ⟨d,by simp [aClosed,hm],?_⟩
      simpa [MatchAdj,partner,A,hm] using h.symm


/-! Partition the dominating centers by block and add the proved local bounds. -/
abbrev Block (r : Nat) := Sum (Fin (r+2)) (Fin (r+4))
def block {r : Nat} : Vertex r → Block r
  | .inl (i,_) => .inl i
  | .inr (i,_) => .inr i

def bProj {r : Nat} (i : Fin (r+2)) : Vertex r → Option (Fin 8)
  | .inl (j,v) => if i=j then some v else none
  | _ => none
def aProj {r : Nat} (i : Fin (r+4)) : Vertex r → Option (Fin 5)
  | .inr (j,v) => if i=j then some v else none
  | _ => none

theorem bProj_self {r : Nat} (i : Fin (r+2)) (d : Fin 8) : bProj i (B i d)=some d := by simp [bProj,B]
theorem aProj_self {r : Nat} (i : Fin (r+4)) (d : Fin 5) : aProj i (A i d)=some d := by simp [aProj,A]

theorem b_count {r : Nat} (i : Fin (r+2)) (D : List (Vertex r)) :
    (D.filterMap (bProj i)).length = D.countP (fun d => decide (block d=Sum.inl i)) := by
  induction D with
  | nil => rfl
  | cons d D ih =>
    cases d with
    | inl p =>
      rcases p with ⟨j,v⟩
      by_cases h : i=j
      · subst j; simp [bProj,block,ih]
      · have h' : j≠i := Ne.symm h
        simp [bProj,block,h,h',ih]
    | inr p =>
      rcases p with ⟨j,v⟩
      simp [List.filterMap_cons,bProj,block,ih]

theorem a_count {r : Nat} (i : Fin (r+4)) (D : List (Vertex r)) :
    (D.filterMap (aProj i)).length = D.countP (fun d => decide (block d=Sum.inr i)) := by
  induction D with
  | nil => rfl
  | cons d D ih =>
    cases d with
    | inl p =>
      rcases p with ⟨j,v⟩
      simp [List.filterMap_cons,aProj,block,ih]
    | inr p =>
      rcases p with ⟨j,v⟩
      by_cases h : i=j
      · subst j; simp [aProj,block,ih]
      · have h' : j≠i := Ne.symm h
        simp [aProj,block,h,h',ih]

theorem b_dom_count {r : Nat} (he : r%2=0) (D : List (Vertex r)) (h : Dominates (HAdj he) D) (i : Fin (r+2)) :
    3≤D.countP (fun d => decide (block d=Sum.inl i)) := by
  rw [← b_count]
  apply b_local_lower
  intro p hp
  obtain ⟨w,hw,hpw⟩ := h (B i p)
  obtain ⟨d,hd,hwd⟩ := b_protected_closed he i hp hpw
  subst w
  exact ⟨d,List.mem_filterMap.mpr ⟨B i d,hw,bProj_self i d⟩,hd⟩

theorem a_dom_count {r : Nat} (he : r%2=0) (D : List (Vertex r)) (h : Dominates (HAdj he) D) (i : Fin (r+4)) :
    2≤D.countP (fun d => decide (block d=Sum.inr i)) := by
  rw [← a_count]
  apply a_local_lower
  intro p hp
  obtain ⟨w,hw,hpw⟩ := h (A i p)
  obtain ⟨d,hd,hwd⟩ := a_protected_closed he i hp hpw
  subst w
  exact ⟨d,List.mem_filterMap.mpr ⟨A i d,hw,aProj_self i d⟩,hd⟩

/-- Sum of counts in distinct keys is at most the length of the list. -/
theorem count_sum_cons {α β : Type} [DecidableEq β] (f : α→β) (v : α) (D : List α) (K : List β) :
    (K.map (fun k => (v::D).countP (fun d => decide (f d=k)))).sum =
    (K.map (fun k => D.countP (fun d => decide (f d=k)))).sum + K.countP (fun k => decide (f v=k)) := by
  induction K with
  | nil => simp
  | cons k K ih =>
    simp only [List.map_cons,List.sum_cons,List.countP_cons] at *
    omega

theorem count_one_le {β : Type} [DecidableEq β] (v : β) (K : List β) (hn : K.Nodup) :
    K.countP (fun k => decide (v=k))≤1 := by
  induction K with
  | nil => simp
  | cons k K ih =>
    have hp := List.nodup_cons.mp hn
    rw [List.countP_cons]
    by_cases h : v=k
    · subst v
      have hz : K.countP (fun k' => decide (k=k'))=0 := by
        rw [List.countP_eq_length_filter]
        have hf : K.filter (fun k' => decide (k=k'))=[] := by
          apply List.eq_nil_iff_forall_not_mem.mpr
          intro x hx
          have hh := List.mem_filter.mp hx
          have he : k=x := of_decide_eq_true hh.2
          subst x
          exact hp.1 hh.1
        rw [hf]
        rfl
      simp [hz]
    · simp [h]
      exact ih hp.2

theorem sum_counts_le {α β : Type} [DecidableEq β] (f : α→β) (D : List α) (K : List β) (hn : K.Nodup) :
    (K.map (fun k => D.countP (fun d => decide (f d=k)))).sum≤D.length := by
  induction D with
  | nil =>
    induction K with
    | nil => simp
    | cons k K ih => simpa using ih (List.nodup_cons.mp hn).2
  | cons v D ih =>
    rw [count_sum_cons]
    have hc := count_one_le (f v) K hn
    simp only [List.length_cons]
    omega

theorem sum_mono_keys {α : Type} (K : List α) (f g : α→Nat) (h : ∀ k∈K, f k≤g k) :
    (K.map f).sum ≤ (K.map g).sum := by
  induction K with
  | nil => simp
  | cons k K ih =>
    have hk := h k (by simp)
    have hh := ih (fun x hx => h x (by simp [hx]))
    simp only [List.map_cons,List.sum_cons]
    omega

theorem nodup_map_inj {α β : Type} (f : α→β) (hf : ∀ a b, f a=f b→a=b) (L : List α) (hn : L.Nodup) :
    (L.map f).Nodup := by
  induction L with
  | nil => simp
  | cons a L ih =>
    have hp := List.nodup_cons.mp hn
    apply List.nodup_cons.mpr
    constructor
    · intro h
      obtain ⟨b,hb,he⟩ := List.mem_map.mp h
      have h' := hf b a he
      subst b
      exact hp.1 hb
    · exact ih hp.2

def keys (r : Nat) : List (Block r) := (List.finRange (r+2)).map Sum.inl ++ (List.finRange (r+4)).map Sum.inr

theorem keys_nodup (r : Nat) : (keys r).Nodup := by
  unfold keys
  apply List.nodup_append.mpr
  refine ⟨nodup_map_inj _ (fun _ _ h => Sum.inl.inj h) _ (List.nodup_finRange _),
    nodup_map_inj _ (fun _ _ h => Sum.inr.inj h) _ (List.nodup_finRange _),?_⟩
  intro x hx y hy h
  obtain ⟨i,_,rfl⟩ := List.mem_map.mp hx
  obtain ⟨j,_,rfl⟩ := List.mem_map.mp hy
  contradiction

def weight {r : Nat} : Block r→Nat | .inl _ => 3 | .inr _ => 2

theorem sum_const {α : Type} (L : List α) (w : Nat) : (L.map (fun _ => w)).sum=L.length*w := by
  induction L with
  | nil => simp
  | cons a L ih => simp [ih,Nat.succ_mul,Nat.add_comm]

theorem weight_sum (r : Nat) : ((keys r).map weight).sum=5*(r+2)+4 := by
  simp only [keys,List.map_append,List.sum_append,List.map_map]
  change ((List.finRange (r+2)).map (fun _=>3)).sum + ((List.finRange (r+4)).map (fun _=>2)).sum = _
  rw [sum_const,sum_const,List.length_finRange,List.length_finRange]
  omega

theorem domination_lower {r : Nat} (he : r%2=0) (D : List (Vertex r)) (h : Dominates (HAdj he) D) :
    5*(r+2)+4≤D.length := by
  have hw : ∀ k∈keys r, weight k≤D.countP (fun d => decide (block d=k)) := by
    intro k _
    cases k with
    | inl i => exact b_dom_count he D h i
    | inr i => exact a_dom_count he D h i
  have hm := sum_mono_keys (keys r) weight _ hw
  rw [weight_sum] at hm
  exact Nat.le_trans hm (sum_counts_le block D (keys r) (keys_nodup r))


/-! Explicit enumerations and an attaining dominating set. -/
def bList {r : Nat} (i : Fin (r+2)) (L : List (Fin 8)) : List (Vertex r) := L.map (B i)
def aList {r : Nat} (i : Fin (r+4)) (L : List (Fin 5)) : List (Vertex r) := L.map (A i)
def bBlocks (r : Nat) (L : List (Fin 8)) : List (Vertex r) := (List.finRange (r+2)).flatMap (fun i => bList i L)
def aBlocks (r : Nat) (L : List (Fin 5)) : List (Vertex r) := (List.finRange (r+4)).flatMap (fun i => aList i L)

def vertices (r : Nat) : List (Vertex r) := bBlocks r (List.finRange 8) ++ aBlocks r (List.finRange 5)
def witness (r : Nat) : List (Vertex r) := bBlocks r [0,1,3] ++ aBlocks r [0,1]

theorem flatMap_nodup_of_disjoint {α β : Type} (L : List α) (f : α→List β) (hn : L.Nodup)
    (hlocal : ∀ i∈L, (f i).Nodup)
    (hdisj : ∀ i∈L, ∀ j∈L, i≠j → ∀ v∈f i, ∀ w∈f j, v≠w) : (L.flatMap f).Nodup := by
  induction L with
  | nil => simp
  | cons i L ih =>
    have hp := List.nodup_cons.mp hn
    simp only [List.flatMap_cons]
    apply List.nodup_append.mpr
    refine ⟨hlocal i (by simp),ih hp.2 (fun j hj => hlocal j (by simp [hj]))
      (fun a ha b hb hn v hv w hw => hdisj a (by simp [ha]) b (by simp [hb]) hn v hv w hw),?_⟩
    intro v hv w hw h
    obtain ⟨j,hj,hjw⟩ := List.mem_flatMap.mp hw
    have hij : i≠j := by intro hh; subst j; exact hp.1 hj
    exact hdisj i (by simp) j (by simp [hj]) hij v hv w hjw h

theorem bBlocks_nodup (r : Nat) (L : List (Fin 8)) (hn : L.Nodup) : (bBlocks r L).Nodup := by
  apply flatMap_nodup_of_disjoint _ _ (List.nodup_finRange _)
  · intro i _
    exact nodup_map_inj _ (fun a b h => congrArg Prod.snd (Sum.inl.inj h)) L hn
  · intro i _ j _ hij v hv w hw h
    obtain ⟨a,_,rfl⟩ := List.mem_map.mp hv
    obtain ⟨b,_,rfl⟩ := List.mem_map.mp hw
    exact hij (congrArg Prod.fst (Sum.inl.inj h))

theorem aBlocks_nodup (r : Nat) (L : List (Fin 5)) (hn : L.Nodup) : (aBlocks r L).Nodup := by
  apply flatMap_nodup_of_disjoint _ _ (List.nodup_finRange _)
  · intro i _
    exact nodup_map_inj _ (fun a b h => congrArg Prod.snd (Sum.inr.inj h)) L hn
  · intro i _ j _ hij v hv w hw h
    obtain ⟨a,_,rfl⟩ := List.mem_map.mp hv
    obtain ⟨b,_,rfl⟩ := List.mem_map.mp hw
    exact hij (congrArg Prod.fst (Sum.inr.inj h))

theorem combined_nodup (r : Nat) (L : List (Fin 8)) (M : List (Fin 5)) (hl : L.Nodup) (hm : M.Nodup) :
    (bBlocks r L ++ aBlocks r M).Nodup := by
  apply List.nodup_append.mpr
  refine ⟨bBlocks_nodup r L hl,aBlocks_nodup r M hm,?_⟩
  intro v hv w hw h
  obtain ⟨i,_,hi⟩ := List.mem_flatMap.mp hv
  obtain ⟨j,_,hj⟩ := List.mem_flatMap.mp hw
  obtain ⟨a,_,rfl⟩ := List.mem_map.mp hi
  obtain ⟨b,_,rfl⟩ := List.mem_map.mp hj
  contradiction

theorem bBlocks_mem {r : Nat} (i : Fin (r+2)) {d : Fin 8} {L : List (Fin 8)} (h : d∈L) : B i d∈bBlocks r L := by
  apply List.mem_flatMap.mpr
  exact ⟨i,List.mem_finRange i,List.mem_map.mpr ⟨d,h,rfl⟩⟩

theorem aBlocks_mem {r : Nat} (i : Fin (r+4)) {d : Fin 5} {L : List (Fin 5)} (h : d∈L) : A i d∈aBlocks r L := by
  apply List.mem_flatMap.mpr
  exact ⟨i,List.mem_finRange i,List.mem_map.mpr ⟨d,h,rfl⟩⟩

theorem bBlocks_length (r : Nat) (L : List (Fin 8)) : (bBlocks r L).length=(r+2)*L.length := by
  unfold bBlocks
  rw [List.length_flatMap]
  simp only [bList,List.length_map]
  rw [sum_const,List.length_finRange]

theorem aBlocks_length (r : Nat) (L : List (Fin 5)) : (aBlocks r L).length=(r+4)*L.length := by
  unfold aBlocks
  rw [List.length_flatMap]
  simp only [aList,List.length_map]
  rw [sum_const,List.length_finRange]

theorem universe_nodup (r : Nat) : (vertices r).Nodup := combined_nodup r _ _ (List.nodup_finRange _) (List.nodup_finRange _)

theorem universe_complete (r : Nat) (v : Vertex r) : v∈vertices r := by
  cases v with
  | inl p =>
    rcases p with ⟨i,d⟩
    apply List.mem_append.mpr
    exact Or.inl (bBlocks_mem i (List.mem_finRange d))
  | inr p =>
    rcases p with ⟨i,d⟩
    apply List.mem_append.mpr
    exact Or.inr (aBlocks_mem i (List.mem_finRange d))

theorem universe_length (r : Nat) : (vertices r).length=13*(r+2)+10 := by
  simp only [vertices,List.length_append,bBlocks_length,aBlocks_length,List.length_finRange]
  omega

theorem witness_nodup (r : Nat) : (witness r).Nodup := combined_nodup r _ _ (by decide) (by decide)

theorem witness_length (r : Nat) : (witness r).length=5*(r+2)+4 := by
  simp only [witness,List.length_append,bBlocks_length,aBlocks_length,List.length_cons,List.length_nil]
  omega

theorem witness_dominates {r : Nat} (he : r%2=0) : Dominates (HAdj he) (witness r) := by
  intro v
  cases v with
  | inl p =>
    rcases p with ⟨i,p⟩
    obtain ⟨d,hd,hp⟩ := b_upper p
    exact ⟨B i d,List.mem_append.mpr (Or.inl (bBlocks_mem i hd)),b_closed_sound he i hp⟩
  | inr p =>
    rcases p with ⟨i,p⟩
    obtain ⟨d,hd,hp⟩ := a_upper p
    exact ⟨A i d,List.mem_append.mpr (Or.inr (aBlocks_mem i hd)),a_closed_sound he i hp⟩

theorem exact_domination {r : Nat} (he : r%2=0) :
    ∃ D : List (Vertex r), D.Nodup ∧ Dominates (HAdj he) D ∧ D.length=5*(r+2)+4 ∧
      ∀ E : List (Vertex r), Dominates (HAdj he) E → D.length≤E.length := by
  refine ⟨witness r,witness_nodup r,witness_dominates he,witness_length r,?_⟩
  intro E hE
  rw [witness_length]
  exact domination_lower he E hE


/-- The complete unbounded counterfamily: actual graph semantics, exact order,
subcubic tree, complementary perfect matching, and minimum domination number. -/
theorem counterfamily_full (r : Nat) (he : r%2=0) :
    (vertices r).Nodup ∧ (∀ v, v∈vertices r) ∧ (vertices r).length=13*(r+2)+10 ∧
    (vertices r).length%2=0 ∧
    (∀ v w : Vertex r, TreeAdj v w → TreeAdj w v) ∧
    (∀ v : Vertex r, ¬TreeAdj v v) ∧
    (∀ v w : Vertex r, Reach TreeAdj v w) ∧
    ¬HasCycle (TreeAdj (r:=r)) ∧ Subcubic (TreeAdj (r:=r)) ∧
    (∀ v w : Vertex r, MatchAdj he v w → MatchAdj he w v) ∧
    (∀ v : Vertex r, ∃ w, w≠v ∧ MatchAdj he v w ∧ ¬TreeAdj v w ∧
      ∀ z, MatchAdj he v z → z=w) ∧
    (∃ D : List (Vertex r), D.Nodup ∧ Dominates (HAdj he) D ∧
      D.length=5*(r+2)+4 ∧ ∀ E : List (Vertex r), Dominates (HAdj he) E → D.length≤E.length) := by
  refine ⟨universe_nodup r,universe_complete r,universe_length r,?_,
    tree_symm,tree_loopless,tree_connected,tree_acyclic r,tree_subcubic r,
    fun _ _ h => match_symm he h,matching_perfect he,exact_domination he⟩
  rw [universe_length]
  omega

/-- Quantitative integer form of the asymptotic refutation. For every order
threshold there is a graph in the family whose minimum domination density is
strictly larger than 5/13 (hence 3/8). No real-analysis library is needed. -/
theorem arbitrarily_large_counterexamples (N : Nat) :
    ∃ r : Nat, ∃ he : r%2=0, N≤(vertices r).length ∧
      ∀ D : List (Vertex r), Dominates (HAdj he) D →
        13*D.length ≥ 5*(vertices r).length+2 := by
  refine ⟨2*N,by omega,?_,?_⟩
  · rw [universe_length]; omega
  · intro D hD
    have hl := domination_lower (r:=2*N) (by omega) D hD
    rw [universe_length]
    omega

theorem exact_ratio_identity (r : Nat) :
    13*(witness r).length = 5*(vertices r).length+2 := by
  rw [witness_length,universe_length]
  omega

#print axioms counterfamily_full
#print axioms arbitrarily_large_counterexamples
#print axioms exact_ratio_identity

end SubcubicCounterfamily37
