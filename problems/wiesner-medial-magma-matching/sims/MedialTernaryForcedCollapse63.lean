import Std
namespace MedialTernaryForcedCollapse63
variable {A : Type} (op : A -> A -> A)

def Medial : Prop := forall a b c d,
  op (op a b) (op c d) = op (op a c) (op b d)

theorem common_square (hm : Medial op) (a b z star : A)
    (hab : op a b=z) (haa : op a a=star) (hbb : op b b=star) :
    op z z = op star star := by
  have h := hm a b a b
  rw [hab,haa,hbb] at h
  exact h

theorem triangle_annihilator (hm : Medial op) (a b c w z star : A)
    (hab : op a b=w) (hac : op a c=w) (hbc : op b c=z)
    (haa : op a a=star) (hbb : op b b=star) :
    op star z = op star star := by
  have hs := common_square op hm a b w star hab haa hbb
  have h := hm a b a c
  rw [hab,hac,haa,hbc] at h
  exact h.symm.trans hs

theorem common_row_product (hm : Medial op) (a b c z w v star e : A)
    (hab : op a b=z) (hac : op a c=w) (hbc : op b c=v)
    (haa : op a a=star) (hv : op star v=e) : op z w=e := by
  have h := hm a b a c
  rw [hab,hac,haa,hbc,hv] at h
  exact h

theorem four_row_transfer (hm : Medial op) (a b c d z w u v e : A)
    (hab : op a b=z) (hcd : op c d=w) (hac : op a c=u)
    (hbd : op b d=v) (huv : op u v=e) : op z w=e := by
  have h := hm a b c d
  rw [hab,hcd,hac,hbd,huv] at h
  exact h

#print axioms common_square
#print axioms triangle_annihilator
#print axioms common_row_product
#print axioms four_row_transfer
end MedialTernaryForcedCollapse63
