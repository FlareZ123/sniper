import Std
set_option warningAsError true

namespace LadderBridge11

-- Exact rounded range. Int avoids truncated-subtraction artifacts.
theorem threshold (n k : Int) (hk : 16 ≤ k)
    (h : 6*k+10 ≤ 5*n) (old : 3*n < 4*k+4) :
    let a := n/2
    let b := n-a
    let L := k+1-a
    let R := k+1-b
    let m := n-1-L-R
    let r := k-m-1
    let j := (L+1)/2
    let j' := (R+1)/2
    k+2 < n ∧ 6 ≤ R ∧ R ≤ L ∧ L ≤ R+1 ∧
      L < a ∧ R < b ∧ 1 ≤ m ∧
      a+1+L = k+2 ∧ b+1+R = k+2 ∧
      r = 3*k-2*n+2 ∧
      r+1 < L+j' ∧ r+1 < R+j ∧ r+1 < 2*L-1 ∧
      0 < 2*R-r ∧ 0 < 2*L-r-1 ∧
      (L-1)/2 < 2*L-r-2 ∧
      j-1 = (L-1)/2 ∧ 3 ≤ L-j := by
  dsimp
  omega

-- The actual selected-variable budget r' is no greater than the
-- worst-case r, even when the fixed outer bridge has double columns.
theorem bridge_budget (k m ext r' : Int)
    (h : m ≤ ext) (hr : r' = k-ext-1) : r' ≤ k-m-1 := by omega

-- The residual deletion rank has a positive interior part even with
-- arbitrary processed tail choices. If a centre column is fixed, at
-- least one of the selected-variable budget has already been consumed.
theorem local_deletions (G loc r s d : Int)
    (h : s ≤ r) (hd : d = 2*G+loc-s) (hg : 0 < 2*G-r) : loc < d := by omega

theorem split_gap_rank (L r s d : Int)
    (hs : s ≤ r-1) (hd : d = 2*(L-1)-s)
    (h : (L-1)/2 < 2*L-r-2) : (L-1)/2 < d-1 := by omega

abbrev Set (A : Type) := A → Prop

def insert {A : Type} (x : A) (S : Set A) : Set A := fun y => y = x ∨ S y
def erase {A : Type} (x : A) (S : Set A) : Set A := fun y => S y ∧ y ≠ x
def swap {A : Type} (F : Set A) (x y : A) : Set A := insert y (erase x F)

def EdgePresent {A : Type} (H : A → A → Prop) (F : Set A) : Prop :=
  ∃ x y, F x ∧ F y ∧ H x y

def Independent {A : Type} (H : A → A → Prop) (F : Set A) : Prop :=
  ¬ EdgePresent H F

-- Exact cross-shelling exchange in ordinary deletion-facet notation.
def OrdinaryExchange {A : Type} (F : Set (Set A)) (lt : Set A → Set A → Prop) : Prop :=
  ∀ U B, F U → F B → lt U B →
    ∃ C x, F C ∧ lt C B ∧ B x ∧ ¬ U x ∧ ¬ C x ∧
      ∀ z, B z → ¬ C z → z = x

def OmittingFirst {A : Type} (p : A) (ltIn ltOut : Set A → Set A → Prop)
    (U B : Set A) : Prop :=
  (¬ U p ∧ B p) ∨ (U p ∧ B p ∧ ltIn U B) ∨
    (¬ U p ∧ ¬ B p ∧ ltOut U B)

theorem omitting_first_exchange {A : Type} (F : Set (Set A)) (p : A)
    (ltIn ltOut : Set A → Set A → Prop)
    (hin : OrdinaryExchange (fun B => F B ∧ B p) ltIn)
    (hout : OrdinaryExchange (fun B => F B ∧ ¬ B p) ltOut)
    (cross : ∀ U B, F U → F B → ¬ U p → B p →
      ∃ C, F C ∧ ¬ C p ∧ ∀ z, B z → ¬ C z → z = p) :
    OrdinaryExchange F (OmittingFirst p ltIn ltOut) := by
  intro U B hU hB hlt
  rcases hlt with h | h | h
  · obtain ⟨C,hC,hCp,honly⟩ := cross U B hU hB h.1 h.2
    exact ⟨C,p,hC,Or.inl ⟨hCp,h.2⟩,h.2,h.1,hCp,honly⟩
  · obtain ⟨C,x,hC,hCB,hBx,hUx,hCx,honly⟩ := hin U B ⟨hU,h.1⟩ ⟨hB,h.2.1⟩ h.2.2
    exact ⟨C,x,hC.1,Or.inr (Or.inl ⟨hC.2,h.2.1,hCB⟩),hBx,hUx,hCx,honly⟩
  · obtain ⟨C,x,hC,hCB,hBx,hUx,hCx,honly⟩ := hout U B ⟨hU,h.1⟩ ⟨hB,h.2.1⟩ h.2.2
    exact ⟨C,x,hC.1,Or.inr (Or.inr ⟨hC.2,h.2.1,hCB⟩),hBx,hUx,hCx,honly⟩

-- A swap adds its incoming vertex, keeps every old vertex other than
-- the removed one, and has exactly that one possible old-vertex loss.
theorem swap_membership {A : Type} (F : Set A) (x y : A) (hxy : x ≠ y) :
    swap F x y y ∧ ¬ swap F x y x ∧
      (∀ z, F z → z ≠ x → swap F x y z) ∧
      (∀ z, F z → ¬ swap F x y z → z = x) := by
  classical
  refine ⟨Or.inl rfl, ?_, ?_, ?_⟩
  · intro h
    rcases h with h | h
    · exact hxy h
    · exact h.2 rfl
  · intro z hz hne
    exact Or.inr ⟨hz,hne⟩
  · intro z hz hnot
    by_cases h : z = x
    · exact h
    · exact False.elim (hnot (Or.inr ⟨hz,h⟩))

-- The connected-edge lift: a prior blocking edge shares one vertex
-- with B and has one vertex outside B. With two possible outgoing
-- vertices in B\U, at least one avoids its shared endpoint.
theorem edge_lift_cross {A : Type} (H : A → A → Prop) (U B : Set A)
    (v w y z : A) (hv : B v) (hw : ¬ B w) (he : H v w)
    (hy : B y) (hyu : ¬ U y) (hz : B z) (hzu : ¬ U z) (hne : y ≠ z) :
    ∃ x, B x ∧ ¬ U x ∧ swap B x w v ∧ swap B x w w ∧
      EdgePresent H (swap B x w) ∧ ¬ swap B x w x ∧
      ∀ a, B a → ¬ swap B x w a → a = x := by
  classical
  have h : (B y ∧ ¬ U y ∧ v ≠ y) ∨ (B z ∧ ¬ U z ∧ v ≠ z) := by
    by_cases h : v = y
    · right
      exact ⟨hz,hzu,fun h2 => hne (h.symm.trans h2)⟩
    · exact Or.inl ⟨hy,hyu,h⟩
  rcases h with h | h
  · have hyw : y ≠ w := fun hh => hw (hh ▸ hy)
    obtain ⟨hadd,hlose,hkeep,honly⟩ := swap_membership B y w hyw
    exact ⟨y,h.1,h.2.1,hkeep v hv h.2.2,hadd,⟨v,w,hkeep v hv h.2.2,hadd,he⟩,hlose,honly⟩
  · have hzw : z ≠ w := fun hh => hw (hh ▸ hz)
    obtain ⟨hadd,hlose,hkeep,honly⟩ := swap_membership B z w hzw
    exact ⟨z,h.1,h.2.1,hkeep v hv h.2.2,hadd,⟨v,w,hkeep v hv h.2.2,hadd,he⟩,hlose,honly⟩

-- At a local-tail or early-component deletion pivot, an independent
-- residual subset meeting an untouched edge component can always be
-- exchanged to make a blocking edge. x is outside that component.
theorem independent_escape {A : Type} (H : A → A → Prop) (B : Set A)
    (x v w : A) (hv : B v) (hxv : v ≠ x) (hxw : w ≠ x)
    (he : H v w) (hi : Independent H (erase x B)) :
    ¬ B w ∧ EdgePresent H (swap B x w) ∧ ¬ swap B x w x ∧
      ∀ a, B a → ¬ swap B x w a → a = x := by
  have hnot : ¬ B w := by
    intro hb
    exact hi ⟨v,w,⟨hv,hxv⟩,⟨hb,hxw⟩,he⟩
  obtain ⟨hadd,hlose,hkeep,honly⟩ := swap_membership B x w (Ne.symm hxw)
  exact ⟨hnot,⟨v,w,hkeep v hv hxv,hadd,he⟩,hlose,honly⟩

-- If the untouched component contains a vertex of the independent
-- residual and every vertex there has a neighbor there, the preceding
-- escape applies. No assumption on the scanned components is needed.
theorem untouched_component_escape {A : Type} (H : A → A → Prop)
    (B Q : Set A) (x : A) (hqx : ¬ Q x)
    (hv : ∃ v, B v ∧ Q v) (hn : ∀ v, Q v → ∃ w, Q w ∧ H v w)
    (hi : Independent H (erase x B)) :
    ∃ w, Q w ∧ ¬ B w ∧ EdgePresent H (swap B x w) ∧
      ¬ swap B x w x ∧ ∀ a, B a → ¬ swap B x w a → a = x := by
  obtain ⟨v,hv,hqv⟩ := hv
  obtain ⟨w,hqw,he⟩ := hn v hqv
  have hxv : v ≠ x := fun h => hqx (h ▸ hqv)
  have hxw : w ≠ x := fun h => hqx (h ▸ hqw)
  exact ⟨w,hqw,independent_escape H B x v w hv hxv hxw he hi⟩

#print axioms threshold
#print axioms bridge_budget
#print axioms local_deletions
#print axioms split_gap_rank
#print axioms omitting_first_exchange
#print axioms swap_membership
#print axioms edge_lift_cross
#print axioms independent_escape
#print axioms untouched_component_escape
end LadderBridge11
