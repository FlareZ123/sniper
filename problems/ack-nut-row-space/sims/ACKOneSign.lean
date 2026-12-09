import Std
set_option linter.unusedSectionVars false

/- Finite sums over an explicit duplicate-free enumeration.  No Mathlib,
   native_decide, or extra axioms are required. -/
namespace ACKOneSign
variable {V : Type} [DecidableEq V]

def sm (L : List V) (f : V → Int) : Int := (L.map f).sum

def bit (b : Bool) : Int := if b then 1 else 0

def delta (a i : V) : Int := if i = a then 1 else 0

theorem sm_congr (L : List V) (f g : V → Int) (h : ∀ i, f i = g i) :
    sm L f = sm L g := by
  unfold sm
  rw [List.map_congr_left (fun i _ => h i)]

theorem sm_add (L : List V) (f g : V → Int) :
    sm L (fun i => f i + g i) = sm L f + sm L g := by
  induction L with
  | nil => simp [sm]
  | cons a L ih =>
    simp only [sm, List.map_cons, List.sum_cons] at *
    omega

theorem sm_sub (L : List V) (f g : V → Int) :
    sm L (fun i => f i - g i) = sm L f - sm L g := by
  induction L with
  | nil => simp [sm]
  | cons a L ih =>
    simp only [sm, List.map_cons, List.sum_cons] at *
    omega

theorem sm_zero (L : List V) : sm L (fun _ => 0) = 0 := by
  induction L with
  | nil => rfl
  | cons a L ih => simp [sm] at *; exact ih

theorem sm_single (L : List V) (nd : L.Nodup) (a : V) (c : Int) :
    sm L (fun i => if i = a then c else 0) = if a ∈ L then c else 0 := by
  induction L with
  | nil => simp [sm]
  | cons b L ih =>
    have hb := List.nodup_cons.mp nd
    simp only [sm, List.map_cons, List.sum_cons, List.mem_cons] at *
    by_cases h : b = a
    · subst b
      simp [hb.1, ih hb.2]
    · have h' : a ≠ b := Ne.symm h
      simp [h, h', ih hb.2]

theorem sm_nonneg (L : List V) (f : V → Int) (h : ∀ i, 0 ≤ f i) : 0 ≤ sm L f := by
  induction L with
  | nil => simp [sm]
  | cons a L ih =>
    simp only [sm, List.map_cons, List.sum_cons] at *
    have := h a
    omega

theorem sm_pos (L : List V) (f : V → Int) (h : ∀ i, 0 ≤ f i)
    (a : V) (ha : a ∈ L) (hp : 0 < f a) : 0 < sm L f := by
  induction L with
  | nil => simp at ha
  | cons b L ih =>
    simp only [List.mem_cons] at ha
    simp only [sm, List.map_cons, List.sum_cons] at *
    rcases ha with hba | hmem
    · subst b
      have hn := sm_nonneg L f h
      unfold sm at hn
      omega
    · have hh := ih hmem
      have hb := h b
      omega

def weight (L : List V) (x : V → Int) (r : V → Bool) : Int :=
  sm L (fun i => x i * bit (r i))

def Witness (L : List V) (x : V → Int) (A : V → V → Bool) : Prop :=
  ∃ r : V → Bool, weight L x r = 0 ∧ (∃ i, r i = true) ∧
    ∀ v, ∃ i, r i ≠ A v i

/- If the real kernel is one-dimensional and the sum of its spanning
   vector is nonzero, the rows are affinely independent. This is the
   exact integer-coefficient consequence used here. -/
def AffineRows (L : List V) (A : V → V → Bool) : Prop :=
  ∀ y : V → Int, sm L y = 0 →
    (∀ v, sm L (fun i => y i * bit (A i v)) = 0) → ∀ i, y i = 0

theorem diff_unique (L : List V) (nd : L.Nodup) (cover : ∀ i, i ∈ L)
    (A : V → V → Bool) (aff : AffineRows L A)
    (a b c d : V) (hab : a ≠ b)
    (h : ∀ t, bit (A a t) - bit (A b t) = bit (A c t) - bit (A d t)) :
    a = c ∧ b = d := by
  let y : V → Int := fun i => delta a i - delta b i - delta c i + delta d i
  have hy : sm L y = 0 := by
    dsimp [y]
    rw [sm_add, sm_sub, sm_sub]
    change sm L (fun i => if i = a then 1 else 0) - sm L (fun i => if i = b then 1 else 0) - sm L (fun i => if i = c then 1 else 0) + sm L (fun i => if i = d then 1 else 0) = 0
    simp [sm_single L nd, cover]
  have hk : ∀ v, sm L (fun i => y i * bit (A i v)) = 0 := by
    intro v
    have he : ∀ i, y i * bit (A i v) =
        ((if i = a then bit (A a v) else 0) -
          (if i = b then bit (A b v) else 0) -
          (if i = c then bit (A c v) else 0) +
          (if i = d then bit (A d v) else 0)) := by
      intro i
      simp only [y, Int.add_mul, Int.sub_mul, delta]
      split <;> split <;> split <;> split <;> simp_all
    rw [sm_congr L _ _ he, sm_add, sm_sub, sm_sub]
    simp only [sm_single L nd, cover, ite_true]
    have hh := h v
    omega
  have hz := aff y hy hk
  have hac : a = c := by
    apply Classical.byContradiction
    intro hn
    have hh := hz a
    simp [y, delta, hab, hn] at hh
    split at hh <;> omega
  subst c
  have hbd : b = d := by
    apply Classical.byContradiction
    intro hn
    have hh := hz b
    simp [y, delta, Ne.symm hab, hn] at hh
  exact ⟨rfl, hbd⟩

-- A swap in two coordinates of equal weight preserves the zero-sum property.
def move (r : V → Bool) (a b i : V) : Bool :=
  if i = a then false else if i = b then true else r i

theorem move_balance (L : List V) (nd : L.Nodup) (cover : ∀ i, i ∈ L)
    (x : V → Int) (r : V → Bool) (a b : V) (hab : a ≠ b)
    (hx : x a = x b) (ha : r a = true) (hb : r b = false) :
    weight L x (move r a b) = weight L x r := by
  have he : ∀ i, x i * bit (move r a b i) =
      x i * bit (r i) - (if i = a then x a else 0) +
        (if i = b then x b else 0) := by
    intro i
    by_cases hia : i = a
    · subst i; simp [move, bit, ha, hab]
    · by_cases hib : i = b
      · subst i; simp [move, bit, hb, Ne.symm hab]
      · simp [move, hia, hib]
  unfold weight
  rw [sm_congr L _ _ he, sm_add, sm_sub]
  simp only [sm_single L nd, cover, ite_true]
  omega

theorem move_row (L : List V) (nd : L.Nodup) (cover : ∀ i, i ∈ L)
    (x : V → Int) (A : V → V → Bool)
    (bal : ∀ v, weight L x (A v) = 0) (no : ¬ Witness L x A)
    (a b u : V) (hab : a ≠ b) (hx : x a = x b)
    (ha : A u a = true) (hb : A u b = false) :
    ∃ v, (∀ i, A v i = move (A u) a b i) ∧ u ≠ v ∧
      (∀ i, bit (A u i) - bit (A v i) = delta a i - delta b i) := by
  let r := move (A u) a b
  have hr : weight L x r = 0 := (move_balance L nd cover x (A u) a b hab hx ha hb).trans (bal u)
  have hnb : r b = true := by simp [r, move, Ne.symm hab]
  have hna : r a = false := by simp [r, move]
  have hex : ∃ v, ∀ i, A v i = r i := by
    apply Classical.byContradiction
    intro hn
    apply no
    refine ⟨r, hr, ⟨b, hnb⟩, ?_⟩
    intro v
    apply Classical.byContradiction
    intro hc
    apply hn
    refine ⟨v, ?_⟩
    intro i
    apply Classical.byContradiction
    intro hh
    exact hc ⟨i, Ne.symm hh⟩
  obtain ⟨v, hv⟩ := hex
  refine ⟨v, hv, ?_, ?_⟩
  · intro he; subst v; have := hv a; rw [ha, hna] at this; contradiction
  · intro i
    rw [hv]
    by_cases hia : i = a
    · subst i; simp [r, move, delta, bit, ha, hab]
    · by_cases hib : i = b
      · subst i; simp [r, move, delta, bit, hb, Ne.symm hab]
      · simp [r, move, delta, hia, hib]

/- For equal-weight coordinates a,b, any two rows distinguishing them
   in the same direction must coincide. If any row distinguishes them,
   precisely one row distinguishes in each direction. -/
theorem unique_distinguish (L : List V) (nd : L.Nodup) (cover : ∀ i, i ∈ L)
    (x : V → Int) (A : V → V → Bool) (aff : AffineRows L A)
    (bal : ∀ v, weight L x (A v) = 0) (no : ¬ Witness L x A)
    (a b u w : V) (hab : a ≠ b) (hx : x a = x b)
    (hua : A u a = true) (hub : A u b = false)
    (hwa : A w a = true) (hwb : A w b = false) : u = w := by
  obtain ⟨v, _, huv, hd⟩ := move_row L nd cover x A bal no a b u hab hx hua hub
  obtain ⟨z, _, _, he⟩ := move_row L nd cover x A bal no a b w hab hx hwa hwb
  exact (diff_unique L nd cover A aff u v w z huv (fun i => (hd i).trans (he i).symm)).1

/- The exact two-coordinate difference of rows a,b. The two differing
   coordinates themselves have equal kernel weight. -/
theorem equal_weight_support (L : List V) (nd : L.Nodup) (cover : ∀ i, i ∈ L)
    (x : V → Int) (A : V → V → Bool) (aff : AffineRows L A)
    (sym : ∀ i j, A i j = A j i)
    (bal : ∀ v, weight L x (A v) = 0) (no : ¬ Witness L x A)
    (a b u : V) (hab : a ≠ b) (hx : x a = x b)
    (hua : A a u = true) (hub : A b u = false) :
    ∃ v, x u = x v ∧
      ∀ i, bit (A a i) - bit (A b i) = delta u i - delta v i := by
  have hua' : A u a = true := (sym u a).trans hua
  have hub' : A u b = false := (sym u b).trans hub
  obtain ⟨v, hv, huv, _⟩ := move_row L nd cover x A bal no a b u hab hx hua' hub'
  have hva : A v a = false := by rw [hv]; simp [move]
  have hvb : A v b = true := by rw [hv]; simp [move, Ne.symm hab]
  have hd : ∀ i, bit (A a i) - bit (A b i) = delta u i - delta v i := by
    intro i
    rw [sym a i, sym b i]
    by_cases hiu : i = u
    · subst i; simp [hua', hub', delta, bit, huv]
    · by_cases hiv : i = v
      · subst i; simp [hva, hvb, delta, bit, Ne.symm huv]
      · have hh : A i a = A i b := by
          cases hia : A i a <;> cases hib : A i b <;> try rfl
          · have hh := unique_distinguish L nd cover x A aff bal no b a v i (Ne.symm hab) hx.symm hvb hva hib hia
            exact (hiv hh.symm).elim
          · have hh := unique_distinguish L nd cover x A aff bal no a b u i hab hx hua' hub' hia hib
            exact (hiu hh.symm).elim
        simp [hh, delta, hiu, hiv]
  have he : ∀ i, x i * bit (A a i) - x i * bit (A b i) =
      (if i = u then x u else 0) - (if i = v then x v else 0) := by
    intro i
    rw [← Int.mul_sub, hd]
    by_cases hiu : i = u
    · subst i; simp [delta, huv]
    · by_cases hiv : i = v
      · subst i; simp [delta, Ne.symm huv]
      · simp [delta, hiu, hiv]
  have hsum : sm L (fun i => x i * bit (A a i) - x i * bit (A b i)) = 0 := by
    rw [sm_sub]
    exact Int.sub_eq_zero_of_eq ((bal a).trans (bal b).symm)
  rw [sm_congr L _ _ he, sm_sub] at hsum
  simp only [sm_single L nd, cover, ite_true] at hsum
  exact ⟨v, by omega, hd⟩

/- Two equal-weight rows cannot differ at coordinates of different weight. -/
theorem no_mixed_difference (L : List V) (nd : L.Nodup) (cover : ∀ i, i ∈ L)
    (x : V → Int) (A : V → V → Bool) (aff : AffineRows L A)
    (sym : ∀ i j, A i j = A j i)
    (bal : ∀ v, weight L x (A v) = 0) (no : ¬ Witness L x A)
    (a b p q : V) (hx : x a = x b) (hpq : x p ≠ x q)
    (hp : A a p ≠ A b p) : A a q = A b q := by
  have hab : a ≠ b := by intro h; subst b; exact hp rfl
  have aux : ∀ a b, a ≠ b → x a = x b → A a p = true → A b p = false → A a q = A b q := by
    intro a b hab hx ha hb
    obtain ⟨v, hxv, hd⟩ := equal_weight_support L nd cover x A aff sym bal no a b p hab hx ha hb
    have hqp : q ≠ p := by intro h; subst q; exact hpq rfl
    have hqv : q ≠ v := by intro h; subst q; exact hpq hxv
    have hh := hd q
    simp [delta, hqp, hqv] at hh
    cases h1 : A a q <;> cases h2 : A b q <;> simp_all [bit]
  cases ha : A a p <;> cases hb : A b p
  · exact (hp (ha.trans hb.symm)).elim
  · exact (aux b a (Ne.symm hab) hx.symm hb ha).symm
  · exact aux a b hab hx ha hb
  · exact (hp (ha.trans hb.symm)).elim

/- Purely graph-theoretic propagation: if all negative vertices have
   identical weights and each has a negative neighbour, equal-weight
   rows agreeing on negative coordinates must agree on positive ones. -/
theorem cross_complete (x : V → Int) (A : V → V → Bool)
    (loop : ∀ i, A i i = false) (sym : ∀ i j, A i j = A j i)
    (same : ∀ i j, x i < 0 → x j < 0 → x i = x j)
    (negNb : ∀ i, ∃ j, x j < 0 ∧ A i j = true)
    (mixed : ∀ a b p q, x a = x b → x p ≠ x q → A a p ≠ A b p → A a q = A b q) :
    ∀ i j, x i < 0 → 0 < x j → A i j = true := by
  have agree : ∀ a b p, x a < 0 → x b < 0 → 0 < x p → A a p = A b p := by
    intro a b p ha hb hp
    apply Classical.byContradiction
    intro hdiff
    obtain ⟨k, hk, hak⟩ := negNb a
    have hpk : x p ≠ x k := by omega
    have hkp : x k ≠ x p := by omega
    have habk := mixed a b p k (same a b ha hb) hpk hdiff
    have hbk : A b k = true := habk.symm.trans hak
    have hak' : A a k ≠ A k k := by rw [hak, loop k]; decide
    have hbk' : A b k ≠ A k k := by rw [hbk, loop k]; decide
    have h1 := mixed a k k p (same a k ha hk) hkp hak'
    have h2 := mixed b k k p (same b k hb hk) hkp hbk'
    exact hdiff (h1.trans h2.symm)
  intro i j hi hj
  obtain ⟨k, hk, hjk⟩ := negNb j
  exact (agree i k j hi hk hj).trans ((sym k j).trans hjk)

/- Full finite weighted formulation of the one-sign theorem, conditional
   only on affine independence (the precise analytic bridge in a nut graph
   with nonzero total kernel weight). The no-zero-coordinate hypothesis and
   nonempty rows are needed for negative-neighbour existence. -/
theorem one_sign_constant (L : List V) (nd : L.Nodup) (cover : ∀ i, i ∈ L)
    (x : V → Int) (A : V → V → Bool) (aff : AffineRows L A)
    (loop : ∀ i, A i i = false) (sym : ∀ i j, A i j = A j i)
    (bal : ∀ v, weight L x (A v) = 0)
    (full : ∀ i, x i ≠ 0) (nonempty : ∀ i, ∃ j, A i j = true)
    (inh : Nonempty V)
    (same : ∀ i j, x i < 0 → x j < 0 → x i = x j) : Witness L x A := by
  classical
  apply Classical.byContradiction
  intro no
  have negNb : ∀ i, ∃ j, x j < 0 ∧ A i j = true := by
    intro i
    apply Classical.byContradiction
    intro hn
    let f : V → Int := fun j => x j * bit (A i j)
    have hnn : ∀ j, 0 ≤ f j := by
      intro j
      cases hj : A i j
      · simp [f, bit, hj]
      · have hx : ¬ x j < 0 := by intro h; exact hn ⟨j, h, hj⟩
        simp [f, bit, hj]; omega
    obtain ⟨j, hj⟩ := nonempty i
    have hx : ¬ x j < 0 := by intro h; exact hn ⟨j, h, hj⟩
    have hfull := full j
    have hp : 0 < f j := by simp [f, bit, hj]; omega
    have hs := sm_pos L f hnn j (cover j) hp
    have hb := bal i
    change sm L f = 0 at hb
    omega
  have posNb : ∀ i, ∃ j, 0 < x j ∧ A i j = true := by
    intro i
    apply Classical.byContradiction
    intro hn
    let f : V → Int := fun j => 0 - x j * bit (A i j)
    have hnn : ∀ j, 0 ≤ f j := by
      intro j
      cases hj : A i j
      · simp [f, bit, hj]
      · have hx : ¬ 0 < x j := by intro h; exact hn ⟨j, h, hj⟩
        simp [f, bit, hj]; omega
    obtain ⟨j, hj⟩ := nonempty i
    have hx : ¬ 0 < x j := by intro h; exact hn ⟨j, h, hj⟩
    have hfull := full j
    have hp : 0 < f j := by simp [f, bit, hj]; omega
    have hs := sm_pos L f hnn j (cover j) hp
    have hb : sm L f = 0 := by
      dsimp [f]
      rw [sm_sub, sm_zero]
      have hb := bal i
      unfold weight at hb
      omega
    omega
  have cc := cross_complete x A loop sym same negNb
    (fun a b p q hx hpq hp => no_mixed_difference L nd cover x A aff sym bal no a b p q hx hpq hp)
  obtain ⟨a⟩ := inh
  obtain ⟨i, hi, _⟩ := negNb a
  obtain ⟨j, hj, _⟩ := posNb a
  -- A positive row contains every negative coordinate, and a negative
  -- row contains every positive coordinate. Hence the first row is
  -- pointwise <= the second in weighted entries, strictly at i.
  let f : V → Int := fun k => x k * bit (A i k) - x k * bit (A j k)
  have hnn : ∀ k, 0 ≤ f k := by
    intro k
    by_cases hk : x k < 0
    · have h1 : A j k = true := (sym j k).trans (cc k j hk hj)
      cases h2 : A i k <;> simp [f, bit, h1, h2] <;> omega
    · have hfull := full k
      have hk' : 0 < x k := by omega
      have h1 := cc i k hi hk'
      cases h2 : A j k <;> simp [f, bit, h1, h2] <;> omega
  have hp : 0 < f i := by
    have hji : A j i = true := (sym j i).trans (cc i j hi hj)
    simp [f, bit, loop i, hji]; omega
  have hs := sm_pos L f hnn i (cover i) hp
  have hb : sm L f = 0 := by
    dsimp [f]
    rw [sm_sub]
    have h1 := bal i
    have h2 := bal j
    unfold weight at h1 h2
    omega
  omega


-- Clearing denominators in a real one-dimensional integer-matrix kernel
-- gives precisely this condition on integer kernel vectors.
def RankOneKernel (L : List V) (x : V → Int) (A : V → V → Bool) : Prop :=
  ∀ y : V → Int, (∀ v, sm L (fun i => y i * bit (A i v)) = 0) →
    ∃ p q : Int, q ≠ 0 ∧ ∀ i, q * y i = p * x i

theorem sm_mul (L : List V) (c : Int) (f : V → Int) :
    sm L (fun i => c * f i) = c * sm L f := by
  induction L with
  | nil => simp [sm]
  | cons a L ih =>
    simp only [sm, List.map_cons, List.sum_cons] at *
    rw [ih, Int.mul_add]

theorem affine_of_rank_one (L : List V) (x : V → Int) (A : V → V → Bool)
    (rk : RankOneKernel L x A) (total : sm L x ≠ 0) : AffineRows L A := by
  intro y hy hk i
  obtain ⟨p, q, hq, hpq⟩ := rk y hk
  have he := sm_congr L _ _ hpq
  rw [sm_mul, sm_mul, hy, Int.mul_zero] at he
  have hp : p = 0 := by
    rcases Int.mul_eq_zero.mp he.symm with hp | ht
    · exact hp
    · exact (total ht).elim
  have hh := hpq i
  rw [hp, Int.zero_mul] at hh
  rcases Int.mul_eq_zero.mp hh with h | h
  · exact (hq h).elim
  · exact h

/-- The rank-one integer-kernel theorem, including the zero-total case.
    For a nut graph the real kernel is generated by a full integer vector
    (clear denominators), and RankOneKernel follows by choosing any nonzero
    coordinate to express the real scalar as a rational number. -/
theorem nut_one_sign (L : List V) (nd : L.Nodup) (cover : ∀ i, i ∈ L)
    (x : V → Int) (A : V → V → Bool) (rk : RankOneKernel L x A)
    (loop : ∀ i, A i i = false) (sym : ∀ i j, A i j = A j i)
    (bal : ∀ v, weight L x (A v) = 0)
    (full : ∀ i, x i ≠ 0) (nonempty : ∀ i, ∃ j, A i j = true)
    (inh : Nonempty V)
    (same : ∀ i j, x i < 0 → x j < 0 → x i = x j) : Witness L x A := by
  by_cases ht : sm L x = 0
  · obtain ⟨a⟩ := inh
    refine ⟨fun _ => true, ?_, ⟨a, rfl⟩, ?_⟩
    · unfold weight
      have he : ∀ i, x i * bit true = x i := by intro i; simp [bit]
      rw [sm_congr L _ _ he, ht]
    · intro v; refine ⟨v, ?_⟩; rw [loop v]; simp
  · exact one_sign_constant L nd cover x A (affine_of_rank_one L x A rk ht)
      loop sym bal full nonempty inh same

#print axioms affine_of_rank_one
#print axioms nut_one_sign

#print axioms diff_unique
#print axioms move_balance
#print axioms equal_weight_support
#print axioms no_mixed_difference
#print axioms one_sign_constant
end ACKOneSign
