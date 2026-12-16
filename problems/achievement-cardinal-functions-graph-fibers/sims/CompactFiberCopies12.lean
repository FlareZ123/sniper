import CompactFiber12

namespace CompactFiber12

abbrev Copies := Nat → Nat → Bool

def CopyRows (x y : Copies) : Prop :=
  ∀ i k, bitInt (x i (k+1))-bitInt (x i k)=bitInt (y i (k+1))-bitInt (y i k)

def Root (x : Copies) : Nat → Bool := fun i => x i 0

def LocalRow (x : Copies) (p : Nat → Pattern) (bs : Nat → List Bool) (j : Nat) : Int :=
  Row (fun i => x i (j+1)) (p j) (bs j)

theorem copy_flip (x y : Copies) (h : CopyRows x y) (i k : Nat)
    (hr : PosDiff (Root x) (Root y) i) : x i k=false ∧ y i k=true := by
  have hh := copies_propagate (x i) (y i) (h i) k
  obtain ⟨hx,hy⟩:=hr
  change x i 0=false at hx
  change y i 0=true at hy
  cases h1 : x i k <;> cases h2 : y i k <;> simp_all [bitInt,bitValue]

theorem copy_same (x y : Copies) (h : CopyRows x y) (hr : Root x=Root y) : x=y := by
  funext i k
  have hh := copies_propagate (x i) (y i) (h i) k
  have he := congrFun hr i
  change x i 0=y i 0 at he
  rw [he] at hh
  cases h1 : x i k <;> cases h2 : y i k <;> simp_all [bitInt,bitValue]

-- The actual per-occurrence copy at row j+1 is used, not a fictional
-- common root value when the copy rows have nonzero targets.
theorem actual_finite_disagreement (x y : Copies) (p : Nat → Pattern) (m : Nat → Nat)
    (bs cs : Nat → List Bool) (hcopy : CopyRows x y)
    (hb : ∀ j, (bs j).length=m j) (hc : ∀ j, (cs j).length=m j)
    (hp : ∀ j, Positive (p j)) (hw : ∀ j, weight (p j)=2^(m j))
    (hr : ∀ j, LocalRow x p bs j=LocalRow y p cs j)
    (hpos : ¬ Bounded (PosDiff (Root x) (Root y)) → ∃ j, ∀ t∈p j,
      t.2.1=true ∧ PosDiff (Root x) (Root y) t.1)
    (hneg : ¬ Bounded (PosDiff (Root y) (Root x)) → ∃ j, ∀ t∈p j,
      t.2.1=true ∧ PosDiff (Root y) (Root x) t.1) :
    ∃ n, ∀ i, n≤i → Root x i=Root y i := by
  have hs : CopyRows y x := fun i k => (hcopy i k).symm
  have ha : Bounded (PosDiff (Root x) (Root y)) := by
    apply Classical.byContradiction
    intro h
    obtain ⟨j,hj⟩:=hpos h
    have ho : Opposite (fun i => x i (j+1)) (p j) := by
      intro t ht
      obtain ⟨htrue,hd⟩:=hj t ht
      obtain ⟨hx,_⟩:=copy_flip x y hcopy t.1 (j+1) hd
      simp [hx,htrue]
    have hm : Match (fun i => y i (j+1)) (p j) := by
      intro t ht
      obtain ⟨htrue,hd⟩:=hj t ht
      obtain ⟨_,hy⟩:=copy_flip x y hcopy t.1 (j+1) hd
      simp [hy,htrue]
    exact (separates_full_change _ _ (p j) (m j) (bs j) (cs j) (hb j) (hc j) (hp j) (hw j) ho hm) (hr j)
  have hd : Bounded (PosDiff (Root y) (Root x)) := by
    apply Classical.byContradiction
    intro h
    obtain ⟨j,hj⟩:=hneg h
    have ho : Opposite (fun i => y i (j+1)) (p j) := by
      intro t ht
      obtain ⟨htrue,hd⟩:=hj t ht
      obtain ⟨hy,_⟩:=copy_flip y x hs t.1 (j+1) hd
      simp [hy,htrue]
    have hm : Match (fun i => x i (j+1)) (p j) := by
      intro t ht
      obtain ⟨htrue,hd⟩:=hj t ht
      obtain ⟨_,hx⟩:=copy_flip y x hs t.1 (j+1) hd
      simp [hx,htrue]
    exact (separates_full_change _ _ (p j) (m j) (cs j) (bs j) (hc j) (hb j) (hp j) (hw j) ho hm) (hr j).symm
  obtain ⟨a,ha⟩:=ha
  obtain ⟨d,hd⟩:=hd
  refine ⟨max a d,?_⟩
  intro i hi
  have h1:=ha i (by omega)
  have h2:=hd i (by omega)
  cases hx : Root x i <;> cases hy : Root y i <;> simp_all [PosDiff]

theorem actual_root_injective (x y : Copies) (p : Nat → Pattern) (m : Nat → Nat)
    (bs cs : Nat → List Bool) (hcopy : CopyRows x y)
    (hb : ∀ j, (bs j).length=m j) (hc : ∀ j, (cs j).length=m j)
    (hr : ∀ j, LocalRow x p bs j=LocalRow y p cs j)
    (he : Root x=Root y) : x=y ∧ bs=cs := by
  have hxy:=copy_same x y hcopy he
  refine ⟨hxy,?_⟩
  subst y
  funext j
  exact row_slack_unique (fun i => x i (j+1)) (p j) (bs j) (cs j) ((hb j).trans (hc j).symm) (hr j)

#print axioms copy_flip
#print axioms copy_same
#print axioms actual_finite_disagreement
#print axioms actual_root_injective

end CompactFiber12
