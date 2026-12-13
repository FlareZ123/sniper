import Std
set_option warningAsError true

namespace LadderAntipodal82

-- The literal ladder on n columns and two rows; t selects the twisted seam.
abbrev V (n : Nat) := Fin n × Bool

def Next {n : Nat} (t : Bool) (x y : V n) : Prop :=
  y.1.val = (x.1.val + 1) % n ∧
  y.2 = (if x.1.val + 1 = n then x.2 != t else x.2)

def Adj {n : Nat} (t : Bool) (x y : V n) : Prop :=
  (x.1 = y.1 ∧ x.2 ≠ y.2) ∨ Next t x y ∨ Next t y x

abbrev Set (A : Type) := A → Prop

def Subset {A : Type} (S T : Set A) : Prop := ∀ x, S x → T x

def Disjoint {A : Type} (S T : Set A) : Prop := ∀ x, S x → ¬ T x

def union {A : Type} (S T : Set A) : Set A := fun x => S x ∨ T x

def insert {A : Type} (x : A) (S : Set A) : Set A := fun y => y = x ∨ S y

def erase {A : Type} (x : A) (S : Set A) : Set A := fun y => S y ∧ y ≠ x

inductive Walk {A : Type} (G : A → A → Prop) (S : Set A) : A → A → Prop
  | nil (x : A) (hx : S x) : Walk G S x x
  | cons {x y z : A} (hx : S x) (hxy : G x y) (rest : Walk G S y z) : Walk G S x z

def Connected {A : Type} (G : A → A → Prop) (S : Set A) : Prop :=
  ∀ x y, S x → S y → Walk G S x y

-- Complementary shelling of equal-rank included sets.  The earlier
-- relation is a strict total order on the family (finite in the application).
def Exchange {A : Type} (F : Set (Set A)) (lt : Set A → Set A → Prop) : Prop :=
  ∀ U B, F U → F B → lt U B →
    ∃ C x, F C ∧ lt C B ∧ U x ∧ ¬ B x ∧ C x ∧
      ∀ z, C z → ¬ B z → z = x

def StrictTotalOn {A : Type} (F : Set A) (lt : A → A → Prop) : Prop :=
  (∀ a, F a → ¬ lt a a) ∧
  (∀ a b c, F a → F b → F c → lt a b → lt b c → lt a c) ∧
  (∀ a b, F a → F b → a ≠ b → lt a b ∨ lt b a)

noncomputable def card {n : Nat} (S : Set (V n)) : Nat := by
  classical
  exact ((List.finRange n).flatMap (fun i => [(i,false),(i,true)]) |>.filter (fun x => decide (S x))).length

def CutFamily {n : Nat} (t : Bool) (k : Nat) (S : Set (V n)) : Prop :=
  card S = k ∧ ¬ Connected (Adj t) S

def Q93 (n k : Nat) (t : Bool) : Prop :=
  ∃ lt : Set (V n) → Set (V n) → Prop,
    StrictTotalOn (CutFamily t k) lt ∧ Exchange (CutFamily t k) lt

def OriginalQ93 : Prop := ∀ n k t, 5 ≤ n → 3 ≤ k → k ≤ 2*n-5 → Q93 n k t

-- Graph-geometric local bridge: in an ordered path projection, no walk
-- crosses an empty column.  This applies to the cycle once an empty
-- column has been cut and the remaining positions linearized.
theorem walk_below_gap {A : Type} {G : A → A → Prop} {S : Set A}
    (pos : A → Nat) (c : Nat)
    (step : ∀ x y, S x → S y → G x y → pos y ≤ pos x + 1)
    (empty : ∀ x, S x → pos x ≠ c)
    {x y : A} (w : Walk G S x y) (h : pos x < c) : pos y < c := by
  induction w with
  | nil z hz => exact h
  | @cons u v z hu huv rest ih =>
    have hv : S v := by cases rest with
      | nil v hv => exact hv
      | cons hv _ _ => exact hv
    have hb := step u v hu hv huv
    have hn := empty v hv
    exact ih (by omega)

theorem singleton_cut {A : Type} {G : A → A → Prop} {S : Set A}
    (pos : A → Nat) (p l r : A)
    (hl : S l) (hr : S r) (h1 : pos l < pos p) (h2 : pos p < pos r)
    (sole : ∀ x, S x → pos x = pos p → x = p)
    (step : ∀ x y, S x → S y → G x y → pos y ≤ pos x + 1) :
    ¬ Connected G (erase p S) := by
  intro hc
  have hle : erase p S l := ⟨hl, by intro he; rw [he] at h1; omega⟩
  have hre : erase p S r := ⟨hr, by intro he; rw [he] at h2; omega⟩
  have h := walk_below_gap pos (pos p)
    (fun x y hx hy hg => step x y hx.1 hy.1 hg)
    (fun x hx he => hx.2 (sole x hx.1 he)) (hc l r hle hre) h1
  omega

-- The antipodal parameters, including the integer rounding in the
-- advertised uniform threshold.
def window (k a : Nat) : Nat := max 1 (k+1-a)

theorem threshold (n k : Nat) (hk : 5 ≤ k) (h : 4*k+4 ≤ 3*n) :
    let a := n/2
    let b := n-a
    let L := window k a
    let R := window k b
    k+2 < n ∧ 1 ≤ L ∧ 1 ≤ R ∧ L < a ∧ R < b ∧
      k+2 ≤ a+1+L ∧ k+2 ≤ b+1+R ∧
      k < n-max L R := by
  dsimp
  unfold window
  omega

-- Number of selected vertices is the number of occupied columns plus
-- the number of double columns.  A selected arc and an inner full
-- prefix force the same inequality for arbitrary column lists.
def occupancy (m : List Nat) : Nat := (m.filter (fun x => x > 0)).length
def doubles (m : List Nat) : Nat := (m.filter (fun x => x = 2)).length

theorem sum_columns (m : List Nat) (h : ∀ x ∈ m, x ≤ 2) :
    m.sum = occupancy m + doubles m := by
  induction m with
  | nil => rfl
  | cons x xs ih =>
    have hx := h x (by simp)
    have hxs : ∀ y ∈ xs, y ≤ 2 := fun y hy => h y (by simp [hy])
    have he := ih hxs
    unfold occupancy doubles at *
    rcases (show x = 0 ∨ x = 1 ∨ x = 2 by omega) with rfl | rfl | rfl <;>
      simp at * <;> omega

theorem antipodal_budget (k a : Nat) (m : List Nat)
    (h : ∀ x ∈ m, x ≤ 2) (hcols : a+1 ≤ occupancy m)
    (hfull : window k a ≤ doubles m) : k+2 ≤ m.sum := by
  rw [sum_columns m h]
  unfold window at hfull
  omega

theorem bridge_budget (n k L R : Nat) (m : List Nat)
    (h : ∀ x ∈ m, x ≤ 2)
    (hcols : n-1-L-R+1+min L R ≤ occupancy m)
    (hwindow : L+R+1 ≤ n) (hgap : k < n-max L R) : k < m.sum := by
  rw [sum_columns m h]
  omega

-- Exact complementary exchange gluing for a containing-first split.
-- The earlier order is defined on original sets, not projected masks.
def ContainingFirst {A : Type} (p : A) (ltIn ltOut : Set A → Set A → Prop)
    (U B : Set A) : Prop :=
  (U p ∧ ¬ B p) ∨ (U p ∧ B p ∧ ltIn U B) ∨
    (¬ U p ∧ ¬ B p ∧ ltOut U B)

theorem containing_first_exchange {A : Type} (F : Set (Set A)) (p : A)
    (ltIn ltOut : Set A → Set A → Prop)
    (hin : Exchange (fun B => F B ∧ B p) ltIn)
    (hout : Exchange (fun B => F B ∧ ¬ B p) ltOut)
    (cross : ∀ B, F B → ¬ B p → ∃ C, F C ∧ C p ∧
      ∀ z, C z → ¬ B z → z = p) :
    Exchange F (ContainingFirst p ltIn ltOut) := by
  intro U B hU hB hlt
  rcases hlt with h | h | h
  · obtain ⟨C,hC,hCp,honly⟩ := cross B hB h.2
    exact ⟨C,p,hC,Or.inl ⟨hCp,h.2⟩,h.1,h.2,hCp,honly⟩
  · obtain ⟨C,x,hC,hCB,hUx,hBx,hCx,honly⟩ := hin U B ⟨hU,h.1⟩ ⟨hB,h.2.1⟩ h.2.2
    exact ⟨C,x,hC.1,Or.inr (Or.inl ⟨hC.2,h.2.1,hCB⟩),hUx,hBx,hCx,honly⟩
  · obtain ⟨C,x,hC,hCB,hUx,hBx,hCx,honly⟩ := hout U B ⟨hU,h.1⟩ ⟨hB,h.2.1⟩ h.2.2
    exact ⟨C,x,hC.1,Or.inr (Or.inr ⟨hC.2,h.2.1,hCB⟩),hUx,hBx,hCx,honly⟩

#print axioms walk_below_gap
#print axioms singleton_cut
#print axioms threshold
#print axioms sum_columns
#print axioms antipodal_budget
#print axioms bridge_budget
#print axioms containing_first_exchange
end LadderAntipodal82
