import Std
set_option autoImplicit false
namespace UnaryPeriodic139

-- The greedy longest-factor cover is optimal for every hereditary interval property.
theorem greedy_dominates (n : Nat) (P : Nat → Nat → Prop)
    (hered : ∀ a b x y, P a b → a ≤ x → x ≤ y → y ≤ b → P x y)
    (G H : Nat → Nat) (g0 : G 0 = 0) (h0 : H 0 = 0)
    (gmon : ∀ i, G i ≤ G (i+1))
    (_hmon : ∀ i, H i ≤ H (i+1))
    (hvalid : ∀ i, P (H i) (H (i+1)))
    (hbound : ∀ i, H i ≤ n)
    (gmax : ∀ i t, G i ≤ t → t ≤ n → P (G i) t → t ≤ G (i+1)) :
    ∀ i, H i ≤ G i := by
  intro i
  induction i with
  | zero => omega
  | succ i ih =>
    by_cases h : H (i+1) ≤ G i
    · exact Nat.le_trans h (gmon i)
    · have hp := hered (H i) (H (i+1)) (G i) (H (i+1))
          (hvalid i) ih (by omega) (by omega)
      exact gmax i (H (i+1)) (by omega) (hbound (i+1)) hp

theorem greedy_finishes (n m : Nat) (G H : Nat → Nat)
    (h : ∀ i, H i ≤ G i) (hm : H m = n) (g : G m ≤ n) : G m = n := by
  have := h m
  omega

-- A long generic prefix forces distinct anchors in any competing type.
def Near (C x a : Nat) : Prop := x ≤ a+C ∧ a ≤ x+C

theorem common_anchor_close (C x y a : Nat) (hx : Near C x a) (hy : Near C y a) :
    x ≤ y+2*C ∧ y ≤ x+2*C := by
  unfold Near at *
  omega

theorem separated_anchors (C x y a b : Nat) (hx : Near C x a) (hy : Near C y b)
    (hsep : x+2*C < y) : a ≠ b := by
  intro hab
  subst b
  have h := common_anchor_close C x y a hx hy
  omega

theorem far_not_left_endpoint (C x : Nat) (h : C < x) : ¬ Near C x 0 := by
  unfold Near
  omega

theorem far_not_right_endpoint (C x n : Nat) (h : x+C < n) : ¬ Near C x n := by
  unfold Near
  omega

theorem at_most_one_free (D d fixed : Nat) (hd : d ≤ D)
    (hf : D ≤ fixed+1) : d-fixed ≤ 1 := by omega

-- Track reparametrization for both directions: y=±z+b.
theorem affine_up_inverse (z b : Int) : (z+b)-b = z := by omega

theorem affine_down_inverse (z b : Int) : b-(b-z) = z := by omega

-- A segment split summary retains endpoint fragments and internal complete blocks.
inductive Split (α : Type) where
  | none (w : List α)
  | some (head : List α) (middle : List (List α)) (tail : List α)
  deriving Repr

def internal {α : Type} : Split α → List (List α)
  | .none _ => []
  | .some _ m _ => m

def cross {α : Type} : Split α → Split α → List (List α)
  | .some _ _ t, .some h _ _ => [t++h]
  | _, _ => []

def merge {α : Type} : Split α → Split α → Split α
  | .none a, .none b => .none (a++b)
  | .none a, .some h m t => .some (a++h) m t
  | .some h m t, .none b => .some h m (t++b)
  | .some h m t, .some h' m' t' => .some h (m++[t++h']++m') t'

-- Exact identity: only one new internal block can cross a binary SLP rule.
theorem internal_merge {α : Type} (x y : Split α) :
    internal (merge x y) = internal x ++ cross x y ++ internal y := by
  cases x <;> cases y <;> simp [internal, merge, cross]

theorem new_block_unique {α : Type} (x y : Split α) (a b : List α)
    (ha : a ∈ internal (merge x y)) (hb : b ∈ internal (merge x y))
    (hax : a ∉ internal x) (hay : a ∉ internal y)
    (hbx : b ∉ internal x) (hby : b ∉ internal y) : a = b := by
  rw [internal_merge] at ha hb
  have hac : a ∈ cross x y := by simpa [List.mem_append,hax,hay] using ha
  have hbc : b ∈ cross x y := by simpa [List.mem_append,hbx,hby] using hb
  cases x <;> cases y <;> simp [cross] at hac hbc
  exact hac.trans hbc.symm

-- The same split recursion computes the compressed sequence of block types.
theorem coded_merge {α β : Type} (code : List α → β) (x y : Split α) :
    List.map code (internal (merge x y)) =
      List.map code (internal x) ++ List.map code (cross x y) ++ List.map code (internal y) := by
  rw [internal_merge]
  simp [List.map_append]

#print axioms greedy_dominates
#print axioms greedy_finishes
#print axioms common_anchor_close
#print axioms separated_anchors
#print axioms far_not_left_endpoint
#print axioms far_not_right_endpoint
#print axioms at_most_one_free
#print axioms affine_up_inverse
#print axioms affine_down_inverse
#print axioms internal_merge
#print axioms new_block_unique
#print axioms coded_merge
end UnaryPeriodic139
