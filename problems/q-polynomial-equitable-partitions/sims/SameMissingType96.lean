import Std
set_option warningAsError true
namespace SameMissingType96

def PairEq {α : Type} (x y : α × α) : Prop :=
  (x.1=y.1 ∧ x.2=y.2) ∨ (x.1=y.2 ∧ x.2=y.1)

def gradePair (l h : Nat) (f : Nat → Int) : Int × Int := (f l,f h)
def Valid (l h : Nat) : Prop := 1 <= l ∧ (h=l ∨ h=l+1)
def Step2 (l h L H : Nat) : Prop :=
  l<=L+2 ∧ L<=l+2 ∧ h<=H+2 ∧ H<=h+2

theorem low_scalar_neighbor (f : Nat → Int) (s l h : Nat)
    (ha : f 1 ≠ f 2) (h3 : f 3 = f 1) (h4 : f 4 = f 2)
    (hs : s=2 ∨ s=3) (hv : Valid l h) (hd : Step2 s s l h)
    (hm : h=l+1) (hp : PairEq (gradePair s s f) (gradePair l h f)) : False := by
  unfold Step2 Valid PairEq gradePair at *
  simp at hp
  have hl : l=1 ∨ l=2 ∨ l=3 ∨ l=4 := by omega
  rcases hs with hs|hs <;> rcases hl with hl|hl|hl|hl <;> subst s <;> subst l <;> subst h <;>
    simp [h3,h4] at *
  all_goals omega

theorem staged_high_loss (r r' : Nat) (h : 8<=r)
    (hs : r'=r ∨ (r%2=1 ∧ r<=r'+2)) : 7<=r' := by omega

theorem staged_four_cut (r c : Nat) (hr : 7<=r) (hc : c=6 ∨ c=7) : c<=r := by omega

theorem x_trace_unique (c d : Int) (l h : Nat)
    (hcd : c≠d)
    (hp : (l=3 ∧ h=4) ∨ (l=3 ∧ h=3) ∨ (l=4 ∧ h=4))
    (ht : (if l=3 then c else d)+(if h=3 then c else d)=c+d) : l=3 ∧ h=4 := by
  omega

theorem full_first_source (targetTop : Nat) (hfull : targetTop<=1+2)
    (h4 : targetTop=4) : False := by omega

theorem special_parity_flip (l h : Nat) (hm : h=l+1)
    (ht : h<=3) (hstep : 3<=l+1) : l=2 := by omega

#print axioms low_scalar_neighbor
#print axioms staged_high_loss
#print axioms staged_four_cut
#print axioms x_trace_unique
#print axioms full_first_source
#print axioms special_parity_flip
end SameMissingType96
