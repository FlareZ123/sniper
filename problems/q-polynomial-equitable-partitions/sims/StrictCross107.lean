import Std

namespace StrictCross107

variable {I J : Type}

def FullRow (C : I -> J -> Prop) (i : I) := forall j, C i j
def EmptyRow (C : I -> J -> Prop) (i : I) := forall j, Not (C i j)
def FullCol (C : I -> J -> Prop) (j : J) := forall i, C i j
def EmptyCol (C : I -> J -> Prop) (j : J) := forall i, Not (C i j)

def Gate (C : I -> J -> Prop) : Prop :=
  (Exists fun i => Exists fun j => C i j) ->
  (Exists fun i => Exists fun j => Not (C i j)) ->
  ((Exists (FullRow C)) \/ (Exists (FullCol C))) /\
  ((Exists (EmptyRow C)) \/ (Exists (EmptyCol C)))

def Third (T : Type) := forall x y : T, Exists fun z => z ≠ x /\ z ≠ y

def Rem (T : Type) (x y : T) := {z : T // z ≠ x /\ z ≠ y}

def cutRows (C : I -> J -> Prop) (f e : I) : Rem I f e -> J -> Prop :=
  fun i j => C i.val j

def cutCols (C : I -> J -> Prop) (f e : J) : I -> Rem J f e -> Prop :=
  fun i j => C i j.val

theorem fullEmptyOrientation (C : I -> J -> Prop) (g : Gate C)
    (hnz : Exists fun i => Exists fun j => C i j)
    (hne : Exists fun i => Exists fun j => Not (C i j)) :
    (Exists fun f => Exists fun e => FullRow C f /\ EmptyRow C e) \/
    (Exists fun f => Exists fun e => FullCol C f /\ EmptyCol C e) := by
  obtain ⟨hf, he⟩ := g hnz hne
  rcases hf with ⟨i, hi⟩ | ⟨j, hj⟩
  · rcases he with ⟨k, hk⟩ | ⟨l, hl⟩
    · exact Or.inl ⟨i,k,hi,hk⟩
    · exact False.elim (hl i (hi l))
  · rcases he with ⟨k, hk⟩ | ⟨l, hl⟩
    · exact False.elim (hk j (hj k))
    · exact Or.inr ⟨j,l,hj,hl⟩

-- Polynomial root-count gate and first/second-moment consequences are
-- hypotheses. This proves the complete combinatorial two-deletion step.
theorem twoDeletionContradiction (C : I -> J -> Prop) (f e : I)
    (hi : Third I) (hj : Third J)
    (uf : forall i, FullRow C i -> i = f)
    (ue : forall i, EmptyRow C i -> i = e)
    (gate1 : Gate (cutRows C f e))
    (uniqueF : forall j k, FullCol (cutRows C f e) j -> FullCol (cutRows C f e) k -> j = k)
    (uniqueE : forall j k, EmptyCol (cutRows C f e) j -> EmptyCol (cutRows C f e) k -> j = k)
    (gate2 : forall j k, FullCol (cutRows C f e) j -> EmptyCol (cutRows C f e) k ->
      Gate (cutCols (cutRows C f e) j k))
    (noSingle : forall i j, (forall v, C i v <-> v = j) -> False) : False := by
  classical
  let C1 := cutRows C f e
  have hrow : forall i : Rem I f e, Not (FullRow C1 i) /\ Not (EmptyRow C1 i) := by
    intro i
    exact ⟨fun h => i.property.1 (uf i.val h), fun h => i.property.2 (ue i.val h)⟩
  obtain ⟨i, hif, hie⟩ := hi f e
  let i1 : Rem I f e := ⟨i,hif,hie⟩
  have nz1 : Exists fun i => Exists fun j => C1 i j := by
    by_cases h : Exists fun j => C1 i1 j
    · exact ⟨i1,h⟩
    · exact False.elim ((hrow i1).2 (fun j hj' => h ⟨j,hj'⟩))
  have ne1 : Exists fun i => Exists fun j => Not (C1 i j) := by
    by_cases h : Exists fun j => Not (C1 i1 j)
    · exact ⟨i1,h⟩
    · apply False.elim ((hrow i1).1 ?_)
      intro j
      by_cases hj' : C1 i1 j
      · exact hj'
      · exact False.elim (h ⟨j,hj'⟩)
  obtain ⟨hgF,hgE⟩ := gate1 nz1 ne1
  obtain ⟨jF,hjF⟩ : Exists (FullCol C1) := by
    rcases hgF with ⟨i',hi'⟩ | h
    · exact False.elim ((hrow i').1 hi')
    · exact h
  obtain ⟨jE,hjE⟩ : Exists (EmptyCol C1) := by
    rcases hgE with ⟨i',hi'⟩ | h
    · exact False.elim ((hrow i').2 hi')
    · exact h
  have jdiff : jF ≠ jE := by
    intro h
    exact hjE i1 (h ▸ hjF i1)
  let C2 := cutCols C1 jF jE
  have hcol : forall j : Rem J jF jE, Not (FullCol C2 j) /\ Not (EmptyCol C2 j) := by
    intro j
    exact ⟨fun h => j.property.1 (uniqueF j.val jF h hjF),
           fun h => j.property.2 (uniqueE j.val jE h hjE)⟩
  obtain ⟨j,hjf,hje⟩ := hj jF jE
  let j2 : Rem J jF jE := ⟨j,hjf,hje⟩
  have nz2 : Exists fun i => Exists fun j => C2 i j := by
    by_cases h : Exists fun i => C2 i j2
    · obtain ⟨i',hi'⟩ := h
      exact ⟨i',j2,hi'⟩
    · exact False.elim ((hcol j2).2 (fun i hi' => h ⟨i,hi'⟩))
  have ne2 : Exists fun i => Exists fun j => Not (C2 i j) := by
    by_cases h : Exists fun i => Not (C2 i j2)
    · obtain ⟨i',hi'⟩ := h
      exact ⟨i',j2,hi'⟩
    · apply False.elim ((hcol j2).1 ?_)
      intro i
      by_cases hi' : C2 i j2
      · exact hi'
      · exact False.elim (h ⟨i,hi'⟩)
  obtain ⟨_,hgE2⟩ := gate2 jF jE hjF hjE nz2 ne2
  obtain ⟨iE,hiE⟩ : Exists (EmptyRow C2) := by
    rcases hgE2 with h | ⟨j',hj'⟩
    · exact h
    · exact False.elim ((hcol j').2 hj')
  apply noSingle iE.val jF
  intro v
  constructor
  · intro hv
    by_cases hF : v = jF
    · exact hF
    · by_cases hE : v = jE
      · exact False.elim (hjE iE (hE ▸ hv))
      · exact False.elim (hiE ⟨v,hF,hE⟩ hv)
  · intro hv
    exact hv.symm ▸ hjF iE

#print axioms fullEmptyOrientation
#print axioms twoDeletionContradiction

end StrictCross107
