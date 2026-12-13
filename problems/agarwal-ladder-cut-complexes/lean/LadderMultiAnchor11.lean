import Std
set_option warningAsError true
namespace LadderMultiAnchor11

-- Exact parity-aware anchor count gate, sufficient to improve the
-- asymptotic threshold to n-k on the order of sqrt(k).
theorem quadratic_gate (k q e R : Int)
    (hq : 3 ≤ q) (he : e = 0 ∨ e = 1)
    (hR : 2*R = k-q+2-e) (h : k+2 ≤ q*(q-1)) :
    2*(R/q) ≤ q-e-2 := by
  have hhalf : q-2 ≤ 2*((q-e)/2) := by omega
  have hmul := Int.mul_le_mul_of_nonneg_left hhalf (show 0 ≤ q by omega)
  have heq : q*(2*((q-e)/2)) = 2*(((q-e)/2)*q) := by grind
  have hpoly : q*(q-1) - q = q*(q-2) := by grind
  have hlt : R < ((q-e)/2)*q := by
    rw [heq] at hmul
    rcases he with he | he
    · have hhalf0 : q-1 ≤ 2*((q-e)/2) := by omega
      have hm0 := Int.mul_le_mul_of_nonneg_left hhalf0 (show 0 ≤ q by omega)
      rw [heq] at hm0
      omega
    · omega
  have hd := Int.ediv_lt_of_lt_mul (show 0 < q by omega) hlt
  omega

-- One extra column changes the number of q-spaced anchors by at most one.
theorem rounded_counts (L R q : Int) (hq : 3 ≤ q)
    (h : R ≤ L ∧ L ≤ R+1) : R/q ≤ L/q ∧ L/q ≤ R/q+1 := by
  constructor
  · exact Int.ediv_le_ediv (by omega) h.1
  · have hb : R < (R/q+1)*q := (Int.ediv_lt_iff_lt_mul (by omega)).1 (by omega)
    have heq : (R/q+2)*q = (R/q+1)*q + q := by grind
    have hl : L < (R/q+2)*q := by omega
    have hd := Int.ediv_lt_of_lt_mul (show 0 < q by omega) hl
    omega

-- Work in the only regime not already covered by the antipodal theorem.
theorem threshold (n k : Int) (hk : 16 ≤ k)
    (hq : k+3 ≤ n) (old : 3*n < 4*k+4)
    (gate : 2*((k+1-(n-n/2))/(n-k)) ≤ n-k-n%2-2) :
    let q := n-k
    let e := n%2
    let a := n/2
    let b := n-a
    let L := k+1-a
    let R := k+1-b
    let m := n-1-L-R
    let r := k-m-1
    let pL := L/q
    let pR := R/q
    k+2 < n ∧ 6 ≤ R ∧ R ≤ L ∧ L ≤ R+1 ∧
      L < a ∧ R < b ∧ 1 ≤ m ∧ 0 ≤ r ∧
      a+1+L = k+2 ∧ b+1+R = k+2 ∧
      r = L+R-q ∧ 2*R-r = q-e ∧ 2*L-r = q+e ∧
      0 ≤ pR ∧ pR ≤ pL ∧ pL ≤ pR+1 ∧
      r+1 < L+R ∧ r+1 < 2*R-pR ∧ r+1 < 2*L-pL ∧
      0 < 2*R-r-2*pR-1 ∧ 0 < 2*L-r-1 := by
  dsimp
  have hn : 0 ≤ n%2 ∧ n%2 ≤ 1 := by omega
  have hLR : k+1-(n-n/2) ≤ k+1-n/2 ∧
      k+1-n/2 ≤ k+1-(n-n/2)+1 := by omega
  have hp := rounded_counts (k+1-n/2) (k+1-(n-n/2)) (n-k) (by omega) hLR
  have hpn := Int.ediv_nonneg (show 0 ≤ k+1-(n-n/2) by omega) (show 0 ≤ n-k by omega)
  omega

-- The distance between successive q-spaced anchors, with endpoints
-- included, leaves at most q-1 free columns. This is the last gap bound.
theorem final_gap (A q : Int) (hq : 0 < q) :
    0 ≤ A%q ∧ A%q < q :=
  ⟨Int.emod_nonneg A (by omega), Int.emod_lt_of_pos A hq⟩

-- If all anchors are nonempty, even omitting a whole maximum gap leaves
-- more occupied arm columns than the selected-variable budget permits.
theorem no_empty_anchor (L R q r gap occ : Int)
    (hr : r = L+R-q) (hg : gap < q) (ho : L+R-gap ≤ occ) : r < occ := by omega

-- Through-arm with p fixed nonempty columns, cut-arm with c fixed
-- nonempty columns and G extra mandatory free columns. Every connected
-- blocker's component corresponds to one mandatory gap.
theorem gap_rank (A r p c G s d comps : Int)
    (hr : 0 < 2*A-r-2*p-1) (hg : 0 ≤ G)
    (hs : s ≤ r-p-c) (hd : d = 2*(A-p+G)-s)
    (hc : comps ≤ p+1+c) (hcn : 0 ≤ comps) :
    comps < d ∧ 0 < d := by omega

abbrev Set (A : Type) := A → Prop
def erase {A : Type} (x : A) (S : Set A) : Set A := fun y => S y ∧ y ≠ x
def swap {A : Type} (B : Set A) (x y : A) : Set A := fun z => z = y ∨ erase x B z
def EdgePresent {A : Type} (H : A → A → Prop) (F : Set A) : Prop :=
  ∃ x y, F x ∧ F y ∧ H x y

def OrdinaryExchange {A : Type} (F : Set (Set A)) (lt : Set A → Set A → Prop) : Prop :=
  ∀ U B, F U → F B → lt U B →
    ∃ C x, F C ∧ lt C B ∧ B x ∧ ¬ U x ∧ ¬ C x ∧
      ∀ z, B z → ¬ C z → z = x

-- Universal singleton-blocker lift. Equal rank supplies an outgoing
-- element in B\\U for every distinct pair. No condition on the order or
-- shellability of the entire omitting subfamily is needed.
theorem singleton_prefix {A : Type} (F : Set (Set A)) (lt : Set A → Set A → Prop)
    (p : A)
    (hprefix : ∀ C B, F C → F B → C p → ¬ B p → lt C B)
    (closed : ∀ B x, F B → B x → ¬ B p → F (swap B x p))
    (diff : ∀ U B, F U → F B → lt U B → ∃ x, B x ∧ ¬ U x)
    (inner : OrdinaryExchange (fun B => F B ∧ B p) lt)
    (order : ∀ U B, F U → F B → lt U B → B p → U p) :
    OrdinaryExchange F lt := by
  intro U B hU hB hlt
  by_cases hb : B p
  · obtain ⟨C,x,hC,hl,hbx,hux,hcx,hone⟩ := inner U B ⟨hU,order U B hU hB hlt hb⟩ ⟨hB,hb⟩ hlt
    exact ⟨C,x,hC.1,hl,hbx,hux,hcx,hone⟩
  · obtain ⟨x,hx,hxu⟩ := diff U B hU hB hlt
    have hxp : x ≠ p := fun h => hb (h ▸ hx)
    let C := swap B x p
    have hC : F C := closed B x hB hx hb
    have hp : C p := Or.inl rfl
    have hl := hprefix C B hC hB hp hb
    have hcx : ¬ C x := by
      intro h; rcases h with h | h
      · exact hxp h
      · exact h.2 rfl
    refine ⟨C,x,hC,hl,hx,hxu,hcx,?_⟩
    intro z hz hnot
    classical
    by_cases hn : z = x
    · exact hn
    · exact False.elim (hnot (Or.inr ⟨hz,hn⟩))

-- If an omitted graph vertex x has a neighbor outside the independent
-- residual, a new blocker can be made without x. More precisely, it
-- suffices that some remaining selected deletion v has a graph neighbor
-- w other than x; independence then implies w was not deleted already.
theorem elimination_escape {A : Type} (H : A → A → Prop) (B : Set A)
    (x v w : A) (hv : B v) (hvx : v ≠ x) (hwx : w ≠ x)
    (he : H v w) (hi : ¬ EdgePresent H (erase x B)) :
    ¬ B w ∧ EdgePresent H (swap B x w) ∧ ¬ swap B x w x ∧
      ∀ z, B z → ¬ swap B x w z → z = x := by
  have hb : ¬ B w := by
    intro h; exact hi ⟨v,w,⟨hv,hvx⟩,⟨h,hwx⟩,he⟩
  refine ⟨hb,⟨v,w,Or.inr ⟨hv,hvx⟩,Or.inl rfl,he⟩,?_,?_⟩
  · intro h; rcases h with h | h
    · exact hwx h.symm
    · exact h.2 rfl
  · intro z hz hn
    classical
    by_cases h : z = x
    · exact h
    · exact False.elim (hn (Or.inr ⟨hz,h⟩))

-- With at least two nontrivial components remaining, the number of
-- isolates plus leaf-neighbors of the chosen pivot is at most c-1.
-- Thus a residual of size d-1 cannot consist only of these bad vertices.
theorem bad_vertex_budget (c iso leaves d : Int)
    (hi : iso ≤ c-2) (hl : leaves ≤ 1) (hd : c < d) :
    iso+leaves < d-1 := by omega

#print axioms quadratic_gate
#print axioms rounded_counts
#print axioms threshold
#print axioms final_gap
#print axioms no_empty_anchor
#print axioms gap_rank
#print axioms singleton_prefix
#print axioms elimination_escape
#print axioms bad_vertex_budget
end LadderMultiAnchor11
