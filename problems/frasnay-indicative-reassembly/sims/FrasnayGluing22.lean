import Std

/-! Independent formal reconstruction of oriented endpoint-block reassembly.
A chart lists all points other than its omitted label i, in rank order.
The rank at i itself is irrelevant. Ranks are zero-based. -/
namespace Frasnay22

structure CoCharts (α : Type) (n : Nat) where
  rank : α → α → Nat
  point : α → Nat → α
  bound : ∀ i x, x ≠ i → rank i x < n
  inj : ∀ i x y, x ≠ i → y ≠ i → rank i x = rank i y → x = y
  point_ne : ∀ i k, k < n → point i k ≠ i
  point_rank : ∀ i k, k < n → rank i (point i k) = k

variable {α : Type} {n p q : Nat}

def del (r s : Nat) : Nat := if s < r then r-1 else r

def restrictRank (R : CoCharts α n) (i j x : α) : Nat := del (R.rank i x) (R.rank i j)

def Low (R : CoCharts α n) (p : Nat) (x : α) : Prop := ∃ i, x ≠ i ∧ R.rank i x < p

def High (R : CoCharts α n) (q : Nat) (x : α) : Prop := ∃ i, x ≠ i ∧ n-q ≤ R.rank i x

/- A compatible pair agrees on the endpoint sets of its common rank order,
   and on comparisons outside pairs both in one permutable endpoint. -/
def Compatible (R : CoCharts α n) (p q : Nat) : Prop :=
  ∀ i j, i ≠ j →
    (∀ x, x ≠ i → x ≠ j →
      (restrictRank R i j x < p ↔ restrictRank R j i x < p) ∧
      (n-1-q ≤ restrictRank R i j x ↔ n-1-q ≤ restrictRank R j i x)) ∧
    (∀ x y, x ≠ i → x ≠ j → y ≠ i → y ≠ j → x ≠ y →
      ¬ (restrictRank R i j x < p ∧ restrictRank R i j y < p) →
      ¬ (n-1-q ≤ restrictRank R i j x ∧ n-1-q ≤ restrictRank R i j y) →
      (R.rank i x < R.rank i y ↔ R.rank j x < R.rank j y))

theorem del_bounds (r s : Nat) : r-1 ≤ del r s ∧ del r s ≤ r := by
  unfold del; split <;> omega

theorem del_lt_iff (r t s : Nat) (hr : r ≠ s) (ht : t ≠ s) :
    del r s < del t s ↔ r < t := by
  unfold del; split <;> split <;> omega

theorem low_persist (r s p : Nat) (h : r < p) : del r s < p := by
  have := del_bounds r s; omega

theorem high_persist (r s n q : Nat) (h : n-q ≤ r) : n-1-q ≤ del r s := by
  have := del_bounds r s; omega

theorem low_promote (r s p : Nat) (h : del r s < p) : r ≤ p := by
  have := del_bounds r s; omega

theorem high_promote (r s n q : Nat) (h : n-1-q ≤ del r s) : n-1-q ≤ r := by
  have := del_bounds r s; omega

/- No physical point can be low somewhere and high somewhere. -/
theorem low_high_disjoint (R : CoCharts α n) (hc : Compatible R p q)
    (hn : p+q+1 ≤ n) (x : α) : Low R p x → ¬ High R q x := by
  rintro ⟨i, hxi, hli⟩ ⟨j, hxj, hhj⟩
  by_cases hij : i = j
  · subst j; omega
  · have hL := (hc i j hij).1 x hxi hxj
    have hl := hL.1.mp (low_persist _ _ _ hli)
    have hh := high_persist (R.rank j x) (R.rank j i) n q hhj
    change n-1-q ≤ restrictRank R j i x at hh
    omega

/- A point ever low has rank at most p in every chart containing it. -/
theorem low_near (R : CoCharts α n) (hc : Compatible R p q)
    (i x : α) (hxi : x ≠ i) (hx : Low R p x) : R.rank i x ≤ p := by
  rcases hx with ⟨j, hxj, hj⟩
  by_cases hji : j = i
  · subst j; omega
  · exact low_promote _ _ _ (((hc j i hji).1 x hxj hxi).1.mp (low_persist _ _ _ hj))

theorem high_near (R : CoCharts α n) (hc : Compatible R p q)
    (i x : α) (hxi : x ≠ i) (hx : High R q x) : n-1-q ≤ R.rank i x := by
  rcases hx with ⟨j, hxj, hj⟩
  by_cases hji : j = i
  · subst j; omega
  · exact high_promote _ _ _ _ (((hc j i hji).1 x hxj hxi).2.mp (high_persist _ _ _ _ hj))

-- A finite rank interval enumerates exactly its points, with no duplicates.
def segment (R : CoCharts α n) (i : α) (a k : Nat) : List α :=
  (List.range k).map (fun r => R.point i (a+r))

theorem segment_length (R : CoCharts α n) (i : α) (a k : Nat) :
    (segment R i a k).length = k := by simp [segment]

theorem mem_segment (R : CoCharts α n) (i x : α) (a k : Nat) (hk : a+k ≤ n) :
    x ∈ segment R i a k ↔ x ≠ i ∧ a ≤ R.rank i x ∧ R.rank i x < a+k := by
  simp only [segment, List.mem_map, List.mem_range]
  constructor
  · rintro ⟨r, hr, h⟩
    subst x
    have hb : a+r < n := by omega
    have hne := R.point_ne i (a+r) hb
    have hpt := R.point_rank i (a+r) hb
    exact ⟨hne, by omega, by omega⟩
  · rintro ⟨hxi, ha, hr⟩
    let r := R.rank i x - a
    have hb : a+r < n := by dsimp [r]; omega
    refine ⟨r, by dsimp [r]; omega, ?_⟩
    apply R.inj i _ x (R.point_ne i (a+r) hb) hxi
    rw [R.point_rank i (a+r) hb]
    dsimp [r]; omega

theorem nodup_map_on {β γ : Type} (f : β → γ) (xs : List β)
    (hn : xs.Nodup) (hi : ∀ x ∈ xs, ∀ y ∈ xs, f x = f y → x = y) :
    (xs.map f).Nodup := by
  induction xs with
  | nil => simp
  | cons a xs ih =>
    rw [List.nodup_cons] at hn
    simp only [List.map_cons, List.nodup_cons]
    constructor
    · intro h
      rcases List.mem_map.mp h with ⟨b, hb, he⟩
      have hab := hi b (List.mem_cons_of_mem _ hb) a (List.mem_cons_self ..) he
      exact hn.1 (hab ▸ hb)
    · exact ih hn.2 (fun x hx y hy => hi x (List.mem_cons_of_mem _ hx) y (List.mem_cons_of_mem _ hy))

theorem segment_nodup (R : CoCharts α n) (i : α) (a k : Nat) (hk : a+k ≤ n) :
    (segment R i a k).Nodup := by
  unfold segment
  apply nodup_map_on _ _ List.nodup_range
  intro x hx y hy he
  have hx' := List.mem_range.mp hx
  have hy' := List.mem_range.mp hy
  have hx'' := R.point_rank i (a+x) (by omega)
  have hy'' := R.point_rank i (a+y) (by omega)
  rw [he] at hx''
  omega

-- Cardinality comparison with one extra point. Both enumerations are literal.
theorem extra_point_impossible [DecidableEq α] (xs ys : List α) (x : α)
    (hn : xs.Nodup) (hl : xs.length = ys.length) (hsub : xs ⊆ ys)
    (hy : x ∈ ys) : x ∈ xs := by
  by_cases h : x ∈ xs
  · exact h
  exfalso
  have hn' : (x::xs).Nodup := List.nodup_cons.mpr ⟨h, hn⟩
  have hs : (x::xs) ⊆ ys := by
    intro a ha
    rcases List.mem_cons.mp ha with h | h
    · simpa [h] using hy
    · exact hsub h
  have hlen := hn'.length_le_of_subset hs
  simp at hlen
  omega

/- If the omitted point is outside the union of low sets, this union is
   exactly the first p+1 points. This proves cardinality without assuming it. -/
theorem low_exact_outside [DecidableEq α] (R : CoCharts α n) (hc : Compatible R p q)
    (hp : 1 ≤ p) (hn : p+q+1 ≤ n) (j : α) (hj : ¬ Low R p j) :
    ∀ x, Low R p x ↔ x ≠ j ∧ R.rank j x < p+1 := by
  let a := R.point j 0
  have haj : a ≠ j := R.point_ne j 0 (by omega)
  have hra : R.rank j a = 0 := R.point_rank j 0 (by omega)
  have ha : Low R p a := ⟨j, haj, by omega⟩
  let xs := a :: segment R a 0 p
  let ys := segment R j 0 (p+1)
  have hxs : xs.Nodup := by
    apply List.nodup_cons.mpr
    refine ⟨?_, segment_nodup R a 0 p (by omega)⟩
    intro h
    exact ((mem_segment R a a 0 p (by omega)).mp h).1 rfl
  have hlen : xs.length = ys.length := by
    simp [xs, ys, segment_length]
  have hxlow : ∀ x ∈ xs, Low R p x := by
    intro x hx
    rcases List.mem_cons.mp hx with h | h
    · simpa [h] using ha
    · have h' := (mem_segment R a x 0 p (by omega)).mp h
      exact ⟨a, h'.1, by omega⟩
  have hsub : xs ⊆ ys := by
    intro x hx
    have hl := hxlow x hx
    have hxj : x ≠ j := fun he => hj (he ▸ hl)
    exact (mem_segment R j x 0 (p+1) (by omega)).mpr ⟨hxj, by omega, by have := low_near R hc j x hxj hl; omega⟩
  intro x
  constructor
  · intro hx
    have hxj : x ≠ j := fun he => hj (he ▸ hx)
    exact ⟨hxj, by have := low_near R hc j x hxj hx; omega⟩
  · rintro ⟨hxj, hr⟩
    have hy : x ∈ ys := (mem_segment R j x 0 (p+1) (by omega)).mpr ⟨hxj, by omega, by omega⟩
    exact hxlow x (extra_point_impossible xs ys x hxs hlen hsub hy)


theorem high_exact_outside [DecidableEq α] (R : CoCharts α n) (hc : Compatible R p q)
    (hq : 1 ≤ q) (hn : p+q+1 ≤ n) (j : α) (hj : ¬ High R q j) :
    ∀ x, High R q x ↔ x ≠ j ∧ n-1-q ≤ R.rank j x := by
  let a := R.point j (n-1)
  have haj : a ≠ j := R.point_ne j (n-1) (by omega)
  have hra : R.rank j a = n-1 := R.point_rank j (n-1) (by omega)
  have ha : High R q a := ⟨j, haj, by omega⟩
  let xs := a :: segment R a (n-q) q
  let ys := segment R j (n-1-q) (q+1)
  have hxs : xs.Nodup := by
    apply List.nodup_cons.mpr
    refine ⟨?_, segment_nodup R a (n-q) q (by omega)⟩
    intro h
    exact ((mem_segment R a a (n-q) q (by omega)).mp h).1 rfl
  have hlen : xs.length = ys.length := by
    simp [xs, ys, segment_length]
  have hxhigh : ∀ x ∈ xs, High R q x := by
    intro x hx
    rcases List.mem_cons.mp hx with h | h
    · simpa [h] using ha
    · have h' := (mem_segment R a x (n-q) q (by omega)).mp h
      exact ⟨a, h'.1, h'.2.1⟩
  have hsub : xs ⊆ ys := by
    intro x hx
    have hl := hxhigh x hx
    have hxj : x ≠ j := fun he => hj (he ▸ hl)
    have hb := R.bound j x hxj
    exact (mem_segment R j x (n-1-q) (q+1) (by omega)).mpr ⟨hxj, high_near R hc j x hxj hl, by omega⟩
  intro x
  constructor
  · intro hx
    have hxj : x ≠ j := fun he => hj (he ▸ hx)
    exact ⟨hxj, high_near R hc j x hxj hx⟩
  · rintro ⟨hxj, hr⟩
    have hb := R.bound j x hxj
    have hy : x ∈ ys := (mem_segment R j x (n-1-q) (q+1) (by omega)).mpr ⟨hxj, hr, by omega⟩
    exact hxhigh x (extra_point_impossible xs ys x hxs hlen hsub hy)

theorem low_exact_inside [DecidableEq α] (R : CoCharts α n) (hc : Compatible R p q)
    (hp : 1 ≤ p) (hn : p+q+1 ≤ n) (b : α) (hb : ¬ Low R p b)
    (i : α) (hi : Low R p i) (x : α) (hxi : x ≠ i) :
    Low R p x ↔ R.rank i x < p := by
  let xs := i :: segment R i 0 p
  let ys := segment R b 0 (p+1)
  have hxs : xs.Nodup := by
    apply List.nodup_cons.mpr
    refine ⟨?_, segment_nodup R i 0 p (by omega)⟩
    intro h
    exact ((mem_segment R i i 0 p (by omega)).mp h).1 rfl
  have hlen : xs.length = ys.length := by simp [xs, ys, segment_length]
  have hxslo : ∀ y ∈ xs, Low R p y := by
    intro y hy
    rcases List.mem_cons.mp hy with h | h
    · simpa [h] using hi
    · have h' := (mem_segment R i y 0 p (by omega)).mp h
      exact ⟨i, h'.1, by omega⟩
  have hsub : xs ⊆ ys := by
    intro y hy
    have h := (low_exact_outside R hc hp hn b hb y).mp (hxslo y hy)
    exact (mem_segment R b y 0 (p+1) (by omega)).mpr ⟨h.1, by omega, by omega⟩
  constructor
  · intro hx
    have h := (low_exact_outside R hc hp hn b hb x).mp hx
    have hy : x ∈ ys := (mem_segment R b x 0 (p+1) (by omega)).mpr ⟨h.1, by omega, by omega⟩
    have hmem := extra_point_impossible xs ys x hxs hlen hsub hy
    rcases List.mem_cons.mp hmem with he | he
    · exact (hxi he).elim
    · have h' := (mem_segment R i x 0 p (by omega)).mp he; omega
  · intro h; exact ⟨i, hxi, h⟩

theorem high_exact_inside [DecidableEq α] (R : CoCharts α n) (hc : Compatible R p q)
    (hq : 1 ≤ q) (hn : p+q+1 ≤ n) (b : α) (hb : ¬ High R q b)
    (i : α) (hi : High R q i) (x : α) (hxi : x ≠ i) :
    High R q x ↔ n-q ≤ R.rank i x := by
  let xs := i :: segment R i (n-q) q
  let ys := segment R b (n-1-q) (q+1)
  have hxs : xs.Nodup := by
    apply List.nodup_cons.mpr
    refine ⟨?_, segment_nodup R i (n-q) q (by omega)⟩
    intro h
    exact ((mem_segment R i i (n-q) q (by omega)).mp h).1 rfl
  have hlen : xs.length = ys.length := by simp [xs, ys, segment_length]
  have hxshi : ∀ y ∈ xs, High R q y := by
    intro y hy
    rcases List.mem_cons.mp hy with h | h
    · simpa [h] using hi
    · have h' := (mem_segment R i y (n-q) q (by omega)).mp h
      exact ⟨i, h'.1, h'.2.1⟩
  have hsub : xs ⊆ ys := by
    intro y hy
    have h := (high_exact_outside R hc hq hn b hb y).mp (hxshi y hy)
    have hbound := R.bound b y h.1
    exact (mem_segment R b y (n-1-q) (q+1) (by omega)).mpr ⟨h.1, h.2, by omega⟩
  constructor
  · intro hx
    have h := (high_exact_outside R hc hq hn b hb x).mp hx
    have hbound := R.bound b x h.1
    have hy : x ∈ ys := (mem_segment R b x (n-1-q) (q+1) (by omega)).mpr ⟨h.1, h.2, by omega⟩
    have hmem := extra_point_impossible xs ys x hxs hlen hsub hy
    rcases List.mem_cons.mp hmem with he | he
    · exact (hxi he).elim
    · exact ((mem_segment R i x (n-q) q (by omega)).mp he).2.1
  · intro h; exact ⟨i, hxi, h⟩

-- If both omitted labels are outside an endpoint union, the corresponding
-- endpoint set cannot change by deletion of the other label.
theorem low_del_unchanged (r s p : Nat) (hs : p ≤ s) : del r s < p ↔ r < p := by
  unfold del; split <;> omega

theorem high_del_shift (r s n q : Nat) (hs : s < n-1-q) :
    n-1-q ≤ del r s ↔ n-q ≤ r := by
  unfold del; split <;> omega

theorem common_low_outside [DecidableEq α] (R : CoCharts α n) (hc : Compatible R p q)
    (_hp : 1 ≤ p) (_hn : p+q+1 ≤ n) (i j x : α)
    (hi : ¬ Low R p i) (hj : ¬ Low R p j) (hxi : x ≠ i) (hxj : x ≠ j) :
    R.rank i x < p ↔ R.rank j x < p := by
  by_cases hij : i = j
  · subst j; rfl
  · have hji := Ne.symm hij
    have hs : p ≤ R.rank i j := by
      by_cases h : R.rank i j < p
      · exact (hj ⟨i, hji, h⟩).elim
      · omega
    have ht : p ≤ R.rank j i := by
      by_cases h : R.rank j i < p
      · exact (hi ⟨j, hij, h⟩).elim
      · omega
    have he := (hc i j hij).1 x hxi hxj
    unfold restrictRank at he
    rw [low_del_unchanged _ _ _ hs, low_del_unchanged _ _ _ ht] at he
    exact he.1

theorem common_high_outside [DecidableEq α] (R : CoCharts α n) (hc : Compatible R p q)
    (hq : 1 ≤ q) (hn : p+q+1 ≤ n) (i j x : α)
    (hi : ¬ High R q i) (hj : ¬ High R q j) (hxi : x ≠ i) (hxj : x ≠ j) :
    n-q ≤ R.rank i x ↔ n-q ≤ R.rank j x := by
  by_cases hij : i = j
  · subst j; rfl
  · have hji := Ne.symm hij
    have hs : R.rank i j < n-1-q := by
      by_cases h : n-1-q ≤ R.rank i j
      · exact (hj ((high_exact_outside R hc hq hn i hi j).mpr ⟨hji, h⟩)).elim
      · omega
    have ht : R.rank j i < n-1-q := by
      by_cases h : n-1-q ≤ R.rank j i
      · exact (hi ((high_exact_outside R hc hq hn j hj i).mpr ⟨hij, h⟩)).elim
      · omega
    have he := (hc i j hij).1 x hxi hxj
    unfold restrictRank at he
    rw [high_del_shift _ _ _ _ hs, high_del_shift _ _ _ _ ht] at he
    exact he.2

-- The unique promoted point in the low union is independent of the chart.
theorem common_low_pivot [DecidableEq α] (R : CoCharts α n) (hc : Compatible R p q)
    (hp : 1 ≤ p) (hn : p+q+1 ≤ n) (b : α) (hb : ¬ Low R p b) :
    let u := R.point b p
    Low R p u ∧ ∀ i, ¬ Low R p i → u ≠ i ∧ R.rank i u = p := by
  dsimp
  have hne := R.point_ne b p (by omega)
  have hr := R.point_rank b p (by omega)
  have hlu := (low_exact_outside R hc hp hn b hb _).mpr ⟨hne, by omega⟩
  refine ⟨hlu, ?_⟩
  intro i hi
  have hui : R.point b p ≠ i := fun e => hi (e ▸ hlu)
  have hl := (low_exact_outside R hc hp hn i hi _).mp hlu
  have he := common_low_outside R hc hp hn b i _ hb hi hne hui
  exact ⟨hui, by omega⟩

theorem common_high_pivot [DecidableEq α] (R : CoCharts α n) (hc : Compatible R p q)
    (hq : 1 ≤ q) (hn : p+q+1 ≤ n) (b : α) (hb : ¬ High R q b) :
    let v := R.point b (n-1-q)
    High R q v ∧ ∀ i, ¬ High R q i → v ≠ i ∧ R.rank i v = n-1-q := by
  dsimp
  have hne := R.point_ne b (n-1-q) (by omega)
  have hr := R.point_rank b (n-1-q) (by omega)
  have hv := (high_exact_outside R hc hq hn b hb _).mpr ⟨hne, by omega⟩
  refine ⟨hv, ?_⟩
  intro i hi
  have hvi : R.point b (n-1-q) ≠ i := fun e => hi (e ▸ hv)
  have hh := (high_exact_outside R hc hq hn i hi _).mp hv
  have he := common_high_outside R hc hq hn b i _ hb hi hne hvi
  exact ⟨hvi, by omega⟩


def ins (p r : Nat) : Nat := if r < p then r else r+1

theorem ins_lt_iff (p r s : Nat) : ins p r < ins p s ↔ r < s := by
  unfold ins; split <;> split <;> omega

theorem ins_ne (p r : Nat) : ins p r ≠ p := by
  unfold ins; split <;> omega

theorem ins_inj (p r s : Nat) : ins p r = ins p s → r = s := by
  unfold ins; split <;> split <;> omega

def glueRank [DecidableEq α] (R : CoCharts α n) (u : α) (p : Nat) (x : α) : Nat :=
  if x = u then p else ins p (R.rank u x)

theorem glue_rank_eq_p [DecidableEq α] (R : CoCharts α n) (u : α) (p : Nat) (x : α) :
    glueRank R u p x = p ↔ x = u := by
  by_cases hx : x = u
  · simp [glueRank, hx]
  · simp [glueRank, hx, ins_ne]

theorem glue_rank_bound [DecidableEq α] (R : CoCharts α n) (u : α) (hp : p ≤ n) (x : α) :
    glueRank R u p x < n+1 := by
  by_cases hx : x = u
  · simp [glueRank, hx]; omega
  · have hb := R.bound u x hx
    simp only [glueRank, ite_eq_right hx, ins]
    split <;> omega

theorem glue_rank_inj [DecidableEq α] (R : CoCharts α n) (u : α) (p : Nat) (x y : α) :
    glueRank R u p x = glueRank R u p y → x = y := by
  intro h
  by_cases hx : x = u
  · have h' : glueRank R u p y = p := by simpa [glueRank, hx] using h.symm
    exact hx.trans ((glue_rank_eq_p R u p y).mp h').symm
  by_cases hy : y = u
  · have h' : glueRank R u p x = p := by simpa [glueRank, hy] using h
    exact ((glue_rank_eq_p R u p x).mp h').trans hy.symm
  · exact R.inj u x y hx hy (ins_inj _ _ _ (by simpa [glueRank, hx, hy] using h))

theorem glue_rank_onto [DecidableEq α] (R : CoCharts α n) (u : α) (p : Nat) (hp : p ≤ n)
    (k : Nat) (hk : k < n+1) : ∃ x, glueRank R u p x = k := by
  by_cases he : k = p
  · exact ⟨u, by simp [glueRank, he]⟩
  by_cases hl : k < p
  · have hb : k < n := by omega
    refine ⟨R.point u k, ?_⟩
    simp [glueRank, R.point_ne u k hb, R.point_rank u k hb, ins, hl]
  · have hb : k-1 < n := by omega
    have hge : ¬ k-1 < p := by omega
    refine ⟨R.point u (k-1), ?_⟩
    simp [glueRank, R.point_ne u (k-1) hb, R.point_rank u (k-1) hb, ins, hge]
    omega

-- The rank insertion realizes a total order on the whole base, including u.
def RankOrder (g : α → Nat) (n : Nat) : Prop :=
  (∀ x, g x < n) ∧ (∀ x y, g x = g y → x = y) ∧ (∀ k, k < n → ∃ x, g x = k)

-- Literal global compatibility: exact endpoint sets after each deletion,
-- and exact comparisons of all pairs of remaining middle points.
def Glues (R : CoCharts α n) (g : α → Nat) (p q : Nat) : Prop :=
  RankOrder g (n+1) ∧ ∀ i,
    (∀ x, x ≠ i →
      (del (g x) (g i) < p ↔ R.rank i x < p) ∧
      (n-q ≤ del (g x) (g i) ↔ n-q ≤ R.rank i x)) ∧
    (∀ x y, x ≠ i → y ≠ i → x ≠ y →
      p ≤ R.rank i x → R.rank i x < n-q →
      p ≤ R.rank i y → R.rank i y < n-q →
      (del (g x) (g i) < del (g y) (g i) ↔ R.rank i x < R.rank i y))

theorem chart_low_iff [DecidableEq α] (R : CoCharts α n) (hc : Compatible R p q)
    (hp : 1 ≤ p) (hn : p+q+1 ≤ n) (b : α) (hb : ¬ Low R p b)
    (u : α) (_hu : Low R p u) (hpiv : ∀ i, ¬ Low R p i → u ≠ i ∧ R.rank i u = p)
    (i x : α) (hxi : x ≠ i) :
    R.rank i x < p ↔ Low R p x ∧ (Low R p i ∨ x ≠ u) := by
  classical
  by_cases hi : Low R p i
  · have he := low_exact_inside R hc hp hn b hb i hi x hxi
    simp [hi, he]
  · simp only [hi, false_or]
    have hpiv' := hpiv i hi
    constructor
    · intro hr
      refine ⟨⟨i, hxi, hr⟩, ?_⟩
      intro e; subst x; omega
    · rintro ⟨hl, hxu⟩
      have hn' := low_near R hc i x hxi hl
      have hne : R.rank i x ≠ R.rank i u := fun h => hxu (R.inj i x u hxi hpiv'.1 h)
      omega

theorem chart_high_iff [DecidableEq α] (R : CoCharts α n) (hc : Compatible R p q)
    (hq : 1 ≤ q) (hn : p+q+1 ≤ n) (b : α) (hb : ¬ High R q b)
    (v : α) (_hv : High R q v) (hpiv : ∀ i, ¬ High R q i → v ≠ i ∧ R.rank i v = n-1-q)
    (i x : α) (hxi : x ≠ i) :
    n-q ≤ R.rank i x ↔ High R q x ∧ (High R q i ∨ x ≠ v) := by
  classical
  by_cases hi : High R q i
  · have he := high_exact_inside R hc hq hn b hb i hi x hxi
    simp [hi, he]
  · simp only [hi, false_or]
    have hpiv' := hpiv i hi
    constructor
    · intro hr
      refine ⟨⟨i, hxi, hr⟩, ?_⟩
      intro e; subst x; omega
    · rintro ⟨hh, hxv⟩
      have hn' := high_near R hc i x hxi hh
      have hne : R.rank i x ≠ R.rank i v := fun h => hxv (R.inj i x v hxi hpiv'.1 h)
      omega

-- For a cut whose union is exactly the first p+1 positions, deleting a
-- point inside that union fills the p-prefix; deleting an outsider does not.
theorem low_delete_cut (r s p : Nat) (h : r ≠ s) :
    del r s < p ↔ r ≤ p ∧ (s ≤ p ∨ r ≠ p) := by
  unfold del; split <;> omega

-- Mirror version with the last q+1 positions in a global n+1 order.
theorem high_delete_cut (r s t : Nat) (_h : r ≠ s) :
    t ≤ del r s ↔ t ≤ r ∧ (t ≤ s ∨ r ≠ t) := by
  unfold del; split <;> omega

-- Full rank-order gluing for all p,q and all (non-tight or tight) co-deletion
-- covers at the claimed threshold. No pairwise gluing conclusion is assumed.
theorem oriented_gluing [DecidableEq α] (R : CoCharts α n) (o : α)
    (hc : Compatible R p q) (hp : 1 ≤ p) (hq : 1 ≤ q) (hn : p+q+1 ≤ n) :
    ∃ g : α → Nat, Glues R g p q := by
  classical
  let b := R.point o (n-1)
  have hbH : High R q b := ⟨o, R.point_ne o (n-1) (by omega), by
    change n-q ≤ R.rank o (R.point o (n-1))
    rw [R.point_rank o (n-1) (by omega)]; omega⟩
  have hb : ¬ Low R p b := fun h => low_high_disjoint R hc hn b h hbH
  let u := R.point b p
  have hu' := common_low_pivot R hc hp hn b hb
  change Low R p u ∧ (∀ i, ¬ Low R p i → u ≠ i ∧ R.rank i u = p) at hu'
  have hu := hu'.1
  have huH := low_high_disjoint R hc hn u hu
  let v := R.point u (n-1-q)
  have hv' := common_high_pivot R hc hq hn u huH
  change High R q v ∧ (∀ i, ¬ High R q i → v ≠ i ∧ R.rank i v = n-1-q) at hv'
  have hv := hv'.1
  let g := glueRank R u p
  have gb : ∀ x, g x < n+1 := glue_rank_bound R u (by omega)
  have gi : ∀ x y, g x = g y → x = y := glue_rank_inj R u p
  have go : ∀ k, k < n+1 → ∃ x, g x = k := glue_rank_onto R u p (by omega)
  have gu : ∀ x, g x = p ↔ x = u := glue_rank_eq_p R u p
  have gL : ∀ x, Low R p x ↔ g x ≤ p := by
    intro x
    by_cases hxu : x = u
    · subst x; simp [hu, g, glueRank]
    · have h := low_exact_inside R hc hp hn b hb u hu x hxu
      simp only [g, glueRank, ite_eq_right hxu, ins]
      rw [h]; split <;> omega
  have gH : ∀ x, High R q x ↔ n-q ≤ g x := by
    intro x
    by_cases hxu : x = u
    · subst x; simp [huH, g, glueRank]; omega
    · have h := high_exact_outside R hc hq hn u huH x
      simp only [g, glueRank, ite_eq_right hxu, ins]
      rw [h]
      constructor
      · rintro ⟨_, hh⟩
        split <;> omega
      · intro hh
        refine ⟨hxu, ?_⟩
        split at hh <;> omega
  have gv : ∀ x, g x = n-q ↔ x = v := by
    have hvne : v ≠ u := R.point_ne u (n-1-q) (by omega)
    have hvr : R.rank u v = n-1-q := R.point_rank u (n-1-q) (by omega)
    have hvg : g v = n-q := by
      have hge : ¬ n-1-q < p := by omega
      simp [g, glueRank, hvne, ins, hvr, hge]; omega
    intro x
    exact ⟨fun h => gi x v (h.trans hvg.symm), fun h => by simpa [h] using hvg⟩
  have g_ne : ∀ x y, x ≠ y → g x ≠ g y := fun x y h e => h (gi x y e)
  have g_ins_lt : ∀ x y, x ≠ u → y ≠ u → (g x < g y ↔ R.rank u x < R.rank u y) := by
    intro x y hx hy; simp only [g, glueRank, ite_eq_right hx, ite_eq_right hy, ins_lt_iff]
  refine ⟨g, ⟨gb, gi, go⟩, ?_⟩
  intro i
  constructor
  · intro x hxi
    constructor
    · rw [low_delete_cut _ _ _ (g_ne x i hxi), ← gL, ← gL, chart_low_iff R hc hp hn b hb u hu hu'.2 i x hxi]
      exact and_congr_right (fun _ => or_congr_right (not_congr (gu x)))
    · rw [high_delete_cut _ _ _ (g_ne x i hxi), ← gH, ← gH, chart_high_iff R hc hq hn u huH v hv hv'.2 i x hxi]
      exact and_congr_right (fun _ => or_congr_right (not_congr (gv x)))
  · intro x y hxi hyi hxy hxl hxh hyl hyh
    rw [del_lt_iff _ _ _ (g_ne x i hxi) (g_ne y i hyi)]
    by_cases hxu : x = u
    · subst x
      have hiy : i ≠ u := Ne.symm hxi
      have hiL : ¬ Low R p i := by
        intro hiL
        exact Nat.not_lt_of_ge hxl ((low_exact_inside R hc hp hn b hb i hiL u hxi).mp hu)
      have hur := (hu'.2 i hiL).2
      have hne : R.rank i u ≠ R.rank i y := fun h => hxy (R.inj i u y hxi hyi h)
      have hyL : ¬ Low R p y := by
        intro hyL
        have hh := low_near R hc i y hyi hyL
        omega
      have hgu := (gu u).mpr rfl
      have hgy : p < g y := by
        by_cases h : p < g y
        · exact h
        · exact (hyL ((gL y).mpr (by omega))).elim
      omega
    by_cases hyu : y = u
    · subst y
      have hiL : ¬ Low R p i := by
        intro hiL
        exact Nat.not_lt_of_ge hyl ((low_exact_inside R hc hp hn b hb i hiL u hyi).mp hu)
      have hur := (hu'.2 i hiL).2
      have hne : R.rank i x ≠ R.rank i u := fun h => hxy (R.inj i x u hxi hyi h)
      have hxL : ¬ Low R p x := by
        intro hxL
        have hh := low_near R hc i x hxi hxL
        omega
      have hgu := (gu u).mpr rfl
      have hgx : p < g x := by
        by_cases h : p < g x
        · exact h
        · exact (hxL ((gL x).mpr (by omega))).elim
      omega
    rw [g_ins_lt x y hxu hyu]
    by_cases hiu : i = u
    · subst i; rfl
    · have hne : R.rank i x ≠ R.rank i y := fun h => hxy (R.inj i x y hxi hyi h)
      have hl : ¬ (restrictRank R i u x < p ∧ restrictRank R i u y < p) := by
        intro hh
        have h1 := low_promote _ _ _ hh.1
        have h2 := low_promote _ _ _ hh.2
        omega
      have hh : ¬ (n-1-q ≤ restrictRank R i u x ∧ n-1-q ≤ restrictRank R i u y) := by
        intro h
        have h1 := high_promote _ _ _ _ h.1
        have h2 := high_promote _ _ _ _ h.2
        omega
      exact ((hc i u hiu).2 x y hxi hxu hyi hyu hxy hl hh).symm


/-! Deleting and reversing actual ranks, including the inverse rank map. -/
theorem del_ins (s k : Nat) : del (ins s k) s = k := by
  unfold ins; split <;> unfold del <;> split <;> omega

theorem del_bound_of_ne (r s n : Nat) (hr : r < n) (hs : s < n) (hne : r ≠ s) :
    del r s < n-1 := by
  unfold del; split <;> omega

theorem del_inj_of_ne (r t s : Nat) (hr : r ≠ s) (ht : t ≠ s) :
    del r s = del t s → r = t := by
  unfold del; split <;> split <;> omega

theorem restrict_bound (R : CoCharts α n) (i j x : α) (hij : i ≠ j)
    (hxi : x ≠ i) (hxj : x ≠ j) : restrictRank R i j x < n-1 := by
  have hr := R.bound i x hxi
  have hs := R.bound i j (Ne.symm hij)
  have he : R.rank i x ≠ R.rank i j := fun h => hxj (R.inj i x j hxi (Ne.symm hij) h)
  exact del_bound_of_ne _ _ _ hr hs he

theorem restrict_inj (R : CoCharts α n) (i j x y : α) (hij : i ≠ j)
    (hxi : x ≠ i) (hxj : x ≠ j) (hyi : y ≠ i) (hyj : y ≠ j) :
    restrictRank R i j x = restrictRank R i j y → x = y := by
  have hj := Ne.symm hij
  have hx : R.rank i x ≠ R.rank i j := fun h => hxj (R.inj i x j hxi hj h)
  have hy : R.rank i y ≠ R.rank i j := fun h => hyj (R.inj i y j hyi hj h)
  intro h; exact R.inj i x y hxi hyi (del_inj_of_ne _ _ _ hx hy h)

def restrictPoint (R : CoCharts α n) (i j : α) (k : Nat) : α := R.point i (ins (R.rank i j) k)

theorem restrict_point (R : CoCharts α n) (i j : α) (_hij : i ≠ j) (k : Nat) (hk : k < n-1) :
    let x := restrictPoint R i j k
    x ≠ i ∧ x ≠ j ∧ restrictRank R i j x = k := by
  dsimp
  have hb : ins (R.rank i j) k < n := by unfold ins; split <;> omega
  have hx := R.point_ne i (ins (R.rank i j) k) hb
  have hr := R.point_rank i (ins (R.rank i j) k) hb
  refine ⟨hx, ?_, ?_⟩
  · intro h
    change R.point i (ins (R.rank i j) k) = j at h
    rw [h] at hr
    exact ins_ne _ _ hr.symm
  · unfold restrictRank restrictPoint
    rw [hr]; exact del_ins _ _

theorem del_commute (a b c : Nat) (_hab : a ≠ b) (_hac : a ≠ c) (_hbc : b ≠ c) :
    del (del a b) (del c b) = del (del a c) (del b c) := by
  unfold del
  repeat' first | split | omega

def doubleRank (R : CoCharts α n) (i j k x : α) : Nat := del (restrictRank R i j x) (restrictRank R i j k)

theorem double_commute (R : CoCharts α n) (i j k x : α)
    (hij : i ≠ j) (hik : i ≠ k) (hjk : j ≠ k)
    (hxi : x ≠ i) (hxj : x ≠ j) (hxk : x ≠ k) :
    doubleRank R i j k x = doubleRank R i k j x := by
  have hj := Ne.symm hij
  have hk := Ne.symm hik
  unfold doubleRank restrictRank
  exact del_commute _ _ _ (fun h => hxj (R.inj i x j hxi hj h))
    (fun h => hxk (R.inj i x k hxi hk h)) (fun h => hjk (R.inj i j k hj hk h))

def doublePoint (R : CoCharts α n) (i j k : α) (a : Nat) : α :=
  restrictPoint R i j (ins (restrictRank R i j k) a)

theorem double_point (R : CoCharts α n) (i j k : α)
    (hij : i ≠ j) (_hik : i ≠ k) (_hjk : j ≠ k) (a : Nat) (ha : a < n-2) :
    let x := doublePoint R i j k a
    x ≠ i ∧ x ≠ j ∧ x ≠ k ∧ doubleRank R i j k x = a := by
  dsimp
  have hb : ins (restrictRank R i j k) a < n-1 := by unfold ins; split <;> omega
  have h := restrict_point R i j hij _ hb
  dsimp at h
  refine ⟨h.1, h.2.1, ?_, ?_⟩
  · intro e
    change restrictPoint R i j (ins (restrictRank R i j k) a) = k at e
    rw [e] at h
    exact ins_ne _ _ h.2.2.symm
  · unfold doubleRank doublePoint
    rw [h.2.2]; exact del_ins _ _

theorem double_bound (R : CoCharts α n) (i j k x : α)
    (hij : i ≠ j) (hik : i ≠ k) (hjk : j ≠ k)
    (hxi : x ≠ i) (hxj : x ≠ j) (hxk : x ≠ k) : doubleRank R i j k x < n-2 := by
  have h1 := restrict_bound R i j x hij hxi hxj
  have h2 := restrict_bound R i j k hij (Ne.symm hik) (Ne.symm hjk)
  have hne : restrictRank R i j x ≠ restrictRank R i j k := fun h => hxk (restrict_inj R i j x k hij hxi hxj (Ne.symm hik) (Ne.symm hjk) h)
  have h := del_bound_of_ne _ _ _ h1 h2 hne
  change del (restrictRank R i j x) (restrictRank R i j k) < n-2
  omega

theorem double_inj (R : CoCharts α n) (i j k x y : α)
    (hij : i ≠ j) (hik : i ≠ k) (hjk : j ≠ k)
    (hxi : x ≠ i) (hxj : x ≠ j) (hxk : x ≠ k)
    (hyi : y ≠ i) (hyj : y ≠ j) (hyk : y ≠ k) :
    doubleRank R i j k x = doubleRank R i j k y → x = y := by
  have hx : restrictRank R i j x ≠ restrictRank R i j k := fun h => hxk (restrict_inj R i j x k hij hxi hxj (Ne.symm hik) (Ne.symm hjk) h)
  have hy : restrictRank R i j y ≠ restrictRank R i j k := fun h => hyk (restrict_inj R i j y k hij hyi hyj (Ne.symm hik) (Ne.symm hjk) h)
  intro h
  exact restrict_inj R i j x y hij hxi hxj hyi hyj (del_inj_of_ne _ _ _ hx hy h)

def flip (n : Nat) (b : Bool) (x : Nat) : Nat := if b then n-1-x else x

theorem flip_false (n x : Nat) : flip n false x = x := rfl

theorem flip_bound (n x : Nat) (b : Bool) (h : x < n) : flip n b x < n := by
  cases b <;> simp [flip] <;> omega

theorem flip_twice (n x : Nat) (b : Bool) (h : x < n) : flip n b (flip n b x) = x := by
  cases b <;> simp [flip] <;> omega

theorem flip_toggle (n x : Nat) (b : Bool) (h : x < n) :
    flip n (!b) x = n-1-flip n b x := by
  cases b <;> simp [flip] <;> omega

theorem flip_cmp (n x y : Nat) (b : Bool) (hx : x < n) (hy : y < n) (hne : x ≠ y) :
    decide (flip n b x < flip n b y) = (decide (x < y) ^^ b) := by
  cases b
  · simp [flip]
  · by_cases h : x < y
    · have h' : ¬ n-1-x < n-1-y := by omega
      simp [flip, h, h']
    · have h' : n-1-x < n-1-y := by omega
      simp [flip, h, h']

theorem flip_del (n x y : Nat) (b : Bool) (hx : x < n) (hy : y < n) (hne : x ≠ y) :
    del (flip n b x) (flip n b y) = flip (n-1) b (del x y) := by
  cases b
  · rfl
  · simp [flip, del]
    split <;> split <;> omega

def flipCharts (R : CoCharts α n) (f : α → Bool) : CoCharts α n where
  rank i x := flip n (f i) (R.rank i x)
  point i k := R.point i (flip n (f i) k)
  bound i x h := flip_bound _ _ _ (R.bound i x h)
  inj i x y hx hy he := by
    apply R.inj i x y hx hy
    have h := congrArg (flip n (f i)) he
    rw [flip_twice _ _ _ (R.bound i x hx), flip_twice _ _ _ (R.bound i y hy)] at h
    exact h
  point_ne i k hk := R.point_ne i _ (flip_bound _ _ _ hk)
  point_rank i k hk := by
    rw [R.point_rank i _ (flip_bound _ _ _ hk), flip_twice _ _ _ hk]

theorem flip_restrict (R : CoCharts α n) (f : α → Bool) (i j x : α)
    (hij : i ≠ j) (hxi : x ≠ i) (hxj : x ≠ j) :
    restrictRank (flipCharts R f) i j x = flip (n-1) (f i) (restrictRank R i j x) := by
  unfold restrictRank
  apply flip_del _ _ _ _ (R.bound i x hxi) (R.bound i j (Ne.symm hij))
  exact fun e => hxj (R.inj i x j hxi (Ne.symm hij) e)

-- Compatibility of actual restrictions after independently reversing charts.
def PairOriented (R : CoCharts α n) (r : Nat) (i j : α) (a b : Bool) : Prop :=
  (∀ x, x ≠ i → x ≠ j →
    (flip (n-1) a (restrictRank R i j x) < r ↔ flip (n-1) b (restrictRank R j i x) < r) ∧
    (n-1-r ≤ flip (n-1) a (restrictRank R i j x) ↔ n-1-r ≤ flip (n-1) b (restrictRank R j i x))) ∧
  (∀ x y, x ≠ i → x ≠ j → y ≠ i → y ≠ j → x ≠ y →
    ¬ (flip (n-1) a (restrictRank R i j x) < r ∧ flip (n-1) a (restrictRank R i j y) < r) →
    ¬ (n-1-r ≤ flip (n-1) a (restrictRank R i j x) ∧ n-1-r ≤ flip (n-1) a (restrictRank R i j y)) →
    (flip n a (R.rank i x) < flip n a (R.rank i y) ↔ flip n b (R.rank j x) < flip n b (R.rank j y)))

def ReversalCompatible (R : CoCharts α n) (r : Nat) : Prop :=
  ∀ i j, i ≠ j → ∃ b, PairOriented R r i j false b

theorem pair_flip_charts (R : CoCharts α n) (r : Nat) (f : α → Bool)
    (h : ∀ i j, i ≠ j → PairOriented R r i j (f i) (f j)) : Compatible (flipCharts R f) r r := by
  intro i j hij
  have hh := h i j hij
  constructor
  · intro x hxi hxj
    rw [flip_restrict R f i j x hij hxi hxj, flip_restrict R f j i x (Ne.symm hij) hxj hxi]
    exact hh.1 x hxi hxj
  · intro x y hxi hxj hyi hyj hxy hl hh'
    rw [flip_restrict R f i j x hij hxi hxj, flip_restrict R f i j y hij hyi hyj] at hl hh'
    exact hh.2 x y hxi hxj hyi hyj hxy hl hh'

theorem pair_symm (R : CoCharts α n) (r : Nat) (i j : α) (a b : Bool)
    (h : PairOriented R r i j a b) : PairOriented R r j i b a := by
  constructor
  · intro x hxj hxi
    have he := h.1 x hxi hxj
    exact ⟨he.1.symm, he.2.symm⟩
  · intro x y hxj hxi hyj hyi hxy hl hh
    have h1 := h.1 x hxi hxj
    have h2 := h.1 y hyi hyj
    apply (h.2 x y hxi hxj hyi hyj hxy ?_ ?_).symm
    · intro he; exact hl ⟨h1.1.mp he.1, h2.1.mp he.2⟩
    · intro he; exact hh ⟨h1.2.mp he.1, h2.2.mp he.2⟩

theorem flip_low_high (n r x : Nat) (a : Bool) (hx : x < n) (hr : r ≤ n) :
    flip n (!a) x < r ↔ n-r ≤ flip n a x := by
  rw [flip_toggle _ _ _ hx]
  have hb := flip_bound _ _ a hx
  omega

theorem flip_high_low (n r x : Nat) (a : Bool) (hx : x < n) (hr : r ≤ n) :
    n-r ≤ flip n (!a) x ↔ flip n a x < r := by
  rw [flip_toggle _ _ _ hx]
  have hb := flip_bound _ _ a hx
  omega

theorem flip_compare_toggle (n x y : Nat) (a : Bool) (hx : x < n) (hy : y < n) :
    flip n (!a) x < flip n (!a) y ↔ flip n a y < flip n a x := by
  rw [flip_toggle _ _ _ hx, flip_toggle _ _ _ hy]
  have h1 := flip_bound _ _ a hx
  have h2 := flip_bound _ _ a hy
  omega

theorem pair_toggle (R : CoCharts α n) (r : Nat) (i j : α) (hij : i ≠ j)
    (hr : r ≤ n-1) (a b : Bool) (h : PairOriented R r i j a b) :
    PairOriented R r i j (!a) (!b) := by
  constructor
  · intro x hxi hxj
    have hx := restrict_bound R i j x hij hxi hxj
    have hy := restrict_bound R j i x (Ne.symm hij) hxj hxi
    rw [flip_low_high _ _ _ _ hx hr, flip_low_high _ _ _ _ hy hr,
        flip_high_low _ _ _ _ hx hr, flip_high_low _ _ _ _ hy hr]
    exact ⟨(h.1 x hxi hxj).2, (h.1 x hxi hxj).1⟩
  · intro x y hxi hxj hyi hyj hxy hl hh
    have hx := restrict_bound R i j x hij hxi hxj
    have hy := restrict_bound R i j y hij hyi hyj
    rw [flip_low_high _ _ _ _ hx hr, flip_low_high _ _ _ _ hy hr] at hl
    rw [flip_high_low _ _ _ _ hx hr, flip_high_low _ _ _ _ hy hr] at hh
    rw [flip_compare_toggle _ _ _ _ (R.bound i x hxi) (R.bound i y hyi),
        flip_compare_toggle _ _ _ _ (R.bound j x hxj) (R.bound j y hyj)]
    exact h.2 y x hyi hyj hxi hxj (Ne.symm hxy) (fun e => hh ⟨e.2,e.1⟩) (fun e => hl ⟨e.2,e.1⟩)

theorem pair_sign_unique (R : CoCharts α n) (r : Nat) (i j : α) (hij : i ≠ j)
    (hr : 1 ≤ r) (hn : 2*r ≤ n-1) (a b : Bool)
    (ha : PairOriented R r i j false a) (hb : PairOriented R r i j false b) : a = b := by
  let x := restrictPoint R i j 0
  have hx := restrict_point R i j hij 0 (by omega)
  change x ≠ i ∧ x ≠ j ∧ restrictRank R i j x = 0 at hx
  have hh := restrict_bound R j i x (Ne.symm hij) hx.2.1 hx.1
  have hlow : flip (n-1) false (restrictRank R i j x) < r := by rw [flip_false, hx.2.2]; omega
  have h1 := (ha.1 x hx.1 hx.2.1).1.mp hlow
  have h2 := (hb.1 x hx.1 hx.2.1).1.mp hlow
  cases a <;> cases b <;> simp [flip] at h1 h2 ⊢ <;> omega


def cmpBit (R : CoCharts α n) (i x y : α) : Bool := decide (R.rank i x < R.rank i y)

theorem pair_compare_sign (R : CoCharts α n) (r : Nat) (i j x y : α) (s : Bool)
    (h : PairOriented R r i j false s) (hxi : x ≠ i) (hxj : x ≠ j)
    (hyi : y ≠ i) (hyj : y ≠ j) (hxy : x ≠ y)
    (hl : ¬ (restrictRank R i j x < r ∧ restrictRank R i j y < r))
    (hh : ¬ (n-1-r ≤ restrictRank R i j x ∧ n-1-r ≤ restrictRank R i j y)) :
    (cmpBit R i x y ^^ cmpBit R j x y) = s := by
  have he := h.2 x y hxi hxj hyi hyj hxy hl hh
  change (R.rank i x < R.rank i y ↔ flip n s (R.rank j x) < flip n s (R.rank j y)) at he
  have hd : cmpBit R i x y = decide (flip n s (R.rank j x) < flip n s (R.rank j y)) := by
    unfold cmpBit
    by_cases h' : R.rank i x < R.rank i y
    · simp [h', he.mp h']
    · have h'' : ¬ flip n s (R.rank j x) < flip n s (R.rank j y) := fun h'' => h' (he.mpr h'')
      simp [h', h'']
  have hne : R.rank j x ≠ R.rank j y := fun e => hxy (R.inj j x y hxj hyj e)
  rw [flip_cmp _ _ _ _ (R.bound j x hxj) (R.bound j y hyj) hne] at hd
  change cmpBit R i x y = (cmpBit R j x y ^^ s) at hd
  rw [hd]
  cases cmpBit R j x y <;> cases s <;> decide

theorem restrict_distance (R : CoCharts α n) (i j k x : α) :
    restrictRank R i j x ≤ restrictRank R i k x + 1 ∧
    restrictRank R i k x ≤ restrictRank R i j x + 1 := by
  unfold restrictRank
  have h1 := del_bounds (R.rank i x) (R.rank i j)
  have h2 := del_bounds (R.rank i x) (R.rank i k)
  omega

theorem pair_opposite (R : CoCharts α n) (r : Nat) (i j x y : α) (s : Bool)
    (hij : i ≠ j) (hr : r ≤ n-1) (h : PairOriented R r i j false s)
    (hxi : x ≠ i) (hxj : x ≠ j) (hyi : y ≠ i) (hyj : y ≠ j)
    (hl : restrictRank R i j x < r) (hh : n-1-r ≤ restrictRank R i j y) :
    (restrictRank R j i x < r ∧ n-1-r ≤ restrictRank R j i y) ∨
    (n-1-r ≤ restrictRank R j i x ∧ restrictRank R j i y < r) := by
  have hx := (h.1 x hxi hxj).1.mp hl
  have hy := (h.1 y hyi hyj).2.mp hh
  cases s
  · exact Or.inl ⟨hx, hy⟩
  · have bx := restrict_bound R j i x (Ne.symm hij) hxj hxi
    have by' := restrict_bound R j i y (Ne.symm hij) hyj hyi
    exact Or.inr ⟨(flip_low_high _ _ _ false bx hr).mp hx, (flip_high_low _ _ _ false by' hr).mp hy⟩

theorem xor_triangle_edges (a b c : Bool) : (((a ^^ b) ^^ (b ^^ c)) ^^ (a ^^ c)) = false := by
  cases a <;> cases b <;> cases c <;> decide

/- Non-tight triangles: use the first and last points of the common triple
   overlap in one chart. On the other edge, a one-rank displacement cannot
   hide both of them inside one endpoint when at least one middle rank exists. -/
theorem non_tight_triangle (R : CoCharts α n) (r : Nat) (i j k : α)
    (hij : i ≠ j) (hik : i ≠ k) (hjk : j ≠ k)
    (hr : 2 ≤ r) (hn : 2*r+2 ≤ n) (a b c : Bool)
    (h1 : PairOriented R r i j false a) (h2 : PairOriented R r j k false b)
    (h3 : PairOriented R r i k false c) : ((a ^^ b) ^^ c) = false := by
  let x := doublePoint R i j k 0
  let y := doublePoint R i j k (n-3)
  have hx := double_point R i j k hij hik hjk 0 (by omega)
  change x ≠ i ∧ x ≠ j ∧ x ≠ k ∧ doubleRank R i j k x = 0 at hx
  have hy := double_point R i j k hij hik hjk (n-3) (by omega)
  change y ≠ i ∧ y ≠ j ∧ y ≠ k ∧ doubleRank R i j k y = n-3 at hy
  have hxy : x ≠ y := by intro e; rw [e] at hx; omega
  have hx' := double_commute R i j k x hij hik hjk hx.1 hx.2.1 hx.2.2.1
  have hy' := double_commute R i j k y hij hik hjk hy.1 hy.2.1 hy.2.2.1
  have hxij : restrictRank R i j x < r := by
    have h := hx.2.2.2
    unfold doubleRank at h
    have hb := del_bounds (restrictRank R i j x) (restrictRank R i j k)
    omega
  have hyij : n-1-r ≤ restrictRank R i j y := by
    have h := hy.2.2.2
    unfold doubleRank at h
    have hb := del_bounds (restrictRank R i j y) (restrictRank R i j k)
    omega
  have hxik : restrictRank R i k x < r := by
    rw [hx.2.2.2] at hx'
    unfold doubleRank at hx'
    have hb := del_bounds (restrictRank R i k x) (restrictRank R i k j)
    omega
  have hyik : n-1-r ≤ restrictRank R i k y := by
    rw [hy.2.2.2] at hy'
    unfold doubleRank at hy'
    have hb := del_bounds (restrictRank R i k y) (restrictRank R i k j)
    omega
  have e1 := pair_compare_sign R r i j x y a h1 hx.1 hx.2.1 hy.1 hy.2.1 hxy
    (by intro h; omega) (by intro h; omega)
  have e3 := pair_compare_sign R r i k x y c h3 hx.1 hx.2.2.1 hy.1 hy.2.2.1 hxy
    (by intro h; omega) (by intro h; omega)
  have hj := pair_opposite R r i j x y a hij (by omega) h1 hx.1 hx.2.1 hy.1 hy.2.1 hxij hyij
  have dx := restrict_distance R j i k x
  have dy := restrict_distance R j i k y
  have hl : ¬ (restrictRank R j k x < r ∧ restrictRank R j k y < r) := by
    intro h; rcases hj with hj | hj <;> omega
  have hh : ¬ (n-1-r ≤ restrictRank R j k x ∧ n-1-r ≤ restrictRank R j k y) := by
    intro h; rcases hj with hj | hj <;> omega
  have e2 := pair_compare_sign R r j k x y b h2 hx.2.1 hx.2.2.1 hy.2.1 hy.2.2.1 hxy hl hh
  rw [← e1, ← e2, ← e3]
  exact xor_triangle_edges _ _ _

/- Tight triangles: the small part of an equal cut after removing the
   third omitted label is intrinsically defined, irrespective of orientation. -/
def lowBit (R : CoCharts α n) (r : Nat) (i j x : α) : Bool :=
  decide (restrictRank R i j x < r)

def smallBit (R : CoCharts α n) (r : Nat) (i j k x : α) : Bool :=
  !(lowBit R r i j x ^^ lowBit R r i j k)

theorem tight_low_sign (R : CoCharts α n) (r : Nat) (i j x : α) (s : Bool)
    (hn : n = 2*r+1) (hij : i ≠ j) (hxi : x ≠ i) (hxj : x ≠ j)
    (h : PairOriented R r i j false s) : (lowBit R r i j x ^^ lowBit R r j i x) = s := by
  have he := (h.1 x hxi hxj).1
  have hb := restrict_bound R j i x (Ne.symm hij) hxj hxi
  unfold lowBit
  cases s
  · change (restrictRank R i j x < r ↔ restrictRank R j i x < r) at he
    by_cases h' : restrictRank R j i x < r
    · simp [h', he.mpr h']
    · have h'' : ¬ restrictRank R i j x < r := fun v => h' (he.mp v)
      simp [h', h'']
  · change (restrictRank R i j x < r ↔ flip (n-1) true (restrictRank R j i x) < r) at he
    have he' : restrictRank R i j x < r ↔ r ≤ restrictRank R j i x := by
      rw [he]
      simp only [flip, ite_true]
      omega
    by_cases h' : restrictRank R j i x < r
    · have h'' : ¬ restrictRank R i j x < r := fun v => by have := he'.mp v; omega
      simp [h', h'']
    · have h'' : restrictRank R i j x < r := he'.mpr (by omega)
      simp [h', h'']

theorem same_side_invariant (a b c d s : Bool) (h1 : (a ^^ b) = s) (h2 : (c ^^ d) = s) :
    (!(a ^^ c)) = !(b ^^ d) := by
  cases a <;> cases b <;> cases c <;> cases d <;> cases s <;> simp_all

theorem small_swap (R : CoCharts α n) (r : Nat) (i j k x : α) (s : Bool)
    (hn : n = 2*r+1) (hij : i ≠ j) (hki : k ≠ i) (hkj : k ≠ j)
    (hxi : x ≠ i) (hxj : x ≠ j) (h : PairOriented R r i j false s) :
    smallBit R r i j k x = smallBit R r j i k x := by
  unfold smallBit
  exact same_side_invariant _ _ _ _ s
    (tight_low_sign R r i j x s hn hij hxi hxj h)
    (tight_low_sign R r i j k s hn hij hki hkj h)

theorem small_rank (R : CoCharts α n) (r : Nat) (i j k x : α)
    (hn : n = 2*r+1) (hij : i ≠ j) (hik : i ≠ k) (hjk : j ≠ k)
    (hxi : x ≠ i) (hxj : x ≠ j) (hxk : x ≠ k) :
    smallBit R r i j k x = true ↔
      if lowBit R r i j k then doubleRank R i j k x < r-1 else r ≤ doubleRank R i j k x := by
  have hb := restrict_bound R i j x hij hxi hxj
  have hk := restrict_bound R i j k hij (Ne.symm hik) (Ne.symm hjk)
  have he : restrictRank R i j x ≠ restrictRank R i j k := by
    intro h
    exact hxk (restrict_inj R i j x k hij hxi hxj (Ne.symm hik) (Ne.symm hjk) h)
  by_cases hk' : restrictRank R i j k < r <;>
    by_cases hx' : restrictRank R i j x < r <;>
    simp [smallBit, lowBit, hk', hx', doubleRank, del] <;> split <;> omega

def tripleSegment (R : CoCharts α n) (i j k : α) (a len : Nat) : List α :=
  (List.range len).map (fun l => doublePoint R i j k (a+l))

theorem triple_segment_length (R : CoCharts α n) (i j k : α) (a len : Nat) :
    (tripleSegment R i j k a len).length = len := by simp [tripleSegment]

theorem triple_segment_nodup (R : CoCharts α n) (i j k : α)
    (hij : i ≠ j) (hik : i ≠ k) (hjk : j ≠ k) (a len : Nat) (hb : a+len ≤ n-2) :
    (tripleSegment R i j k a len).Nodup := by
  unfold tripleSegment
  apply nodup_map_on _ _ List.nodup_range
  intro x hx y hy he
  have hx' := List.mem_range.mp hx
  have hy' := List.mem_range.mp hy
  have hx'' := (double_point R i j k hij hik hjk (a+x) (by omega)).2.2.2
  have hy'' := (double_point R i j k hij hik hjk (a+y) (by omega)).2.2.2
  rw [he] at hx''
  omega

theorem mem_triple_segment (R : CoCharts α n) (i j k x : α)
    (hij : i ≠ j) (hik : i ≠ k) (hjk : j ≠ k) (a len : Nat) (hb : a+len ≤ n-2) :
    x ∈ tripleSegment R i j k a len ↔
      x ≠ i ∧ x ≠ j ∧ x ≠ k ∧ a ≤ doubleRank R i j k x ∧ doubleRank R i j k x < a+len := by
  simp only [tripleSegment, List.mem_map, List.mem_range]
  constructor
  · rintro ⟨l, hl, h⟩
    subst x
    have hp := double_point R i j k hij hik hjk (a+l) (by omega)
    exact ⟨hp.1,hp.2.1,hp.2.2.1,by omega,by omega⟩
  · rintro ⟨hxi,hxj,hxk,hl,hr⟩
    let l := doubleRank R i j k x - a
    have hp := double_point R i j k hij hik hjk (a+l) (by dsimp [l]; omega)
    refine ⟨l,by dsimp [l]; omega,?_⟩
    apply double_inj R i j k _ x hij hik hjk hp.1 hp.2.1 hp.2.2.1 hxi hxj hxk
    rw [hp.2.2.2]; dsimp [l]; omega

def sideList (R : CoCharts α n) (r : Nat) (i j k : α) : List α :=
  if lowBit R r i j k then tripleSegment R i j k 0 (r-1)
  else tripleSegment R i j k r (r-1)

theorem side_length (R : CoCharts α n) (r : Nat) (i j k : α) :
    (sideList R r i j k).length = r-1 := by
  unfold sideList; split <;> rw [triple_segment_length]

theorem side_nodup (R : CoCharts α n) (r : Nat) (i j k : α)
    (hn : n = 2*r+1) (hij : i ≠ j) (hik : i ≠ k) (hjk : j ≠ k) (hr : 1 ≤ r) :
    (sideList R r i j k).Nodup := by
  unfold sideList; split <;> apply triple_segment_nodup R i j k hij hik hjk <;> omega

theorem mem_side (R : CoCharts α n) (r : Nat) (i j k x : α)
    (hn : n = 2*r+1) (hij : i ≠ j) (hik : i ≠ k) (hjk : j ≠ k) (hr : 1 ≤ r) :
    x ∈ sideList R r i j k ↔ x ≠ i ∧ x ≠ j ∧ x ≠ k ∧ smallBit R r i j k x = true := by
  unfold sideList
  by_cases hb : lowBit R r i j k = true
  · rw [ite_eq_left hb, mem_triple_segment R i j k x hij hik hjk 0 (r-1) (by omega)]
    constructor
    · rintro ⟨hxi,hxj,hxk,_,h⟩
      refine ⟨hxi,hxj,hxk,(small_rank R r i j k x hn hij hik hjk hxi hxj hxk).mpr ?_⟩
      simpa [hb] using h
    · rintro ⟨hxi,hxj,hxk,h⟩
      have he := (small_rank R r i j k x hn hij hik hjk hxi hxj hxk).mp h
      exact ⟨hxi,hxj,hxk,by omega,by simpa [hb] using he⟩
  · rw [ite_eq_right hb, mem_triple_segment R i j k x hij hik hjk r (r-1) (by omega)]
    constructor
    · rintro ⟨hxi,hxj,hxk,h,_⟩
      exact ⟨hxi,hxj,hxk,(small_rank R r i j k x hn hij hik hjk hxi hxj hxk).mpr (by simpa [hb] using h)⟩
    · rintro ⟨hxi,hxj,hxk,h⟩
      have he := (small_rank R r i j k x hn hij hik hjk hxi hxj hxk).mp h
      have hd := double_bound R i j k x hij hik hjk hxi hxj hxk
      exact ⟨hxi,hxj,hxk,by simpa [hb] using he,by omega⟩


def SideRelation (A B : List α) (b : Bool) : Prop :=
  if b then ∀ x, x ∈ A → x ∈ B → False else ∀ x, x ∈ A ↔ x ∈ B

theorem side_relation (R : CoCharts α n) (r : Nat) (i j k : α)
    (hn : n = 2*r+1) (hij : i ≠ j) (hik : i ≠ k) (hjk : j ≠ k) (hr : 1 ≤ r) :
    SideRelation (sideList R r i j k) (sideList R r i k j)
      (lowBit R r i j k ^^ lowBit R r i k j) := by
  have hm := fun x => mem_side R r i j k x hn hij hik hjk hr
  have hm' := fun x => mem_side R r i k j x hn hik hij (Ne.symm hjk) hr
  cases h1 : lowBit R r i j k <;> cases h2 : lowBit R r i k j <;> simp [SideRelation]
  all_goals
    intro x
  · constructor
    · intro hx
      have hh := (hm x).mp hx
      have h := (small_rank R r i j k x hn hij hik hjk hh.1 hh.2.1 hh.2.2.1).mp hh.2.2.2
      have hd := double_commute R i j k x hij hik hjk hh.1 hh.2.1 hh.2.2.1
      refine (hm' x).mpr ⟨hh.1,hh.2.2.1,hh.2.1,?_⟩
      apply (small_rank R r i k j x hn hik hij (Ne.symm hjk) hh.1 hh.2.2.1 hh.2.1).mpr
      simp [h1] at h; simp [h2]; omega
    · intro hx
      have hh := (hm' x).mp hx
      have h := (small_rank R r i k j x hn hik hij (Ne.symm hjk) hh.1 hh.2.1 hh.2.2.1).mp hh.2.2.2
      have hd := double_commute R i j k x hij hik hjk hh.1 hh.2.2.1 hh.2.1
      refine (hm x).mpr ⟨hh.1,hh.2.2.1,hh.2.1,?_⟩
      apply (small_rank R r i j k x hn hij hik hjk hh.1 hh.2.2.1 hh.2.1).mpr
      simp [h2] at h; simp [h1]; omega
  · intro hx hy
    have hh := (hm x).mp hx
    have hh' := (hm' x).mp hy
    have h := (small_rank R r i j k x hn hij hik hjk hh.1 hh.2.1 hh.2.2.1).mp hh.2.2.2
    have h' := (small_rank R r i k j x hn hik hij (Ne.symm hjk) hh'.1 hh'.2.1 hh'.2.2.1).mp hh'.2.2.2
    have hd := double_commute R i j k x hij hik hjk hh.1 hh.2.1 hh.2.2.1
    simp [h1] at h; simp [h2] at h'; omega
  · intro hx hy
    have hh := (hm x).mp hx
    have hh' := (hm' x).mp hy
    have h := (small_rank R r i j k x hn hij hik hjk hh.1 hh.2.1 hh.2.2.1).mp hh.2.2.2
    have h' := (small_rank R r i k j x hn hik hij (Ne.symm hjk) hh'.1 hh'.2.1 hh'.2.2.1).mp hh'.2.2.2
    have hd := double_commute R i j k x hij hik hjk hh.1 hh.2.1 hh.2.2.1
    simp [h1] at h; simp [h2] at h'; omega
  · constructor
    · intro hx
      have hh := (hm x).mp hx
      have h := (small_rank R r i j k x hn hij hik hjk hh.1 hh.2.1 hh.2.2.1).mp hh.2.2.2
      have hd := double_commute R i j k x hij hik hjk hh.1 hh.2.1 hh.2.2.1
      refine (hm' x).mpr ⟨hh.1,hh.2.2.1,hh.2.1,?_⟩
      apply (small_rank R r i k j x hn hik hij (Ne.symm hjk) hh.1 hh.2.2.1 hh.2.1).mpr
      simp [h1] at h; simp [h2]; omega
    · intro hx
      have hh := (hm' x).mp hx
      have h := (small_rank R r i k j x hn hik hij (Ne.symm hjk) hh.1 hh.2.1 hh.2.2.1).mp hh.2.2.2
      have hd := double_commute R i j k x hij hik hjk hh.1 hh.2.2.1 hh.2.1
      refine (hm x).mpr ⟨hh.1,hh.2.2.1,hh.2.1,?_⟩
      apply (small_rank R r i j k x hn hij hik hjk hh.1 hh.2.2.1 hh.2.1).mpr
      simp [h2] at h; simp [h1]; omega

theorem side_swap (R : CoCharts α n) (r : Nat) (i j k : α) (s : Bool)
    (hn : n = 2*r+1) (hij : i ≠ j) (hik : i ≠ k) (hjk : j ≠ k) (hr : 1 ≤ r)
    (h : PairOriented R r i j false s) : ∀ x, x ∈ sideList R r i j k ↔ x ∈ sideList R r j i k := by
  intro x
  rw [mem_side R r i j k x hn hij hik hjk hr, mem_side R r j i k x hn (Ne.symm hij) hjk hik hr]
  constructor
  · rintro ⟨hxi,hxj,hxk,hx⟩
    exact ⟨hxj,hxi,hxk,(small_swap R r i j k x s hn hij (Ne.symm hik) (Ne.symm hjk) hxi hxj h) ▸ hx⟩
  · rintro ⟨hxj,hxi,hxk,hx⟩
    exact ⟨hxi,hxj,hxk,(small_swap R r i j k x s hn hij (Ne.symm hik) (Ne.symm hjk) hxi hxj h).symm ▸ hx⟩

theorem side_relation_congr (A B C D : List α) (b : Bool)
    (ha : ∀ x, x ∈ A ↔ x ∈ C) (hb : ∀ x, x ∈ B ↔ x ∈ D)
    (h : SideRelation A B b) : SideRelation C D b := by
  cases b <;> simp [SideRelation] at h ⊢
  · intro x; exact (ha x).symm.trans ((h x).trans (hb x))
  · intro x hx hy; exact h x ((ha x).mpr hx) ((hb x).mpr hy)

theorem side_relation_symm (A B : List α) (b : Bool) (h : SideRelation A B b) : SideRelation B A b := by
  cases b <;> simp [SideRelation] at h ⊢
  · intro x; exact (h x).symm
  · intro x hx hy; exact h x hy hx

theorem list_has_element (A : List α) (h : 0 < A.length) : ∃ x, x ∈ A := by
  cases A with
  | nil => simp at h
  | cons a as => exact ⟨a,by simp⟩

theorem nodup_join (A B : List α) (ha : A.Nodup) (hb : B.Nodup)
    (h : ∀ x, x ∈ A → x ∈ B → False) : (A++B).Nodup := by
  induction A with
  | nil => simpa using hb
  | cons a as ih =>
    rw [List.nodup_cons] at ha
    simp only [List.cons_append, List.nodup_cons]
    constructor
    · intro he; rcases List.mem_append.mp he with he | he
      · exact ha.1 he
      · exact h a (by simp) he
    · exact ih ha.2 (fun x hx hy => h x (by simp [hx]) hy)

theorem side_triangle_parity [DecidableEq α] (T A B C : List α) (r : Nat)
    (hr : 3 ≤ r) (ht : T.length = 2*r-1)
    (la : A.length = r-1) (lb : B.length = r-1) (lc : C.length = r-1)
    (na : A.Nodup) (nb : B.Nodup) (nc : C.Nodup)
    (sa : A ⊆ T) (sb : B ⊆ T) (sc : C ⊆ T)
    (a b c : Bool) (ab : SideRelation A B a) (bc : SideRelation B C b)
    (ca : SideRelation C A c) : ((a ^^ b) ^^ c) = false := by
  cases a <;> cases b <;> cases c <;> simp [SideRelation] at ab bc ca ⊢
  · obtain ⟨x,hx⟩ := list_has_element A (by omega)
    exact ca x ((bc x).mp ((ab x).mp hx)) hx
  · obtain ⟨x,hx⟩ := list_has_element A (by omega)
    exact bc x ((ab x).mp hx) ((ca x).mpr hx)
  · obtain ⟨x,hx⟩ := list_has_element A (by omega)
    exact ab x hx ((bc x).mpr ((ca x).mpr hx))
  · have nn := nodup_join (A++B) C (nodup_join A B na nb ab) nc (by
      intro x hx hy
      rcases List.mem_append.mp hx with hx | hx
      · exact ca x hy hx
      · exact bc x hx hy)
    have hs : A++B++C ⊆ T := by
      intro x hx
      rcases List.mem_append.mp hx with hx | hx
      · rcases List.mem_append.mp hx with hx | hx
        · exact sa hx
        · exact sb hx
      · exact sc hx
    have h := nn.length_le_of_subset hs
    simp only [List.length_append] at h
    omega

theorem signs_from_changes (a b c d e f : Bool) :
    (((a ^^ b) ^^ (c ^^ d)) ^^ (e ^^ f)) = (((b ^^ c) ^^ (d ^^ e)) ^^ (f ^^ a)) := by
  cases a <;> cases b <;> cases c <;> cases d <;> cases e <;> cases f <;> decide


theorem tight_triangle [DecidableEq α] (R : CoCharts α n) (r : Nat) (i j k : α)
    (hij : i ≠ j) (hik : i ≠ k) (hjk : j ≠ k)
    (hr : 3 ≤ r) (hn : n = 2*r+1) (a b c : Bool)
    (h1 : PairOriented R r i j false a) (h2 : PairOriented R r j k false b)
    (h3 : PairOriented R r i k false c) : ((a ^^ b) ^^ c) = false := by
  let T := tripleSegment R i j k 0 (n-2)
  let A := sideList R r i j k
  let B := sideList R r j k i
  let C := sideList R r i k j
  have la : A.length = r-1 := side_length R r i j k
  have lb : B.length = r-1 := side_length R r j k i
  have lc : C.length = r-1 := side_length R r i k j
  have na : A.Nodup := side_nodup R r i j k hn hij hik hjk (by omega)
  have nb : B.Nodup := side_nodup R r j k i hn hjk (Ne.symm hij) (Ne.symm hik) (by omega)
  have nc : C.Nodup := side_nodup R r i k j hn hik hij (Ne.symm hjk) (by omega)
  have ht : T.length = 2*r-1 := by unfold T; rw [triple_segment_length]; omega
  have hsub : ∀ x, x ≠ i → x ≠ j → x ≠ k → x ∈ T := by
    intro x hxi hxj hxk
    exact (mem_triple_segment R i j k x hij hik hjk 0 (n-2) (by omega)).mpr
      ⟨hxi,hxj,hxk,by omega,by simpa using double_bound R i j k x hij hik hjk hxi hxj hxk⟩
  have sa : A ⊆ T := by
    intro x hx
    have h := (mem_side R r i j k x hn hij hik hjk (by omega)).mp hx
    exact hsub x h.1 h.2.1 h.2.2.1
  have sb : B ⊆ T := by
    intro x hx
    have h := (mem_side R r j k i x hn hjk (Ne.symm hij) (Ne.symm hik) (by omega)).mp hx
    exact hsub x h.2.2.1 h.1 h.2.1
  have sc : C ⊆ T := by
    intro x hx
    have h := (mem_side R r i k j x hn hik hij (Ne.symm hjk) (by omega)).mp hx
    exact hsub x h.1 h.2.2.1 h.2.1
  have ha := side_swap R r i j k a hn hij hik hjk (by omega) h1
  have hb := side_swap R r j k i b hn hjk (Ne.symm hij) (Ne.symm hik) (by omega) h2
  have hc := side_swap R r i k j c hn hik hij (Ne.symm hjk) (by omega) h3
  have ab := side_relation_congr _ _ A B _ (fun x => (ha x).symm) (fun _ => Iff.rfl)
    (side_relation R r j i k hn (Ne.symm hij) hjk hik (by omega))
  have bc := side_relation_congr _ _ B C _ (fun x => (hb x).symm) (fun x => (hc x).symm)
    (side_relation R r k j i hn (Ne.symm hjk) (Ne.symm hik) (Ne.symm hij) (by omega))
  have ca := side_relation R r i k j hn hik hij (Ne.symm hjk) (by omega)
  have parity := side_triangle_parity T A B C r hr ht la lb lc na nb nc sa sb sc _ _ _ ab bc ca
  have e1 := tight_low_sign R r i j k a hn hij (Ne.symm hik) (Ne.symm hjk) h1
  have e2 := tight_low_sign R r j k i b hn hjk hij hik h2
  have e3 := tight_low_sign R r i k j c hn hik (Ne.symm hij) hjk h3
  have hxor : (lowBit R r i k j ^^ lowBit R r k i j) = (lowBit R r k i j ^^ lowBit R r i k j) := by
    cases lowBit R r i k j <;> cases lowBit R r k i j <;> decide
  rw [← e1, ← e2, ← e3, hxor, signs_from_changes]
  exact parity

-- A pairwise orientation choice can be made symmetric without additional axioms.
theorem sign_symm (R : CoCharts α n) (r : Nat) (i j : α) (hij : i ≠ j)
    (hr : r ≤ n-1) (s : Bool) (h : PairOriented R r i j false s) : PairOriented R r j i false s := by
  cases s
  · exact pair_symm R r i j false false h
  · exact pair_toggle R r j i (Ne.symm hij) hr true false (pair_symm R r i j false true h)

theorem xor_align (a b c : Bool) (h : ((a ^^ b) ^^ c) = false) : c = (a ^^ b) := by
  cases a <;> cases b <;> cases c <;> simp_all

-- Full reversal gluing at every admissible size, except the literal r=2 tight case.
theorem reversal_gluing [DecidableEq α] (R : CoCharts α n) (o : α) (r : Nat)
    (hr : 2 ≤ r) (hn : 2*r+1 ≤ n) (hx : 3 ≤ r ∨ 2*r+2 ≤ n)
    (hc : ReversalCompatible R r) : ∃ f : α → Bool, ∃ g, Glues (flipCharts R f) g r r := by
  classical
  let s := fun i j => if h : i = j then false else Classical.choose (hc i j h)
  have sdiag : ∀ i, s i i = false := by intro i; simp [s]
  have spair : ∀ i j, i ≠ j → PairOriented R r i j false (s i j) := by
    intro i j hij
    simp only [s, dite_eq_right hij]
    exact Classical.choose_spec (hc i j hij)
  have ssymm : ∀ i j, s i j = s j i := by
    intro i j; by_cases h : i = j
    · subst j; rfl
    · exact pair_sign_unique R r j i (Ne.symm h) (by omega) (by omega) _ _
        (sign_symm R r i j h (by omega) _ (spair i j h)) (spair j i (Ne.symm h))
  have striangle : ∀ i j k, ((s i j ^^ s j k) ^^ s i k) = false := by
    intro i j k
    by_cases hij : i = j
    · subst j; rw [sdiag]; cases s i k <;> decide
    by_cases hik : i = k
    · subst k; rw [sdiag, ssymm j i]; cases s i j <;> decide
    by_cases hjk : j = k
    · subst k; rw [sdiag]; cases s i j <;> decide
    by_cases hn' : 2*r+2 ≤ n
    · exact non_tight_triangle R r i j k hij hik hjk hr hn' _ _ _
        (spair i j hij) (spair j k hjk) (spair i k hik)
    · exact tight_triangle R r i j k hij hik hjk (by omega) (by omega) _ _ _
        (spair i j hij) (spair j k hjk) (spair i k hik)
  let f := s o
  have hf : ∀ i j, i ≠ j → PairOriented R r i j (f i) (f j) := by
    intro i j hij
    have h := xor_align _ _ _ (striangle o i j)
    change f j = (f i ^^ s i j) at h
    have hp := spair i j hij
    rw [h]
    cases hi : f i <;> cases hs : s i j <;> rw [hs] at hp
    · exact hp
    · exact hp
    · exact pair_toggle R r i j hij (by omega) false false hp
    · exact pair_toggle R r i j hij (by omega) false true hp
  obtain ⟨g,hg⟩ := oriented_gluing (flipCharts R f) o (pair_flip_charts R r f hf) (by omega) (by omega) (by omega)
  exact ⟨f,g,hg⟩

#print axioms oriented_gluing
#print axioms non_tight_triangle
#print axioms tight_triangle
#print axioms reversal_gluing
end Frasnay22
