import Std
namespace BareRenewal121

-- Use integer defects so that the additive identities are ordinary equalities.
def inner (j L : Int) : Int := 2*j-L-1
def outer (j L : Int) : Int := 2*j-L

theorem inner_budget (j L : Int) (hL : 1 ≤ L) (h : L ≤ j) :
    0 ≤ inner j L ∧ j ≤ inner j L+1 ∧ j+L+2 ≤ 2*inner j L+4 := by
  unfold inner
  omega

theorem outer_budget (j L : Int) (hL : 1 ≤ L) (h : L ≤ j) :
    1 ≤ outer j L ∧ j ≤ outer j L ∧ j+L+1 ≤ 2*outer j L+1 := by
  unfold outer
  omega

theorem inner_zero (j L : Int) (hL : 1 ≤ L) (h : L ≤ j) (hd : inner j L=0) :
    j=1 ∧ L=1 := by
  unfold inner at hd
  omega

theorem inner_one (j L : Int) (hL : 1 ≤ L) (h : L ≤ j) (hd : inner j L=1) :
    j=2 ∧ L=2 := by
  unfold inner at hd
  omega

theorem inner_two (j L : Int) (hL : 1 ≤ L) (h : L ≤ j) (hd : inner j L=2) :
    (j=2 ∧ L=1) ∨ (j=3 ∧ L=3) := by
  unfold inner at hd
  omega

theorem outer_one (j L : Int) (hL : 1 ≤ L) (h : L ≤ j) (hd : outer j L=1) :
    j=1 ∧ L=1 := by
  unfold outer at hd
  omega

theorem no_bare (q p : Int) (h : p ≤ q) : q+1 ≤ 2*q+1-p := by omega

theorem outer_extension (j L : Int) : inner (j+1) (L+1) = outer j L := by
  unfold inner outer
  omega

-- Summing all interior defects for a path of bare-to-bare runs.
def extras : List (Int × Int) → Int
  | [] => 0
  | (j,_)::xs => j+extras xs

def sites : List (Int × Int) → Int
  | [] => 0
  | (_,L)::xs => L+sites xs

def totalDef : List (Int × Int) → Int
  | [] => 0
  | (j,L)::xs => inner j L+totalDef xs

theorem totalDef_eq (xs : List (Int × Int)) :
    totalDef xs = 2*extras xs-sites xs-(xs.length : Int) := by
  induction xs with
  | nil => simp [totalDef,extras,sites]
  | cons a xs ih =>
    rcases a with ⟨j,L⟩
    simp only [totalDef,extras,sites,inner,List.length_cons,Int.natCast_succ]
    rw [ih]
    omega

theorem renewal_defect (xs : List (Int × Int)) (jL LL jR LR : Int) :
    outer jL LL + totalDef xs + outer jR LR =
      2*(jL+extras xs+jR)+1-((xs.length:Int)+1+LL+sites xs+LR) := by
  rw [totalDef_eq]
  unfold outer
  omega

#print axioms inner_budget
#print axioms outer_budget
#print axioms inner_zero
#print axioms inner_one
#print axioms inner_two
#print axioms outer_one
#print axioms no_bare
#print axioms outer_extension
#print axioms totalDef_eq
#print axioms renewal_defect
end BareRenewal121
