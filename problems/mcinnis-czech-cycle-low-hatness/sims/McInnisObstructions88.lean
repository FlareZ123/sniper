import McInnisCounting88
import McInnisStrategies88

/-! Arbitrary-length negative theorems for the literal global source convention.
The model is exactly the consecutive-state failure semantics of McInnisPath88;
finite enumeration is used only for the four-color local profile arithmetic. -/
namespace McInnisObstructions88
open McInnisPath88 McInnisCounting88 McInnisStrategies88
set_option maxHeartbeats 0
set_option maxRecDepth 100000

-- A palette restriction may leave a formerly legal guess outside the new
-- palette; such a guess simply never succeeds. This only enlarges the
-- space of local rules considered by a negative theorem.
def restrict (v : Vertex) (P : C → Prop) : Vertex := ⟨P,v.guess⟩
def vertex (o : Option C) (g : C → C → C) : Vertex := ⟨Pal o,g⟩

def SubVertex (v w : Vertex) : Prop := (∀ c, v.pal c → w.pal c) ∧ v.guess=w.guess
inductive SubPath : List Vertex → List Vertex → Prop
  | nil : SubPath [] []
  | cons {v w : Vertex} {vs ws : List Vertex} : SubVertex v w → SubPath vs ws → SubPath (v::vs) (w::ws)

theorem subRefl (vs : List Vertex) : SubPath vs vs := by
  induction vs with
  | nil => exact SubPath.nil
  | cons v vs ih => exact SubPath.cons ⟨fun _ h => h,rfl⟩ ih

theorem subAppend {vs ws : List Vertex} (h : SubPath vs ws) {xs ys : List Vertex} (h' : SubPath xs ys) :
    SubPath (vs++xs) (ws++ys) := by
  induction h with
  | nil => exact h'
  | cons h ht ih => exact SubPath.cons h ih

theorem subRestrict (v : Vertex) (P : C → Prop) (h : ∀ c, P c → v.pal c) : SubVertex (restrict v P) v := ⟨h,rfl⟩

theorem reachMono {vs ws : List Vertex} (h : SubPath vs ws) (p q : State) (hr : Reach vs p q) : Reach ws p q := by
  induction h generalizing p with
  | nil => exact hr
  | cons hv ht ih =>
    obtain ⟨r,⟨he,hp,hg⟩,hr⟩ := hr
    exact ⟨r,⟨he,hv.1 _ hp,by rw [← hv.2]; exact hg⟩,ih r hr⟩

theorem failsMono {vs ws : List Vertex} (h : SubPath vs ws) (u w : C → C) (b z : C) (hf : Fails vs u w b z) :
    Fails ws u w b z := by
  obtain ⟨c,y,hc,hy,hr⟩ := hf
  exact ⟨c,y,hc,hy,reachMono h _ _ hr⟩

theorem fullContains (P : C → Prop) : ∀ c, P c → Pal none c := fun _ _ => rfl

-- Any admissible palette of at least three colors contains one of the four
-- triples; a decidable enumeration of its four membership bits suffices.
theorem tripleSubset (P : C → Prop) (h : Three P) : ∃ o : C, ∀ c, Pal (some o) c → P c := by
  classical
  by_cases h0 : P 0 <;> by_cases h1 : P 1 <;> by_cases h2 : P 2 <;> by_cases h3 : P 3
  all_goals first
    | exfalso; have ht := (threeCount P).mp h; simp [countN,sumN,bit,h0,h1,h2,h3] at ht; done
    | refine ⟨0,?_⟩; intro c hc; rcases cCases c with rfl|rfl|rfl|rfl <;> simp [Pal,palB] at hc <;> assumption
    | refine ⟨1,?_⟩; intro c hc; rcases cCases c with rfl|rfl|rfl|rfl <;> simp [Pal,palB] at hc <;> assumption
    | refine ⟨2,?_⟩; intro c hc; rcases cCases c with rfl|rfl|rfl|rfl <;> simp [Pal,palB] at hc <;> assumption
    | refine ⟨3,?_⟩; intro c hc; rcases cCases c with rfl|rfl|rfl|rfl <;> simp [Pal,palB] at hc <;> assumption

theorem massMono (n : Nat) (hn : n=3 ∨ n=4) (F G : C → C → Prop) (h : ∀ b z, F b z → G b z) :
    mass n F ≤ mass n G :=
  sumMono n hn _ _ (fun b _ => countMono 4 (Or.inr rfl) _ _ (fun z _ => h b z))

theorem massEqRow (n : Nat) (hn : n=3 ∨ n=4) (F G : C → C → Prop)
    (h : ∀ b z, F b z → G b z) (he : mass n F=mass n G) (b : C) (hb : Valid n b) :
    countN 4 (F b) = countN 4 (G b) :=
  sumEqPoint n hn _ _ (fun b _ => countMono 4 (Or.inr rfl) _ _ (fun z _ => h b z)) he b hb

theorem budgetMono (n : Nat) (F G : C → C → C → Prop) (h : ∀ a b z, F a b z → G a b z) (hb : Budget n G) : Budget n F := by
  intro b z hv
  exact Nat.le_trans (countMono 4 (Or.inr rfl) _ _ (fun a _ => h a b z)) (hb b z hv)

theorem existsNotGood (P : C → Prop) (h : countN 4 P=3) : ∃ b, ¬P b := by
  classical
  by_cases ht : ∃ b, ¬P b
  · exact ht
  · have hp : ∀ b, P b := by
      intro b; by_cases h : P b
      · exact h
      · exact False.elim (ht ⟨b,h⟩)
    simp [countN,sumN,bit,hp] at h

-- The four triple restrictions force the same zero row in the same
-- central profile, contradicting the multiplicity-two requirement.
theorem fourTripleObstruction (F : C → C → C → Prop) (R : C → C → C → C → Prop)
    (u w : C → C → C) (p : C → C) (hb : Budget 4 F)
    (hsub : ∀ o a b z, R o a b z → F a b z)
    (hrect : ∀ o a b z, (Strong (Pal (some o)) (u a) b ∧ Good (Pal (some (p o))) (w a) z) ∨
      (Good (Pal (some o)) (u a) b ∧ Strong (Pal (some (p o))) (w a) z) → R o a b z)
    (hrow : ∀ o a b, Good (Pal (some o)) (u a) b → 2 ≤ countN 4 (R o a b)) : False := by
  have hprof o a := ordBound (R o a) o (p o) (u a) (w a) (hrect o a) (hrow o a)
  have hsatR (o : C) : ∀ a, mass 4 (R o a)=8 :=
    (budgetSaturation 4 (Or.inr rfl) (R o) (budgetMono 4 _ _ (hsub o) hb) (fun a => (hprof o a).1)).1
  have hsatF : ∀ a, mass 4 (F a)=8 :=
    (budgetSaturation 4 (Or.inr rfl) F hb (fun a => Nat.le_trans (hprof 0 a).1 (massMono 4 (Or.inr rfl) _ _ (hsub 0 a)))).1
  have hrows (o a b : C) : countN 4 (R o a b)=countN 4 (F a b) :=
    massEqRow 4 (Or.inr rfl) _ _ (hsub o a) ((hsatR o a).trans (hsatF a).symm) b b.isLt
  have h0 := (hprof 0 0).2 (hsatR 0 0)
  obtain ⟨b,hb0⟩ := existsNotGood _ h0.1
  have hsb : ¬Strong (Pal (some (0:C))) (u 0) b := fun h => hb0 (goodOfStrong _ _ _ h)
  have hz : countN 4 (R 0 0 b)=0 := by
    rw [h0.2.2.2.2 b]; simp [weight,hb0,hsb]
  have hz' : countN 4 (F 0 b)=0 := (hrows 0 0 b).symm.trans hz
  apply noUniformLow (u 0) b
  intro o
  have h := (hprof o 0).2 (hsatR o 0)
  apply ordLow o (u 0) b h.1 h.2.1
  intro hg
  have hr := hrow o 0 b hg
  rw [hrows o 0 b,hz'] at hr; omega

-- A legal winning central rule, as an explicit cover of exact failing
-- traces. It quantifies all four central colors and all actual endpoint
-- colors; the full game has no restrictions on assignments.
def Cover (n : Nat) (vs : List Vertex) (u w : C → C → C) (g h : C → C → C) : Prop :=
  ∀ a b z, b.val<n → Fails vs (u a) (w a) b z → a=g b z ∨ a=h b z

theorem coverBudget (n : Nat) (vs : List Vertex) (u w g h : C → C → C)
    (hc : Cover n vs u w g h) : Budget n (fun a b z => Fails vs (u a) (w a) b z) :=
  budgetOfTwo n _ g h hc

theorem noBoth4Shared (q : C → C → C) (u w g h : C → C → C) :
    ¬Cover 4 [vertex none q] u w g h := by
  intro hc
  let F := fun a b z => Fails [vertex none q] (u a) (w a) b z
  let R := fun o a b z => Fails [vertex (some o) q] (u a) (w a) b z
  have hsub : ∀ o a b z, R o a b z → F a b z := by
    intro o a b z hf
    exact failsMono (SubPath.cons (v:=vertex (some o) q) (w:=vertex none q) ⟨fullContains _,rfl⟩ SubPath.nil) _ _ _ _ hf
  apply fourTripleObstruction F R u w id (coverBudget 4 _ _ _ _ _ hc) hsub
  · intro o a
    exact (sharedTripleConditions (vertex (some o) q) (u a) (w a) (tripleCount o)).1
  · intro o a
    exact (sharedTripleConditions (vertex (some o) q) (u a) (w a) (tripleCount o)).2

theorem noBoth4Long (q : C → C → C) (vs : List Vertex) (v : Vertex)
    (hmid : ∀ v ∈ vs, Three v.pal) (hv : Three v.pal) (u w g h : C → C → C) :
    ¬Cover 4 ((vertex none q::vs)++[v]) u w g h := by
  intro hc
  obtain ⟨p,hp⟩ := tripleSubset v.pal hv
  let F := fun a b z => Fails ((vertex none q::vs)++[v]) (u a) (w a) b z
  let path := fun o => (vertex (some o) q::vs)++[restrict v (Pal (some p))]
  let R := fun o a b z => Fails (path o) (u a) (w a) b z
  have hsub : ∀ o a b z, R o a b z → F a b z := by
    intro o a b z hf
    exact failsMono (subAppend (SubPath.cons (v:=vertex (some o) q) (w:=vertex none q) ⟨fullContains _,rfl⟩ (subRefl vs))
      (SubPath.cons (subRestrict v _ hp) SubPath.nil)) _ _ _ _ hf
  have hpal (o : C) : ∀ a ∈ path o, Three a.pal := by
    intro a ha
    simp only [path,List.mem_append,List.mem_cons,List.mem_nil_iff,or_false] at ha
    rcases ha with (rfl|hm)|rfl
    · exact palTriple o
    · exact hmid a hm
    · exact palTriple p
  apply fourTripleObstruction F R u w (fun _ => p) (coverBudget 4 _ _ _ _ _ hc) hsub
  · intro o a
    exact (longConditions (vertex (some o) q) vs (restrict v (Pal (some p))) (u a) (w a) (hpal o)).1
  · intro o a
    exact (longConditions (vertex (some o) q) vs (restrict v (Pal (some p))) (u a) (w a) (hpal o)).2

theorem noAsymShared (q : C → C → C) (u w g h : C → C → C)
    (hu : ∀ a c, (u a c).val<3) : ¬Cover 3 [vertex none q] u w g h := by
  intro hc
  apply asymContradiction _ (coverBudget 3 _ _ _ _ _ hc)
  intro a
  apply asymSharedBound _ (u a) (hu a)
  · intro b hb
    exact sharedStrongRow (vertex none q) (u a) (w a) b hb
  · intro b hb
    exact rowTwo _ (rowBound [] (vertex none q) (u a) (w a) b (by simp) palFull hb)

theorem noAsymLong (q : C → C → C) (vs : List Vertex) (v : Vertex)
    (hmid : ∀ v ∈ vs, Three v.pal) (hv : Three v.pal) (u w g h : C → C → C)
    (hu : ∀ a c, (u a c).val<3) : ¬Cover 3 ((vertex none q::vs)++[v]) u w g h := by
  intro hc
  obtain ⟨p,hp⟩ := tripleSubset v.pal hv
  let path := (vertex none q::vs)++[restrict v (Pal (some p))]
  let F := fun a b z => Fails path (u a) (w a) b z
  have hsub : SubPath path ((vertex none q::vs)++[v]) :=
    subAppend (subRefl _) (SubPath.cons (subRestrict v _ hp) SubPath.nil)
  have hb : Budget 3 F := budgetMono 3 _ _ (fun a b z hf => failsMono hsub _ _ _ _ hf) (coverBudget 3 _ _ _ _ _ hc)
  have hpal : ∀ a ∈ path, Three a.pal := by
    intro a ha
    simp only [path,List.mem_append,List.mem_cons,List.mem_nil_iff,or_false] at ha
    rcases ha with (rfl|hm)|rfl
    · exact palFull
    · exact hmid a hm
    · exact palTriple p
  apply asymContradiction F hb
  intro a
  obtain ⟨hr,hrow⟩ := longConditions (vertex none q) vs (restrict v (Pal (some p))) (u a) (w a) hpal
  exact asymBound (F a) p (u a) (w a) (hu a) hr hrow

theorem nilOrLast (vs : List Vertex) : vs=[] ∨ ∃ xs v, vs=xs++[v] := by
  induction vs with
  | nil => exact Or.inl rfl
  | cons v vs ih =>
    rcases ih with rfl|⟨xs,w,rfl⟩
    · exact Or.inr ⟨[],v,rfl⟩
    · exact Or.inr ⟨v::xs,w,rfl⟩

-- The shared and distinct inward cases are united without a length bound.
-- The first interior color palette is full; all others have at least three.
theorem noBoth4FirstFull (q : C → C → C) (vs : List Vertex)
    (hs : ∀ v ∈ vs, Three v.pal) (u w g h : C → C → C) :
    ¬Cover 4 (vertex none q::vs) u w g h := by
  rcases nilOrLast vs with rfl|⟨vs,v,rfl⟩
  · exact noBoth4Shared q u w g h
  ·
    exact noBoth4Long q vs v (fun a ha => hs a (List.mem_append_left _ ha)) (hs v (by simp)) u w g h

theorem noAsymFirstFull (q : C → C → C) (vs : List Vertex)
    (hs : ∀ v ∈ vs, Three v.pal) (u w g h : C → C → C)
    (hu : ∀ a c, (u a c).val<3) : ¬Cover 3 (vertex none q::vs) u w g h := by
  rcases nilOrLast vs with rfl|⟨vs,v,rfl⟩
  · exact noAsymShared q u w g h hu
  ·
    exact noAsymLong q vs v (fun a ha => hs a (List.mem_append_left _ ha)) (hs v (by simp)) u w g h hu

#print axioms fourTripleObstruction
#print axioms noBoth4FirstFull
#print axioms noAsymFirstFull
end McInnisObstructions88
