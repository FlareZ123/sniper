import Std
namespace TreeNineGadgets9
abbrev C := Fin 9

def colors : List C := List.finRange 9

def leafBad : List C := [0,3,6]
def S1 : List C := [0,1,2,3]
def S2 : List C := [0,1,5,6]
def S3 : List C := [0,2,4,6]

def leaf (a : C) : List C := colors.filter (fun b => decide (b ≠ a ∧ b-a ∈ leafBad))
def branch (S T : List C) (a c : C) : List C :=
  colors.filter (fun b => decide (b ≠ a ∧ b-a ∈ S ∧ c-b ∉ T))
def branch2 (S T U : List C) (a c d : C) : List C :=
  colors.filter (fun b => decide (b ≠ a ∧ b-a ∈ S ∧ c-b ∉ T ∧ d-b ∉ U))
def root3 (a b c : C) : List C :=
  colors.filter (fun x => decide (a-x ∉ S1 ∧ b-x ∉ S2 ∧ c-x ∉ S3))

-- Path-spider: all local functions depend only on actual neighbor colors.
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem spider_caps : (∀ a : C, (leaf a).length ≤ 2) ∧
  (∀ a c : C, (branch S1 leafBad a c).length ≤ 2 ∧
    (branch S2 leafBad a c).length ≤ 2 ∧ (branch S3 leafBad a c).length ≤ 2) ∧
  (∀ a b c : C, (root3 a b c).length ≤ 2) := by decide

theorem leaf_loss (a b : C) (p : b ≠ a) (hm : b ∉ leaf a) : b-a ∉ leafBad := by
  intro h; exact hm (by simp [leaf,colors,p,h,List.mem_finRange])
theorem branch_loss (S T : List C) (a b c : C) (p : b ≠ a) (hl : c-b ∉ T)
    (hm : b ∉ branch S T a c) : b-a ∉ S := by
  intro h; exact hm (by simp [branch,colors,p,h,hl,List.mem_finRange])
theorem branch2_loss (S T U : List C) (a b c d : C) (p : b ≠ a)
    (hl : c-b ∉ T) (hr : d-b ∉ U) (hm : b ∉ branch2 S T U a c d) : b-a ∉ S := by
  intro h; exact hm (by simp [branch2,colors,p,h,hl,hr,List.mem_finRange])

theorem spider_winning (r a b c x y z : C)
    (proper : a ≠ r ∧ b ≠ r ∧ c ≠ r ∧ x ≠ a ∧ y ≠ b ∧ z ≠ c) :
    r ∈ root3 a b c ∨
    a ∈ branch S1 leafBad r x ∨ b ∈ branch S2 leafBad r y ∨ c ∈ branch S3 leafBad r z ∨
    x ∈ leaf a ∨ y ∈ leaf b ∨ z ∈ leaf c := by
  apply Classical.byContradiction
  intro hn
  simp only [not_or] at hn
  rcases proper with ⟨pa,pb,pc,px,py,pz⟩
  rcases hn with ⟨hr,ha,hb,hc,hx,hy,hz⟩
  have A := branch_loss S1 leafBad r a x pa (leaf_loss a x px hx) ha
  have B := branch_loss S2 leafBad r b y pb (leaf_loss b y py hy) hb
  have C' := branch_loss S3 leafBad r c z pc (leaf_loss c z pz hz) hc
  exact hr (by simp [root3,colors,A,B,C',List.mem_finRange])

-- Caterpillar: five spine vertices r,a,b,c,d, side leaves x,y,z at r,a,b.
def A1 : List C := [0,1,2,3,4,5]
def A2 : List C := [0,1,3,5,7]
def A3 : List C := [0,1,2,3]
def root2 (a x : C) : List C :=
  colors.filter (fun r => decide (a-r ∉ A1 ∧ x-r ∉ leafBad))

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem caterpillar_caps : (∀ a : C, (leaf a).length ≤ 2) ∧
  (∀ a c : C, (branch A3 leafBad a c).length ≤ 2 ∧ (root2 a c).length ≤ 2) ∧
  (∀ a c d : C, (branch2 A1 A2 leafBad a c d).length ≤ 2 ∧
     (branch2 A2 A3 leafBad a c d).length ≤ 2) := by decide

theorem caterpillar_winning (r a b c d x y z : C)
    (proper : a ≠ r ∧ b ≠ a ∧ c ≠ b ∧ d ≠ c ∧ x ≠ r ∧ y ≠ a ∧ z ≠ b) :
    r ∈ root2 a x ∨ a ∈ branch2 A1 A2 leafBad r b y ∨
    b ∈ branch2 A2 A3 leafBad a c z ∨ c ∈ branch A3 leafBad b d ∨
    d ∈ leaf c ∨ x ∈ leaf r ∨ y ∈ leaf a ∨ z ∈ leaf b := by
  apply Classical.byContradiction
  intro hn
  simp only [not_or] at hn
  rcases proper with ⟨pa,pb,pc,pd,px,py,pz⟩
  rcases hn with ⟨hr,ha,hb,hc,hd,hx,hy,hz⟩
  have Hc := branch_loss A3 leafBad b c d pc (leaf_loss c d pd hd) hc
  have Hb := branch2_loss A2 A3 leafBad a b c z pb Hc (leaf_loss b z pz hz) hb
  have Ha := branch2_loss A1 A2 leafBad r a b y pa Hb (leaf_loss a y py hy) ha
  have Hx := leaf_loss r x px hx
  exact hr (by simp [root2,colors,Ha,Hx,List.mem_finRange])

#print axioms spider_caps
#print axioms spider_winning
#print axioms caterpillar_caps
#print axioms caterpillar_winning
end TreeNineGadgets9
