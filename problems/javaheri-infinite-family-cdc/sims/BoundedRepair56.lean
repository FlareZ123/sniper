import WideRepair56
import SafeSaturation56

/-! Uniform finite repair for every bounded integer demand. The proof uses
    diagonal compactness of Boolean vertex cuts, not an infinite cover. -/
namespace FiniteRepair56.Bounded
open FiniteRepair56 FiniteRepair56.Wide
abbrev Ends := Edge -> Nat × Nat
abbrev Cut := Nat -> Bool

def crosses (E : Ends) (X : Cut) (e : Edge) : Prop := X (E e).1 ≠ X (E e).2

def cutTerm (E : Ends) (X : Cut) (w : Weight) (e : Edge) : Nat :=
  if X (E e).1 = X (E e).2 then 0 else w e

def cap (E : Ends) (X : Cut) (w : Weight) : Nat -> Nat
  | 0 => 0
  | n+1 => cap E X w n + cutTerm E X w n

-- A finite prefix reaching twice the demand is equivalent to cut dominance,
-- including infinite cuts. Zero demands cause no restriction.
def Balanced (E : Ends) (w : Weight) : Prop :=
  ∀ X e, crosses E X e -> ∃ n, 2*w e ≤ cap E X w n

def CutInterface (E : Ends) (V : Valid) : Prop := ∀ w, Balanced E w ↔ LocalSat V w

theorem cap_congr (E : Ends) (X Y : Cut) (a b : Weight) (n : Nat)
    (h : ∀ e, e < n -> cutTerm E X a e = cutTerm E Y b e) :
    cap E X a n = cap E Y b n := by
  induction n with
  | zero => rfl
  | succ n ih =>
    simp only [cap]
    rw [ih (fun e he => h e (by omega)),h n (by omega)]

theorem cap_add_identity (E : Ends) (X Y Z : Cut) (a b c : Weight)
    (h : ∀ e, cutTerm E X a e + cutTerm E Y b e = cutTerm E Z c e) :
    ∀ n, cap E X a n + cap E Y b n = cap E Z c n := by
  intro n
  induction n with
  | zero => rfl
  | succ n ih => simp only [cap]; have := h n; omega

theorem cap_mono_step (E : Ends) (X : Cut) (w : Weight) (n : Nat) :
    cap E X w n ≤ cap E X w (n+1) := by simp [cap]

theorem cap_mono_add (E : Ends) (X : Cut) (w : Weight) (n k : Nat) :
    cap E X w n ≤ cap E X w (n+k) := by
  induction k with
  | zero => simp
  | succ k ih => exact Nat.le_trans ih (cap_mono_step E X w (n+k))

theorem cap_mono (E : Ends) (X : Cut) (w : Weight) {n m : Nat} (h : n ≤ m) :
    cap E X w n ≤ cap E X w m := by
  obtain ⟨ k,rfl ⟩ := Nat.exists_eq_add_of_le h
  exact cap_mono_add E X w n k

theorem cap_bounded_finite (E : Ends) (X : Cut) (w : Weight) (B : Nat)
    (h : ∀ n, cap E X w n ≤ B) : ∃ N, ∀ e, N ≤ e -> cutTerm E X w e = 0 := by
  induction B with
  | zero =>
    refine ⟨ 0,?_ ⟩
    intro e _
    have h1 := h (e+1)
    simp only [cap] at h1; omega
  | succ B ih =>
    classical
    by_cases hB : ∃ n, cap E X w n = B+1
    · obtain ⟨ N,hN ⟩ := hB
      refine ⟨ N,?_ ⟩
      intro e he
      have hm := cap_mono E X w he
      have h1 := h (e+1)
      simp only [cap] at h1; omega
    · exact ih (fun n => by have h1 := h n; have h2 : cap E X w n ≠ B+1 := fun hh => hB ⟨ n,hh ⟩; omega)

-- Cantor-space diagonal compactness, with an index at least the stage.
def Unbounded (S : Nat -> Prop) : Prop := ∀ n, ∃ i, n ≤ i ∧ S i

theorem split_unbounded (S : Nat -> Prop) (hS : Unbounded S) (f : Nat -> Bool) :
    ∃ b : Bool, Unbounded (fun i => S i ∧ f i = b) := by
  classical
  by_cases h : Unbounded (fun i => S i ∧ f i = true)
  · exact ⟨ true,h ⟩
  · refine ⟨ false,?_ ⟩
    apply Classical.byContradiction
    intro hn
    have ht : ∃ n, ∀ i, n ≤ i -> S i -> f i ≠ true := by
      apply Classical.byContradiction
      intro hh; apply h; intro n
      apply Classical.byContradiction; intro hbad
      apply hh; refine ⟨ n,?_ ⟩
      intro i hi hSi hfi; exact hbad ⟨ i,hi,hSi,hfi ⟩
    have hf : ∃ n, ∀ i, n ≤ i -> S i -> f i ≠ false := by
      apply Classical.byContradiction
      intro hh; apply hn; intro n
      apply Classical.byContradiction; intro hbad
      apply hh; refine ⟨ n,?_ ⟩
      intro i hi hSi hfi; exact hbad ⟨ i,hi,hSi,hfi ⟩
    obtain ⟨ m,hm ⟩ := ht
    obtain ⟨ n,hn' ⟩ := hf
    obtain ⟨ i,hi,hSi ⟩ := hS (max m n)
    cases hfi : f i with
    | false => exact hn' i (by omega) hSi hfi
    | true => exact hm i (by omega) hSi hfi

abbrev InfiniteSet := {S : Nat -> Prop // Unbounded S}

noncomputable def pickBit (X : Nat -> Cut) (v : Nat) (S : InfiniteSet) : Bool :=
  Classical.choose (split_unbounded S.val S.property (fun i => X i v))

noncomputable def refineSet (X : Nat -> Cut) (v : Nat) (S : InfiniteSet) : InfiniteSet :=
  ⟨ fun i => S.val i ∧ X i v = pickBit X v S,
    Classical.choose_spec (split_unbounded S.val S.property (fun i => X i v)) ⟩

noncomputable def sets (X : Nat -> Cut) : Nat -> InfiniteSet
  | 0 => ⟨ fun _ => True,fun n => ⟨ n,Nat.le_refl _,trivial ⟩ ⟩
  | n+1 => refineSet X n (sets X n)

noncomputable def limit (X : Nat -> Cut) : Cut := fun v => pickBit X v (sets X v)

noncomputable def index (X : Nat -> Cut) (n : Nat) : Nat :=
  Classical.choose ((sets X n).property n)

theorem index_spec (X : Nat -> Cut) (n : Nat) : n ≤ index X n ∧ (sets X n).val (index X n) :=
  Classical.choose_spec ((sets X n).property n)

theorem sets_nested_add (X : Nat -> Cut) (n k i : Nat) :
    (sets X (n+k)).val i -> (sets X n).val i := by
  induction k with
  | zero => simp
  | succ k ih =>
    intro hi
    change (sets X (n+k)).val i ∧ X i (n+k) = pickBit X (n+k) (sets X (n+k)) at hi
    exact ih hi.1

theorem sets_nested (X : Nat -> Cut) {n m i : Nat} (h : n ≤ m) :
    (sets X m).val i -> (sets X n).val i := by
  obtain ⟨ k,rfl ⟩ := Nat.exists_eq_add_of_le h
  exact sets_nested_add X n k i

theorem diagonal_agrees (X : Nat -> Cut) (n v : Nat) (hv : v < n) :
    X (index X n) v = limit X v := by
  have h := sets_nested X (show v+1 ≤ n by omega) (index_spec X n).2
  change (sets X v).val (index X n) ∧ X (index X n) v = pickBit X v (sets X v) at h
  exact h.2

-- A finite bound on the endpoints of the first n enumerated edges.
def endBound (E : Ends) : Nat -> Nat
  | 0 => 0
  | n+1 => max (endBound E n) (max ((E n).1+1) ((E n).2+1))

theorem endBound_spec (E : Ends) (n e : Nat) (he : e < n) :
    (E e).1 < endBound E n ∧ (E e).2 < endBound E n := by
  induction n with
  | zero => omega
  | succ n ih =>
    by_cases hh : e < n
    · have h := ih hh
      simp only [endBound]; omega
    · have h : e=n := by omega
      subst e; simp only [endBound]; omega

def xorCut (X Y : Cut) : Cut := fun v => xor (X v) (Y v)

theorem xor_cross (E : Ends) (X Y : Cut) (e : Edge) :
    crosses E (xorCut X Y) e ↔
      ((crosses E X e ∧ ¬ crosses E Y e) ∨ (¬ crosses E X e ∧ crosses E Y e)) := by
  unfold crosses xorCut
  cases h1 : X (E e).1 <;> cases h2 : X (E e).2 <;>
    cases h3 : Y (E e).1 <;> cases h4 : Y (E e).2 <;> simp

theorem cutTerm_cases (E : Ends) (X : Cut) (w : Weight) (e : Edge) :
    (crosses E X e -> cutTerm E X w e = w e) ∧
    (¬ crosses E X e -> cutTerm E X w e = 0) := by
  constructor <;> intro h <;> unfold crosses at h <;> simp [cutTerm,h]

abbrev correct := SafeSaturation.correct

def Uniform (E : Ends) (w u : Weight) (d : Nat) : Prop :=
  ∃ N, d ≤ N ∧ ∀ a : Weight,
    (∀ e, a e ≤ w e) -> (∀ e, e < N -> a e = w e) ->
    Balanced E a -> Balanced E (correct a w u)

structure BadWitness (E : Ends) (w u : Weight) (N : Nat) where
  a : Weight
  X : Cut
  e : Edge
  a_le : ∀ f, a f ≤ w f
  sat : ∀ f, f < N -> a f = w f
  balanced : Balanced E a
  cross : crosses E X e
  bad : ∀ k, cap E X (correct a w u) k < 2 * correct a w u e

theorem not_uniform_witness {E : Ends} {w u : Weight} {d : Nat}
    (h : ¬ Uniform E w u d) (N : Nat) (hN : d ≤ N) : Nonempty (BadWitness E w u N) := by
  classical
  apply Classical.byContradiction
  intro hbad
  apply h
  refine ⟨ N,hN,?_ ⟩
  intro a ha hs hb X e he
  apply Classical.byContradiction
  intro hn
  apply hbad
  exact ⟨ ⟨ a,X,e,ha,hs,hb,he,fun k => by
    by_cases hlt : cap E X (correct a w u) k < 2 * correct a w u e
    · exact hlt
    · exact False.elim (hn ⟨ k,by omega ⟩) ⟩ ⟩

theorem correction_saturated (a w u : Weight) (f : Edge) (h : a f = w f) :
    correct a w u f = u f := by unfold correct SafeSaturation.correct; rw [h]; omega

theorem correction_unchanged (a w u : Weight) (f : Edge) (h : w f = u f) :
    correct a w u f = a f := by unfold correct SafeSaturation.correct; rw [h]; omega

theorem correction_bounds {a w u : Weight} {d N : Nat}
    (hd : ∀ e, d ≤ e -> w e = u e) (hN : d ≤ N)
    (ha : ∀ e, a e ≤ w e) (hs : ∀ e, e < N -> a e = w e) :
    (∀ e, correct a w u e ≤ u e) ∧ (∀ e, correct a w u e + w e = a e + u e) := by
  constructor
  · intro e
    by_cases he : e < d
    · rw [correction_saturated a w u e (hs e (Nat.lt_of_lt_of_le he hN))]
      exact Nat.le_refl _
    · have h := hd e (Nat.le_of_not_gt he)
      rw [correction_unchanged a w u e h,← h]; exact ha e
  · intro e
    by_cases he : e < d
    · have h := hs e (Nat.lt_of_lt_of_le he hN)
      rw [correction_saturated a w u e h,h]; omega
    · have h := hd e (Nat.le_of_not_gt he)
      rw [correction_unchanged a w u e h,h]

-- If Y agrees with X on the crossing status of all changed edges and
-- contains every positive-w crossing of X, subtract the common cut terms.
theorem xor_term_identity (E : Ends) (X Y : Cut) (a w u : Weight) (d : Nat)
    (hd : ∀ e, d ≤ e -> w e = u e)
    (ha : ∀ e, a e ≤ w e)
    (hagree : ∀ e, e < d -> (crosses E X e ↔ crosses E Y e))
    (hcontain : ∀ e, crosses E X e -> 0 < w e -> crosses E Y e) :
    ∀ e, cutTerm E (xorCut X Y) a e + cutTerm E X (correct a w u) e =
      cutTerm E Y (correct a w u) e := by
  intro e
  classical
  have hxor := xor_cross E X Y e
  have hx := cutTerm_cases E X (correct a w u) e
  have hy := cutTerm_cases E Y (correct a w u) e
  have hz := cutTerm_cases E (xorCut X Y) a e
  by_cases hX : crosses E X e <;> by_cases hY : crosses E Y e
  · rw [hx.1 hX,hy.1 hY,hz.2 (by simp [hxor,hX,hY])]; omega
  · have hge : d ≤ e := by
      apply Classical.byContradiction; intro hn
      exact hY ((hagree e (by omega)).mp hX)
    have hw : w e = 0 := by
      by_cases hw : 0 < w e
      · exact False.elim (hY (hcontain e hX hw))
      · omega
    have hb := correction_unchanged a w u e (hd e hge)
    have ha0 := ha e
    rw [hx.1 hX,hy.2 hY,hz.1 (by simp [hxor,hX,hY]),hb]; omega
  · have hge : d ≤ e := by
      apply Classical.byContradiction; intro hn
      exact hX ((hagree e (by omega)).mpr hY)
    have hb := correction_unchanged a w u e (hd e hge)
    rw [hx.2 hX,hy.1 hY,hz.1 (by simp [hxor,hX,hY]),hb]; omega
  · rw [hx.2 hX,hy.2 hY,hz.2 (by simp [hxor,hX,hY])]

-- Boundedness is used only to force the limiting bad cut to have finite
-- positive capacity. No global faithful cover of u is assumed.
theorem uniform_bounded_repair {E : Ends} {w u : Weight} {d W : Nat}
    (hd : ∀ e, d ≤ e -> w e = u e) (hu : Balanced E u)
    (hW : ∀ e, u e ≤ W) : Uniform E w u d := by
  classical
  apply Classical.byContradiction; intro hnon
  let z : (n : Nat) -> BadWitness E w u (n+d) :=
    fun n => Classical.choice (not_uniform_witness hnon (n+d) (by omega))
  let Xs : Nat -> Cut := fun n => (z n).X
  let X := limit Xs
  let s := index Xs
  let a : Nat -> Weight := fun n => (z (s n)).a
  let b : Nat -> Weight := fun n => correct (a n) w u
  let Y : Nat -> Cut := fun n => (z (s n)).X
  let f : Nat -> Edge := fun n => (z (s n)).e
  have hs : ∀ n, n ≤ s n := fun n => (index_spec Xs n).1
  have hagreeV : ∀ n v, v < n -> Y n v = X v := fun n v h => diagonal_agrees Xs n v h
  have hagreeE : ∀ n m e, endBound E m ≤ n -> e < m ->
      (crosses E (Y n) e ↔ crosses E X e) := by
    intro n m e hnm hem
    have h := endBound_spec E m e hem
    unfold crosses
    rw [hagreeV n _ (by omega),hagreeV n _ (by omega)]
  have hale : ∀ n e, a n e ≤ w e := fun n e => (z (s n)).a_le e
  have hbsat : ∀ n e, e < n -> b n e = u e := by
    intro n e he
    apply correction_saturated
    exact (z (s n)).sat e (by have := hs n; omega)
  have hble : ∀ n e, b n e ≤ u e := by
    intro n e
    exact (correction_bounds hd (show d ≤ s n+d by omega) (z (s n)).a_le (z (s n)).sat).1 e
  have hbad : ∀ n k, cap E (Y n) (b n) k < 2*b n (f n) := fun n k => (z (s n)).bad k
  have hcross : ∀ n, crosses E (Y n) (f n) := fun n => (z (s n)).cross
  have hcap : ∀ n m, max m (endBound E m) ≤ n -> cap E (Y n) (b n) m = cap E X u m := by
    intro n m hn
    apply cap_congr
    intro e he
    have hh := endBound_spec E m e he
    unfold cutTerm
    rw [hagreeV n _ (by omega),hagreeV n _ (by omega),hbsat n e (by omega)]
  have hlimitbound : ∀ m, cap E X u m ≤ 2*W := by
    intro m
    let n := max m (endBound E m)
    have hc := hcap n m (Nat.le_refl _)
    have hb := hbad n m
    have hl := hble n (f n)
    have hw := hW (f n)
    omega
  obtain ⟨ M,hM ⟩ := cap_bounded_finite E X u (2*W) hlimitbound
  let K := max M d
  -- A fixed edge cannot remain the offending edge along the diagonal sequence.
  have havoid : ∀ e, ∃ N, ∀ n, N ≤ n -> f n ≠ e := by
    intro e
    by_cases he : crosses E X e
    · obtain ⟨ m,hm ⟩ := hu X e he
      refine ⟨ max (e+1) (max m (endBound E m)),?_ ⟩
      intro n hn hfe
      have hc := hcap n m (by omega)
      have hb := hbad n m
      rw [hfe,hbsat n e (by omega)] at hb
      omega
    · refine ⟨ endBound E (e+1),?_ ⟩
      intro n hn hfe
      have hc := hcross n
      rw [hfe] at hc
      exact he ((hagreeE n (e+1) e hn (by omega)).mp hc)
  have havoid_lt : ∀ k, ∃ N, ∀ n, N ≤ n -> k ≤ f n := by
    intro k
    induction k with
    | zero => exact ⟨ 0,fun _ _ => Nat.zero_le _ ⟩
    | succ k ih =>
      obtain ⟨ N,hN ⟩ := ih
      obtain ⟨ P,hP ⟩ := havoid k
      refine ⟨ max N P,?_ ⟩
      intro n hn
      have h1 := hN n (by omega)
      have h2 := hP n (by omega)
      exact Nat.succ_le_of_lt (Nat.lt_of_le_of_ne h1 (Ne.symm h2))
  obtain ⟨ T,hT ⟩ := havoid_lt K
  let n := max T (endBound E K)
  have hKf : K ≤ f n := hT n (by dsimp [n]; omega)
  have hde : d ≤ f n := Nat.le_trans (Nat.le_max_right M d) hKf
  have hMe : M ≤ f n := Nat.le_trans (Nat.le_max_left M d) hKf
  have hbpos : 0 < b n (f n) := by have := hbad n 0; simp [cap] at this; omega
  have huPos : 0 < u (f n) := by have := hble n (f n); omega
  have hXnon : ¬ crosses E X (f n) := by
    intro hh
    have ht := (cutTerm_cases E X u (f n)).1 hh
    have hz := hM (f n) hMe
    omega
  have hYcross : crosses E (Y n) (f n) := hcross n
  have hxor : crosses E (xorCut X (Y n)) (f n) :=
    (xor_cross E X (Y n) (f n)).mpr (Or.inr ⟨ hXnon,hYcross ⟩)
  have hcontain : ∀ e, crosses E X e -> 0 < w e -> crosses E (Y n) e := by
    intro e he hw
    by_cases hh : e < K
    · exact (hagreeE n K e (by dsimp [n]; omega) hh).mpr he
    · have hge : d ≤ e := Nat.le_trans (Nat.le_max_right M d) (Nat.le_of_not_gt hh)
      have hme : M ≤ e := Nat.le_trans (Nat.le_max_left M d) (Nat.le_of_not_gt hh)
      have ht := (cutTerm_cases E X u e).1 he
      have hz := hM e hme
      have hwu := hd e hge
      omega
  have hDagree : ∀ e, e < d -> (crosses E X e ↔ crosses E (Y n) e) := by
    intro e he
    have heK : e < K := Nat.lt_of_lt_of_le he (Nat.le_max_right M d)
    exact (hagreeE n K e (by dsimp [n]; omega) heK).symm
  have hid := xor_term_identity E X (Y n) (a n) w u d hd (hale n) hDagree hcontain
  have hsums := cap_add_identity E (xorCut X (Y n)) X (Y n) (a n) (b n) (b n) hid
  obtain ⟨ k,hk ⟩ := (z (s n)).balanced (xorCut X (Y n)) (f n) hxor
  change 2*a n (f n) ≤ cap E (xorCut X (Y n)) (a n) k at hk
  have hbf : b n (f n) = a n (f n) := correction_unchanged (a n) w u (f n) (hd _ hde)
  have hbadk := hbad n k
  have hsumk := hsums k
  omega


def WideSafe (V : Valid) (I : Incidence) (w : Weight) : Prop :=
  ∀ n, ∃ a : Weight, FiniteSupp a ∧ (∀ e, a e ≤ w e) ∧
    (∀ e, e < n -> a e = w e) ∧ WideAdmissible V I a ∧
    WideAdmissible V I (fun e => w e - a e)

theorem list_bound (L : List Nat) : ∃ n, ∀ e ∈ L, e < n := by
  induction L with
  | nil => exact ⟨ 0,by simp ⟩
  | cons e L ih =>
    obtain ⟨ n,hn ⟩ := ih
    refine ⟨ max (e+1) n,?_ ⟩
    intro f hf
    rcases List.mem_cons.mp hf with rfl | hf
    · omega
    · have h := hn f hf; omega

theorem finite_diff_bound {w u : Weight} (hd : FiniteDiff w u) :
    ∃ d, ∀ e, d ≤ e -> w e = u e := by
  obtain ⟨ D,hD ⟩ := hd
  obtain ⟨ d,hd ⟩ := list_bound D
  refine ⟨ d,?_ ⟩
  intro e he
  classical
  by_cases h : w e = u e
  · exact h
  · exact False.elim (Nat.not_lt_of_ge he (hd e (hD e h)))

theorem covered_finite_prefix {V : Valid} (P : Family) (hP : FamilyOK V P) (n : Nat) :
    LocalSat V (tally P n) := by
  intro e; exact ⟨ P,n,hP,fun _ => Nat.le_refl _,rfl ⟩

theorem covered_wide_safe {V : Valid} {I : Incidence} {w : Weight}
    (hp : CircuitParity V I) (hw : WideAdmissible V I w) (hc : Covered V w) : WideSafe V I w := by
  obtain ⟨ P,hP,hs ⟩ := hc
  intro n
  obtain ⟨ N,hN ⟩ := stable_on_list hs (List.range n)
  have hle := tally_le_weight hs N
  refine ⟨ tally P N,⟨ prefixEdges P N,fun e he => (prefix_pos P N e).mp he ⟩,hle,
    (fun e he => hN e (List.mem_range.mpr he) N (Nat.le_refl _)),
    ⟨ tally_even hp hP N,covered_finite_prefix P hP N ⟩,?_ ⟩
  refine ⟨ ?_,covered_local_sat (SafeSaturation.covered_tail hP hs N) ⟩
  exact even_balance I _ (tally P N) w (fun _ => 0)
    (by intro e; have h := SafeSaturation.residual_balance hle e; simpa [SafeSaturation.residual] using h)
    (tally_even hp hP N) hw.1 (zero_even I)

theorem bounded_safe_transfer {E : Ends} {V : Valid} {I : Incidence} {w u : Weight} {W : Nat}
    (hi : CutInterface E V) (hw : WideAdmissible V I w) (hu : WideAdmissible V I u)
    (hd : FiniteDiff w u) (hW : ∀ e, u e ≤ W) (hs : WideSafe V I w) : WideSafe V I u := by
  obtain ⟨ d,hd' ⟩ := finite_diff_bound hd
  obtain ⟨ K,hKd,hK ⟩ := uniform_bounded_repair hd' ((hi u).mpr hu.2) hW
  intro n
  obtain ⟨ a,hfin,ha,hsat,hA,hres ⟩ := hs (max n K)
  have hsK : ∀ e, e < K -> a e = w e := by intro e he; exact hsat e (Nat.lt_of_lt_of_le he (Nat.le_max_right n K))
  have hbal := correction_bounds hd' hKd ha hsK
  let b := correct a w u
  have hbcap : ∀ e, b e ≤ u e := hbal.1
  have hbfinite : FiniteSupp b := by
    obtain ⟨ L,hL ⟩ := hfin
    refine ⟨ List.range d ++ L,?_ ⟩
    intro e he
    by_cases h : e < d
    · exact List.mem_append.mpr (Or.inl (List.mem_range.mpr h))
    · have he' : b e = a e := correction_unchanged a w u e (hd' e (Nat.le_of_not_gt h))
      exact List.mem_append.mpr (Or.inr (hL e (by omega)))
  have hbLocal : LocalSat V b := (hi b).mp (hK a ha hsK ((hi a).mpr hA.2))
  have hbEven : EvenWeight I b := even_balance I b w a u hbal.2 hw.1 hA.1 hu.1
  refine ⟨ b,hbfinite,hbcap,?_,⟨ hbEven,hbLocal ⟩,?_ ⟩
  · intro e he
    exact correction_saturated a w u e (hsat e (Nat.lt_of_lt_of_le he (Nat.le_max_left n K)))
  · have hEq : (fun e => u e - b e) = (fun e => w e - a e) := by
      funext e
      have h := hbal.2 e
      change b e + w e = a e + u e at h
      omega
    rw [hEq]; exact hres

theorem cap_pointwise_add (E : Ends) (X : Cut) (a b : Weight) (n : Nat) :
    cap E X (fun e => a e + b e) n = cap E X a n + cap E X b n := by
  symm
  apply cap_add_identity
  intro e; unfold cutTerm; split <;> simp

theorem balanced_add {E : Ends} {a b : Weight} (ha : Balanced E a) (hb : Balanced E b) :
    Balanced E (fun e => a e + b e) := by
  intro X e he
  obtain ⟨ n,hn ⟩ := ha X e he
  obtain ⟨ m,hm ⟩ := hb X e he
  refine ⟨ max n m,?_ ⟩
  have h1 := cap_mono E X a (Nat.le_max_left n m)
  have h2 := cap_mono E X b (Nat.le_max_right n m)
  rw [cap_pointwise_add]
  change 2 * (a e + b e) ≤ _
  omega

theorem wide_safe_local {E : Ends} {V : Valid} {I : Incidence} {u : Weight}
    (hi : CutInterface E V) (hf : FiniteWideCapacity V I) (hs : WideSafe V I u) : WideLocalRemovable V u := by
  intro e he
  obtain ⟨ a,hfin,ha,hsat,hA,hres ⟩ := hs (e+1)
  obtain ⟨ P,N,hP,hPN ⟩ := hf a hfin hA
  have he' : 0 < tally P N e := by rw [hPN e,hsat e (Nat.lt_succ_self e)]; exact he
  obtain ⟨ i,hiN,hei ⟩ := prefix_witness P N e he'
  have hv : V (P i) := by
    rcases hP i with hn | hv
    · rw [hn] at hei; simp at hei
    · exact hv
  have hhitle : ∀ f, hit (P i) f ≤ a f := by
    intro f
    have hm := tally_mono P f (n:=i+1) (m:=N) (by omega)
    change tally P i f + hit (P i) f ≤ tally P N f at hm
    rw [hPN f] at hm; omega
  refine ⟨ P i,⟨ hv,?_,?_ ⟩,hei ⟩
  · intro f hf
    have hhit := (hit_pos _ _).mpr hf
    have h1 := hhitle f; have h2 := ha f; omega
  · let Q := replace P P (i+1) i
    let K := N-1
    have hQ : FamilyOK V Q := by intro j; dsimp [Q,replace]; split <;> exact hP _
    have hrel : ∀ f, tally Q K f + hit (P i) f = a f := by
      intro f
      let k := N-(i+1)
      have hN : i+1+k=N := by dsimp [k]; omega
      have hK : i+k=K := by dsimp [K,k]; omega
      have h := replace_balance P P (i+1) i k f
      change tally Q (i+k) f + (tally P i f + hit (P i) f) = tally P i f + tally P (i+1+k) f at h
      rw [hN,hK,hPN f] at h; omega
    have hb := balanced_add ((hi (fun f => u f - a f)).mpr hres.2)
      ((hi (tally Q K)).mpr (covered_finite_prefix Q hQ K))
    apply (hi (subtract u (P i))).mp
    have hEq : subtract u (P i) = (fun f => (u f - a f) + tally Q K f) := by
      funext f
      have h := hrel f; have hle := ha f
      unfold subtract; omega
    rw [hEq]; exact hb

theorem wide_reachable_le {V : Valid} {w u : Weight} (hr : WideReachable V w u) : ∀ e, u e ≤ w e := by
  induction hr with
  | refl => intro e; exact Nat.le_refl _
  | @step u C _ hc ih => intro e; have := ih e; unfold subtract; omega

-- The exact original-weight criterion for bounded integer demands.
theorem bounded_safe_saturation_iff {E : Ends} {V : Valid} {I : Incidence} {w : Weight} {W : Nat}
    (hi : CutInterface E V) (hp : CircuitParity V I) (hf : FiniteWideCapacity V I)
    (hw : WideAdmissible V I w) (hW : ∀ e, w e ≤ W) : Covered V w ↔ WideSafe V I w := by
  constructor
  · exact covered_wide_safe hp hw
  · intro hs
    have hall : WideAllReachable V w := by
      intro u hr
      obtain ⟨ hu,hd ⟩ := wide_reachable_adm_diff hp hw hr
      have hule : ∀ e, u e ≤ W := fun e => Nat.le_trans (wide_reachable_le hr e) (hW e)
      exact wide_safe_local hi hf (bounded_safe_transfer hi hw hu hd hule hs)
    exact wide_greedy_implies_covered (wide_greedy_exists hall)

#print axioms cap_bounded_finite
#print axioms diagonal_agrees
#print axioms xor_term_identity
#print axioms uniform_bounded_repair
#print axioms covered_wide_safe
#print axioms bounded_safe_transfer
#print axioms balanced_add
#print axioms wide_safe_local
#print axioms bounded_safe_saturation_iff
end FiniteRepair56.Bounded
