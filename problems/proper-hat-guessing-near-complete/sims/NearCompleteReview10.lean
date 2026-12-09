import Std

/- Core of the all-order matching argument, no Mathlib or native decision procedure. -/
namespace NearCompleteReview10

structure Coord where
  a : Nat
  b : Nat
  e : Nat
  deriving DecidableEq, Repr

def rank (c : Coord) : Nat := c.a + c.b + c.e

def below (p c : Coord) : Prop := p.a ≤ c.a ∧ p.b ≤ c.b ∧ p.e ≤ c.e

def bounded (t l s : Nat) (c : Coord) : Prop := c.a ≤ t ∧ c.b ≤ l ∧ c.e ≤ s

def dropA (c : Coord) : Coord := ⟨c.a-1,c.b,c.e⟩
def dropB (c : Coord) : Coord := ⟨c.a,c.b-1,c.e⟩

theorem dominantA (t l s m : Nat) (hm : l+s < m) (c : Coord)
    (hc : bounded t l s c) (hr : rank c = m) :
    bounded t l s (dropA c) ∧ below (dropA c) c ∧ rank (dropA c) = m-1 := by
  rcases c with ⟨a,b,e⟩
  simp [bounded, below, rank, dropA] at *
  omega

theorem dominantB (t l s m : Nat) (hm : t+s < m) (c : Coord)
    (hc : bounded t l s c) (hr : rank c = m) :
    bounded t l s (dropB c) ∧ below (dropB c) c ∧ rank (dropB c) = m-1 := by
  rcases c with ⟨a,b,e⟩
  simp [bounded, below, rank, dropB] at *
  omega

theorem dropA_inj (c d : Coord) (hc : 0 < c.a) (hd : 0 < d.a)
    (h : dropA c = dropA d) : c = d := by
  cases c; cases d
  simp [dropA, Coord.mk.injEq] at *
  omega

theorem dropB_inj (c d : Coord) (hc : 0 < c.b) (hd : 0 < d.b)
    (h : dropB c = dropB d) : c = d := by
  cases c; cases d
  simp [dropB, Coord.mk.injEq] at *
  omega

def pairPred (cut : Nat) (c : Coord) : Coord := if c.a < cut then dropB c else dropA c

theorem pairPred_valid (d cut : Nat) (hj : cut ≤ d) (c : Coord)
    (hc : bounded d d 0 c) (hr : rank c = d) (hu : c.a ≠ cut) :
    bounded d d 0 (pairPred cut c) ∧ below (pairPred cut c) c ∧ rank (pairPred cut c) = d-1 := by
  rcases c with ⟨a,b,e⟩
  by_cases h : a < cut <;> simp [pairPred,h,bounded,below,rank,dropA,dropB] at hc hr hu ⊢ <;> omega

theorem pairPred_inj (d cut : Nat) (c c' : Coord)
    (hc : bounded d d 0 c) (hc' : bounded d d 0 c')
    (hr : rank c = d) (hr' : rank c' = d) (hu : c.a ≠ cut) (hu' : c'.a ≠ cut)
    (h : pairPred cut c = pairPred cut c') : c = c' := by
  rcases c with ⟨a,b,e⟩; rcases c' with ⟨a',b',e'⟩
  by_cases h1 : a < cut <;> by_cases h2 : a' < cut <;>
    simp [pairPred,h1,h2,bounded,rank,dropA,dropB,Coord.mk.injEq] at hc hc' hr hr' hu hu' h ⊢ <;> omega

/- Center points in C_d x C_(d-1) x C_1, and its consecutive path edges. -/
def idx (d : Nat) (c : Coord) : Nat := if c.e = 0 then d-c.a else d+c.a

def edge (d r : Nat) : Coord := if r < d then ⟨d-1-r,r,0⟩ else ⟨r-d,d-2-(r-d),1⟩

def toward (i cut : Nat) : Nat := if i < cut then i else i-1

theorem idx_bound (d : Nat) (hd : 0 < d) (c : Coord)
    (hc : bounded d (d-1) 1 c) (hr : rank c = d) : idx d c < 2*d := by
  rcases c with ⟨a,b,e⟩
  by_cases h : e=0 <;> simp [idx,h,bounded,rank] at hc hr ⊢ <;> omega

theorem idx_inj (d : Nat) (hd : 0 < d) (c c' : Coord)
    (hc : bounded d (d-1) 1 c) (hc' : bounded d (d-1) 1 c')
    (hr : rank c = d) (hr' : rank c' = d) (h : idx d c = idx d c') : c = c' := by
  rcases c with ⟨a,b,e⟩; rcases c' with ⟨a',b',e'⟩
  by_cases h1 : e=0 <;> by_cases h2 : e'=0 <;>
    simp [idx,h1,h2,bounded,rank,Coord.mk.injEq] at hc hc' hr hr' h ⊢ <;> omega

theorem toward_inj (i j cut : Nat) (hi : i ≠ cut) (hj : j ≠ cut)
    (h : toward i cut = toward j cut) : i=j := by
  by_cases h1 : i<cut <;> by_cases h2 : j<cut <;> simp [toward,h1,h2] at h <;> omega

theorem edge_inj (d r s : Nat) (h : edge d r = edge d s) : r=s := by
  by_cases h1 : r<d <;> by_cases h2 : s<d <;> simp [edge,h1,h2,Coord.mk.injEq] at h <;> omega

theorem edge_valid (d r : Nat) (hd : 0<d) (hr : r<2*d-1) :
    bounded d (d-1) 1 (edge d r) ∧ rank (edge d r) = d-1 := by
  by_cases h : r<d <;> simp [edge,h,bounded,rank] <;> omega

theorem edge_below (d : Nat) (hd : 0<d) (c : Coord)
    (hc : bounded d (d-1) 1 c) (hr : rank c = d) (r : Nat)
    (hb : r<2*d-1) (ha : r=idx d c ∨ r+1=idx d c) : below (edge d r) c := by
  rcases c with ⟨a,b,e⟩
  by_cases h1 : e=0 <;> by_cases h2 : r<d <;>
    simp [idx,h1,edge,h2,bounded,below,rank] at hc hr ha ⊢ <;> omega

def triplePred (d cut : Nat) (c : Coord) : Coord := edge d (toward (idx d c) cut)

theorem triplePred_valid (d cut : Nat) (hd : 0<d) (hj : cut<2*d) (c : Coord)
    (hc : bounded d (d-1) 1 c) (hr : rank c=d) (hu : idx d c ≠ cut) :
    bounded d (d-1) 1 (triplePred d cut c) ∧
    below (triplePred d cut c) c ∧ rank (triplePred d cut c)=d-1 := by
  have hi := idx_bound d hd c hc hr
  have hb : toward (idx d c) cut < 2*d-1 := by
    unfold toward; split <;> omega
  have ha : toward (idx d c) cut = idx d c ∨ toward (idx d c) cut+1=idx d c := by
    unfold toward; split <;> omega
  have h := edge_valid d _ hd hb
  exact ⟨h.1, edge_below d hd c hc hr _ hb ha,h.2⟩

theorem triplePred_inj (d cut : Nat) (hd : 0<d) (c c' : Coord)
    (hc : bounded d (d-1) 1 c) (hc' : bounded d (d-1) 1 c')
    (hr : rank c=d) (hr' : rank c'=d) (hu : idx d c ≠ cut) (hu' : idx d c' ≠ cut)
    (h : triplePred d cut c=triplePred d cut c') : c=c' := by
  exact idx_inj d hd c c' hc hc' hr hr' (toward_inj _ _ _ hu hu' (edge_inj d _ _ h))

#print axioms dominantA
#print axioms dominantB
#print axioms dropA_inj
#print axioms dropB_inj
#print axioms pairPred_valid
#print axioms pairPred_inj
#print axioms idx_bound
#print axioms idx_inj
#print axioms edge_valid
#print axioms edge_below
#print axioms triplePred_valid
#print axioms triplePred_inj

/- Literal proper game on a k-clique joined to two nonadjacent twins.
   Fin q is the palette. The view types explicitly omit the player's own color. -/
abbrev ColorSet (q : Nat) := Fin q → Prop

def erase {q : Nat} (S : ColorSet q) (c : Fin q) : ColorSet q :=
  fun z => S z ∧ z ≠ c

def image {k q : Nat} (f : Fin k → Fin q) : ColorSet q := fun c => ∃ i, f i = c

def visible {k q : Nat} (i : Fin k) (v : (j : Fin k) → j ≠ i → Fin q) : ColorSet q :=
  fun c => ∃ j, ∃ h : j ≠ i, v j h = c

def InjectiveF {k q : Nat} (f : Fin k → Fin q) : Prop :=
  ∀ i j, f i = f j → i=j

def Proper {k q : Nat} (f : Fin k → Fin q) (x y : Fin q) : Prop :=
  InjectiveF f ∧ (∀ i, f i ≠ x ∧ f i ≠ y)

def Realizable (k q : Nat) (x y : Fin q) (S : ColorSet q) : Prop :=
  ∃ f : Fin k → Fin q, Proper f x y ∧ image f = S

structure Strategy (k q : Nat) where
  spine : (i : Fin k) → ((j : Fin k) → j ≠ i → Fin q) → Fin q → Fin q → Fin q
  left : (Fin k → Fin q) → Fin q
  right : (Fin k → Fin q) → Fin q

def Winning {k q : Nat} (s : Strategy k q) : Prop :=
  ∀ (f : Fin k → Fin q) (x y : Fin q), Proper f x y →
    s.left f = x ∨ s.right f = y ∨ ∃ i, s.spine i (fun j _ => f j) x y = f i

def Uncovered {q : Nat} (g1 g2 : ColorSet q → Fin q) (x y : Fin q) (S : ColorSet q) : Prop :=
  g1 S ≠ x ∧ g2 S ≠ y

structure Completion (k q : Nat) (g1 g2 : ColorSet q → Fin q) where
  removed : Fin q → Fin q → ColorSet q → Fin q
  member : ∀ x y S, Realizable k q x y S → Uncovered g1 g2 x y S → S (removed x y S)
  inj : ∀ x y S T, Realizable k q x y S → Realizable k q x y T →
    Uncovered g1 g2 x y S → Uncovered g1 g2 x y T →
    erase S (removed x y S) = erase T (removed x y T) → S=T

theorem view_eq_erase {k q : Nat} (f : Fin k → Fin q) (hf : InjectiveF f) (i : Fin k) :
    visible i (fun j _ => f j) = erase (image f) (f i) := by
  funext c; apply propext; constructor
  · rintro ⟨j,hj,hc⟩
    refine ⟨⟨j,hc⟩,?_⟩
    intro he
    exact hj (hf j i (hc.trans he))
  · rintro ⟨⟨j,hj⟩,hne⟩
    refine ⟨j,?_,hj⟩
    intro he
    subst j
    exact hne hj.symm

noncomputable def spineFromCompletion {k q : Nat} {g1 g2 : ColorSet q → Fin q}
    (M : Completion k q g1 g2) (i : Fin k) (v : (j : Fin k) → j ≠ i → Fin q)
    (x y : Fin q) : Fin q := by
  classical
  exact if h : ∃ S, Realizable k q x y S ∧ Uncovered g1 g2 x y S ∧
      erase S (M.removed x y S) = visible i v then M.removed x y (Classical.choose h) else x

noncomputable def strategyFromCompletion {k q : Nat} {g1 g2 : ColorSet q → Fin q}
    (M : Completion k q g1 g2) : Strategy k q where
  spine := spineFromCompletion M
  left f := g1 (image f)
  right f := g2 (image f)

theorem completion_wins {k q : Nat} {g1 g2 : ColorSet q → Fin q}
    (M : Completion k q g1 g2) : Winning (strategyFromCompletion M) := by
  classical
  intro f x y hp
  change g1 (image f) = x ∨ g2 (image f) = y ∨ _
  by_cases h1 : g1 (image f)=x
  · exact Or.inl h1
  by_cases h2 : g2 (image f)=y
  · exact Or.inr (Or.inl h2)
  have hR : Realizable k q x y (image f) := ⟨f,hp,rfl⟩
  have hU : Uncovered g1 g2 x y (image f) := ⟨h1,h2⟩
  obtain ⟨i,hi⟩ := M.member x y (image f) hR hU
  have hV : erase (image f) (M.removed x y (image f)) = visible i (fun j _ => f j) := by
    rw [← hi, view_eq_erase f hp.1 i]
  have hE : ∃ S, Realizable k q x y S ∧ Uncovered g1 g2 x y S ∧
      erase S (M.removed x y S) = visible i (fun j _ => f j) := ⟨image f,hR,hU,hV⟩
  refine Or.inr (Or.inr ⟨i,?_⟩)
  change spineFromCompletion M i (fun j _ => f j) x y = f i
  unfold spineFromCompletion
  rw [dif_pos hE]
  have hC := Classical.choose_spec hE
  have eqS := M.inj x y (Classical.choose hE) (image f) hC.1 hR hC.2.1 hU
    (hC.2.2.trans hV.symm)
  rw [eqS, ← hi]

#print axioms view_eq_erase
#print axioms completion_wins
end NearCompleteReview10
