import Std

namespace QuotientSwitch105

variable {ι : Type}
abbrev Constraints (ι : Type) := ι → ι → Int → Prop
abbrev Vec (ι : Type) := ι → Int

def Good (C : Constraints ι) (x : Vec ι) : Prop :=
  ∀ i j c, C i j c → x i - x j ≤ c

def Shift (x : Vec ι) (k : Int) : Vec ι := fun i => x i + k

theorem shift_good {C : Constraints ι} {x : Vec ι} (h : Good C x) (k : Int) :
    Good C (Shift x k) := by
  intro i j c hc
  have hh := h i j c hc
  unfold Shift
  omega

-- An edge means some mixed high/low assignment would violate a constraint.
def Bad (C : Constraints ι) (x y : Vec ι) (i j : ι) : Prop :=
  ∃ c, C i j c ∧ c < max (x i) (y i) - min (x j) (y j)

def Edge (C : Constraints ι) (x y : Vec ι) (i j : ι) : Prop :=
  Bad C x y i j ∨ Bad C x y j i

theorem bad_same_sign {C : Constraints ι} {x y : Vec ι} {i j : ι}
    (hx : Good C x) (hy : Good C y) (h : Bad C x y i j) :
    (x i > y i ∧ x j > y j) ∨ (x i < y i ∧ x j < y j) := by
  obtain ⟨c, hc, hbad⟩ := h
  have hxij := hx i j c hc
  have hyij := hy i j c hc
  omega

theorem edge_same_sign {C : Constraints ι} {x y : Vec ι} {i j : ι}
    (hx : Good C x) (hy : Good C y) (h : Edge C x y i j) :
    (x i > y i ∧ x j > y j) ∨ (x i < y i ∧ x j < y j) := by
  rcases h with h | h
  · exact bad_same_sign hx hy h
  · rcases bad_same_sign hx hy h with h | h
    · exact Or.inl ⟨h.2, h.1⟩
    · exact Or.inr ⟨h.2, h.1⟩

inductive Reach (E : ι → ι → Prop) (S : ι → Prop) : ι → Prop where
  | seed {i} : S i → Reach E S i
  | step {i j} : Reach E S i → E i j → Reach E S j

theorem reach_positive {C : Constraints ι} {x y : Vec ι} {S : ι → Prop}
    (hx : Good C x) (hy : Good C y) (hs : ∀ i, S i → x i > y i)
    {i : ι} (h : Reach (Edge C x y) S i) : x i > y i := by
  induction h with
  | seed h => exact hs _ h
  | step _ he ih =>
    rcases edge_same_sign hx hy he with hpos | hneg
    · exact hpos.2
    · omega

noncomputable def Swap (P : ι → Prop) (x y : Vec ι) : Vec ι :=
  fun i => @ite Int (P i) (Classical.propDecidable (P i)) (y i) (x i)


theorem swap_good {C : Constraints ι} {x y : Vec ι} {P : ι → Prop}
    (hx : Good C x) (hy : Good C y)
    (hclosed : ∀ i j, P i → Edge C x y i j → P j) : Good C (Swap P x y) := by
  intro i j c hc
  have hxij := hx i j c hc
  have hyij := hy i j c hc
  by_cases hi : P i <;> by_cases hj : P j <;> simp [Swap, hi, hj]
  · exact hyij
  · apply Classical.byContradiction
    intro h
    have hb : Bad C x y i j := ⟨c, hc, by omega⟩
    exact hj (hclosed i j hi (Or.inl hb))
  · apply Classical.byContradiction
    intro h
    have hb : Bad C x y i j := ⟨c, hc, by omega⟩
    exact hi (hclosed j i hj (Or.inr hb))
  · exact hxij

theorem edge_symm_values (C : Constraints ι) (x y : Vec ι) :
    Edge C x y = Edge C y x := by
  funext i j
  simp [Edge, Bad, Int.max_comm, Int.min_comm]

theorem swap_both_good {C : Constraints ι} {x y : Vec ι} {P : ι → Prop}
    (hx : Good C x) (hy : Good C y)
    (hclosed : ∀ i j, P i → Edge C x y i j → P j) :
    Good C (Swap P x y) ∧ Good C (Swap P y x) := by
  constructor
  · exact swap_good hx hy hclosed
  · apply swap_good hy hx
    rw [← edge_symm_values C x y]
    exact hclosed

theorem swap_max_min (P : ι → Prop) (x y : Vec ι) (i : ι) :
    max (Swap P x y i) (Swap P y x i) = max (x i) (y i) ∧
    min (Swap P x y i) (Swap P y x i) = min (x i) (y i) := by
  by_cases h : P i <;> simp [Swap, h, Int.max_comm, Int.min_comm]

theorem swap_edge (C : Constraints ι) (P : ι → Prop) (x y : Vec ι) :
    Edge C (Swap P x y) (Swap P y x) = Edge C x y := by
  funext i j
  simp only [Edge, Bad, (swap_max_min P x y i).1, (swap_max_min P x y i).2,
    (swap_max_min P x y j).1, (swap_max_min P x y j).2]

theorem swap_involution (P : ι → Prop) (x y : Vec ι) :
    Swap P (Swap P x y) (Swap P y x) = x := by
  funext i
  by_cases h : P i <;> simp [Swap, h]

noncomputable def Exchange (C : Constraints ι) (S : ι → Prop)
    (x y : Vec ι) : Vec ι × Vec ι :=
  let P := Reach (Edge C x y) S
  (Swap P x y, Swap P y x)

theorem exchange_good {C : Constraints ι} {S : ι → Prop} {x y : Vec ι}
    (hx : Good C x) (hy : Good C y) :
    Good C (Exchange C S x y).1 ∧ Good C (Exchange C S x y).2 := by
  apply swap_both_good hx hy
  intro i j hi he
  exact Reach.step hi he

theorem exchange_involution (C : Constraints ι) (S : ι → Prop) (x y : Vec ι) :
    Exchange C S (Exchange C S x y).1 (Exchange C S x y).2 = (x, y) := by
  let P := Reach (Edge C x y) S
  change Exchange C S (Swap P x y) (Swap P y x) = (x, y)
  unfold Exchange
  rw [swap_edge]
  exact Prod.ext (swap_involution P x y) (swap_involution P y x)

theorem exchange_sum (C : Constraints ι) (S : ι → Prop) (x y : Vec ι) (i : ι) :
    (Exchange C S x y).1 i + (Exchange C S x y).2 i = x i + y i := by
  by_cases h : Reach (Edge C x y) S i <;> simp [Exchange, Swap, h, Int.add_comm]

theorem exchange_seed {C : Constraints ι} {S : ι → Prop} {x y : Vec ι} {i : ι}
    (h : S i) : (Exchange C S x y).1 i = y i ∧ (Exchange C S x y).2 i = x i := by
  have hr : Reach (Edge C x y) S i := Reach.seed h
  simp [Exchange, Swap, hr]

theorem exchange_nonpositive {C : Constraints ι} {S : ι → Prop} {x y : Vec ι} {i : ι}
    (hx : Good C x) (hy : Good C y) (hs : ∀ j, S j → x j > y j)
    (hi : x i ≤ y i) :
    (Exchange C S x y).1 i = x i ∧ (Exchange C S x y).2 i = y i := by
  have hn : ¬ Reach (Edge C x y) S i := by
    intro h
    have := reach_positive hx hy hs h
    omega
  simp [Exchange, Swap, hn]

-- Input levels a,b, with common prescribed zero coordinates S and
-- common prescribed height coordinates T. Balancing exchanges just the
-- components that touch S after shifting the first vector up by 1.
def Level (C : Constraints ι) (S T : ι → Prop) (a : Int) (x : Vec ι) : Prop :=
  Good C x ∧ (∀ i, S i → x i = 0) ∧ (∀ i, T i → x i = a)

noncomputable def Balance (C : Constraints ι) (S : ι → Prop) (x y : Vec ι) :
    Vec ι × Vec ι :=
  let p := Exchange C S (Shift x 1) y
  (p.1, Shift p.2 (-1))

theorem balance_levels {C : Constraints ι} {S T : ι → Prop} {a b : Int} {x y : Vec ι}
    (hab : a < b) (hx : Level C S T a x) (hy : Level C S T b y) :
    Level C S T (a+1) (Balance C S x y).1 ∧
    Level C S T (b-1) (Balance C S x y).2 := by
  obtain ⟨hxg, hxs, hxt⟩ := hx
  obtain ⟨hyg, hys, hyt⟩ := hy
  have hg := exchange_good (C := C) (S := S) (shift_good hxg 1) hyg
  have hs : ∀ i, S i → Shift x 1 i > y i := by
    intro i hi
    simp [Shift, hxs i hi, hys i hi]
  have hseed : ∀ i, S i → (Exchange C S (Shift x 1) y).1 i = y i ∧
      (Exchange C S (Shift x 1) y).2 i = Shift x 1 i := by
    intro i hi
    exact exchange_seed hi
  have ht : ∀ i, T i → (Exchange C S (Shift x 1) y).1 i = Shift x 1 i ∧
      (Exchange C S (Shift x 1) y).2 i = y i := by
    intro i hi
    apply exchange_nonpositive (shift_good hxg 1) hyg hs
    simp [Shift, hxt i hi, hyt i hi]
    omega
  refine ⟨⟨hg.1, ?_, ?_⟩, ⟨shift_good hg.2 (-1), ?_, ?_⟩⟩
  · intro i hi
    simp [Balance, (hseed i hi).1, hys i hi]
  · intro i hi
    simp [Balance, (ht i hi).1, Shift, hxt i hi]
  · intro i hi
    simp [Balance, Shift, (hseed i hi).2, hxs i hi]
  · intro i hi
    simp [Balance, Shift, (ht i hi).2, hyt i hi]
    omega

theorem balance_sum (C : Constraints ι) (S : ι → Prop) (x y : Vec ι) (i : ι) :
    (Balance C S x y).1 i + (Balance C S x y).2 i = x i + y i := by
  have h := exchange_sum C S (Shift x 1) y i
  simp [Balance, Shift] at *
  omega

noncomputable def Unbalance (C : Constraints ι) (S : ι → Prop) (x y : Vec ι) :
    Vec ι × Vec ι :=
  let p := Exchange C S x (Shift y 1)
  (Shift p.1 (-1), p.2)

theorem unbalance_balance (C : Constraints ι) (S : ι → Prop) (x y : Vec ι) :
    Unbalance C S (Balance C S x y).1 (Balance C S x y).2 = (x, y) := by
  have hshift (v : Vec ι) : Shift (Shift v (-1)) 1 = v := by
    funext i
    simp [Shift]
    omega
  have hshift' (v : Vec ι) : Shift (Shift v 1) (-1) = v := by
    funext i
    simp [Shift]
    omega
  simp only [Balance, Unbalance, hshift, exchange_involution, hshift']

theorem balance_injective (C : Constraints ι) (S : ι → Prop) :
    ∀ x y x' y' : Vec ι, Balance C S x y = Balance C S x' y' → x = x' ∧ y = y' := by
  intro x y x' y' h
  have hh := congrArg (fun p : Vec ι × Vec ι => Unbalance C S p.1 p.2) h
  simp only [unbalance_balance, Prod.mk.injEq] at hh
  exact hh

#print axioms balance_levels
#print axioms balance_sum
#print axioms balance_injective

end QuotientSwitch105
