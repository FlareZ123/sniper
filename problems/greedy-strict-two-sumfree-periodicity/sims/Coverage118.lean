import Std

namespace Coverage118

/-- The seven positive-offset subfamilies literally called by the checker. -/
def PosFamily (h x : Nat) : Prop :=
  (h=1 ∧ 1≤x) ∨ (3≤h ∧ 3≤x) ∨ (h=2 ∧ 4≤x) ∨
  (3≤h ∧ x=1) ∨ (2≤h ∧ x=2) ∨ (h=2 ∧ x=1) ∨ (h=2 ∧ x=3)

theorem pos_family_complete (h x : Nat) (hh : 1≤h) (hx : 1≤x) : PosFamily h x := by
  unfold PosFamily
  omega

/-- The two digit-normalization branches of the positive certificate. -/
theorem pos_carry_complete (f x : Nat) (hx : 1≤x) (hxf : x<f) :
    ∃ c : Nat, c≤1 ∧ c*f≤2*x-1 ∧ 2*x-1-c*f<f := by
  by_cases h : 2*x-1 < f
  · exact ⟨0,by omega,by omega,by omega⟩
  · exact ⟨1,by omega,by simp; omega,by simp; omega⟩

/-- h and y are quotient and remainder of g by 2f. The clauses below
    encode the actual large-seed checker domains, not estimated periods. -/
def LargeFamily (f h y : Nat) : Prop :=
  (y=0 ∧ 5≤f) ∨
  (y=1 ∧ (2≤h ∨ 5≤f)) ∨
  (2≤y ∧ 2*y≤f) ∨
  (3≤y ∧ f=2*y-1) ∨
  (∃ x : Nat, 2≤x ∧ y+x=f ∧ 2*x+2≤f) ∨
  (y+1=f ∧ 2≤h) ∨
  (y+1=f ∧ h=1) ∨
  y=f ∨
  (∃ x : Nat, 1≤x ∧ x<f ∧ y=f+x ∧ PosFamily h x)

theorem large_family_complete (f h y : Nat) (hf : 4≤f) (hh : 1≤h)
    (hy : y<2*f) : LargeFamily f h y ∨ (f=4 ∧ (y=0 ∨ (h=1 ∧ y=1))) := by
  by_cases hnear : 2≤y ∧ y+2≤f ∧ f+2≤2*y
  · left
    unfold LargeFamily
    exact Or.inr (Or.inr (Or.inr (Or.inr (Or.inl ⟨f-y,by omega,by omega,by omega⟩))))
  · by_cases hpos : f<y
    · left
      unfold LargeFamily
      exact Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr
        ⟨y-f,by omega,by omega,by omega,pos_family_complete h (y-f) hh (by omega)⟩)))))))
    · unfold LargeFamily
      omega

/-- All 26 finite-exception seed pairs from the exact checker. -/
def Exceptional (f g : Nat) : Prop :=
  (f=1 ∧ (g=2 ∨ g=4 ∨ g=6)) ∨
  (f=2 ∧ (g=4 ∨ g=5 ∨ g=6 ∨ g=7 ∨ g=8 ∨ g=11 ∨ g=12)) ∨
  (f=3 ∧ (g=6 ∨ g=7 ∨ g=9 ∨ g=10 ∨ g=11 ∨ g=12 ∨ g=13 ∨ g=16 ∨ g=18 ∨ g=24)) ∨
  (f=4 ∧ (g=8 ∨ g=9 ∨ g=16 ∨ g=24 ∨ g=32 ∨ g=40))

/-- All 11 fixed-f affine families, the f=3 midpoint, and the f=1 odd case. -/
def SmallFamily (f g : Nat) : Prop :=
  (f=1 ∧ g%2=1) ∨ (f=1 ∧ ∃ h : Nat, 4≤h ∧ g=2*h) ∨
  (f=2 ∧ ∃ h : Nat, (4≤h ∧ g=4*h) ∨ (2≤h ∧ g=4*h+1) ∨
                   (2≤h ∧ g=4*h+2) ∨ (3≤h ∧ g=4*h+3)) ∨
  (f=3 ∧ ∃ h : Nat, (5≤h ∧ g=6*h) ∨ (3≤h ∧ g=6*h+1) ∨
                   (1≤h ∧ g=6*h+2) ∨ (2≤h ∧ g=6*h+3) ∨
                   (3≤h ∧ g=6*h+4) ∨ (2≤h ∧ g=6*h+5)) ∨
  (f=4 ∧ ∃ h : Nat, 6≤h ∧ g=8*h)

/-- Global case cover of the pinned all-parameter proof. -/
def Covered (f g : Nat) : Prop :=
  (2≤f ∧ f<g ∧ g<2*f) ∨
  (4≤f ∧ ∃ h y : Nat, 1≤h ∧ y<2*f ∧ g=2*f*h+y ∧ LargeFamily f h y) ∨
  SmallFamily f g ∨ Exceptional f g

private theorem small123 (f g : Nat) (hf : 1≤f) (hf3 : f≤3) (hfg : f<g) :
    Covered f g := by
  have hfval : f=1 ∨ f=2 ∨ f=3 := by omega
  rcases hfval with rfl | rfl | rfl
  · unfold Covered SmallFamily Exceptional
    have h : (g%2=1) ∨ (4≤g/2 ∧ g=2*(g/2)) ∨ g=2 ∨ g=4 ∨ g=6 := by omega
    rcases h with h | h | h | h | h
    · exact Or.inr (Or.inr (Or.inl (Or.inl ⟨rfl,h⟩)))
    · exact Or.inr (Or.inr (Or.inl (Or.inr (Or.inl ⟨rfl,g/2,h⟩))))
    · exact Or.inr (Or.inr (Or.inr (Or.inl ⟨rfl,Or.inl h⟩)))
    · exact Or.inr (Or.inr (Or.inr (Or.inl ⟨rfl,Or.inr (Or.inl h)⟩)))
    · exact Or.inr (Or.inr (Or.inr (Or.inl ⟨rfl,Or.inr (Or.inr h)⟩)))
  · by_cases hg : g<4
    · exact Or.inl ⟨by omega,hfg,by omega⟩
    · have h : ((4≤g/4 ∧ g=4*(g/4)) ∨ (2≤g/4 ∧ g=4*(g/4)+1) ∨
          (2≤g/4 ∧ g=4*(g/4)+2) ∨ (3≤g/4 ∧ g=4*(g/4)+3)) ∨ Exceptional 2 g := by
        unfold Exceptional
        omega
      rcases h with h | h
      · exact Or.inr (Or.inr (Or.inl (Or.inr (Or.inr (Or.inl ⟨rfl,g/4,h⟩)))))
      · exact Or.inr (Or.inr (Or.inr h))
  · by_cases hg : g<6
    · exact Or.inl ⟨by omega,hfg,by omega⟩
    · have h : ((5≤g/6 ∧ g=6*(g/6)) ∨ (3≤g/6 ∧ g=6*(g/6)+1) ∨
          (1≤g/6 ∧ g=6*(g/6)+2) ∨ (2≤g/6 ∧ g=6*(g/6)+3) ∨
          (3≤g/6 ∧ g=6*(g/6)+4) ∨ (2≤g/6 ∧ g=6*(g/6)+5)) ∨ Exceptional 3 g := by
        unfold Exceptional
        omega
      rcases h with h | h
      · exact Or.inr (Or.inr (Or.inl (Or.inr (Or.inr (Or.inr (Or.inl ⟨rfl,g/6,h⟩))))))
      · exact Or.inr (Or.inr (Or.inr h))

theorem cover_all (f g : Nat) (hf : 1≤f) (hfg : f<g) : Covered f g := by
  by_cases hf3 : f≤3
  · exact small123 f g hf hf3 hfg
  · have hf4 : 4≤f := by omega
    by_cases hclose : g<2*f
    · exact Or.inl ⟨by omega,hfg,hclose⟩
    · let h := g/(2*f)
      let y := g%(2*f)
      have hh : 1≤h := by
        dsimp [h]
        exact (Nat.le_div_iff_mul_le (by omega)).2 (by omega)
      have hy : y<2*f := Nat.mod_lt g (by omega)
      have hg : g=2*f*h+y := by
        dsimp [h,y]
        rw [Nat.add_comm]
        exact (Nat.mod_add_div g (2*f)).symm
      rcases large_family_complete f h y hf4 hh hy with hl | ⟨hf4',hex⟩
      · exact Or.inr (Or.inl ⟨hf4,h,y,hh,hy,hg,hl⟩)
      · subst f
        rcases hex with hy0 | ⟨hh1,hy1⟩
        · have hg8 : g=8*h := by simpa [hy0] using hg
          by_cases hbig : 6≤h
          · exact Or.inr (Or.inr (Or.inl (Or.inr (Or.inr (Or.inr (Or.inr ⟨rfl,h,hbig,hg8⟩))))))
          · have he : Exceptional 4 g := by unfold Exceptional; omega
            exact Or.inr (Or.inr (Or.inr he))
        · have he : Exceptional 4 g := by unfold Exceptional; omega
          exact Or.inr (Or.inr (Or.inr he))

end Coverage118

#print axioms Coverage118.pos_family_complete
#print axioms Coverage118.pos_carry_complete
#print axioms Coverage118.large_family_complete
#print axioms Coverage118.cover_all
