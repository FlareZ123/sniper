import Std

namespace EmbracingFiber9

-- A literal positive-dependence certificate on the five labels e,a,b,c,d.
-- Coordinates are those of A53's vectors. The support includes precisely
-- strictly positive coefficients, not arbitrary zero entries.
abbrev Coeff := Fin 5 → Rat

def zeroRelation (c : Coeff) : Prop :=
  -c 0+c 1+c 2+c 3+c 4=0 ∧ c 1-c 2=0 ∧ c 3-c 4=0

def positiveDep (c : Coeff) : Prop :=
  zeroRelation c ∧ (∀ i, 0 ≤ c i) ∧ (∃ i, 0 < c i)

instance (c : Coeff) : Decidable (positiveDep c) := by
  unfold positiveDep zeroRelation
  infer_instance

def supp (c : Coeff) : List (Fin 5) :=
  (List.finRange 5).filter (fun i => decide (0 < c i))

def X : List (Fin 5) := [0,1,2]
def Y : List (Fin 5) := [0,3,4]
def U : List (Fin 5) := [0,1,2,3,4]

theorem coeff_shape (c : Coeff) (h : zeroRelation c) :
    c 2=c 1 ∧ c 4=c 3 ∧ c 0=2*c 1+2*c 3 := by
  unfold zeroRelation at h
  grind

theorem fin5_cases (i : Fin 5) : i=0 ∨ i=1 ∨ i=2 ∨ i=3 ∨ i=4 := by
  revert i
  decide

theorem support_three (c : Coeff) (h : positiveDep c) :
    supp c = X ∨ supp c = Y ∨ supp c = U := by
  obtain ⟨hrel,hn,⟨i,hi⟩⟩ := h
  obtain ⟨h2,h4,h0⟩ := coeff_shape c hrel
  have hpos : 0 < c 1 ∨ 0 < c 3 := by
    rcases fin5_cases i with h|h|h|h|h <;> subst i <;> grind
  have hc0 : 0 < c 0 := by grind
  have h1 : 0 ≤ c 1 := hn 1
  have h3 : 0 ≤ c 3 := hn 3
  -- A single explicit enumeration of Fin 5, with exact comparisons.
  have hf : List.finRange 5 = ([0,1,2,3,4] : List (Fin 5)) := by decide
  unfold supp X Y U
  rw [hf]
  by_cases ha : 0 < c 1 <;> by_cases hb : 0 < c 3
  · right; right; simp [ha,hb,h2,h4,hc0]
  · left; simp [ha,hb,h2,h4,hc0]
  · right; left; simp [ha,hb,h2,h4,hc0]
  · grind

def cx (i : Fin 5) : Rat := if i=0 then 2 else if i=1 ∨ i=2 then 1 else 0
def cy (i : Fin 5) : Rat := if i=0 then 2 else if i=3 ∨ i=4 then 1 else 0

theorem x_dep : positiveDep cx ∧ supp cx = X := by
  have h0 : cx 0 = 2 := by simp [cx]
  have h1 : cx 1 = 1 := by simp [cx]
  have h2 : cx 2 = 1 := by simp [cx]
  have h3 : cx 3 = 0 := by simp [cx]
  have h4 : cx 4 = 0 := by simp [cx]
  refine ⟨⟨?_,?_,⟨0,by grind⟩⟩,?_⟩
  · unfold zeroRelation; grind
  · intro i; rcases fin5_cases i with h|h|h|h|h <;> subst i <;> grind
  · have hf : List.finRange 5 = ([0,1,2,3,4] : List (Fin 5)) := by decide
    unfold supp X; rw [hf]
    have hp0 : 0 < cx 0 := by grind
    have hp1 : 0 < cx 1 := by grind
    have hp2 : 0 < cx 2 := by grind
    have hp3 : ¬ 0 < cx 3 := by grind
    have hp4 : ¬ 0 < cx 4 := by grind
    simp [hp0,hp1,hp2,hp3,hp4]

theorem y_dep : positiveDep cy ∧ supp cy = Y := by
  have h0 : cy 0 = 2 := by simp [cy]
  have h1 : cy 1 = 0 := by simp [cy]
  have h2 : cy 2 = 0 := by simp [cy]
  have h3 : cy 3 = 1 := by simp [cy]
  have h4 : cy 4 = 1 := by simp [cy]
  refine ⟨⟨?_,?_,⟨0,by grind⟩⟩,?_⟩
  · unfold zeroRelation; grind
  · intro i; rcases fin5_cases i with h|h|h|h|h <;> subst i <;> grind
  · have hf : List.finRange 5 = ([0,1,2,3,4] : List (Fin 5)) := by decide
    unfold supp Y; rw [hf]
    have hp0 : 0 < cy 0 := by grind
    have hp1 : ¬ 0 < cy 1 := by grind
    have hp2 : ¬ 0 < cy 2 := by grind
    have hp3 : 0 < cy 3 := by grind
    have hp4 : 0 < cy 4 := by grind
    simp [hp0,hp1,hp2,hp3,hp4]

def properSubset (A B : List (Fin 5)) : Prop :=
  (∀ a ∈ A, a ∈ B) ∧ ∃ b ∈ B, b ∉ A

instance (A B : List (Fin 5)) : Decidable (properSubset A B) := by
  unfold properSubset
  infer_instance

-- Actual minimal positive support, not just a list of example dependencies.
def posCircuit (S : List (Fin 5)) : Prop :=
  (∃ c, positiveDep c ∧ supp c = S) ∧
  ∀ c, positiveDep c → ¬ properSubset (supp c) S

theorem minimal_supports (S : List (Fin 5)) : posCircuit S ↔ S=X ∨ S=Y := by
  constructor
  · rintro ⟨⟨c,hc,rfl⟩,hm⟩
    rcases support_three c hc with h|h|h
    · exact Or.inl h
    · exact Or.inr h
    · exfalso
      apply hm cx x_dep.1
      rw [x_dep.2,h]
      decide
  · rintro (rfl|rfl)
    · refine ⟨⟨cx,x_dep.1,x_dep.2⟩,?_⟩
      intro c hc
      rcases support_three c hc with h|h|h <;> rw [h] <;> decide
    · refine ⟨⟨cy,y_dep.1,y_dep.2⟩,?_⟩
      intro c hc
      rcases support_three c hc with h|h|h <;> rw [h] <;> decide

-- A generic metric quotient theorem. Walk lengths are numbers of graph edges.
inductive Walk {α : Type} (edge : α → α → Prop) : α → α → Nat → Prop where
  | nil (a : α) : Walk edge a a 0
  | cons {a b c : α} {n : Nat} : edge a b → Walk edge b c n → Walk edge a c (n+1)

def Within {α : Type} (edge : α → α → Prop) (a b : α) (n : Nat) : Prop :=
  ∃ k, k ≤ n ∧ Walk edge a b k

theorem zero_walk {α : Type} {edge : α → α → Prop} {a b : α}
    (h : Walk edge a b 0) : a=b := by cases h; rfl

theorem one_walk {α : Type} {edge : α → α → Prop} {a b : α}
    (h : Walk edge a b 1) : edge a b := by
  cases h with
  | cons hab w => have := zero_walk w; subst_vars; exact hab

theorem within_one {α : Type} {edge : α → α → Prop} {a b : α}
    (hne : a≠b) (h : Within edge a b 1) : edge a b := by
  obtain ⟨k,hk,w⟩ := h
  have hk' : k=0 ∨ k=1 := by omega
  rcases hk' with rfl|rfl
  · exact False.elim (hne (zero_walk w))
  · exact one_walk w

theorem project_walk {α β : Type} {E : α → α → Prop} {F : β → β → Prop}
    (p : α → β) (hp : ∀ a b, E a b → p a=p b ∨ F (p a) (p b))
    {a b : α} {n : Nat} (w : Walk E a b n) : Within F (p a) (p b) n := by
  induction w with
  | nil a => exact ⟨0,Nat.le_refl _,Walk.nil _⟩
  | @cons a b c n h w ih =>
    obtain ⟨k,hk,hw⟩ := ih
    rcases hp a b h with he|hf
    · rw [he]; exact ⟨k,by omega,hw⟩
    · exact ⟨k+1,by omega,Walk.cons hf hw⟩

-- If every pair of bases over adjacent circuit images is adjacent, every
-- nonempty circuit walk lifts between arbitrary prescribed endpoint bases.
theorem lift_complete {α β : Type} {E : α → α → Prop} {F : β → β → Prop}
    (p : α → β) (surj : ∀ y, ∃ a, p a=y)
    (complete : ∀ a b, F (p a) (p b) → E a b)
    {x y : β} {n : Nat} (w : Walk F x y (n+1))
    (a b : α) (ha : p a=x) (hb : p b=y) : Walk E a b (n+1) := by
  induction n generalizing x y a b with
  | zero =>
    have he := one_walk w
    rw [←ha,←hb] at he
    exact Walk.cons (complete a b he) (Walk.nil b)
  | succ n ih =>
    cases w with
    | @cons x z y k he w =>
      obtain ⟨c,hc⟩ := surj z
      have he' : E a c := complete a c (ha ▸ hc ▸ he)
      exact Walk.cons he' (ih w c b hc hb)

-- Characterization for distinct images; no injectivity of the quotient map.
theorem distinct_isometry_iff {α β : Type} {E : α → α → Prop} {F : β → β → Prop}
    (p : α → β) (surj : ∀ y, ∃ a, p a=y)
    (loopless : ∀ x, ¬F x x)
    (hp : ∀ a b, E a b → p a=p b ∨ F (p a) (p b)) :
    (∀ a b, p a≠p b → ∀ n, Within E a b n ↔ Within F (p a) (p b) n) ↔
    (∀ a b, F (p a) (p b) → E a b) := by
  constructor
  · intro h a b he
    have hne : p a≠p b := by intro h'; rw [h'] at he; exact loopless _ he
    have hne' : a≠b := by intro h'; exact hne (congrArg p h')
    have hw : Within F (p a) (p b) 1 := ⟨1,by decide,Walk.cons he (Walk.nil _)⟩
    exact within_one hne' ((h a b hne 1).2 hw)
  · intro hc a b hne n
    constructor
    · rintro ⟨k,hk,w⟩
      obtain ⟨j,hj,w'⟩ := project_walk p hp w
      exact ⟨j,by omega,w'⟩
    · rintro ⟨k,hk,w⟩
      cases k with
      | zero => exact False.elim (hne (zero_walk w))
      | succ k => exact ⟨k+1,hk,lift_complete p surj hc w a b rfl rfl⟩

-- If adjacency admits some lift and fibres are singletons, all pairs are
-- isometric, including equal images. Conversely the zero radius forces injectivity.
theorem all_isometry_iff {α β : Type} {E : α → α → Prop} {F : β → β → Prop}
    (p : α → β) (surj : ∀ y, ∃ a, p a=y)
    (loopless : ∀ x, ¬F x x)
    (hp : ∀ a b, E a b → p a=p b ∨ F (p a) (p b))
    (liftEdge : ∀ x y, F x y → ∃ a b, p a=x ∧ p b=y ∧ E a b) :
    (∀ a b n, Within E a b n ↔ Within F (p a) (p b) n) ↔
    (∀ a b, p a=p b → a=b) := by
  constructor
  · intro hi a b h
    have hf : Within F (p a) (p b) 0 := by rw [h]; exact ⟨0,by decide,Walk.nil _⟩
    obtain ⟨k,hk,w⟩ := (hi a b 0).2 hf
    have hz : k=0 := by omega
    subst k
    exact zero_walk w
  · intro inj a b n
    have hc : ∀ a b, F (p a) (p b) → E a b := by
      intro a b he
      obtain ⟨u,v,hu,hv,he'⟩ := liftEdge _ _ he
      have hau := inj u a hu
      have hbv := inj v b hv
      subst u; subst v; exact he'
    by_cases h : p a=p b
    · have he := inj a b h
      subst b
      exact ⟨fun _ => ⟨0,Nat.zero_le _,Walk.nil _⟩, fun _ => ⟨0,Nat.zero_le _,Walk.nil _⟩⟩
    · exact ((distinct_isometry_iff p surj loopless hp).2 hc) a b h n

#print axioms coeff_shape
#print axioms support_three
#print axioms minimal_supports
#print axioms project_walk
#print axioms lift_complete
#print axioms distinct_isometry_iff
#print axioms all_isometry_iff

end EmbracingFiber9
