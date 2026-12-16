import Std
set_option warningAsError true
namespace SeparatedCut96

def PairEq {α : Type} (x y : α × α) : Prop :=
  (x.1=y.1 ∧ x.2=y.2) ∨ (x.1=y.2 ∧ x.2=y.1)

theorem mixed_scalar_impossible {α : Type} (a b c : α)
    (hab : a ≠ b) (h : PairEq (a,b) (c,c)) : False := by
  rcases h with ⟨h1,h2⟩ | ⟨h1,h2⟩ <;> exact hab (h1.trans h2.symm)

theorem scalar_parity {f : Nat → Int} {i j : Nat}
    (h1 : i <= j+2) (h2 : j <= i+2)
    (hneq : ∀ k, f k ≠ f (k+1)) (h : f i = f j) : i % 2 = j % 2 := by
  by_cases hp : i % 2 = j % 2
  · exact hp
  · have hd : i = j+1 ∨ j = i+1 := by omega
    rcases hd with hi | hj
    · subst i; exact False.elim (hneq j h.symm)
    · subst j; exact False.elim (hneq i h)

theorem fresh_residue_pair {α : Type} (a b c x y z : α)
    (hc1 : c ≠ a) (hc2 : c ≠ b)
    (hx : x=a ∨ x=b) (hy : y=a ∨ y=b)
    (h : PairEq (x,y) (c,z)) : False := by
  rcases h with ⟨h1,_⟩ | ⟨_,h2⟩
  · rcases hx with hxa | hxb
    · exact hc1 (h1.symm.trans hxa)
    · exact hc2 (h1.symm.trans hxb)
  · rcases hy with hya | hyb
    · exact hc1 (h2.symm.trans hya)
    · exact hc2 (h2.symm.trans hyb)

theorem fresh_top_crossing (t l h L H : Nat)
    (hl : h=l ∨ h=l+1) (hh : H=L ∨ H=L+1)
    (ht : h<t) (hT : t<=H)
    (hd : H<=h+2 ∧ L<=l+2)
    (havoid : L≠t ∧ H≠t) : l=t-1 ∧ h=t-1 ∧ L=t+1 ∧ H=t+1 := by omega

theorem strip_first (l : Nat) (a b c : Int)
    (hl : 1<=l ∧ l<=2) (hneq : a≠c)
    (h : (if l=1 then a+b else b+c)=a+b) : l=1 := by
  by_cases h1 : l=1
  · exact h1
  · simp [h1] at h; omega

#print axioms mixed_scalar_impossible
#print axioms scalar_parity
#print axioms fresh_residue_pair
#print axioms fresh_top_crossing
#print axioms strip_first
end SeparatedCut96
