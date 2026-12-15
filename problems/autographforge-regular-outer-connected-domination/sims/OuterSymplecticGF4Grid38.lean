import OuterGF4Scalar38
set_option autoImplicit false
set_option warningAsError true

namespace OuterSymplecticGF4Grid38
open OuterGF4Scalar38

def planeGrid : List (F4 × F4) :=
  ([0,2,3] : List F4).flatMap fun x => ([0,2,3] : List F4).map fun y => (x,y)

def hits (a b : F4) (v : F4 × F4) : Bool :=
  fadd (fmul a v.1) (fmul b v.2) == 1

-- A new nonzero form besides the two independent coordinate forms
-- removes at least two points from the nine-point residual grid.
theorem plane_third_form : ∀ a b : F4,
    (a,b) ≠ (0,0) → (a,b) ≠ (1,0) → (a,b) ≠ (0,1) →
    2 ≤ (planeGrid.filter (hits a b)).length := by decide

theorem plane_grid_size : planeGrid.length = 9 := by decide

-- A projective normalization on F4^2 (class 4 is the vertical line).
def inv (a : F4) : F4 := if a = 2 then 3 else if a = 3 then 2 else a

def lineClass (x y : F4) : Fin 5 :=
  if x = 0 then 4 else ⟨(fmul y (inv x)).val, by omega⟩

theorem lineClass_sound : ∀ x y u v : F4,
    (x,y) ≠ (0,0) → (u,v) ≠ (0,0) →
    lineClass x y = lineClass u v →
    ∃ c : F4, c ≠ 0 ∧ fmul c x = u ∧ fmul c y = v := by decide

-- Six distinct projective classes in a two-dimensional F4-space are impossible.
theorem five_classes (l : List (Fin 5)) (h : l.Nodup) : l.length ≤ 5 := by
  have hs : l ⊆ List.finRange 5 := by
    intro x _
    exact List.mem_finRange x
  have hlen := h.length_le_of_subset hs
  simpa using hlen

-- Sharp small footprint products on the three-element coordinate grid.
theorem grid_deficit_four : ∀ a b c d : Fin 3,
    4 ≤ a.val+b.val+c.val+d.val → 9 ≤ (1+a.val)*(1+b.val)*(1+c.val)*(1+d.val) := by decide

theorem grid_deficit_five : ∀ a b c d : Fin 3,
    5 ≤ a.val+b.val+c.val+d.val → 18 ≤ (1+a.val)*(1+b.val)*(1+c.val)*(1+d.val) := by decide

theorem grid_deficit_six : ∀ a b c d : Fin 3,
    6 ≤ a.val+b.val+c.val+d.val → 27 ≤ (1+a.val)*(1+b.val)*(1+c.val)*(1+d.val) := by decide

-- Dimension eight: the dense subspace cannot have orthogonal dimension <=5.
theorem dim_eight (r p : Nat) (hr : 3 ≤ r) (hr2 : r ≤ 8)
    (hp : 17 ≤ p) (hcap : p ≤ 3*(8-r)+1) : False := by omega

-- Dimension ten: the two nonisotropic radical cases force equality,
-- including exactly as many outside forms as the radical dimension.
theorem radical_three (t p k n : Nat) (ht : t ≤ 26) (hp : 17 ≤ p)
    (hk : k ≤ 2) (hn : 1 ≤ n) (hu : 10+p-k+n ≤ t) :
    t=26 ∧ p=17 ∧ k=2 ∧ n=1 := by omega

theorem radical_four (t p k n : Nat) (ht : t ≤ 26) (hp : 17 ≤ p)
    (hk : k ≤ 6) (hn : 2 ≤ n) (hu : 13+p-k+n ≤ t) :
    t=26 ∧ p=17 ∧ k=6 ∧ n=2 := by omega

theorem nondivisible_eleven (n : Nat) (h : 3*n = 11) : False := by omega

theorem nondivisible_fourteen (n : Nat) (h : 9*n = 14) : False := by omega

-- For the projected multiset in the isotropic r=3 case, the
-- dimension-density cap and all-functional distance force (k,u)=(4,12).
theorem isotropic_three (k u : Nat) (hk : 1 ≤ k) (hk4 : k ≤ 4)
    (hu : u ≤ 12) (hcap : u ≤ 3*k) (hweight : 9+k-1 ≤ u) :
    k=4 ∧ u=12 := by omega

theorem isotropic_four (p : Nat) (hp : 23 ≤ p+1) (hcap : p ≤ 19) : False := by omega

#print axioms plane_third_form
#print axioms plane_grid_size
#print axioms lineClass_sound
#print axioms five_classes
#print axioms grid_deficit_four
#print axioms grid_deficit_five
#print axioms grid_deficit_six
#print axioms dim_eight
#print axioms radical_three
#print axioms radical_four
#print axioms nondivisible_eleven
#print axioms nondivisible_fourteen
#print axioms isotropic_three
#print axioms isotropic_four
end OuterSymplecticGF4Grid38
