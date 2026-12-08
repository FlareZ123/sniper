import Std

namespace TreeMulti9

inductive ZipAll {α β : Type} (P : α → β → Prop) : List α → List β → Prop where
  | nil : ZipAll P [] []
  | cons {x y xs ys} : P x y → ZipAll P xs ys → ZipAll P (x::xs) (y::ys)

-- A list of forbidden colors for each simultaneous hypothetical parent.
def unions {q : Nat} (F : Fin q → List (Fin q)) (xs : List (Fin q)) : List (Fin q) :=
  xs.flatMap F

theorem union_len {q : Nat} (F : Fin q → List (Fin q)) (xs : List (Fin q)) (b : Nat)
    (hc : ∀ x ∈ xs, (F x).length ≤ b) : (unions F xs).length ≤ xs.length * b := by
  induction xs with
  | nil => simp [unions]
  | cons x xs ih =>
    have hx := hc x (by simp)
    have hr := ih (fun y hy => hc y (by simp [hy]))
    simp only [unions,List.flatMap_cons,List.length_append,List.length_cons,Nat.succ_mul] at *
    omega

theorem exists_outside {q : Nat} (xs : List (Fin q)) (h : xs.length < q) :
    ∃ c : Fin q, c ∉ xs := by
  apply Classical.byContradiction
  intro hn
  have sub : List.finRange q ⊆ xs := by
    intro a ha
    apply Classical.byContradiction
    intro hna
    exact hn ⟨a,hna⟩
  have hh := (List.nodup_finRange q).length_le_of_subset sub
  rw [List.length_finRange] at hh
  omega

theorem simultaneous {q : Nat} (F : Fin q → List (Fin q)) (xs : List (Fin q)) (b : Nat)
    (hc : ∀ x ∈ xs, (F x).length ≤ b) (h : xs.length*b < q) :
    ∃ c : Fin q, ∀ x ∈ xs, c ∉ F x := by
  obtain ⟨c,hc'⟩ := exists_outside (unions F xs) (Nat.lt_of_le_of_lt (union_len F xs b hc) h)
  exact ⟨c,fun x hx hm => hc' (List.mem_flatMap.mpr ⟨x,hx,hm⟩)⟩

-- Child subtrees expose only their root-color feasibility relation to the parent.
structure Child (q : Nat) where
  budget : Nat
  bad : Fin q → List (Fin q)
  cap : ∀ a, (bad a).length ≤ budget+1

-- A vertex sees the color of its parent and a list of child colors.
-- All possible internal rules, including arbitrary guesses outside the legal set.
structure Rule (q : Nat) where
  budget : Nat
  guess : Fin q → List (Fin q) → List (Fin q)
  cap : ∀ a cs, (guess a cs).length ≤ budget

-- For any simultaneous parent candidates, build one common child observation.
theorem common_children {q : Nat} (xs : List (Fin q)) (cs : List (Child q))
    (h : ∀ c ∈ cs, xs.length*(c.budget+1) < q) :
    ∃ ys : List (Fin q), ys.length = cs.length ∧
      ∀ p : Fin q, p ∈ xs → ZipAll (fun c y => y ∉ c.bad p) cs ys := by
  induction cs with
  | nil => exact ⟨[],rfl,fun _ _ => ZipAll.nil⟩
  | cons c cs ih =>
    obtain ⟨y,hy⟩ := simultaneous c.bad xs (c.budget+1) (fun p _ => c.cap p) (h c (by simp))
    obtain ⟨ys,he,hys⟩ := ih (fun c hc => h c (by simp [hc]))
    exact ⟨y::ys,by simp [he],fun p hp => ZipAll.cons (hy p hp) (hys p hp)⟩

-- A color is feasible if there is a tuple of feasible child colors at which
-- this vertex's own guess fails. Child bad lists include the edge-equality color.
def Feasible {q : Nat} (r : Rule q) (cs : List (Child q)) (a b : Fin q) : Prop :=
  b ≠ a ∧ ∃ ys : List (Fin q),
    ZipAll (fun c y => y ∉ c.bad b) cs ys ∧ b ∉ r.guess a ys

-- The exact local obstruction: at most budget legal node colors can be infeasible.
theorem bad_legal_cap {q : Nat} (r : Rule q) (cs : List (Child q)) (a : Fin q)
    (he : ∀ c ∈ cs, (r.budget+1)*(c.budget+1) < q)
    (xs : List (Fin q)) (hn : xs.Nodup) (hs : xs.length = r.budget+1)
    (hb : ∀ b ∈ xs, b ≠ a ∧ ¬ Feasible r cs a b) : False := by
  obtain ⟨ys,_,hy⟩ := common_children xs cs (fun c hc => by rw [hs]; exact he c hc)
  have sub : xs ⊆ r.guess a ys := by
    intro b hb'
    apply Classical.byContradiction
    intro hmiss
    exact (hb b hb').2 ⟨(hb b hb').1,ys,hy b hb',hmiss⟩
  have hl := hn.length_le_of_subset sub
  have hc := r.cap a ys
  omega

noncomputable def forbidden {q : Nat} (r : Rule q) (cs : List (Child q)) (a : Fin q) : List (Fin q) :=
  (List.finRange q).filter (fun b => @decide (¬ Feasible r cs a b) (Classical.propDecidable _))

theorem forbidden_mem {q : Nat} (r : Rule q) (cs : List (Child q)) (a b : Fin q) :
    b ∈ forbidden r cs a ↔ ¬ Feasible r cs a b := by
  classical
  simp [forbidden,List.mem_finRange]

theorem forbidden_cap {q : Nat} (r : Rule q) (cs : List (Child q)) (a : Fin q)
    (he : ∀ c ∈ cs, (r.budget+1)*(c.budget+1) < q) :
    (forbidden r cs a).length ≤ r.budget+1 := by
  classical
  let ys := (forbidden r cs a).filter (fun b => decide (b ≠ a))
  have sub : forbidden r cs a ⊆ a::ys := by
    intro b hb
    by_cases h : b = a
    · simp [h]
    · simp [ys,h,hb]
  have hn : (forbidden r cs a).Nodup := (List.filter_sublist).nodup (List.nodup_finRange _)
  have hh := hn.length_le_of_subset sub
  apply Classical.byContradiction
  intro ht
  have hy : r.budget+1 ≤ ys.length := by simp only [List.length_cons] at hh; omega
  let xs := ys.take (r.budget+1)
  have hx : xs.Nodup := List.Pairwise.take ((List.filter_sublist).nodup hn)
  have hlen : xs.length = r.budget+1 := by simp [xs,List.length_take,Nat.min_eq_left hy]
  apply bad_legal_cap r cs a he xs hx hlen
  intro b hb
  have hby := List.take_subset _ ys hb
  have hby' : b ∈ forbidden r cs a ∧ b ≠ a := by simpa [ys] using hby
  exact ⟨hby'.2,(forbidden_mem r cs a b).mp hby'.1⟩

inductive Tree (q : Nat) where
  | node (r : Rule q) (cs : List (Tree q))

def budget {q : Nat} : Tree q → Nat
  | .node r _ => r.budget

mutual
  def Loss {q : Nat} : Tree q → Fin q → Fin q → Prop
    | .node r cs, a, b => b ≠ a ∧ ∃ ys : List (Fin q), LossForest cs b ys ∧ b ∉ r.guess a ys
  def LossForest {q : Nat} : List (Tree q) → Fin q → List (Fin q) → Prop
    | [], _, ys => ys = []
    | t::ts, b, ys => ∃ c zs, ys = c::zs ∧ Loss t b c ∧ LossForest ts b zs
end

inductive Good {q : Nat} : Tree q → Prop where
  | node (r : Rule q) (cs : List (Tree q)) :
      (∀ t ∈ cs, Good t) → (∀ t ∈ cs, (r.budget+1)*(budget t+1) < q) → Good (.node r cs)

noncomputable def treeBad {q : Nat} (t : Tree q) (a : Fin q) : List (Fin q) :=
  (List.finRange q).filter (fun b => @decide (¬ Loss t a b) (Classical.propDecidable _))

theorem treeBad_mem {q : Nat} (t : Tree q) (a b : Fin q) :
    b ∈ treeBad t a ↔ ¬ Loss t a b := by
  classical
  simp [treeBad,List.mem_finRange]

def Summary {q : Nat} (t : Tree q) : Prop := ∀ a, (treeBad t a).length ≤ budget t+1

noncomputable def summarize {q : Nat} (t : Tree q) (h : Summary t) : Child q :=
  ⟨budget t,treeBad t,h⟩

-- Abstract forest summary preserving exact rooted losing-color semantics.
structure ForestSummary {q : Nat} (ts : List (Tree q)) where
  cs : List (Child q)
  exact_loss : ∀ b ys, LossForest ts b ys ↔ ZipAll (fun c y => y ∉ c.bad b) cs ys
  budget_sound : ∀ c ∈ cs, ∃ t ∈ ts, c.budget = budget t

theorem zip_cons {α β : Type} (P : α → β → Prop) (x : α) (xs : List α) (ys : List β) :
    ZipAll P (x::xs) ys ↔ ∃ y zs, ys = y::zs ∧ P x y ∧ ZipAll P xs zs := by
  constructor
  · intro h
    cases h with
    | cons h ht => exact ⟨_,_,rfl,h,ht⟩
  · rintro ⟨y,zs,rfl,h,ht⟩
    exact .cons h ht

noncomputable def summarizeForest {q : Nat} (ts : List (Tree q)) (hs : ∀ t ∈ ts, Summary t) : ForestSummary ts := by
  classical
  induction ts with
  | nil =>
    refine ⟨[],?_,?_⟩
    · intro b ys
      simp [LossForest]
      constructor
      · intro h; subst ys; exact .nil
      · intro h; cases h; rfl
    · simp
  | cons t ts ih =>
    let c := summarize t (hs t (by simp))
    let sub := ih (fun t ht => hs t (by simp [ht]))
    refine ⟨c::sub.cs,?_,?_⟩
    · intro b ys
      rw [LossForest,zip_cons]
      simp only [← sub.exact_loss b]
      have h : ∀ y, y ∉ c.bad b ↔ Loss t b y := by
        intro y
        dsimp [c,summarize]
        rw [treeBad_mem]
        exact Classical.not_not
      simp only [h]
    · intro d hd
      cases List.mem_cons.mp hd with
      | inl he => exact ⟨t,by simp,by rw [he]; rfl⟩
      | inr ht =>
        obtain ⟨t',ht',he⟩ := sub.budget_sound d ht
        exact ⟨t',by simp [ht'],he⟩

theorem summary_node {q : Nat} (r : Rule q) (ts : List (Tree q))
    (hs : ∀ t ∈ ts, Summary t) (he : ∀ t ∈ ts, (r.budget+1)*(budget t+1)<q) :
    Summary (.node r ts) := by
  let sub := summarizeForest ts hs
  have he' : ∀ c ∈ sub.cs, (r.budget+1)*(c.budget+1)<q := by
    intro c hc
    obtain ⟨t,ht,eq⟩ := sub.budget_sound c hc
    rw [eq]; exact he t ht
  intro a
  have eq : treeBad (.node r ts) a = forbidden r sub.cs a := by
    classical
    unfold treeBad forbidden
    congr 1
    funext b
    apply Bool.eq_iff_iff.mpr
    simp only [decide_eq_true_eq]
    rw [Loss,Feasible]
    simp only [sub.exact_loss]
  rw [eq]
  exact forbidden_cap r sub.cs a he'

theorem tree_summary {q : Nat} (t : Tree q) (h : Good t) : Summary t := by
  induction h with
  | node r cs _ he ih => exact summary_node r cs ih he

-- Root has no real parent: use a dummy color and ignore it in the local rule.
theorem root_losing {q s : Nat} (guess : List (Fin q) → List (Fin q))
    (hc : ∀ ys, (guess ys).length ≤ s) (ts : List (Tree q))
    (hg : ∀ t ∈ ts, Good t) (he : ∀ t ∈ ts, (s+1)*(budget t+1)<q)
    (hq : s+1 < q) :
    ∃ b : Fin q, ∃ ys : List (Fin q), LossForest ts b ys ∧ b ∉ guess ys := by
  let r : Rule q := ⟨s,fun _ ys => guess ys,fun _ ys => hc ys⟩
  let t := Tree.node r ts
  have good : Good t := Good.node r ts hg he
  let a : Fin q := ⟨0,by omega⟩
  have cap := tree_summary t good a
  have cap' : (treeBad t a).length ≤ s+1 := cap
  obtain ⟨b,hb⟩ := exists_outside (treeBad t a) (Nat.lt_of_le_of_lt cap' hq)
  have hL : Loss t a b := by
    apply Classical.byContradiction
    intro h
    exact hb ((treeBad_mem t a b).mpr h)
  have hL' : b ≠ a ∧ ∃ ys, LossForest ts b ys ∧ b ∉ guess ys := hL
  exact ⟨b,hL'.2⟩

#print axioms union_len
#print axioms exists_outside
#print axioms simultaneous
#print axioms common_children
#print axioms bad_legal_cap
#print axioms forbidden_cap
#print axioms summary_node
#print axioms tree_summary
#print axioms root_losing
end TreeMulti9
