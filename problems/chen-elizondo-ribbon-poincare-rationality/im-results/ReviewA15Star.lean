import Std

namespace ReviewA15Star

-- Literal drops in the seven-arm construction, including the final
-- multiplicity reduced by one on the first arm.
def drop1 (a : Nat) := min (a/2) ((a+1)/3)
def ordinaryDrop (a : Nat) := drop1 a + 4*(a/6)
def totalDrop (U V a : Nat) := ordinaryDrop a + min U (a/63) + min V (a/125)

theorem first_two_levels (U V : Nat) (hU : 2 ≤ U) (_hV : 1 ≤ V) :
    totalDrop U V 62 = 61 ∧ totalDrop U V 124 = 122 := by
  unfold totalDrop ordinaryDrop drop1
  simp
  omega

theorem even_ordinary (a : Nat) (he : a % 2 = 0) : a ≤ ordinaryDrop a+3 := by
  unfold ordinaryDrop drop1
  omega

theorem later_levels (U V a : Nat) (hU : 2 ≤ U) (hV : 1 ≤ V)
    (ha : 186 ≤ a) (he : a%2=0) : a ≤ totalDrop U V a := by
  have h := even_ordinary a he
  unfold totalDrop
  omega

def W (U V : Nat) := 125*(U+V+1)
def degree (U V : Nat) := 6*W U V+U+V

theorem no_clamp_before (U V a : Nat) (ha : a ≤ 6*W U V) :
    drop1 a ≤ 2*W U V ∧ a/6 ≤ W U V := by
  unfold W at *
  unfold drop1
  omega

theorem all_drops_end (U V a : Nat) (ha : 6*W U V ≤ a) :
    2*W U V ≤ drop1 a ∧ W U V ≤ a/6 ∧ U ≤ a/63 ∧ V ≤ a/125 := by
  unfold W at *
  unfold drop1
  omega

theorem nef_prefix_bounds (U V : Nat) :
    3*(2*W U V) ≤ degree U V ∧ 6*W U V ≤ degree U V ∧
    62*U ≤ degree U V ∧ 124*V ≤ degree U V ∧
    63*U ≤ degree U V ∧ 125*V ≤ degree U V := by
  unfold degree W
  omega

-- The residue cancellation condition, after clearing denominators.
theorem quadratic_jump (m n : Int) :
    (m+2)*(m+1)=2*(n+1) ↔ m*(m+3)=2*n := by grind

-- Direct univariate specialization of the two-variable jump series has
-- support k=m+n. This is the integer form of n=m(m+3)/2.
def jump (k : Int) : Prop := ∃ m n : Int, 0 ≤ m ∧ 0 ≤ n ∧ k=m+n ∧ 2*n=m*(m+3)

theorem gap_identity (k l m t : Int)
    (hk : 2*k=m*(m+5)) (hl : 2*l=t*(t+5)) :
    2*(k-l)=(m-t)*(m+t+5) := by grind

theorem jump_no_eventual_zero_propagation (width threshold : Int)
    (hw : 0 ≤ width) (ht : 0 ≤ threshold)
    (propagate : ∀ k ≥ threshold,
      (∀ l, k-width ≤ l → l < k → ¬ jump l) → ¬ jump k) : False := by
  let r := width+threshold+1
  let m := 2*r
  let n := r*(2*r+3)
  let k := m+n
  have hr : 1 ≤ r := by unfold r; omega
  have hm : 0 ≤ m := by unfold m; omega
  have hn : 0 ≤ n := Int.mul_nonneg (by omega) (by omega)
  have he : 2*n=m*(m+3) := by unfold n m; grind
  have hkt : threshold ≤ k := by unfold k m r; omega
  apply propagate k hkt _ ⟨m,n,hm,hn,rfl,he⟩
  intro l hlw hl ⟨t,s,ht0,_,hls,hs⟩
  have hk : 2*k=m*(m+5) := by unfold k; grind
  have hl' : 2*l=t*(t+5) := by grind
  have hdiff := gap_identity k l m t hk hl'
  have hpos : 2*width+1 ≤ m+t+5 := by unfold m r; omega
  by_cases h : m ≤ t
  · have hle : (m-t)*(m+t+5) ≤ 0 :=
      Int.mul_nonpos_of_nonpos_of_nonneg (by omega) (by omega)
    omega
  · have hge := Int.mul_le_mul_of_nonneg_right (by omega : 1 ≤ m-t) (by omega : 0 ≤ m+t+5)
    omega

#print axioms first_two_levels
#print axioms even_ordinary
#print axioms later_levels
#print axioms no_clamp_before
#print axioms all_drops_end
#print axioms nef_prefix_bounds
#print axioms quadratic_jump
#print axioms gap_identity
#print axioms jump_no_eventual_zero_propagation

end ReviewA15Star
