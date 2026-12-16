import TwoAxis22

/-! Converse and final multiplicity restriction for the six-atom,
    two-missing-unit Frobenius GNS classification. The proofs use the
    literal generated monoid Extra of TwoAxis22, not an enumerated sample. -/
namespace TwoAxis22

theorem row_extra_necessary (X Y : NS) (F G p U V : Nat)
    (cx : Closed X) (cy : Closed Y) (fx : Frobenius X F) (fy : Frobenius Y G)
    (sx : Symm X F) (sy : Symm Y G) (x1 : ¬ X 1) (y1 : ¬ Y 1)
    (hp : 2≤p) (minimal : ¬ X (p-1))
    (hm : MaxGap (Extra X Y p 1) U V) :
    p=F+1 ∧ X 2 ∧ (Y 2 ∨ (F=1 ∧ Y 3)) := by
  obtain ⟨hu,hv,hp',fodd,rule⟩ := row_extra_rigidity X Y F G p U V cx cy fx fy sx sy x1 y1 hp minimal hm
  subst U; subst V
  have hg1 : 1≤G := by
    apply Classical.byContradiction
    intro h
    exact y1 (fy.2 1 (by omega))
  have hx2 : X 2 := by
    by_cases hF : F<2
    · exact fx.2 2 hF
    · have h := (rule 2 0 (by omega) (by omega)).2 (Or.inl ⟨by decide,cy.1⟩)
      obtain ⟨a,b,k,l,ha,hb,hx,hy⟩ := h
      have hk : k=0 := by omega
      have hl : l=0 := by omega
      subst k; subst l; simp at hx
      exact hx ▸ ha
  refine ⟨hp',hx2,?_⟩
  by_cases hy2 : Y 2
  · exact Or.inl hy2
  · right
    have hF : F=1 := by
      apply Classical.byContradiction
      intro h
      have hF' : 2≤F := by omega
      have h := (rule 2 2 hF' (by omega)).1 ⟨0,0,2,0,cx.1,cy.1,by simp,by simp⟩
      rcases h with ⟨_,h⟩ | ⟨h,_,_⟩
      · exact hy2 h
      · omega
    refine ⟨hF,?_⟩
    apply Classical.byContradiction
    intro hy3
    have hmem : Extra X Y p 1 2 3 := by
      apply Classical.byContradiction
      intro h
      have hbound := (hm.2 2 3 h).1
      omega
    obtain ⟨a,b,k,l,ha,hb,hx,hy⟩ := hmem
    have hpeq : p=2 := by omega
    subst p
    simp [hF] at hx hy
    have hb' : b=1 ∨ b=2 ∨ b=3 := by omega
    rcases hb' with h|h|h
    · exact y1 (h ▸ hb)
    · exact hy2 (h ▸ hb)
    · exact hy3 (h ▸ hb)

theorem multiple_mem (T : NS) (cl : Closed T) (m : Nat) (hm : T m) : ∀ k, T (m*k) := by
  intro k
  induction k with
  | zero => simpa using cl.1
  | succ k ih =>
    rw [Nat.mul_succ]
    exact cl.2 _ _ ih hm

theorem residue_mem (T : NS) (cl : Closed T) (m : Nat) (hm : T m) (y : Nat) : T (y-y%m) := by
  have h := Nat.mod_add_div y m
  have e : y-y%m=m*(y/m) := by omega
  rw [e]
  exact multiple_mem T cl m hm _

/-- All columns strictly to the right of F are filled, for precisely the
    two axial multiplicity options needed by the converse. -/
theorem right_columns_filled (X Y : NS) (F : Nat)
    (cx : Closed X) (cy : Closed Y) (fx : Frobenius X F)
    (h2 : Y 2 ∨ (F=1 ∧ Y 3)) :
    ∀ x y, F<x → Extra X Y (F+1) 1 x y := by
  intro x y hx
  rcases h2 with hY2 | ⟨hF,hY3⟩
  · have hb := residue_mem Y cy 2 hY2 y
    by_cases he : y%2=0
    · rw [he,Nat.sub_zero] at hb
      exact product_mem X Y (F+1) 1 x y (fx.2 _ hx) hb
    · have ho : y%2=1 := by omega
      rw [ho] at hb
      by_cases heq : x=F+1
      · exact ⟨0,y-1,0,1,cx.1,hb,by simp [heq],by simp; omega⟩
      · exact ⟨x-1,y-1,1,0,fx.2 _ (by omega),hb,by simp; omega,by simp; omega⟩
  · subst F
    have hb := residue_mem Y cy 3 hY3 y
    have hrem : y%3=0 ∨ y%3=1 ∨ y%3=2 := by omega
    rcases hrem with h|h|h
    · rw [h,Nat.sub_zero] at hb
      exact product_mem X Y 2 1 x y (fx.2 _ hx) hb
    · rw [h] at hb
      by_cases heq : x=2
      · exact ⟨0,y-1,0,1,cx.1,hb,by simp [heq],by simp; omega⟩
      · exact ⟨x-1,y-1,1,0,fx.2 _ (by omega),hb,by simp; omega,by simp; omega⟩
    · rw [h] at hb
      by_cases hsmall : x=2
      · exact ⟨0,y-2,2,0,cx.1,hb,by simp [hsmall],by simp; omega⟩
      · by_cases hsmall' : x=3
        · exact ⟨0,y-2,1,1,cx.1,hb,by simp [hsmall'],by simp; omega⟩
        · exact ⟨x-2,y-2,2,0,fx.2 _ (by omega),hb,by simp; omega,by simp; omega⟩

theorem row_extra_sufficient (X Y : NS) (F G : Nat)
    (cx : Closed X) (cy : Closed Y) (fx : Frobenius X F) (fy : Frobenius Y G)
    (hX2 : X 2) (hY : Y 2 ∨ (F=1 ∧ Y 3)) :
    MaxGap (Extra X Y (F+1) 1) F (G+1) := by
  obtain ⟨fodd,xpar⟩ := even_iff_below X F cx fx.1 hX2
  constructor
  · rintro ⟨a,b,k,l,ha,hb,hx,hy⟩
    have hl : l=0 := by
      apply Classical.byContradiction
      intro h
      have hh : (F+1)*1≤(F+1)*l := Nat.mul_le_mul_left _ (by omega)
      simp at hh
      omega
    subst l
    simp at hx hy
    have hae := (xpar a (by omega)).1 ha
    have hko : k=2*(k/2)+1 := by omega
    rcases hY with h2 | ⟨hf,h3⟩
    · have h := add_even Y cy h2 b (k/2) hb
      have e : G=b+2*(k/2) := by omega
      exact fy.1 (e.symm ▸ h)
    · have hk : k=1 := by omega
      have e : G=b := by omega
      exact fy.1 (e.symm ▸ hb)
  · intro x y hg
    have hx : x≤F := by
      apply Classical.byContradiction
      intro h
      exact hg (right_columns_filled X Y F cx cy fx hY x y (by omega))
    refine ⟨hx,?_⟩
    apply Classical.byContradiction
    intro h
    by_cases he : x%2=0
    · exact hg (product_mem X Y (F+1) 1 x y ((xpar x hx).2 he) (fy.2 y (by omega)))
    · exact hg ⟨x-1,y-1,1,0,(xpar _ (by omega)).2 (by omega),fy.2 _ (by omega),by simp; omega,by simp; omega⟩

/-- Full necessary and sufficient condition, without a finite parameter cutoff. -/
theorem row_extra_frobenius_iff (X Y : NS) (F G p : Nat)
    (cx : Closed X) (cy : Closed Y) (fx : Frobenius X F) (fy : Frobenius Y G)
    (sx : Symm X F) (sy : Symm Y G) (x1 : ¬ X 1) (y1 : ¬ Y 1)
    (hp : 2≤p) (minimal : ¬ X (p-1)) :
    (∃ U V, MaxGap (Extra X Y p 1) U V) ↔
    (p=F+1 ∧ X 2 ∧ (Y 2 ∨ (F=1 ∧ Y 3))) := by
  constructor
  · rintro ⟨U,V,hm⟩
    exact row_extra_necessary X Y F G p U V cx cy fx fy sx sy x1 y1 hp minimal hm
  · rintro ⟨rfl,hx,hy⟩
    exact ⟨F,G+1,row_extra_sufficient X Y F G cx cy fx fy hx hy⟩

#print axioms row_extra_necessary
#print axioms right_columns_filled
#print axioms row_extra_sufficient
#print axioms row_extra_frobenius_iff
end TwoAxis22
